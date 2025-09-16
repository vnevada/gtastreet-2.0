player, coords = nil, {}

--- Table of currently synced owned vehicle plates.
---@type table<string, boolean>
OwnedPlates = {}

Citizen.CreateThread(function()
    while true do
        player = PlayerPedId()
        coords = GetEntityCoords(player)
        Wait(500)
    end
end)

RegisterNetEvent("t1ger_mechanic:client:playerLoaded", function()
    Wait(1000)
    TriggerServerEvent("t1ger_mechanic:server:playerLoaded")
    if Config.Debug then 
        print("Player Loaded:", json.encode(_API.Player:GetJob(), {indent = true}))
        print("isAdmin: ", _API.Player.isAdmin)
    end
    CreateRepairStations()
end)

RegisterNetEvent("t1ger_mechanic:client:onJobUpdate", function(job, lastJob)
    if Config.Debug then
        print("Player Job updated:", json.encode(job, {indent = true}))
    end

    -- Check if player has a mechanic job
    local isPlayerMechanic, shopId = IsPlayerMechanic()

    if isPlayerMechanic then
        print("Player has mechanic job for shop ID:", shopId)

        -- Check if player is already hired in a mechanic shop
        local isEmployee, hiredShopId = IsPlayerEmployee()

        if isEmployee then
            -- If already hired in the same shop, update job grade
            if hiredShopId == shopId then
                TriggerServerEvent("t1ger_mechanic:server:updateEmployee", shopId, job.grade, false)
            else
                -- Player is hired in another shop, remove from old shop first
                TriggerServerEvent("t1ger_mechanic:server:removeEmployee", hiredShopId, false)
                Wait(500)
                TriggerServerEvent("t1ger_mechanic:server:addEmployee", shopId, job.grade, false)
            end
        else
            -- Player is not an employee anywhere, add them directly
            TriggerServerEvent("t1ger_mechanic:server:addEmployee", shopId, job.grade, false)
        end
    end

    -- Tell server about updated job for mechanic tracking
    TriggerServerEvent("t1ger_mechanic:server:onJobUpdate", job.name, job.onDuty)

    -- Reload shop markers after job update to reflect changes
    LoadAllMarkers()

    -- Refresh repair stations:
    RefreshRepairStations()
end)

--- Callback for skillcheck
--- @param difficulty table
--- @param inputs table
--- @return boolean?
function SkillCheck(difficulty, inputs)
    local success = lib.skillCheck(difficulty, inputs) 
    return success
end

--- Callback for progress bar
--- @param options table
--- @return boolean?
function ProgressBar(options)
    local success = lib.progressBar(options)
    return success
end

---Check if entity is valid
---@param entity number handle for entity
function IsEntityValid(entity)
    if not entity or entity == -1 then
        return false
    end
    return DoesEntityExist(entity)
end

---Draws 3D text on given coords
---@param x number
---@param y number
---@param z number
---@param text string
function Draw3DText(x, y, z, text)
    local boolean, _x, _y = GetScreenCoordFromWorldCoord(x, y, z)
    SetTextScale(0.32, 0.32); SetTextFont(4); SetTextProportional(1)
    SetTextColour(255, 255, 255, 255)
    SetTextEntry("STRING"); SetTextCentre(1); AddTextComponentString(text)
    DrawText(_x, _y)
    local factor = (string.len(text) / 500)
    DrawRect(_x, (_y + 0.0125), (0.015 + factor), 0.03, 0, 0, 0, 80)
end

--- Fixes vehicle deformation after inspection is complete.
--- @param vehicle number The vehicle entity handle
function FixVehicleDeformation(vehicle)
    -- replace the following export with whatever deformation script export you have.
    -- Currently supports this one: https://github.com/Kiminaze/VehicleDeformation

    local hasDeformationScript = GetResourceState("VehicleDeformation") == "started"
    if hasDeformationScript then
        exports["VehicleDeformation"]:FixVehicleDeformation(vehicle)
    end
end

--- Creates a prop/object and returns the entity handle
--- @param model string The prop/object model name
--- @param pos vector3 The coords to spawn the prop/model at
--- @return integer
function CreateProp(model, pos)
    if Config.ServerSideProps then
        -- create emote object on server
        local netId = lib.callback.await("t1ger_mechanic:server:createNetworkedObj", false, model, pos)
        if type(netId) ~= "number" and netId <= 0 then 
            return print("[t1ger_mechanic:client:propEmote] Could not create object")
        end

        -- Wait for netId to exist
        while not NetworkDoesNetworkIdExist(netId) do
            Wait(1)
        end
        SetNetworkIdExistsOnAllMachines(netId, true)

        -- request control of netId
        NetworkRequestControlOfNetworkId(netId)
        while not NetworkHasControlOfNetworkId(netId) do
            NetworkRequestControlOfNetworkId(netId)
            Wait(1)
        end

        -- get entity from network id
        local prop = NetworkGetEntityFromNetworkId(netId)
        
        -- ensure prop exists:
        while not DoesEntityExist(prop) do
            Wait(1)
        end

        return prop
    else
        -- request model
        lib.requestModel(model)

        -- create prop
        local prop = CreateObjectNoOffset(GetHashKey(model), pos.x, pos.y, pos.z, true, false, false)

        -- ensure prop exists:
        while not DoesEntityExist(prop) do 
            Wait(10)
        end

        return prop
    end
end

--- Called when malfunction effects plays on a vehicle for degraded core parts
--- @param vehicle number The vehicle entity handle
--- @param part string The part id/name
--- @param health number The part's current health
--- @param condition table The condition stage table from Config.PartConditions.core_parts
function OnMalfunctcionEffect(vehicle, part, health, condition)
    if not DoesEntityExist(vehicle) then return end
    local partConfig = Config.CoreParts[part]

    -- add kq_obd export to register fault on core parts
    local T1GERCoreFaults = {
        alternator = {
            code = "T1011",
            description = "Alternator voltage drop. Causes engine stutter or shutdown."
        },
        brakes = {
            code = "T1012",
            description = "Brake system underperforming. Hydraulic pressure or wear issue."
        },
        fuel_injector = {
            code = "T1013",
            description = "Fuel injector misfire or blockage. Causes sputtering and poor acceleration."
        },
        power_steering_pump = {
            code = "T1014",
            description = "Power steering resistance detected. Possible pump or fluid failure."
        },
        radiator = {
            code = "T1015",
            description = "Engine overheating. Coolant flow restricted or radiator damaged."
        },
        transmission = {
            code = "T1016",
            description = "Transmission delay or slip. Clutch or fluid system malfunction."
        },
        electric_motor = {
            code = "T1017",
            description = "Electric motor stutter or control fault. Temporary or full power loss."
        },
        ev_battery = {
            code = "T1018",
            description = "EV battery power drop detected. Limited acceleration or shutdown risk."
        }
    }
    
    -- Add fault code to OBD
    if GetResourceState("kq_obd") == "started" then
        local fault = T1GERCoreFaults[part]
        if fault then
            local partConfig = Config.CoreParts[part]
            exports["kq_obd"]:AddFaultCode(vehicle, {
                name = fault.code .. " - " .. partConfig.label,
                description = fault.description,
                component = part
            })
        end
    end
end

--- Called when a service part is overdue
--- @param vehicle number The vehicle entity handle
--- @param part string The service part name
--- @param currentMileage number The current mileage of the given service partt
function OnServicePartOverdue(vehicle, part, currentMileage)
    if not DoesEntityExist(vehicle) then return end
    local partConfig = Config.ServiceParts[part]

    local T1GERServiceFaults = {
        air_filter = {
            code = "T1041",
            description = "Air filter clogged. Reduces engine efficiency and airflow."
        },
        battery_coolant = {
            code = "T1042",
            description = "Battery coolant service overdue. May cause EV battery overheating."
        },
        brake_fluid = {
            code = "T1043",
            description = "Brake fluid degraded. Reduced braking performance likely."
        },
        brake_pad = {
            code = "T1044",
            description = "Brake pads worn. Increases stopping distance."
        },
        coolant = {
            code = "T1045",
            description = "Coolant needs replacement. Risk of engine overheating."
        },
        drive_belt = {
            code = "T1046",
            description = "Drive belt aging. May slip or snap under load."
        },
        fuel_filter = {
            code = "T1047",
            description = "Fuel filter clogged. Fuel delivery to engine may be impaired."
        },
        hv_wiring = {
            code = "T1048",
            description = "High-voltage wiring wear detected. EV motor efficiency at risk."
        },
        oil_filter = {
            code = "T1049",
            description = "Oil and filter replacement overdue. Increased engine wear."
        },
        spark_plugs = {
            code = "T1050",
            description = "Spark plugs degraded. Risk of misfiring and poor combustion."
        },
        steering_fluid = {
            code = "T1051",
            description = "Power steering fluid aging. Steering effort may increase."
        },
        tires = {
            code = "T1052",
            description = "Tire service needed. Reduced grip and safety."
        },
        transmission_fluid = {
            code = "T1053",
            description = "Transmission fluid degraded. May cause shift issues."
        }
    }
    
    -- Add fault code to OBD
    if GetResourceState("kq_obd") == "started" then
        local fault = T1GERServiceFaults[part]
        if fault then
            local partConfig = Config.ServiceParts[part]
            exports["kq_obd"]:AddFaultCode(vehicle, {
                name = fault.code .. " - " .. partConfig.label,
                description = fault.description,
                component = part
            })
        end
    end

end

--- Sync all owned vehicle plates from the server.
---@param serverPlates table<string, boolean>
RegisterNetEvent("t1ger_mechanic:client:syncOwnedPlates", function(serverPlates)
    OwnedPlates = serverPlates
end)

--- Add a single owned vehicle plate to the local table.
---@param plate string
RegisterNetEvent("t1ger_mechanic:client:addOwnedPlate", function(plate)
    OwnedPlates[plate] = true
end)

--- Remove a single owned vehicle plate from the local table.
---@param plate string
RegisterNetEvent("t1ger_mechanic:client:removeOwnedPlate", function(plate)
    OwnedPlates[plate] = nil
end)

--- Check whether a vehicle entity is owned.
---@param entity number The vehicle entity handle.
---@return boolean
function IsOwnedVehicle(entity)
    if not DoesEntityExist(entity) then return false end
    local plate = exports["t1ger_mechanic"]:TrimPlate(GetVehicleNumberPlateText(entity))
    return OwnedPlates[plate] == true
end
exports("IsOwnedVehicle", IsOwnedVehicle)