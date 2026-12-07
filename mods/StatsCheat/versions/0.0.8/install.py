import argparse
import io
from pathlib import Path, PureWindowsPath
import re
import shutil
import struct
import tempfile
import zlib


ROOT = Path(__file__).resolve().parent
VERSION = ROOT.name
SOLO_GROUPS = {"__am", "__ru", "__ar", "__ali", "_tutorial", "_skirmish"}
DEFLATE_HEADERS = tuple(range(5, 256, 8)) + tuple(
    byte for byte in range(256) if byte & 7 != 5 and byte & 6 != 6
)


def unpack_entry(stream, descriptor):
    kind, packed_size, size, offset = descriptor
    stream.seek(offset)
    blob = stream.read(packed_size)
    if kind == 0 and len(blob) == size:
        return blob
    if kind == 2:
        # Packed OWP3 entries replace four bytes of the zlib stream header.
        # Reconstruct them and use the stream checksum and length for validation.
        for first in DEFLATE_HEADERS:
            for second in range(256):
                try:
                    decoder = zlib.decompressobj()
                    expanded = decoder.decompress(
                        bytes((0x78, 0xDA, first, second)) + blob[4:], size + 1
                    )
                except zlib.error:
                    continue
                if decoder.eof and len(expanded) == size:
                    return expanded
    raise ValueError(f"Entree OWP non lisible a la position {offset}")


def mission_files(archive):
    with archive.open("rb") as stream:
        stream.seek(-98, io.SEEK_END)
        footer = stream.read()
        signature = footer.rfind(b"OWP3")
        if signature < 20:
            return
        packed_size, size, version, count, password = struct.unpack_from(
            "<5I", footer, signature - 20
        )
        if version != 5 or password or size != count * 152:
            return
        stream.seek(signature - 118 - packed_size, io.SEEK_END)
        directory = zlib.decompress(stream.read(packed_size))
        if len(directory) != size:
            raise ValueError(f"Index OWP non valide : {archive}")
        for index in range(count):
            row = directory[index * 152 : (index + 1) * 152]
            location = PureWindowsPath(row[25 : 25 + row[24]].decode("cp1252"))
            parts = location.parts
            if (
                len(parts) != 4
                or parts[0].lower() != "missions"
                or parts[1].lower() not in SOLO_GROUPS
                or any(part in {".", ".."} or ":" in part for part in parts[2:])
            ):
                continue
            descriptor = (row[2], *struct.unpack_from("<3I", row, 8))
            yield parts, unpack_entry(stream, descriptor)


def source_index(original):
    marker = re.search(rb"(?im)^[ \t]*END_OF_SOURCE_CODES\b", original)
    if marker is None:
        raise ValueError("Liste SAIL sans END_OF_SOURCE_CODES")
    newline = b"\r\n" if b"\r\n" in original else b"\n"
    return original[: marker.start()] + b"  ENABLED OWCheat" + newline + original[marker.start() :]


def prepare(game, install_test=False):
    if not re.fullmatch(r"(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)", VERSION):
        raise SystemExit(f"Le dossier de version doit porter un nom comme 0.0.2 : {ROOT}")
    if not (game / "OwarOGL_SGUI.exe").is_file():
        raise SystemExit(f"Original War OpenGL/SGUI introuvable : {game}")
    test_mod_id = "OWCT_" + VERSION.replace(".", "_")
    mods = game / "Mods"
    destination = mods / test_mod_id
    descriptor = mods / f"{test_mod_id}.ini"
    if install_test and (destination.exists() or descriptor.exists()):
        raise SystemExit(f"Installation deja presente : {destination}")

    archives = sorted(
        list(game.glob("Data*.owp")) + list(game.glob("Patch*.OWP")),
        key=lambda path: (
            1 if path.stem.lower().startswith("patch") else 0,
            int(re.search(r"\d+", path.stem).group()) if re.search(r"\d+", path.stem) else -1,
        ),
    )
    maps = {}
    for archive in archives:
        for parts, contents in mission_files(archive):
            folder = tuple(part.lower() for part in parts[:-1])
            maps.setdefault(folder, {})[parts[-1].lower()] = (parts, contents)
    maps = {key: files for key, files in maps.items() if "sources.txt" in files}
    if not maps:
        raise SystemExit("Aucun index de mission solo trouve dans les archives du jeu")
    missing_code = [
        "/".join(location)
        for location, files in maps.items()
        if not files.get("code.bin", (None, b""))[1]
    ]
    if missing_code:
        raise SystemExit("SAIL d'origine manquant : " + ", ".join(missing_code))

    with tempfile.TemporaryDirectory(
        prefix="ow-statscheat-", dir=mods if install_test else None
    ) as work:
        staging = Path(work) / test_mod_id
        shutil.copytree(ROOT / "lua", staging / "lua")
        for files in maps.values():
            index_parts, index = files["sources.txt"]
            folder = staging.joinpath(*index_parts[:-1])
            folder.mkdir(parents=True, exist_ok=True)
            for name, (parts, contents) in files.items():
                if name != "sources.txt":
                    (folder / parts[-1]).write_bytes(contents)
            (folder / "sources.txt").write_bytes(source_index(index))
            shutil.copyfile(ROOT / "OWCheat.src", folder / "OWCheat.src")
        ini = Path(work) / descriptor.name
        ini.write_text(
            f"[Main]\nMod=StatsCheat {VERSION} [TEST SAIL]\n"
            f"Mod_Ver={VERSION}\nReq_Ver=3.0.15.360\n"
            "Desc=Version de compilation. Les cartes conservent le SAIL d'origine avant compilation.\n",
            encoding="ascii",
        )
        if install_test:
            staging.rename(destination)
            try:
                ini.rename(descriptor)
            except OSError:
                destination.rename(staging)
                raise
    print(f"{'Version de test installee' if install_test else 'Generation verifiee'} : {len(maps)} missions solo")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Prepare les sources de StatsCheat pour Original War Steam.")
    parser.add_argument("game", type=Path, help="Dossier contenant OwarOGL_SGUI.exe")
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--check", action="store_true", help="Valide sans installer (par defaut)")
    modes.add_argument("--install-test", action="store_true", help="Installe le mod de test de cette version")
    options = parser.parse_args()
    prepare(options.game.resolve(), options.install_test)
