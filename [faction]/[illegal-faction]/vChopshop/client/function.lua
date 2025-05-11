local playerId = GetPlayerServerId(PlayerId())

--- @param hash: Ped Models
--- @param coords: vector4
--- @param isNetwork: boolen
--- @return PedId (and netId if isNetwork == true)

CreateNPC = function(model, coords, isNetwork, interaction)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(0)
    end

    RemoveNPC(ped, interaction)

    local ped = CreatePed(1, model, coords.x, coords.y, coords.z, coords.w, isNetwork, true)

    while not DoesEntityExist(ped) do
        Wait(5)
    end

    SetPedDefaultComponentVariation(ped)
    SetModelAsNoLongerNeeded(model)

    FreezeEntityPosition(ped, true)
    local Height = coords.z - GetEntityHeightAboveGround(ped)
    SetEntityCoords(ped, coords.x, coords.y, Height + 1.0)
    if interaction then
        JobInteraction(ped)
    end
    return ped
end

RemoveNPC = function(entity, interaction)
    if DoesEntityExist(entity) then
        if interaction then
            if Config.Interaction == 'is_interaction' then
                exports["is_interaction"]:removeLocalEntity(entity, Config.NPC.Interaction)
            end
        end
        DeleteEntity(entity)
    end
end

---@param text string resource name
---@param coords table Vector3 (X, Y, Z)
---@return boolean
Draw3DText = function(text, coords)
    SetTextColour(255, 255, 255, 255)
    SetTextScale(0.32, 0.32)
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

Draw2DText = function(x, y, text)
    SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.4, 0.4)
	SetTextColour(255, 255, 255, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
    SetTextJustification(0)
	SetTextOutline()
	BeginTextCommandDisplayText("STRING")
	AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(x, y)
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
                    name = "Chopshop_Interaction",
                    label = "Chopshop Menu",
                    icon = 'fa-regular fa-circle-up',
                    key = "E",
                    duration = 500,
                    onSelect = function()
                        ShowMainMenu()
                    end
                },
            }
        })
    end
end
