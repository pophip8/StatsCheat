local menu = {
    rows = {}, editors = {}, people = {}, incoming = {},
    page = 1, pageSize = 8, sequence = 0,
    stats = {
        {'Soldat', 0, 10}, {'Ingenieur', 0, 10},
        {'Mecanicien', 0, 10}, {'Scientifique', 0, 10},
        {'Sante', 1, 1000}, {'Endurance', 1, 20},
        {'Dexterite', 1, 20}
    }
}
OWCheatMenu = menu

local factionTextures = {[1] = 'am.png', [2] = 'ar.png', [3] = 'ru.png'}

local function button(parent, x, y, width, text, callback)
    return getButtonEX_Gradient(parent, anchorLT, XYWH(x, y, width, 24),
        SKINTYPE_NONE, callback, GradButton_Grey_Dark, {text = text})
end

local function label(parent, x, y, width, text)
    return getLabelEX(parent, anchorLT, XYWH(x, y, width, 24),
        Tahoma_13, text, {font_colour = RGB(235, 239, 230)})
end

local function available()
    return game and getVisible(game) and not getvalue(OWV_MULTIPLAYER)
end

function menu.build()
    menu.toggleButton = button(game, 12, 72, 114, 'StatsCheat', 'OWCheatMenu.toggle()')
    menu.panel = getElementEX(game, anchorLT, XYWH(12, 104, 482, 320), false, {
        colour1 = RGBA(22, 33, 31, 246), bevel = true,
        bevel_colour1 = RGB(95, 119, 106), bevel_colour2 = RGB(20, 38, 35)
    })
    local panel = menu.panel
    label(panel, 12, 8, 205, 'Personnages vivants')
    menu.title = label(panel, 238, 8, 191, 'Choisir un personnage')
    button(panel, 443, 8, 28, 'X', 'OWCheatMenu.close()')
    for i = 1, menu.pageSize do
        local row = button(panel, 12, 38 + (i - 1) * 28, 211, '',
            'OWCheatMenu.selectRow(' .. i .. ')')
        row.nameLabel = getLabelEX(row, anchorLT, XYWH(8, 0, 139, 24), Tahoma_13, '',
            {nomouseevent = true, text_valign = ALIGN_MIDDLE, scissor = true})
        row.campLabel = getLabelEX(row, anchorLT, XYWH(149, 0, 34, 24), Tahoma_13, '',
            {nomouseevent = true, text_halign = ALIGN_MIDDLE, text_valign = ALIGN_MIDDLE})
        row.factionIcon = getElementEX(row, anchorLT, XYWH(185, 2, 20, 20), false,
            {nomouseevent = true, colour1 = WHITE()})
        menu.rows[i] = row
    end
    button(panel, 12, 268, 29, '<', 'OWCheatMenu.turnPage(-1)')
    menu.pageLabel = label(panel, 48, 268, 57, '')
    button(panel, 105, 268, 29, '>', 'OWCheatMenu.turnPage(1)')
    button(panel, 140, 268, 83, 'Actualiser', 'OWCheatMenu.refresh()')
    for i, stat in ipairs(menu.stats) do
        local y = 38 + (i - 1) * 32
        label(panel, 238, y, 109, stat[1])
        menu.editors[i] = {
            entry = getEditEX(panel, anchorLT, XYWH(347, y, 45, 24),
                Tahoma_13, '', '', COLOURS_DIALOG_EDIT, {}),
            apply = button(panel, 399, y, 72, 'Appliquer', 'OWCheatMenu.save(' .. i .. ')')
        }
    end
    menu.status = label(panel, 12, 295, 455, '')
end

local function message(text)
    setText(menu.status, text)
end

local function renderStats()
    local person = menu.selected
    setText(menu.title, person and person.name or 'Choisir un personnage')
    for i, edit in ipairs(menu.editors) do
        setText(edit.entry, person and tostring(person.stats[i]) or '')
        setEnabled(edit.entry, person ~= nil)
        setEnabled(edit.apply, person ~= nil and menu.saving == nil and not menu.waiting)
    end
end

local function renderRows()
    local pages = math.max(1, math.ceil(#menu.people / menu.pageSize))
    menu.page = math.max(1, math.min(menu.page, pages))
    setText(menu.pageLabel, menu.page .. ' / ' .. pages)
    local start = (menu.page - 1) * menu.pageSize
    for row, widget in ipairs(menu.rows) do
        local person = menu.people[start + row]
        setVisible(widget, person ~= nil)
        if person then
            local prefix = person == menu.selected and '> ' or ''
            setText(widget.nameLabel, prefix .. person.name)
            setText(widget.campLabel, '[' .. person.side .. ']')
            local texture = factionTextures[person.nation]
            if texture then setTexture(widget.factionIcon, texture) end
            setVisible(widget.factionIcon, texture ~= nil)
        end
    end
end

function menu.selectRow(row)
    local person = menu.people[(menu.page - 1) * menu.pageSize + row]
    if not person or menu.waiting or menu.saving then return end
    menu.selected = person
    message('Valeurs actuelles. Modifier une ligne puis cliquer sur Appliquer.')
    renderRows()
    renderStats()
end

function menu.turnPage(step)
    menu.page = menu.page + step
    renderRows()
end

local function sortRoster(playerSide)
    table.sort(menu.people, function(a, b)
        local aOwned = playerSide and playerSide > 0 and a.side == playerSide
        local bOwned = playerSide and playerSide > 0 and b.side == playerSide
        if aOwned ~= bOwned then return aOwned end
        return a.id < b.id
    end)
end

function menu.refresh()
    if not available() or menu.waiting or menu.saving then return end
    menu.sequence = menu.sequence + 1
    menu.waiting = 0
    menu.incoming = {}
    message('Lecture des personnages...')
    renderStats()
    OW_CUSTOM_COMMAND(47110, menu.sequence, 0, 0, 0)
end

function menu.receive(sequence, id, side, ...)
    if not menu.waiting or menu.sequence ~= sequence then return end
    local unit = OW_GET_UNIT_INFO(id)
    local info = type(unit) == 'table' and unit.INFO
    local name = type(info) == 'table' and info[1]
    if type(name) == 'string' then
        name = name:match('^%s*(.-)%s*$')
    end
    if type(name) ~= 'string' or name == '' then
        name = 'Personnage ' .. id
    end
    menu.incoming[#menu.incoming + 1] = {
        id = id, name = name, side = side,
        nation = type(unit) == 'table' and unit.NATION or nil, stats = {...}
    }
end

function menu.complete(sequence)
    if not menu.waiting or menu.sequence ~= sequence then return end
    local oldID = menu.selected and menu.selected.id
    menu.waiting = nil
    menu.people = menu.incoming
    menu.selected = nil
    for _, person in ipairs(menu.people) do
        if oldID == person.id then menu.selected = person end
    end
    menu.playerSide = tonumber(getvalue(OWV_MYSIDE))
    sortRoster(menu.playerSide)
    renderRows()
    renderStats()
    message(#menu.people == 0 and 'Aucun personnage vivant.' or
        (#menu.people .. ' personnage(s). Le numero entre crochets indique le camp.'))
end

function menu.save(index)
    if not available() or menu.waiting or menu.saving or not menu.selected then return end
    local stat = menu.stats[index]
    local value = tonumber(getText(menu.editors[index].entry))
    if not value or value ~= math.floor(value) or value < stat[2] or value > stat[3] then
        message(stat[1] .. ' : entrer un entier de ' .. stat[2] .. ' a ' .. stat[3] .. '.')
        return
    end
    menu.sequence = menu.sequence + 1
    menu.saving = {id = menu.selected.id, index = index, time = 0}
    for _, edit in ipairs(menu.editors) do setEnabled(edit.apply, false) end
    message('Application...')
    OW_CUSTOM_COMMAND(47111, menu.sequence, menu.selected.id, index, value)
end

function menu.saved(sequence, result)
    local pending = menu.saving
    if not pending or menu.sequence ~= sequence then return end
    menu.saving = nil
    if result < 0 then
        menu.selected = nil
        renderStats()
        menu.refresh()
        return
    end
    if menu.selected and menu.selected.id == pending.id then
        menu.selected.stats[pending.index] = result
    end
    renderStats()
    message('Valeur appliquee : ' .. result)
end

function menu.close()
    setVisible(menu.panel, false)
    clearFocus()
end

function menu.toggle()
    if not available() then return end
    if getVisible(menu.panel) then
        menu.close()
    else
        menu.page = 1
        menu.playerSide = tonumber(getvalue(OWV_MYSIDE))
        sortRoster(menu.playerSide)
        setVisible(menu.panel, true)
        bringToFront(menu.panel)
        renderRows()
        renderStats()
        menu.refresh()
    end
end

function menu.tick(frameTime)
    local active = available()
    if active and not menu.panel then
        menu.build()
    end
    if not menu.panel then return end
    if active ~= menu.active then
        menu.active = active
        setVisible(menu.toggleButton, not not active)
        if not active then
            setVisible(menu.panel, false)
            menu.people, menu.incoming = {}, {}
            menu.selected, menu.waiting, menu.saving = nil, nil, nil
            menu.page, menu.playerSide = 1, nil
        end
    end
    if active and getVisible(menu.panel) then
        local side = tonumber(getvalue(OWV_MYSIDE))
        if side ~= menu.playerSide then
            menu.playerSide = side
            menu.page = 1
            sortRoster(side)
            renderRows()
        end
    end
    if menu.waiting then
        menu.waiting = menu.waiting + frameTime
        if menu.waiting > 4 then
            menu.waiting = nil
            menu.people, menu.selected = {}, nil
            renderRows()
            renderStats()
            message('Module SAIL indisponible. Verifier que la mission utilise le mod.')
        end
    elseif menu.saving then
        menu.saving.time = menu.saving.time + frameTime
        if menu.saving.time > 4 then
            menu.saving = nil
            renderStats()
            message('Aucune confirmation du jeu. Actualiser avant de reessayer.')
        end
    end
end

regTickCallback('OWCheatMenu.tick(%frametime)')
