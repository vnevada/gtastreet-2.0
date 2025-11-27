ESX = exports["es_extended"]:getSharedObject()

function draw2DText(x, y, string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.4, 0.4)
	SetTextColour(136, 175, 128, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(1)
	BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(x, y)
end

function draw3dText(coords, text)
    SetTextColour(255, 255, 255, 255)
    SetTextScale(0.23, 0.23)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

local preview = {
    weaponName   =   nil,
    boneName     =   nil,
    bone         =   nil,
    weapon       =   nil,
    weaponItem   =   nil,
}

local adjust = {
    editMode = false,
    x   =   0.0,
    y   =   0.0,
    z   =   0.0,
    px  =   0.0,
    py  =   0.0,
    pz  =   0.0,
    tol =   0.01,
}

local Keys = {
	["BACKSPACE"] = 177, ["ENTER"] = 18, ["PLUS"] = 83, ["MINUS"] = 84,
	["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
    ["K"] = 311, ["M"] = 244, ["U"] = 303, ["H"] = 74, ["Y"] = 246, ["G"] = 47
}

local WEAPON = {}
local hiddenWeapons = {}

function startEditMode(isReAdjusting)
    if not isReAdjusting then
        adjust.x, adjust.y, adjust.z = 0.0, 0.0, 0.0
        adjust.px, adjust.py, adjust.pz = 0.0, 0.0, 0.0
    end

    local weaponHash = GetHashKey(preview.weapon)
    RequestModel(weaponHash)
    while not HasModelLoaded(weaponHash) do Wait(100) end

    preview.object = CreateObject(weaponHash, 1.0, 1.0, 1.0, true, false, false)
    SetEntityCollision(preview.object, false, false)
    SetEntityCompletelyDisableCollision(preview.object, false, false)
    SetModelAsNoLongerNeeded(weaponHash)

    AttachEntityToEntity(preview.object, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), preview.bone), adjust.x, adjust.y, adjust.z, adjust.px, adjust.py, adjust.pz, 1, 1, 0, 0, 2, 1)
    adjust.editMode = true
end

function openConfigSubMenu(config)
    local info = json.decode(config.info)
    local toggleLabel = hiddenWeapons[config.weapon] and 'Hiện' or 'Ẩn'
    local sub_elements = {
        head = {'Quản lý: ' .. (info.label or 'N/A')},
        rows = {
            { data = {}, cols = {'{{Chỉnh sửa lại|readjust}}'} },
            { data = {}, cols = {'{{' .. toggleLabel .. '|toggle}}'} },
            { data = {}, cols = {'{{Xóa|delete}}'} }
        }
    }

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'bodyweapon_submenu', sub_elements, function(data, menu)
        menu.close()
        if data.value == 'readjust' then
            local coords = json.decode(config.coords)
            preview.weaponName = info.label
            preview.weapon = info.name
            preview.weaponItem = info.weaponName
            preview.boneName = info.boneName
            preview.bone = info.bone
            
            adjust.x, adjust.y, adjust.z = coords.x, coords.y, coords.z
            adjust.px, adjust.py, adjust.pz = coords.rx, coords.ry, coords.rz
            startEditMode(true)
        
        elseif data.value == 'toggle' then
            hiddenWeapons[config.weapon] = not hiddenWeapons[config.weapon]
            openConfigSubMenu(config)

        elseif data.value == 'delete' then
            ESX.ShowNotification('Đang xóa cấu hình...')
            ESX.TriggerServerCallback('BodyWeapon:server:DeleteBodyWeapon', function(success)
                if success then
                    ESX.ShowNotification('Đã xóa thành công.')
                    TriggerEvent('BodyWeapon:client:RefreshWeapons')
                else
                    ESX.ShowNotification('~r~Lỗi: Không thể xóa cấu hình.')
                end
            end, config.weapon)
        end
    end, function(data, menu)
        menu.close()
    end)
end

function WEAPON.MenuAdjust()
    ESX.TriggerServerCallback('BodyWeapon:server:GetAllBodyWeapons', function(configs)
        local elements = {
            head = {'Body Weapon Adjusting'},
            rows = {}
        }

        table.insert(elements.rows, {data = {}, cols = {('Vũ khí: %s | Vị trí: %s'):format(preview.weaponName or 'N/A', preview.boneName or 'N/A')}})
        table.insert(elements.rows, {data = {}, cols = {'_____________________________________'}})

        table.insert(elements.rows, {data = {}, cols = {'VŨ KHÍ ĐÃ CẤU HÌNH'}})
        if #configs > 0 then
            for _, config in ipairs(configs) do
                local info = json.decode(config.info)
                local button_text = ('[ Quản lý ] %s - %s'):format(info.label or 'N/A', info.boneName or 'Chưa rõ')
                local button_value = 'config_' .. config.weapon
                table.insert(elements.rows, {
                    data = {},
                    cols = { ('{{%s|%s}}'):format(button_text, button_value) }
                })
            end
        else
            table.insert(elements.rows, {data = {}, cols = {'-- Không có cấu hình nào --'}})
        end
        table.insert(elements.rows, {data = {}, cols = {'_____________________________________'}})

        table.insert(elements.rows, {data = {}, cols = {'LỰA CHỌN VŨ KHÍ MỚI'}})
        local weaponButtons = {}
        for i = 1, #Config.WeaponList do
            if exports.ox_inventory:GetItemCount(Config.WeaponList[i].label) > 0 then
                table.insert(weaponButtons, ('{{%s|%s}}'):format(Config.WeaponList[i].name, Config.WeaponList[i].label))
            end
        end
        for i = 1, #weaponButtons, 5 do
            local row = table.concat(weaponButtons, ' ', i, math.min(i + 4, #weaponButtons))
            table.insert(elements.rows, { data = {}, cols = { row } })
        end

        table.insert(elements.rows, {data = {}, cols = {'LỰA CHỌN VỊ TRÍ'}})
        
        local boneButtons = {}
        for i = 1, #Config.Bones do
            table.insert(boneButtons, ('{{%s|%s}}'):format(Config.Bones[i].label, Config.Bones[i].name))
        end

        local boneRow = ''
        for i = 1, #Config.Bones do
            boneRow = boneRow .. ('{{%s|%s}} '):format(Config.Bones[i].label, Config.Bones[i].name)
        end
        table.insert(elements.rows, {data = {}, cols = {boneRow}})

        if preview.weaponName and preview.boneName then
            table.insert(elements.rows, {data = {}, cols = {'{{Bắt đầu chỉnh sửa|button_editmode}}'}})
        end

        ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'weapon_menuadjust', elements, function(data, menu)
            if data.value and type(data.value) == 'string' and data.value:find('config_') then
                local weaponName = data.value:gsub('config_', '')
                local selectedConfig
                for _, conf in ipairs(configs) do
                    if conf.weapon == weaponName then selectedConfig = conf; break; end
                end
                if selectedConfig then
                    menu.close()
                    openConfigSubMenu(selectedConfig)
                end
                return
            end

            for i = 1, #Config.WeaponList do
                if data.value == Config.WeaponList[i].label then
                    preview.weaponName = Config.WeaponList[i].name
                    preview.weapon = Config.WeaponList[i].object
                    preview.weaponItem = Config.WeaponList[i].label
                    menu.close(); WEAPON.MenuAdjust()
                    return
                end
            end

            for i = 1, #Config.Bones do
                if data.value == Config.Bones[i].name then
                    preview.boneName = Config.Bones[i].label
                    preview.bone = Config.Bones[i].value
                    menu.close(); WEAPON.MenuAdjust()
                    return
                end
            end

            if data.value == 'button_editmode' then
                menu.close()
                startEditMode()
            end

        end, function(data, menu)
            menu.close()
        end)
    end)
end

RegisterCommand('bodyweapon', function()
    preview = { weaponName=nil, boneName=nil, bone=nil, weapon=nil, weaponItem=nil }
    WEAPON.MenuAdjust()
end)

function resetAdjust()
    adjust.editMode = false
    adjust.x, adjust.y, adjust.z  = 0.0, 0.0, 0.0
    adjust.px, adjust.py, adjust.pz = 0.0, 0.0, 0.0
    adjust.tol = 0.01
    if DoesEntityExist(preview.object) then
        DeleteEntity(preview.object)
        preview.object = nil
    end
end

CreateThread(function()
    while true do
        local sleep = 1000
        if adjust.editMode then
            sleep = 1
            draw2DText(0.78, 0.765, ('Adjust Body Weapon ~w~ - Model: ~y~%s~w~ - Bone: ~y~%s'):format(preview.weaponName, preview.boneName))
            draw2DText(0.78, 0.791, '~y~[Backspace]~w~ - Tro ve | ~y~[Enter]~w~ - Luu')
            draw2DText(0.78, 0.814, '~y~[Arrows]~w~: Di chuyen X/Y')
            draw2DText(0.78, 0.837, '~y~[+/-]~w~: Di chuyen Z')
            draw2DText(0.78, 0.860, '~y~[K/M]~w~: Xoay X | ~y~[U/H]~w~: Xoay Y | ~y~[Y/G]~w~: Xoay Z')

            local coords = GetEntityCoords(preview.object)
            draw3dText(coords, ('Model: ~y~%s~w~\n[X: %.2f] [Y: %.2f] [Z: %.2f]\n[rX: %.0f] [rY: %.0f] [rZ: %.0f]')
                :format(preview.weaponName, adjust.x, adjust.y, adjust.z, adjust.px, adjust.py, adjust.pz))
        end
        Wait(sleep)
    end
end)

CreateThread(function()
    while true do
        local sleep = 1000
        if adjust.editMode then
            sleep = 10
            local updated = false
            local ped = PlayerPedId()

            if IsControlJustPressed(0, Keys["BACKSPACE"]) then
                resetAdjust()
                WEAPON.MenuAdjust()
            end

            if IsControlJustPressed(0, Keys["ENTER"]) then
                ESX.TriggerServerCallback('BodyWeapon:server:AddedBodyWeapon', function(cb)
                    if cb then
                        ESX.ShowNotification('Đã lưu cấu hình.')
                        resetAdjust()
                        TriggerEvent('BodyWeapon:client:RefreshWeapons')
                    end
                end, adjust, preview)
                sleep = 1000
            end

            if IsControlPressed(0, Keys["TOP"])    then adjust.x  = adjust.x + adjust.tol; updated = true end
            if IsControlPressed(0, Keys["DOWN"])   then adjust.x  = adjust.x - adjust.tol; updated = true end
            if IsControlPressed(0, Keys["LEFT"])   then adjust.y  = adjust.y + adjust.tol; updated = true end
            if IsControlPressed(0, Keys["RIGHT"])  then adjust.y  = adjust.y - adjust.tol; updated = true end
            if IsControlPressed(0, Keys["PLUS"]) then adjust.z  = adjust.z + adjust.tol; updated = true end
            if IsControlPressed(0, Keys["MINUS"]) then adjust.z = adjust.z - adjust.tol; updated = true end

            if IsControlPressed(0, Keys["K"]) then adjust.px = adjust.px + 1.0; updated = true end
            if IsControlPressed(0, Keys["M"]) then adjust.px = adjust.px - 1.0; updated = true end
            if IsControlPressed(0, Keys["U"]) then adjust.py = adjust.py + 1.0; updated = true end
            if IsControlPressed(0, Keys["H"]) then adjust.py = adjust.py - 1.0; updated = true end
            if IsControlPressed(0, Keys["Y"]) then adjust.pz = adjust.pz + 1.0; updated = true end
            if IsControlPressed(0, Keys["G"]) then adjust.pz = adjust.pz - 1.0; updated = true end

            if updated then
                sleep = 10
                DetachEntity(preview.object, true, false)
                AttachEntityToEntity(preview.object, ped, GetPedBoneIndex(ped, preview.bone),
                    adjust.x, adjust.y, adjust.z, adjust.px, adjust.py, adjust.pz,
                    true, true, false, false, 2, true)
            end
        end
        Wait(sleep)
    end
end)

local playerWeaponConfig = {}
local attachedWeapons = {}

local function attachWeapon(weaponData)
    if not weaponData or attachedWeapons[weaponData.weapon] then return end
    local info = json.decode(weaponData.info)
    local coords = json.decode(weaponData.coords)
    local model = GetHashKey(info.name)

    if not HasModelLoaded(model) then
        RequestModel(model)
        return
    end

    local ped = PlayerPedId()
    local object = CreateObject(model, GetEntityCoords(ped), true, false, false)
    SetEntityCollision(object, false, false)
    SetEntityCompletelyDisableCollision(object, false, false)
    SetModelAsNoLongerNeeded(model)
    
    AttachEntityToEntity(object, ped, GetPedBoneIndex(ped, info.bone), coords.x, coords.y, coords.z, coords.rx, coords.ry, coords.rz, 1, 1, 0, 0, 2, 1)
    attachedWeapons[weaponData.weapon] = object

    local netId = ObjToNet(object)
    if netId then
        TriggerServerEvent('BodyWeapon:server:RegisterOpenWeapon', netId)
    end
end

local function detachWeapon(weaponName)
    if attachedWeapons[weaponName] then
        if DoesEntityExist(attachedWeapons[weaponName]) then
            DeleteEntity(attachedWeapons[weaponName])
        end
        attachedWeapons[weaponName] = nil
    end
end

CreateThread(function()
    while not ESX.IsPlayerLoaded() do Wait(500) end
    TriggerEvent('BodyWeapon:client:RefreshWeapons')

    while true do
        Wait(500)
        if adjust.editMode then
            for weaponName, _ in pairs(attachedWeapons) do detachWeapon(weaponName) end
            goto continue
        end

        local currentWeapon = exports.ox_inventory:getCurrentWeapon()

        for weaponName, weaponData in pairs(playerWeaponConfig) do
            local hasItem = exports.ox_inventory:GetItemCount(weaponName) > 0
            local isAttached = attachedWeapons[weaponName] ~= nil
            local isCurrentWeapon = currentWeapon and currentWeapon.name == weaponName
            local isHidden = hiddenWeapons[weaponName]

            if hasItem and not isAttached and not isCurrentWeapon and not isHidden then
                attachWeapon(weaponData)
            elseif (not hasItem or isCurrentWeapon or isHidden) and isAttached then
                detachWeapon(weaponName)
            end
        end

        for weaponName, _ in pairs(attachedWeapons) do
            if not (playerWeaponConfig[weaponName] and exports.ox_inventory:GetItemCount(weaponName) > 0) then
                detachWeapon(weaponName)
            end
        end
        ::continue::
    end
end)

RegisterNetEvent('BodyWeapon:client:RefreshWeapons', function()
    for weaponName, _ in pairs(attachedWeapons) do detachWeapon(weaponName) end
    playerWeaponConfig = {}

    ESX.TriggerServerCallback('BodyWeapon:server:GetAllBodyWeapons', function(results)
        if results then
            for _, result in ipairs(results) do
                playerWeaponConfig[result.weapon] = result
            end
        end
    end)
end)

AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        for weaponName, _ in pairs(attachedWeapons) do
            detachWeapon(weaponName)
        end
    end
end)