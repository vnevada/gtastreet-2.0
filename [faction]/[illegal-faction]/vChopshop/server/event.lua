function trim(value)
    return (string.gsub(value, "^%s*(.-)%s*$", "%1"))
end

AddEventHandler('esx:playerDropped', function(playerId, reason)
    if Config.ClearIfStarterDropped then
        local TeamData = Player(playerId).state.Chopshop
        local xPlayer = ESX.GetPlayerFromId(playerId)
        if TeamData then
            if tonumber(TeamData.Starter) == tonumber(playerId) then
                RemoveMissionFromKey(TeamData.Key)

                for i, v in pairs(GetPlayers()) do
                    local tData = Player(v).state.Chopshop
                    if tData then
                        if tonumber(tData.Starter) == playerId then
                            TriggerClientEvent('Chopshop:client:StarterDropped', v, xPlayer.getName())
                        end
                    end
                end
            end
        end
    end

end)

local allEvents = {
    ["Chopshop:server:Notify"]   = false,
    ["Chopshop:server:CompleteMission"] = false,
    ["Chopshop:server:SetTeamInvite"] = false,
    ["Chopshop:server:TaskLeaveVehicle"] = false,
    ["Chopshop:server:SetVehicleBreak"] = false,
}
local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterNetEvent('Chopshop:server:Notify', function(serverId, duration, type, title, message)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end
    local xPlayer = ESX.GetPlayerFromId(serverId)
    if xPlayer then
        vlib:Notify(serverId, duration, type, title, message)
    end
end)

RegisterNetEvent('Chopshop:server:CompleteMission', function()
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local pData = Player(source).state.Chopshop
        RemoveMissionFromKey(pData.Key)
        for i, v in pairs(pData.Item) do
            exports.ox_inventory:AddItem(source, i, v)
        end
        for i, v in pairs(GetPlayers()) do
            local Data = Player(v).state.Chopshop
            if Data then
                if Data.Starter == pData.Starter then
                    TriggerClientEvent('Chopshop:client:CompleteMission', v, xPlayer.getName())
                end
            end
        end
    end



end)

RegisterNetEvent('Chopshop:server:SetTeamInvite', function()
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        local pData = Player(source).state.Chopshop

        pData.Invite = false

        for i, v in pairs(GetPlayers()) do
            local Data = Player(v).state.Chopshop
            if Data then
                if Data.Starter == pData.Starter then
                    TriggerClientEvent('Chopshop:client:SetTeamInvite', v, pData)
                end
            end
        end

    end
end)

RegisterNetEvent('Chopshop:server:TaskLeaveVehicle', function(playerId, plate)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    local xPlayer = ESX.GetPlayerFromId(playerId)
    if xPlayer then
        TriggerClientEvent('Chopshop:client:TaskLeaveVehicle', playerId, plate)
    end
end)

RegisterNetEvent('Chopshop:server:DeleteVehicle', function(plate)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    for i, v in pairs(GetAllVehicles()) do
        if GetVehicleNumberPlateText(v) then
            if trim(GetVehicleNumberPlateText(v)) == plate then
                DeleteEntity(v)
            end
        end
    end
end)

RegisterNetEvent('Chopshop:server:SetVehicleBreak', function(plate)
    local source = source
    if Client.Function.HasResource(Config.TriggerSecurity) then
        if Config.TriggerSecurity == 'fiveguard' and GetConvar('fiveguard_enable', 'true') == 'true' then
            if not exports[fiveguard_resource]:VerifyToken(source) then return end
        end
    end

    plate = Trim(plate)

    local vData = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ? or fakeplate = ?', {plate, plate})

    if vData[1] then
        local GarageCoords = exports.vehicleGarage:GetGarageParking(vData[1].garage)
        local random = math.random(#GarageCoords)
        local vehicleCoords = {
            ['posX'] = GarageCoords[random].x,
            ['posY'] = GarageCoords[random].y,
            ['posZ'] = GarageCoords[random].z,
            ['heading'] = GarageCoords[random].w
        }

        local vHealth = json.decode(vData[1].health)
        if not health then
            health = vHealth.engine
        end
        local health = {
            ['engine'] = 0,
            ['tank'] = vHealth.tank,
            ['body'] = vHealth.body,
        }

        local tires = json.decode(vData[1].tires)
        for i, v in ipairs(tires) do
            tires[i].status = 1
        end
        ----------------------------- VEHICLE BODY -----------------------------
        local body = json.decode(vData[1].body)
        for i, v in ipairs(body) do 
            body[i].status = 1
        end
        ----------------------------- VEHICLE WINDOWS -----------------------------
        local windows = json.decode(vData[1].windows)
        for i, v in ipairs(windows) do 
            windows[i].status = 0
        end
        MySQL.query.await('UPDATE vehicle_core SET status = 0, coords = ?, health = ?, tires = ?, body = ?, windows = ? WHERE plate = ? OR fakeplate = ?', {
            json.encode(vehicleCoords),
            json.encode(health),
            json.encode(tires),
            json.encode(body),
            json.encode(windows),
            results.plate, results.fakeplate}
        )
    end
end)