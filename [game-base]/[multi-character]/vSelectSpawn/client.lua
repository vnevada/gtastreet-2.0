local cam
local new

local DefaultSpawn = {
    {id = 'betsyoneil', title = 'Khu trung tâm', dataid = 'betsyoneil_1', coords = vec4(-468.762, -677.278, 31.715, 357.5)}
}

local FactionSpawn = {
    {id = 'lspdspawn', title = 'LSPD Mission Row', dataid = 'lspd_missionrow', coords = vec4(414.058, -979.555, 28.445, 81.009), tag = 'LSPD'}
}

function GetApartment(id)
    local name = {
        [1] = {name = "Mission Row Apt.", coords = vec4(278.6257, -1118.3618, 29.4197, 179.6273)},
        [2] = {name = "Little Seoul Apt.", coords =  vec4(-777.904, -1049.385, 12.980, 298.38)},
        [3] = {name = "Betsyoneil Apt.", coords = vec4(-466.878, -679.621, 32.710, 357.318)},
    }
    return name[id]
end

RegisterNetEvent('vSelectSpawn:client:SelectSpawn', function()
    local HouseData, ApartmentData = lib.callback.await('vSelectSpawn:client:GetSpawnData')

    SendNUIMessage({
        display = true,
        clear = true,
        type    = 'selectChar',
    })
    SetNuiFocus(true, true)

    for i, v in pairs(DefaultSpawn) do
        SendNUIMessage({
            display = true,
            id          = v.id,
            type        = 'default',
            dataid      = v.dataid,
            title       = v.title,
        })
    end

    for i, v in pairs(FactionSpawn) do
        if LocalPlayer.state.factionTag == v.tag then
            SendNUIMessage({
                display = true,
                id          = v.id,
                type        = 'faction',
                dataid      = v.dataid,
                title       = v.title,
            })
        end
    end

    for i, v in pairs(HouseData) do
        SendNUIMessage({
            display = true,
            id          = ('apartment_%s'):format(v.hcode),
            type        = 'housing',
            dataid      = v.hcode,
            title       = ('%s (%s)'):format(v.name, v.address),
        })
    end
    for i, v in pairs(ApartmentData) do
        SendNUIMessage({
            display     = true,
            id          = ('apartment_%s'):format(v.room_id),
            type        = 'apartment',
            dataid      = v.apartment_id,
            title       = ('%s (Room: %s)'):format(GetApartment(v.apartment_id).name, v.room_id),
        })
    end

    cam = CreateCamWithParams("DEFAULT_SCRIPTED_CAMERA", -18.448, -984.797, 186.192, 0.00, 0.00, 0.00, 80.00, 0, 0)
    SetCamActive(cam, true)
    RenderScriptCams(true, false, 1, true, true)
    SetEntityCoords(PlayerPedId(), -17.572, -984.587, 83.379)
    FreezeEntityPosition(PlayerPedId(), true)
    SetEntityInvincible(PlayerPedId(), true)
end)

RegisterNUICallback('SpawnCharacter', function(data, cb)
    FreezeEntityPosition(PlayerPedId(), true)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    new = false
    RenderScriptCams(false, false, 0, true, true)
    SetCamActive(cam, false)
    DestroyCam(cam, true)

    local pCoords = GetEntityCoords(PlayerPedId())
    SetEntityCoords(PlayerPedId(), pCoords.x, pCoords.y, pCoords.z)
    
    local alert = lib.alertDialog({
        header = 'Xác nhận tham gia',
        content = 'Để tránh trường hợp Bug Map khi đăng nhập, bạn hãy bấm Spawn khi xung quanh bạn đã tải xong Map.',
        centered = true,
        cancel = false,
        labels = {
            confirm = 'Spawn'
        }
    })

    if alert == 'confirm' then
        FreezeEntityPosition(PlayerPedId(), false)
        SetEntityInvincible(PlayerPedId(), false)    
    end
end)

RegisterNUICallback('SelectedSpawn', function(data, cb)
    RenderScriptCams(false, false, 0, true, true)
    SetCamActive(cam, false)
    DestroyCam(cam, true)

    local coords
    if data.type == 'apartment' then
        apt = GetApartment(tonumber(data.dataid))
        coords = apt.coords
    elseif data.type == 'default' then
        for i, v in pairs(DefaultSpawn) do
            if v.dataid == data.dataid then
                coords = v.coords
            end
        end
    elseif data.type == 'faction' then
        for i, v in pairs(FactionSpawn) do
            if v.dataid == data.dataid then
                coords = v.coords
            end
        end
    elseif data.type == 'housing' then
        res = lib.callback.await('vSelectSpawn:client:GetDataFromData', source, data)
        coords = json.decode(res[1].coords)
        coords = coords.doors[1].coord
    end

    new = false
    local speed = 0.7
    
    pos = GetEntityCoords(PlayerPedId())
    cam = CreateCamWithParams("DEFAULT_SCRIPTED_CAMERA", pos.x, pos.y, pos.z + 200.0, 270.00, 0.00, 0.00, 80.00, 0, 0)
    SetCamActive(cam, true)
    RenderScriptCams(true, false, 1, true, true)
    FreezeEntityPosition(PlayerPedId(), true)

    DoScreenFadeOut(500)
    Citizen.Wait(500)

    SetCamRot(cam, 270.0)
    SetCamActive(cam, true)
    new = true

    local k = 270.0
    DoScreenFadeIn(500)

    SetEntityCoords(PlayerPedId(), coords.x, coords.y, coords.z, 0, 0, 0, 0)
    local pos = GetEntityCoords(PlayerPedId())
    SetCamCoord(cam, pos.x, pos.y, pos.z + 200.0)
    
    local i = pos.z + 200.0
    while i > coords.z + 1.5 do
        Citizen.Wait(5)
        i = i - speed
        SetCamCoord(cam, pos.x, pos.y, i)
        if i <= coords.z + 35.0 and k < 360.0 then
            if speed - 0.0078 >= 0.05 then
                speed = speed - 0.0078
            end

            k = k + 0.75
            SetCamRot(cam, k)
        end
        if not new then break end
    end

    cb('ok')
end)