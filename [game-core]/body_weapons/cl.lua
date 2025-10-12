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

local WeaponsByHash = exports.Weapon:GetWeaponsByHash()

local weaponList = {

    -- Custom Weapons
    {name = 'Glock-20',                 label = 'WEAPON_GLOCK20',                object = 'w_pi_glock20'},
    {name = 'G2CTX',                    label = 'WEAPON_G2CTX',                object = 'w_pi_g2ctx'},
    {name = 'GLOCK45',                  label = 'WEAPON_GLOCK45',                object = 'w_pi_glock45'},
    -- {name = 'HK416A',                   label = 'WEAPON_HK416A',                object = 'w_ar_hk416a'},
    {name = 'Mossberg 590A1',           label = 'WEAPON_MB590',                object = 'w_sg_mb590'},
    {name = 'LESS LAUNCHER',           label = 'WEAPON_LESSLAUNCHER',                object = 'w_lr_launcher'},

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
}

local WEAPON = {}
RegisterCommand('bodyweapon', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    WEAPON.MenuAdjust(playerId)
end)

function WEAPON.MenuAdjust(playerId)
    local elements = {
        head = {'Body Weapon Adjusting'},
        rows = {}
    }
    
    table.insert(elements.rows, {
        data = {},
        cols = {
            ('Weapon: %s | Bone: %s'):format(preview.weaponName, preview.boneName),
        }
    })
    table.insert(elements.rows, {
        data = {},
        cols = {
            '_____________________________________',
        }
    })
    table.insert(elements.rows, {
        data = {},
        cols = {
           'LỰA CHỌN VŨ KHÍ',
        }
    })

    local colums, colums2 = nil, nil
    local countCols = 0
    for i = 1, #weaponList do
        if exports.ox_inventory:GetItemCount(weaponList[i].label) ~= 0 then
            if countCols < 5 then
                if colums == nil then
                    colums = ('{{%s|%s}}'):format(weaponList[i].name, weaponList[i].label)
                    countCols = countCols + 1
                else
                    colums = ('%s {{%s|%s}}'):format(colums, weaponList[i].name, weaponList[i].label)
                    countCols = countCols + 1
                end
            else
                if colums2 == nil then
                    colums2 = ('{{%s|%s}}'):format(weaponList[i].name, weaponList[i].label)
                else
                    colums2 = ('%s {{%s|%s}}'):format(colums2, weaponList[i].name, weaponList[i].label)
                end
            end

        end
    end

    table.insert(elements.rows, {
        data = {},
        cols = {
            colums,
        }
    })
    if colums2 ~= nil then
        table.insert(elements.rows, {
            data = {},
            cols = {
                colums2,
            }
        })
    end

    table.insert(elements.rows, {
        data = {},
        cols = {
            'LỰA CHỌN VỊ TRÍ'
        }
    })
    table.insert(elements.rows, {
        data = {},
        cols = {
           '{{Back|bone_back}} {{Pelvis|bone_pelvis}} {{Left Thigh|bone_ltight}} {{Right Thigh|bone_rtight}} {{Left Foot|bone_lfoot}} {{Right Foot|bone_rfoot}}'
        }
    })

    if preview.weaponName ~= nil and preview.boneName ~= nil then
        table.insert(elements.rows, {
            data = {},
            cols = {
               '{{Bắt đầu chỉnh sửa|button_editmode}}'
            }
        })
    end

    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'weapon_menuadjust', elements, function(data, menu)
        ---------------------------------- SELECT WEAPON ----------------------------------
        if     data.value == 'w_ar_assaultrifle'    then preview.weaponName = 'Assault Rifle'  preview.weapon = data.value  menu.close() WEAPON.MenuAdjust(playerId)
        elseif data.value == 'w_ar_advancedrifle'   then preview.weaponName = 'Advanced Rifle' preview.weapon = data.value  menu.close() WEAPON.MenuAdjust(playerId)
        end
        for i = 1, #weaponList do
            if data.value == weaponList[i].label then
                preview.weaponName = weaponList[i].name
                preview.weapon = weaponList[i].object

                preview.weaponItem = weaponList[i].label
                menu.close()
                WEAPON.MenuAdjust(playerId)
                break
            end
        end
        ---------------------------------- SELECT BONE ----------------------------------
        if      data.value == 'bone_back'   then preview.boneName = 'Back'        preview.bone = 24817  menu.close() WEAPON.MenuAdjust(playerId)
        elseif  data.value == 'bone_pelvis' then preview.boneName = 'Pelvis'      preview.bone = 11816  menu.close() WEAPON.MenuAdjust(playerId)
        elseif  data.value == 'bone_ltight' then preview.boneName = 'Left Thigh'  preview.bone = 58271  menu.close() WEAPON.MenuAdjust(playerId)
        elseif  data.value == 'bone_rtight' then preview.boneName = 'Right Thigh' preview.bone = 51826  menu.close() WEAPON.MenuAdjust(playerId)
        elseif  data.value == 'bone_lfoot'  then preview.boneName = 'Left Foot'   preview.bone = 14201  menu.close() WEAPON.MenuAdjust(playerId)
        elseif  data.value == 'bone_rfoot'  then preview.boneName = 'Right Foot'  preview.bone = 52301  menu.close() WEAPON.MenuAdjust(playerId)
        end

        if data.value == 'button_editmode' then
            local playerPed = PlayerPedId();
            local weapon = GetHashKey(preview.weapon)
            RequestModel(weapon) while not HasModelLoaded(weapon) do Wait(100) end

            preview.object = CreateObject(weapon, 1.0, 1.0, 1.0, true, true, false)
            AttachEntityToEntity(preview.object, playerPed, GetPedBoneIndex(playerPed, preview.bone), adjust.x, adjust.y, adjust.z, adjust.px, adjust.py, adjust.pz, 1, 1, 0, 0, 2, 1);
            adjust.editMode = true;
            menu.close()
        end

    end, function(data, menu)
        menu.close()
    end)
end

local Keys = {
	["ESC"] = 322, ["F1"] = 288, ["F2"] = 289, ["F3"] = 170, ["F5"] = 166, ["F6"] = 167, ["F7"] = 168, ["F8"] = 169, ["F9"] = 56, ["F10"] = 57,
	["~"] = 243, ["1"] = 157, ["2"] = 158, ["3"] = 160, ["4"] = 164, ["5"] = 165, ["6"] = 159, ["7"] = 161, ["8"] = 162, ["9"] = 163, ["-"] = 84, ["="] = 83, ["BACKSPACE"] = 177,
	["TAB"] = 37, ["Q"] = 44, ["W"] = 32, ["E"] = 38, ["R"] = 45, ["T"] = 245, ["Y"] = 246, ["U"] = 303, ["P"] = 199, ["["] = 39, ["]"] = 40, ["ENTER"] = 18,
	["CAPS"] = 137, ["A"] = 34, ["S"] = 8, ["D"] = 9, ["F"] = 23, ["G"] = 47, ["H"] = 74, ["K"] = 311, ["L"] = 182,
	["LEFTSHIFT"] = 21, ["Z"] = 20, ["X"] = 73, ["C"] = 26, ["V"] = 0, ["B"] = 29, ["N"] = 249, ["M"] = 244, [","] = 82, ["."] = 81,
	["LEFTCTRL"] = 36, ["LEFTALT"] = 19, ["SPACE"] = 22, ["RIGHTCTRL"] = 70,
	["HOME"] = 213, ["PAGEUP"] = 10, ["PAGEDOWN"] = 11, ["DELETE"] = 178,
	["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
	["NENTER"] = 201, ["N4"] = 108, ["N5"] = 60, ["N6"] = 107, ["N+"] = 96, ["N-"] = 97, ["N7"] = 117, ["N8"] = 61, ["N9"] = 118
}

local WeaponOnBody = {}

CreateThread(function()
    while true do
        local sleep = 1000 

        if adjust.editMode then
            sleep = 1 
            draw2DText(0.78, 0.765, ('Adjust Body Weapon ~w~ - Model: ~y~%s~w~ - Bone: ~y~%s'):format(preview.weaponName, preview.boneName))
            draw2DText(0.78, 0.791, '~y~[Backspace]~w~ - Tro ve              ~y~[Enter]~w~ - Luu')
            draw2DText(0.78, 0.814, '~y~[Up]~w~ - Di chuyen X (+X)          ~y~[Down]~w~ - Di chuyen Y (-X)')
            draw2DText(0.78, 0.837, '~y~[Left]~w~ - Di chuyen Y (+Y)        ~y~[Right]~w~ - Di chuyen Y (-Y)')
            draw2DText(0.78, 0.86,  '~y~[PageUp]~w~ - Di chuyen Z (+Z)  ~y~[PageDown]~w~ - Di chuyen Z (-Z)')
            draw2DText(0.78, 0.884, '~y~[O]~w~ - Xoay X  ~y~[K]~w~ - Xoay X')
            draw2DText(0.78, 0.908, '~y~[U]~w~ - Xoay Y  ~y~[J]~w~ - Xoay Y')
            draw2DText(0.78, 0.932, '~y~[Y]~w~ - Xoay Z  ~y~[H]~w~ - Xoay Z')

            
            local coords = GetEntityCoords(preview.object)
            draw3dText(coords, ('Model: ~y~%s~w~\n[X: %s] [Y: %s] [Z: %s]\n[rX: %s] [rY: %s] [rZ: %s]')
                :format(preview.weaponName, preview.boneName, adjust.x, adjust.y, adjust.z, adjust.px, adjust.py, adjust.pz))

            
            for i = 1, #WeaponOnBody do
                if DoesEntityExist(WeaponOnBody[i].entity) then
                    DeleteObject(WeaponOnBody[i].entity)
                end
            end
        end
        Wait(sleep)
    end
end)


CreateThread(function()
    local function resetAdjust()
        adjust.editMode = false
        adjust.x, adjust.y, adjust.z  = 0.0, 0.0, 0.0
        adjust.px, adjust.py, adjust.pz = 0.0, 0.0, 0.0
        adjust.tol = 0.01
        if DoesEntityExist(preview.object) then
            DeleteObject(preview.object)
        end
    end

    while true do
        local sleep = 1000 -- default when not in editMode

        if adjust.editMode then
            sleep = 10 -- default while editing but idle
            local updated = false
            local ped = PlayerPedId()

            -- cancel edit
            if IsControlJustPressed(0, Keys['BACKSPACE']) then
                WEAPON.MenuAdjust(cache.serverId)
                resetAdjust()
            end

            -- save edit
            if IsControlJustPressed(0, Keys['ENTER']) then
                ESX.TriggerServerCallback('BodyWeapon:server:AddedBodyWeapon', function(cb)
                    if cb then
                        WEAPON.MenuAdjust(cache.serverId)
                        resetAdjust()
                    end
                end, adjust, preview)

                for i = 1, #WeaponOnBody do
                    if WeaponOnBody[i].name == preview.weaponName then
                        table.remove(WeaponOnBody, i)
                        break
                    end
                end
                sleep = 10000 -- pause longer after saving
            end

            -- position adjustments
            if IsControlPressed(0, Keys['TOP'])    then adjust.x  = adjust.x + adjust.tol; updated = true end
            if IsControlPressed(0, Keys['DOWN'])   then adjust.x  = adjust.x - adjust.tol; updated = true end
            if IsControlPressed(0, Keys['LEFT'])   then adjust.y  = adjust.y + adjust.tol; updated = true end
            if IsControlPressed(0, Keys['RIGHT'])  then adjust.y  = adjust.y - adjust.tol; updated = true end
            if IsControlPressed(0, Keys['PAGEUP']) then adjust.z  = adjust.z + adjust.tol; updated = true end
            if IsControlPressed(0, Keys['PAGEDOWN']) then adjust.z = adjust.z - adjust.tol; updated = true end

            -- rotation adjustments
            if IsControlPressed(0, Keys['K']) then adjust.px = adjust.px + 1; updated = true end
            if IsControlPressed(0, Keys['M']) then adjust.px = adjust.px - 1; updated = true end
            if IsControlPressed(0, Keys['U']) then adjust.py = adjust.py + 1; updated = true end
            if IsControlPressed(0, Keys['H']) then adjust.py = adjust.py - 1; updated = true end
            if IsControlPressed(0, Keys['Y']) then adjust.pz = adjust.pz + 1; updated = true end
            if IsControlPressed(0, Keys['G']) then adjust.pz = adjust.pz - 1; updated = true end

            -- apply changes only when needed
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


Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            for i = 1, #weaponList do
                local currentWeapon = exports.ox_inventory:getCurrentWeapon()
                if currentWeapon ~= nil then
                    for id = 1, #WeaponOnBody do
                        if json.encode(WeaponOnBody[id]) ~= 'null' then
                            if currentWeapon.name == WeaponOnBody[id].weaponName then
                                if DoesEntityExist(WeaponOnBody[id].entity) then
                                    DeleteObject(WeaponOnBody[id].entity)
                                end
                                table.remove(WeaponOnBody, id)
                            end
                        end
                    end
                else
                    if exports.ox_inventory:GetItemCount(weaponList[i].label) ~= 0 then
                        if json.encode(WeaponOnBody) == '[]' then
                            TriggerServerEvent('BodyWeapon:server:GetBodyWeapon', cache.serverId, weaponList[i].name)
                        else
                            local results = true
                            for d, _ in pairs(WeaponOnBody) do
                                if tostring(WeaponOnBody[d].name) == tostring(weaponList[i].name) then
                                    results = true
                                end
                                if tostring(WeaponOnBody[d].name) ~= tostring(weaponList[i].name) then
                                    results = false
                                end
                                -- print(WeaponOnBody[d].name, weaponList[i].name, results)
                            end
                            -- print('------------------------------')
                            -- print(results)
                            -- for i = 1, #WeaponOnBody do
                            --     print(json.encode(WeaponOnBody[i]))
                            -- end
                            if results == false then
                                TriggerServerEvent('BodyWeapon:server:GetBodyWeapon', cache.serverId, weaponList[i].name)
                            else
                                for d, _ in pairs(WeaponOnBody) do
                                    local coords = WeaponOnBody[d].coords
                                    if WeaponOnBody[d].entity ~= nil then
                                        if not DoesEntityExist(WeaponOnBody[d].entity) then
                                            local object = CreateObject(WeaponOnBody[d].object, 1.0, 1.0, 1.0, true, true, false)
                                            AttachEntityToEntity(object, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), WeaponOnBody[d].bone), coords.x, coords.y, coords.z, coords.rx, coords.ry, coords.rz, 1, 1, 0, 0, 2, 1);
                                            WeaponOnBody[d].entity = object
                                        end
                                        if not IsEntityAttached(WeaponOnBody[d].entity) then
                                            AttachEntityToEntity(WeaponOnBody[d].entity, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), WeaponOnBody[d].bone), coords.x, coords.y, coords.z, coords.rx, coords.ry, coords.rz, 1, 1, 0, 0, 2, 1);
                                        end
                                    end
                                end
                            end
                        end
                    else
                        for id = 1, #WeaponOnBody do
                            if exports.ox_inventory:GetItemCount(WeaponOnBody[id].weaponName) == 0 and WeaponOnBody[id].weaponName == weaponList[i].label then
                                -- print(json.encode(WeaponOnBody[id]))
                                if DoesEntityExist(WeaponOnBody[id].entity) then
                                    DeleteObject(WeaponOnBody[id].entity)
                                end
                                table.remove(WeaponOnBody, id)
    
                            end
                        end
                    end
                end
            end
        end
        Wait(Sleep)
    end
end)

RegisterNetEvent('BodyWeapon:server:SyncBodyWeapon', function(coords, info)
    local info = json.decode(info)
    local coords = json.decode(coords)

    local object = CreateObject(info.name, 1.0, 1.0, 1.0, true, true, false)
    AttachEntityToEntity(object, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), info.bone), coords.x, coords.y, coords.z, coords.rx, coords.ry, coords.rz, 1, 1, 0, 0, 2, 1);
    table.insert(WeaponOnBody, {
        weaponName = info.weaponName, name = info.label, object = info.name, bone = info.bone, entity = object, coords = coords
    })
end)

-- RegisterCommand('bwdebug', function(source)
--     print(json.encode(WeaponOnBody[1].entity))
--     print(IsEntityAttached(WeaponOnBody[1].entity))
--     print(WeaponOnBody[1].entity, DoesEntityExist(WeaponOnBody[1].entity))
-- end)