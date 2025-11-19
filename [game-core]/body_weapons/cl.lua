ESX = exports["es_extended"]:getSharedObject()

-- #region Drawing Functions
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
-- #endregion

-- #region Configuration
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

local weaponList = {
    {name = 'Pistol',                   label = 'WEAPON_PISTOL',                object = 'w_pi_pistol'},
    {name = 'Pistol MK-2',              label = 'WEAPON_PISTOL_MK2',            object = 'w_pi_pistol'},
    {name = 'Combat Pistol',            label = 'WEAPON_COMBATPISTOL',          object = 'w_pi_combatpistol'},
    {name = 'SNS Pistol',               label = 'WEAPON_SNSPISTOL',             object = 'w_pi_sns_pistol'},
    {name = 'SNS Pistol MK-2',          label = 'WEAPON_SNSPISTOL_MK2',         object = 'w_pi_sns_pistol'},
    {name = 'Vintage Pistol',           label = 'WEAPON_VINTAGEPISTOL',         object = 'w_pi_vintage_pistol'},
    {name = 'Heavy Pistol',             label = 'WEAPON_HEAVYPISTOL',           object = 'w_pi_heavypistol'},
    {name = 'Pistol .50',               label = 'WEAPON_PISTOL50',              object = 'w_pi_pistol50'},
    {name = 'AP Pistol',                label = 'WEAPON_APPISTOL',              object = 'w_pi_appistol'},
    {name = 'Heavy Revolver',           label = 'WEAPON_REVOLVER',              object = 'w_pi_combatpistol'},
    {name = 'Heavy Revolver MK-2',      label = 'WEAPON_REVOLVER_MK2',          object = 'w_pi_combatpistol'},
    {name = 'Double Action Revolver',   label = 'WEAPON_DOUBLEACTION',          object = 'w_pi_combatpistol'},
    {name = 'Ceramic Pistol',           label = 'WEAPON_CERAMICPISTOL',         object = 'w_pi_combatpistol'},
    {name = 'Flare Gun',                label = 'WEAPON_FLAREGUN',              object = 'w_pi_flaregun'},


    {name = 'Micro SMG',                label = 'WEAPON_MICROSMG',              object = 'w_sb_microsmg'},
    {name = 'Mini SMG',                 label = 'WEAPON_MINISMG',               object = 'w_sb_microsmg'},
    {name = 'SMG',                      label = 'WEAPON_SMG',                   object = 'w_sb_smg'},
    {name = 'SMG MK-2',                 label = 'WEAPON_SMG_MK2',               object = 'w_sb_smg'},
    {name = 'Assault SMG',              label = 'WEAPON_ASSAULTSMG',            object = 'w_sb_assaultsmg'},
    {name = 'Combat PDW',               label = 'WEAPON_COMBATPDW',             object = 'w_sb_smg'},

    {name = 'Assault Rifle',            label = 'WEAPON_ASSAULTRIFLE',          object = 'w_ar_assaultrifle'},
    {name = 'Assault Rifle MK-2',       label = 'WEAPON_ASSAULTRIFLE_MK2',      object = 'w_ar_assaultrifle'},
    {name = 'Carbine Rifle',            label = 'WEAPON_CARBINERIFLE',          object = 'w_ar_carbinerifle'},
    {name = 'Carbine Rifle MK-2',       label = 'WEAPON_CARBINERIFLE_MK2',      object = 'w_ar_carbinerifle'},
    {name = 'Compact Rifle',            label = 'WEAPON_COMPACTRIFLE',          object = 'w_ar_carbinerifle'},
    {name = 'Advanced Rifle',           label = 'WEAPON_ADVANCEDRIFLE',         object = 'w_ar_advancedrifle'},
    {name = 'Special Carbine',          label = 'WEAPON_SPECIALCARBINE',        object = 'w_ar_specialcarbine'},
    {name = 'Special Carbine MK-2',     label = 'WEAPON_SPECIALCARBINE_MK2',    object = 'w_ar_specialcarbine'},
    {name = 'Bullpup Rifle',            label = 'WEAPON_BULLPUPRIFLE',          object = 'w_ar_bullpuprifle'},
    {name = 'Bullpup Rifle MK-2',       label = 'WEAPON_BULLPUPRIFLE_MK2',      object = 'w_ar_bullpuprifle'},
    {name = 'Sniper Rifle',             label = 'WEAPON_SNIPERRIFLE',           object = 'w_sr_sniperrifle'},
    {name = 'Heavy Sniper',             label = 'WEAPON_HEAVYSNIPER',           object = 'w_sr_heavysniper'},
    {name = 'Heavy Sniper MK-2',        label = 'WEAPON_HEAVYSNIPER_MK2',       object = 'w_sr_heavysniper'},
    {name = 'Marksman Rifle',           label = 'WEAPON_MARKSMANRIFLE',         object = 'w_sr_marksmanrifle'},
    {name = 'Marksman Rifle MK-2',      label = 'WEAPON_MARKSMANRIFLE_MK2',     object = 'w_sr_marksmanrifle'},

    {name = 'Pump Shotgun',             label = 'WEAPON_PUMPSHOTGUN',           object = 'w_sg_pumpshotgun'},
    {name = 'Pump Shotgun MK-2',        label = 'WEAPON_PUMPSHOTGUN_MK2',       object = 'w_sg_pumpshotgun'},
    {name = 'Sawn-Off Shotgun',         label = 'WEAPON_SAWNOFFSHOTGUN',        object = 'w_sg_sawnoff'},
    {name = 'Assault Shotgun',          label = 'WEAPON_ASSAULTSHOTGUN',        object = 'w_sg_assaultshotgun'},
    {name = 'Bullpup Shotgun',          label = 'WEAPON_BULLPUPSHOTGUN',        object = 'w_sg_bullpupshotgun'},
    {name = 'Heavy Shotgun',            label = 'WEAPON_HEAVYSHOTGUN',          object = 'w_sg_heavyshotgun'},
    {name = 'Musket',                   label = 'WEAPON_MUSKET',                object = 'w_sg_pumpshotgun'},

    {name = 'MG',                       label = 'WEAPON_MG',                    object = 'w_mg_mg'},
    {name = 'Combat MG',                label = 'WEAPON_COMBATMG',              object = 'w_mg_combatmg'},
    {name = 'Combat MG MK-2',           label = 'WEAPON_COMBATMG_MK2',          object = 'w_mg_combatmg'},
    {name = 'Gusenberg',                label = 'WEAPON_GUSENBERG',             object = 'w_sb_gusenberg'},

    --Addon Weapon
    {name = 'Less Launcher',            label = 'WEAPON_LESSLAUNCHER',          object = 'w_lr_launcher'},
    {name = 'Less Lethal',              label = 'WEAPON_LESSLETHAL',            object = 'w_sg_lesslethal'},
    {name = 'Glock-20',                 label = 'WEAPON_GLOCK20',               object = 'w_pi_glock20'},
    {name = 'Glock-19',                 label = 'WEAPON_GLOCK19',               object = 'w_pi_glock19'},
    {name = 'G2CTX',                    label = 'WEAPON_G2CTX',                 object = 'w_pi_g2ctx'},
    {name = 'GLOCK45',                  label = 'WEAPON_GLOCK45',               object = 'w_pi_glock45'},
    {name = 'HK416A',                   label = 'WEAPON_HK416A',                object = 'w_ar_hk416a'},
    {name = 'HK416A5',                  label = 'WEAPON_HK416A5',               object = 'w_ar_hk416a5'},
    {name = 'AR15',                     label = 'WEAPON_AR15',                  object = 'dd11_b_ar15'},
    {name = 'Mossberg 590A1',           label = 'WEAPON_MB590',                 object = 'w_sg_mb590'},
    {name = 'FN509',                    label = 'WEAPON_FN509',                 object = 'w_pi_fn509'},
    {name = 'MP5',                    label = 'WEAPON_HKMP5K',                 object = 'w_sb_hkmp5k'},
    {name = 'PFS9P80',                 label = 'WEAPON_PFS9P80',               object = 'w_pi_pfs9p80'},
    {name = 'GLOCKSEMI',                 label = 'WEAPON_GLOCKSEMI',               object = 'w_pi_glocksemi'},
    {name = 'GLOCKSEMIB',                 label = 'WEAPON_GLOCKSEMIB',               object = 'w_pi_glocksemib'},
    {name = 'GLOCKSEMIG',                 label = 'WEAPON_GLOCKSEMIG',               object = 'w_pi_glocksemig'},  
    {name = 'GLOCKSEMIGR',                 label = 'WEAPON_GLOCKSEMIGR',               object = 'w_pi_glocksemigr'},
    {name = 'GLOCKSEMIP',                 label = 'WEAPON_GLOCKSEMIP',               object = 'w_pi_glocksemip'},  

}

local Keys = {
	["BACKSPACE"] = 177, ["ENTER"] = 18, ["PLUS"] = 83, ["MINUS"] = 84,
	["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
    ["K"] = 311, ["M"] = 244, ["U"] = 303, ["H"] = 74, ["Y"] = 246, ["G"] = 47
}
-- #endregion

-- #region Menu System (ESX)

local WEAPON = {}

function startEditMode(isReAdjusting)
    if not isReAdjusting then
        adjust.x, adjust.y, adjust.z = 0.0, 0.0, 0.0
        adjust.px, adjust.py, adjust.pz = 0.0, 0.0, 0.0
    end

    local weaponHash = GetHashKey(preview.weapon)
    RequestModel(weaponHash)
    while not HasModelLoaded(weaponHash) do Wait(100) end

    preview.object = CreateObject(weaponHash, 1.0, 1.0, 1.0, true, true, false)
    AttachEntityToEntity(preview.object, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), preview.bone), adjust.x, adjust.y, adjust.z, adjust.px, adjust.py, adjust.pz, 1, 1, 0, 0, 2, 1)
    adjust.editMode = true
end

function openConfigSubMenu(config)
    local info = json.decode(config.info)
    local sub_elements = {
        head = {'Quản lý: ' .. (info.label or 'N/A')},
        rows = {
            { data = {}, cols = {'{{Chỉnh sửa lại|readjust}}'} },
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

        -- Configured Weapons Section
        table.insert(elements.rows, {data = {}, cols = {'VŨ KHÍ ĐÃ CẤU HÌNH'}})
        if #configs > 0 then
            for _, config in ipairs(configs) do
                local info = json.decode(config.info)
                local button_text = ('[ Quản lý ] %s - %s'):format(info.label or 'N/A', info.boneName or 'Chưa rõ')
                
                local button_value

                if not config.weapon then
                    button_text = 'config_unknown'
                else
                    button_value = 'config_' .. config.weapon
                end

                
                
                table.insert(elements.rows, {
                    data = {},
                    cols = { ('{{%s|%s}}'):format(button_text, button_value) }
                })
            end
        else
            table.insert(elements.rows, {data = {}, cols = {'-- Không có cấu hình nào --'}})
        end
        table.insert(elements.rows, {data = {}, cols = {'_____________________________________'}})

        -- Weapon Selection
        table.insert(elements.rows, {data = {}, cols = {'LỰA CHỌN VŨ KHÍ MỚI'}})
        local weaponButtons = {}
        for i = 1, #weaponList do
            if exports.ox_inventory:GetItemCount(weaponList[i].label) > 0 then
                table.insert(weaponButtons, ('{{%s|%s}}'):format(weaponList[i].name, weaponList[i].label))
            end
        end
        for i = 1, #weaponButtons, 5 do
            local row = table.concat(weaponButtons, ' ', i, math.min(i + 4, #weaponButtons))
            table.insert(elements.rows, { data = {}, cols = { row } })
        end

        -- Bone Selection
        table.insert(elements.rows, {data = {}, cols = {'LỰA CHỌN VỊ TRÍ'}})
        table.insert(elements.rows, {data = {}, cols = {'{{Back|bone_back}} {{Pelvis|bone_pelvis}} {{Left Thigh|bone_ltight}} {{Right Thigh|bone_rtight}} {{Left Foot|bone_lfoot}} {{Right Foot|bone_rfoot}}'}})

        -- Edit Mode Button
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

            for i = 1, #weaponList do
                if data.value == weaponList[i].label then
                    preview.weaponName = weaponList[i].name
                    preview.weapon = weaponList[i].object
                    preview.weaponItem = weaponList[i].label
                    menu.close(); WEAPON.MenuAdjust()
                    return
                end
            end

            local bones = {bone_back=24817, bone_pelvis=11816, bone_ltight=58271, bone_rtight=51826, bone_lfoot=14201, bone_rfoot=52301}
            local boneNames = {bone_back='Back', bone_pelvis='Pelvis', bone_ltight='Left Thigh', bone_rtight='Right Thigh', bone_lfoot='Left Foot', bone_rfoot='Right Foot'}
            if bones[data.value] then
                preview.boneName = boneNames[data.value]
                preview.bone = bones[data.value]
                menu.close(); WEAPON.MenuAdjust()
                return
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
    -- Reset preview state before opening menu
    preview = { weaponName=nil, boneName=nil, bone=nil, weapon=nil, weaponItem=nil }
    WEAPON.MenuAdjust()
end)

-- #endregion

-- #region Edit Mode Logic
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

CreateThread(function() -- Edit mode UI thread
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

CreateThread(function() -- Edit mode controls thread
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
-- #endregion

-- #region Weapon Display Logic

local playerWeaponConfig = {}
local attachedWeapons = {}

local function attachWeapon(weaponData)
    if not weaponData or attachedWeapons[weaponData.weapon] then return end
    local info = json.decode(weaponData.info)
    local coords = json.decode(weaponData.coords)
    local model = GetHashKey(info.name)

    RequestModel(model)
    local attempts = 0
    while not HasModelLoaded(model) and attempts < 100 do Wait(10); attempts = attempts + 1; end

    if HasModelLoaded(model) then
        local ped = PlayerPedId()
        local object = CreateObject(model, GetEntityCoords(ped), true, true, false)
        AttachEntityToEntity(object, ped, GetPedBoneIndex(ped, info.bone), coords.x, coords.y, coords.z, coords.rx, coords.ry, coords.rz, 1, 1, 0, 0, 2, 1)
        attachedWeapons[weaponData.weapon] = object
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

CreateThread(function() -- Main display loop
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

            if hasItem and not isAttached and not isCurrentWeapon then
                attachWeapon(weaponData)
            elseif (not hasItem or isCurrentWeapon) and isAttached then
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

-- #endregion
