local cam
local camCoords = {
    zoom = 0,
    height = 0,
    slide = 0,
    forwardVector = 0,
    rightVector = 0
}

local TattooData = {
    RemovePrice = 800
}

local heading

local onTattooShop = false

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if onTattooShop then
            local playerPed = PlayerPedId()
            TaskStandStill(playerPed, 1000)
            SetPedCanHeadIk(playerPed, false)
            if not cam then SetCameraInFront() end
            Sleep = 100
        end
        Citizen.Wait(Sleep)
    end
end)

RegisterCommand('tattooshop', function(source)
    if exports.core_function:GetPlayerAdmin() < 5 then return exports.core_function:noAccess(5) end

    OpenTattooShop()
end)

RegisterNetEvent('Business:client:OpenTattooShop', OpenTattooShop)


-- Citizen.CreateThread(function()
--     while true do
--         Wait(1)
--         if LocalPlayer.state.onTattooShop == 1 then
--             if IsControlPressed(0, 38) then
--                 SetNuiFocus(true, true)
--                 Wait(1000)
--             end
--         end
--     end
-- end)

function ExitTattooShop()
    SendNUIMessage({
        type = 'UNMOUNT_TATTOO'
    })
    SetNuiFocus(false, false)
    onTattooShop = false
    LocalPlayer.state:set('onTattooShop', 0, true)
	SetCamActive(cam, false)
	RenderScriptCams(false,  false,  0,  true,  true)
    FreezeEntityPosition(PlayerPedId(), false)
    ClearPedTasksImmediately(PlayerPedId())
end

function SetCameraInFront()
    local playerCoords = GetEntityCoords(PlayerPedId())
    heading = GetEntityHeading(PlayerPedId())+180
    cam = CreateCam('DEFAULT_SCRIPTED_CAMERA',  true)
    PointCamAtCoord(cam, playerCoords.x, playerCoords.y, playerCoords.z+0.6)
    camCoords.forwardVector, camCoords.rightVector, _, _ = GetEntityMatrix(PlayerPedId())
    UpdateCamera(PlayerPedId(), cam)
    RenderScriptCams(true, false, 2000, true, true)
end

function UpdateCamera(playerPed, cam)
    local playerCoords = GetEntityCoords(playerPed)
    local distance = 1-camCoords.zoom + 0.1
    local coords = vector3( playerCoords.x + camCoords.forwardVector.x*distance + camCoords.rightVector.x*camCoords.slide,
                            playerCoords.y + camCoords.forwardVector.y*distance + camCoords.rightVector.y*camCoords.slide,
                            playerCoords.z+0.6+camCoords.height)
    SetCamCoord(cam, coords.x, coords.y, coords.z)
    PointCamAtCoord(cam, playerCoords.x + camCoords.rightVector.x*camCoords.slide, playerCoords.y + camCoords.rightVector.y*camCoords.slide, playerCoords.z+0.6+camCoords.height)
end

function OpenTattooShop()
    onTattooShop = true
    SendNUIMessage({
        type = 'MOUNT_TATTOO'
    })

    SendNUIMessage({
        name    = 'tattoos',
        type    = 'TATTOO_SET_DATA',
        value   = TattooList[GetPedSex()]
    })

    CheckPlayerTattoo()
    UpdateTattoo()

    SetNuiFocus(true, true)
    LocalPlayer.state:set('onTattooShop', 1, true)
    SetCameraInFront()

    local AnimDict = 'missfam5_yoga'
    RequestAnimDict(AnimDict)
    while not HasAnimDictLoaded(AnimDict) do Citizen.Wait(0) end
    TaskPlayAnim(PlayerPedId(), AnimDict, "a2_pose", 8.0, 8.0, -1, 50, 0, false, false, false)
end

RegisterNUICallback('tattoo-changed', function(data, callback)
    local playerPed = PlayerPedId() 
    if data.name == 'rotation' then
        SetEntityHeading(PlayerPedId(), heading + data.value)
    elseif data.name == 'zoom'  then
        camCoords.zoom = data.value/10
        UpdateCamera(playerPed, cam)
    elseif data.name == 'height' then
        camCoords.height = data.value
        UpdateCamera(playerPed, cam)
    elseif data.name == 'slide' then
        camCoords.slide = data.value
        UpdateCamera(playerPed, cam)
    else
        return
    end
    callback('')
end)

RegisterNUICallback('tattoo-visible-changed', function(data, callback)
    local sex = GetPedSex()
    local tattoo = GetTattooData(data.id)

    if sex == 'm' and not tattoo.hashMale or sex == 'f' and not tattoo.hashFemale then
        return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể xăm hình', ('Hình xăm: %s không có sẵn đối với giới tính của bạn.'):format(tattoo.name))
    end
    
    if not CheckTattooAuth(tattoo) then
        return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể xăm hình độc quyền', ('Bạn không có quyền để xăm hình %s'):format(tattoo.name))
    end

    SendNUIMessage({
        type    = 'TATTOO_SET_VISIBLE',
        id      = data.id,
        visible = data.visible
    })
    
    SetPlayerTattooVisible(data.id, data.visible)

    callback('')
end)

RegisterNUICallback('tattoo-owned-changed', function(data, callback)
    local tattoo = GetTattooData(data.id)

    if data.owned then

        local sex = GetPedSex()
        if sex == 'm' and not tattoo.hashMale or sex == 'f' and not tattoo.hashFemale then
            return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể xăm hình', ('Hình xăm: %s không có sẵn đối với giới tính của bạn.'):format(tattoo.name))
        end

        if not CheckTattooAuth(tattoo) then
            return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể xăm hình độc quyền', ('Bạn không có quyền để xăm hình %s'):format(tattoo.name))
        end

        if tattoo.price > exports.ox_inventory:GetItemCount('money') then
            return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không có đủ tiền', ('Bạn không có đủ $%s để xăm hình %s.'):format(tattoo.price, tattoo.name))
        end

        local alert = lib.alertDialog({
            header = 'Bạn có chắc chắn sẽ xăm hình này?',
            content = ('Hình xăm: %s  \nChi phí: $%s'):format(tattoo.name, tattoo.price),
            centered = true,
            cancel = true,
            labels = {
                confirm = 'Xăm',
                cancel  = 'Không xăm',
            }
        })
        
        if alert == 'confirm' then
            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent("TattooShop:server:UpdateTattoo", 'added', data.id, tattoo.price)
            else TriggerNetEvent("TattooShop:server:UpdateTattoo", 'added', data.id, tattoo.price)
            end
            SendNUIMessage({
                type    = 'TATTOO_SET_VISIBLE',
                id      = data.id,
                visible = data.owned
            })
            SetPlayerTattooVisible(data.id, true)
        else return
        end
    else

        if TattooData.RemovePrice > exports.ox_inventory:GetItemCount('money') then
            return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không có đủ tiền', ('Bạn không có đủ $%s để xóa hình xăm %s.'):format(TattooData.RemovePrice, tattoo.name))
        end

        local alert = lib.alertDialog({
            header = 'Bạn có chắc chắn sẽ xóa bỏ xăm hình này?',
            content = ('Hình xăm: %s  \nChi phí: $%s/1 lần xóa bỏ.'):format(tattoo.name, TattooData.RemovePrice),
            centered = true,
            cancel = true,
            labels = {
                confirm = 'Xóa hình xăm',
                cancel  = 'Giữ hình xăm',
            }
        })
        if alert == 'confirm' then
            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent("TattooShop:server:UpdateTattoo", 'removed', data.id, TattooData.RemovePrice)
            else TriggerNetEvent("TattooShop:server:UpdateTattoo", 'removed', data.id, TattooData.RemovePrice)
            end
            SendNUIMessage({
                type    = 'TATTOO_SET_VISIBLE',
                id      = data.id,
                visible = data.owned
            })
            SetPlayerTattooVisible(data.id, false)
        else return
        end
    end

    SendNUIMessage({
        type    = 'TATTOO_SET_OWNED',
        id      = data.id,
        owned   = data.owned
    })


    callback('')
end)

RegisterNUICallback('tattoo-finished', function(data, callback)
    UpdateTattoo()

    ExitTattooShop()
    callback('')
end)

RegisterCommand('reloadtattoo', function(source)
    UpdateTattoo()
end)

RegisterNetEvent('TattooShop:client:ReloadTattoo', function()
    UpdateTattoo()
end)

function UpdateTattoo()
    ClearPedDecorations(PlayerPedId())
    local response = lib.callback.await('TattooShop:server:GetPlayerTattoo')
    for _, v in pairs(TattooList[GetPedSex()]) do
        if json.encode(response) ~= '[]' then
            for _, data in pairs(response) do
                if data == v.id then
                    local sex = GetPedSex()
                    if sex == 'm' then
                        if type(v.hashMale) == 'table' then
                            for _, t in pairs(v.hashMale) do
                                -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), t.collection, t.hash)
                                AddPedDecorationFromHashes(PlayerPedId(), t.collection, t.hash)
                            end
                        elseif type(v.hashMale) == 'string' then
                            -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), v.collection, v.hashMale)
                            AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hashMale)
                        end
                    else
                        if type(v.hashFemale) == 'table' then
                            for _, t in pairs(v.hashFemale) do
                                -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), t.collection, t.hash)
                                AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hash)
                            end
                        elseif type(v.hashFemale) == 'string' then
                            -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), v.collection, v.hashFemale)
                            AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hashFemale)
                        end
                    end
                end
            end
        end
    end

    TriggerEvent('Barbershop:server:UpdateHairFade')
end

local TattooVisible = {}

function SetPlayerTattooVisible(tattoo, boolen)
    ClearPedDecorations(PlayerPedId())

    local haveTattoo = false
    for _, data in pairs(TattooVisible) do
        if data == tattoo then
            haveTattoo = true
        end
    end

    if boolen then
        if not haveTattoo then
            table.insert(TattooVisible, tattoo)
        end
    else
        for i, v in pairs(TattooVisible) do
            if v == tattoo then table.remove(TattooVisible, i) end
        end
    end

    for _, v in pairs(TattooList[GetPedSex()]) do
        for _, data in pairs(TattooVisible) do
            if data == v.id then
                local sex = GetPedSex()
                if boolen then
                    if sex == 'm' then
                        if type(v.hashMale) == 'table' then
                            for _, t in pairs(v.hashMale) do
                                -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), t.collection, t.hash)
                                AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hash)
                            end
                        elseif type(v.hashMale) == 'string' then
                            -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), v.collection, v.hashMale)
                            AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hashMale)
                        end
                    else
                        if type(v.hashFemale) == 'table' then
                            for _, t in pairs(v.hashFemale) do
                                -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), t.collection, t.hash)
                                AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hash)
                            end
                        elseif type(v.hashFemale) == 'string' then
                            -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), v.collection, v.hashFemale)
                            AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hashFemale)
                        end
                    end
                else
                    if v.id ~= tattoo then
                        if sex == 'm' then
                            if type(v.hashMale) == 'table' then
                                for _, t in pairs(v.hashMale) do
                                    -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), t.collection, t.hash)
                                    AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hash)
                                end
                            elseif type(v.hashMale) == 'string' then
                                -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), v.collection, v.hashMale)
                                AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hashMale)
                            end
                        else
                            if type(v.hashFemale) == 'table' then
                                for _, t in pairs(v.hashFemale) do
                                    -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), t.collection, t.hash)
                                    AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hash)
                                end
                            elseif type(v.hashFemale) == 'string' then
                                -- TriggerNetEvent("TattooShop:server:AddPedDecorationFromHashes", PedToNet(PlayerPedId()), v.collection, v.hashFemale)
                                AddPedDecorationFromHashes(PlayerPedId(), v.collection, v.hashFemale)
                            end
                        end
                    end
                end

            end
        end
    end     
end

function CheckPlayerTattoo()
    local response = lib.callback.await('TattooShop:server:GetPlayerTattoo')
    TattooVisible = response

    for i, v in pairs(response) do
        SendNUIMessage({
            type    = 'TATTOO_SET_VISIBLE',
            id      = v,
            visible = true
        })
        SendNUIMessage({
            type    = 'TATTOO_SET_OWNED',
            id      = v,
            owned   = true
        })
    end
end

function GetPedSex()
    local sex = 'm'
    if GetEntityModel(PlayerPedId()) == `mp_f_freemode_01` then sex = 'f' end
    return sex
end

function GetTattooData(tattoo)
    local results = {}
    for _, v in pairs(TattooList[GetPedSex()]) do
        if v.id == tattoo then
            results = v
        end
    end
    return results
end

function CheckTattooAuth(tattoo)
    local auth = false
    for i, v in pairs(tattoo.authorized) do
        if v == 'all' then auth = true end
        if v == LocalPlayer.state.playerName then auth = true end
        if v == LocalPlayer.state.factionTag then auth = true end
    end
    return auth
end

-- RegisterCommand('settattoo', function(source, args)
--     if not IsEntityPlayingAnim(PlayerPedId(), "missfam5_yoga", "a2_pose", 1) then

--          TaskPlayAnim(PlayerPedId(), "missfam5_yoga", "a2_pose", 8.0, 8.0, -1, 50, 0, false, false, false)
--     end
    
--     ClearPedDecorations(PlayerPedId())

--     AddPedDecorationFromHashes(PlayerPedId(), `tattoo_male_head`, `jose_head_fullneck1_m`)

--     AddPedDecorationFromHashes(PlayerPedId(), `tattoo_male_torso`, `jose_torso_fullbody1_m`)
--     AddPedDecorationFromHashes(PlayerPedId(), `tattoo_male_torso`, `jose_torso_fullbody2_m`)


--     AddPedDecorationFromHashes(PlayerPedId(), `tattoo_male_rightarm`, `jose_rightarm_fullhand1_m`)
--     AddPedDecorationFromHashes(PlayerPedId(), `tattoo_male_rightarm`, `jose_rightarm_fullhand2_m`)
--     AddPedDecorationFromHashes(PlayerPedId(), `tattoo_male_rightarm`, `jose_rightarm_fullhand3_m`)


--     AddPedDecorationFromHashes(PlayerPedId(), `tattoo_male_leftarm`, `jose_leftarm_fullhand1_m`)
--     AddPedDecorationFromHashes(PlayerPedId(), `tattoo_male_leftarm`, `jose_leftarm_fullhand2_m`)
--     AddPedDecorationFromHashes(PlayerPedId(), `tattoo_male_leftarm`, `jose_leftarm_fullhand3_m`)

-- end)