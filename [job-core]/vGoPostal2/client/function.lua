local playerId = GetPlayerServerId(PlayerId())


function TriggerNetEvent(event, ...)
    if Until.Function.HasResource(Config.TriggerSecurity) then
        if GetConvar('fiveguard_enable', 'true') == 'true' and Config.TriggerSecurity == 'fiveguard' then
            exports["fiveguard"]:ExecuteServerEvent(event, ...)
        else TriggerServerEvent(event, ...)
        end
    end
end

--- @param hash: Ped Models
--- @param coords: vector4
--- @param isNetwork: boolen
--- @return PedId (and netId if isNetwork == true)

CreateNPC = function(model, coords, isNetwork)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(0)
    end

    RemoveNPC(ped)

    local ped = CreatePed(1, model, coords.x, coords.y, coords.z, coords.w, isNetwork, true)

    while not DoesEntityExist(ped) do
        Wait(5)
    end

    SetPedDefaultComponentVariation(ped)
    SetModelAsNoLongerNeeded(model)

    FreezeEntityPosition(ped, true)
    local Height = coords.z - GetEntityHeightAboveGround(ped)
    SetEntityCoords(ped, coords.x, coords.y, Height + 1.0)
    JobInteraction(ped)
    return ped
end

RemoveNPC = function(entity)
    if DoesEntityExist(entity) then
        if Config.Interaction == 'is_interaction' then
            exports["is_interaction"]:removeLocalEntity(entity, Config.NPC.Interaction)
        end
        DeleteEntity(entity)
    end
end

function Draw2DText(x, y, string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.3, 0.3)
	SetTextColour(136, 175, 128, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)

	BeginTextCommandDisplayText("STRING")
	
    AddTextComponentSubstringPlayerName('<font face="Roboto">' .. string .. '</font>')
    EndTextCommandDisplayText(x, y)
end

function Draw3DText(coords, string)
    SetTextColour(255, 255, 255, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName('<font face="Roboto">' .. string .. '</font>')
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

JobInteraction = function(entity)
    if Config.Interaction == 'is_interaction' then
        exports["is_interaction"]:removeLocalEntity(entity, Config.NPC.Interaction)
        exports["is_interaction"]:addInteractionLocalEntity(Config.NPC.Interaction, entity, {
            hideSquare = false,
            checkVisibility = true,
            showInVehicle = false,
            distance = 5.0,
            offset = {
                text = {x = 0.0, y = 0.0, z = 1.0},
                target = {x = 0.0, y = 0.0, z = 0.0}
            },
            bone = nil,
            options = {
                {
                    name = "GoPostal_Interact",
                    label = "Go Postal Menu",
                    icon = 'fa-regular fa-circle-up',
                    key = "E",
                    duration = 500,
                    onSelect = function()
                        ShowGoPostalMenu()
                    end
                },
                {
                    name = "GoPostal_Interact2",
                    label = "Tạo nhóm",
                    icon = 'fa-regular fa-circle-up',
                    key = "E",
                    duration = 500,
                    onSelect = function()
                        Create()
                    end
                },
            }
        })
    end
end

AddEventHandler('JobInteract:client:Confirm', function(data)
    if data == Config.JobName then
        if exports.ox_inventory:GetItemCount('phone') < 1 then
            return exports['core_function']:SendErrorMessage(playerId, 'Bạn ~r~cần có 1 chiếc điện thoại~w~ để làm công việc này.')
        end
        exports['job_function']:SetPlayerJob(playerId, 'side', 'Go Postal')
        TriggerServerEvent('JobInteract:server:SendAmberAlert', 'gopostal', 'Go Postal Co.', 'Bạn đã được nhận vào Go Postal Co.')
    end
end)

AddEventHandler('JobInteract:client:Leave', function(data)
    if data == Config.JobName then
        exports['job_function']:SetPlayerJob(playerId, 'side', 'Không có')
        TriggerServerEvent('JobInteract:server:SendAmberAlert', 'gopostal', 'Go Postal Co.', 'Bạn đã nghỉ việc tại Go Postal Co.')
    end
end)

AddEventHandler('JobInteract:client:Rent', function(data)
    if data == Config.JobName then
        TriggerServerEvent('JobInteract:server:SendAmberAlert', 'gopostal', 'Go Postal Co.', 'Bạn đã thuê 1 chiếc Boxville, hãy đi theo định vị.')
        StartJob()
    end
end)

AddEventHandler('JobInteract:client:UnRent', function(data)
    if data == Config.JobName then
        UnrentVehicle()
        TriggerServerEvent('JobInteract:server:SendAmberAlert', 'gopostal', 'Go Postal Co.', 'Bạn đã trả phương tiện cho công ty.')
    end
end)

function ShowGoPostalMenu()
    local pJob = LocalPlayer.state.sideJob

    if pJob == Config.JobName then
        Renting = lib.callback.await('GoPostal:callback:CheckVehicleRental', source)
        exports.job_interact:JobInteract('side', Config.JobName, pJob ~= Config.JobName, true, not Renting, Renting, 'Công việc giao hàng', 'Công việc Go Postal đang tuyển nhân viên với mức lương hấp dẫn.')
    else
        exports.job_interact:JobInteract('side', Config.JobName, pJob ~= Config.JobName, false, false, false, 'Công việc giao hàng', 'Công việc Go Postal đang tuyển nhân viên với mức lương hấp dẫn.') 
    end
end

function GenerationSpawnCoords(step)
    step = step
    local results = nil
    while step > 0 do
        for i, v in pairs(Config.SpawnVehicles) do
            local Coords = vec3(v.x, v.y, v.z)
            if ESX.Game.IsSpawnPointClear(Coords , 1.5) then
                step = 0
                results = v
                break
            end
        end
        step -= 1
        Wait(1000)
    end
    return results
end

function CreateBlip(Coords, Sprite, Color, Title, Route)
    Blip = AddBlipForCoord(Coords)
    SetBlipSprite(Blip, Sprite)
    SetBlipDisplay(Blip, 4)
    SetBlipScale(Blip, 1.0)
    SetBlipColour(Blip, Color)

    if Route then
        SetBlipRoute(Blip, true)
        SetBlipRouteColour(Blip, Color)
    end

    SetBlipAsShortRange(Blip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(Title)
    EndTextCommandSetBlipName(Blip)

    return Blip
end