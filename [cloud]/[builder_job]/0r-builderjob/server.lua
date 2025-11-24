--[[ Main Server File]]

server = {
    framework = shared.getFrameworkObject(),
    load = false,
}

--[[ require ]]

require "modules.bridge.init"

--[[ fuctions ]]

local function onPlayerDropped(source)
    local playerLobbyId = Lobby.isPlayerInAnyLobby(source)
    if playerLobbyId then
        Lobby.setSelfRemove(playerLobbyId, source)
    end
end

function server.hasLibLicense()
    if not Resmon or
        not Resmon.Lib or
        not Resmon.Lib.hasLicense or
        not Resmon.Lib.hasLicense("0r-builderjob")
    then
        return false
    end

    return true
end

-- Create useable item to open the menu
if Config.BuilderMenu.openWithItem and Config.BuilderMenu.openWithItem.active then
    server.createUseableItem(Config.BuilderMenu.openWithItem.itemName, function(source)
        TriggerClientEvent("0r-builderjob:client:openMenu", source)
    end)
end

--[[ events ]]

AddEventHandler("onResourceStart", function(resource)
    if resource ~= shared.resource then return end

    Citizen.Wait(1000)

    -- Check for lib license
    if not server.hasLibLicense() then
        return
    end

    Profile.loadDatabase()

    server.load = true

    lib.versionCheck("alikocidev/docs_0resmon_builder_job")
end)

AddEventHandler("onResourceStop", function(resource)
    if resource ~= shared.resource then return end
    BuilderJobServer.clearAllLobbies()
end)

-- Event handler triggered when a player logout
RegisterNetEvent(_e("server:onPlayerLogout"), function()
    local source = source
    onPlayerDropped(source)
end)

-- Event handler triggered when a player dropped.
AddEventHandler("playerDropped", function()
    local source = source
    onPlayerDropped(source)
end)

lib.callback.register(_e("server:isNetworkIdValid"), function(source, netId)
    local entity = NetworkGetEntityFromNetworkId(netId)
    if entity and entity ~= 0 and DoesEntityExist(entity) then
        return true
    end
    return false
end)
