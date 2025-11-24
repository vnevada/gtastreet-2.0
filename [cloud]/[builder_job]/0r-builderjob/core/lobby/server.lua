-- Core Lobby Server Functions

Lobby = {}

---@type table<string, Lobby>
local Lobbies = {}
local lastLobbyIndex = "0"

local selfRemovedPlayers = {}

-- Clean up self-removed players after 5 minutes
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(60000) -- 1min

        local currentTime = os.time()

        -- zaman aşımı olmuş self-removed oyuncuları temizle
        for playerCid, removeData in pairs(selfRemovedPlayers) do
            if currentTime - removeData.timestamp >= 300 then
                selfRemovedPlayers[playerCid] = nil
            end
        end

        -- boş lobileri temizle
        for lobbyId, lobby in pairs(Lobbies) do
            if #lobby.members == 0 and lobby.currentTask then
                local hasValidSelfRemovedPlayer = false
                for playerCid, removeData in pairs(selfRemovedPlayers) do
                    if removeData.lobbyId == lobbyId then
                        hasValidSelfRemovedPlayer = true
                        break
                    end
                end

                if not hasValidSelfRemovedPlayer then
                    BuilderJobServer.clearLobbyGameState(lobbyId)
                    Lobbies[lobbyId] = nil
                end
            end
        end
    end
end)

local function incrementStringNumber(str)
    local carry = 1
    local result = ""
    for i = #str, 1, -1 do
        local digit = tonumber(str:sub(i, i))
        local newDigit = digit + carry
        if newDigit >= 10 then
            newDigit = 0
            carry = 1
        else
            carry = 0
        end
        result = tostring(newDigit) .. result
    end
    if carry == 1 then
        result = "1" .. result
    end
    return result
end

-- Get a lobby by its ID.
function Lobby.getLobbyById(lobbyId)
    return lobbyId and Lobbies[lobbyId] or false
end

-- Check if a player is free (not in any lobby).
function Lobby.isPlayerFree(source)
    for _, lobby in pairs(Lobbies) do
        for _, member in pairs(lobby.members) do
            if member.source == source then
                return false
            end
        end
    end
    return true
end

-- Update all members of a lobby, except for a specified source.
function Lobby.updateMembers(lobbyId, exceptSource)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end
    for _, member in pairs(lobby.members) do
        if member.source ~= exceptSource then
            TriggerClientEvent(_e("client:lobby:updateLobbyMembers"), member.source, lobby.members)
        end
    end
    return true
end

-- Update lobby data and notify all members.
function Lobby.updateData(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end

    if #lobby.members == 0 then
        if not lobby.currentTask then
            return Lobby.delete(lobby.id)
        else
            return true
        end
    end

    if not lobby.owner then
        lobby.owner = lobby.members[1].source
    end

    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:lobby:setPlayerLobby"), member.source, lobby)
    end

    return true
end

-- Create a new lobby with the specified owner.
function Lobby.create(owner)
    if type(owner) == "number" then
        local ownerSource = owner
        local xOwnerProfile = Profile.getBySource(ownerSource)
        owner = {
            source = ownerSource,
            level = xOwnerProfile.level,
            name = server.getPlayerCharacterName(ownerSource),
            score = 0,
        }
    end

    lastLobbyIndex = incrementStringNumber(lastLobbyIndex)
    Lobbies[lastLobbyIndex] = {
        id = lastLobbyIndex,
        members = { owner },
        owner = owner.source,
    }

    return Lobbies[lastLobbyIndex]
end

-- Add a player to a lobby.
function Lobby.join(lobbyId, member, bypassChecks)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return { error = locale("lobby.lobby_not_found") } end

    if not bypassChecks then
        if lobby.currentTask then return { error = locale("lobby.on_mission") } end
    end

    if #lobby.members >= 4 then return { error = locale("lobby.lobby_is_full") } end

    if not Lobby.isPlayerFree(member.source) then
        local playerLobbyId = Lobby.isPlayerInAnyLobby(member.source)
        if playerLobbyId then
            Lobby.leaveInternal(playerLobbyId, member.source)
        end
    end

    if #lobby.members == 0 then
        lobby.owner = member.source
    end

    table.insert(lobby.members, member)

    TriggerClientEvent(_e("client:lobby:setPlayerLobby"), member.source, lobby)
    Lobby.updateMembers(lobbyId, member.source)
    return {}
end

-- Internal function to remove a player from a lobby without affecting self-removed state.
function Lobby.leaveInternal(lobbyId, source)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end

    for i, member in pairs(lobby.members) do
        if member.source == source then
            table.remove(lobby.members, i)
            if lobby.owner == source then
                lobby.owner = nil
            end
            return Lobby.updateData(lobbyId)
        end
    end
    return false
end

-- Remove a player from a lobby and clear self-removed state.
function Lobby.leave(lobbyId, source)
    local playerCid = server.getPlayerIdentifier(source)
    if playerCid then
        selfRemovedPlayers[playerCid] = nil
    end
    return Lobby.leaveInternal(lobbyId, source)
end

-- Delete a lobby and notify all members.
function Lobby.delete(lobbyId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end

    for _, member in pairs(lobby.members) do
        TriggerClientEvent(_e("client:lobby:setPlayerLobby"), member.source, nil)
    end

    BuilderJobServer.clearLobbyGameState(lobbyId)

    Lobbies[lobbyId] = nil
    return true, "deleted"
end

-- Check if a player is in a specific lobby.
function Lobby.isPlayerInLobby(lobbyId, source)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end
    for _, member in pairs(lobby.members) do
        if member.source == source then
            return true
        end
    end
    return false
end

-- Check if a player is in any lobby and return the lobby ID.
function Lobby.isPlayerInAnyLobby(source)
    for id, lobby in pairs(Lobbies) do
        for _, member in pairs(lobby.members) do
            if member.source == source then
                return id
            end
        end
    end
    return false
end

-- Get all current lobbies.
function Lobby.getAll()
    return Lobbies
end

function Lobby.cleanupEmptyLobbies()
    for lobbyId, lobby in pairs(Lobbies) do
        if #lobby.members == 0 and not lobby.currentTask then
            Lobbies[lobbyId] = nil
        end
    end
end

-- Invite a player to a lobby.
function Lobby.invite(lobbyId, ownerSource, targetSource)
    if ownerSource == targetSource then
        return { error = locale("lobby.player_not_available") }
    end
    local xTargetPlayer = server.getPlayer(targetSource)
    if not xTargetPlayer then
        return { error = locale("lobby.player_not_available") }
    end
    local xTargetPlayerLobbyId = Lobby.isPlayerInAnyLobby(targetSource)
    if xTargetPlayerLobbyId then
        local xTargetLobby = Lobby.getLobbyById(xTargetPlayerLobbyId)
        if xTargetLobby and xTargetLobby.currentTask then
            return { error = locale("lobby.on_mission") }
        end
    end
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then
        local xOwnerProfile = Profile.getBySource(ownerSource)
        lobby = Lobby.create({
            source = ownerSource,
            level = xOwnerProfile.level,
            name = server.getPlayerCharacterName(ownerSource),
            score = 0,
        })
        TriggerClientEvent(_e("client:lobby:setPlayerLobby"), ownerSource, lobby)
    end
    local ownerName = server.getPlayerCharacterName(ownerSource)
    TriggerClientEvent(_e("client:lobby:receiveLobbyInvite"), targetSource, lobby.id, ownerName)
    return {}
end

-- Increment a member's score in a lobby.
function Lobby.incMemberScore(lobbyId, source, amount)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end
    if not amount then
        amount = 1
    end

    for _, member in pairs(lobby.members) do
        if member.source == source then
            member.score = member.score + amount
            return Lobby.updateData(lobbyId)
        end
    end
    return false
end

-- Reset a member's score in a lobby to zero.
function Lobby.resetMemberScore(lobbyId, source)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end
    for _, member in pairs(lobby.members) do
        if member.source == source then
            member.score = 0
            return Lobby.updateData(lobbyId)
        end
    end
    return false
end

-- Set a player as self-removed from a lobby and notify members.
function Lobby.setSelfRemove(lobbyId, playerId)
    shared.debug("Lobby.setSelfRemove", string.format("lobby: %s, player: %s", lobbyId, playerId))
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then return false end

    local playerCid = server.getPlayerIdentifier(playerId)
    if playerCid then
        selfRemovedPlayers[playerCid] = {
            lobbyId = lobbyId,
            score = (function()
                for _, member in ipairs(lobby.members) do
                    if member.source == playerId then
                        return member.score
                    end
                end
                return 0
            end)(),
            timestamp = os.time()
        }
        shared.debug("Set self-removed for player", string.format("%s - (%s) in lobby %s", playerId, playerCid, lobbyId))
    end

    for _, member in ipairs(lobby.members) do
        if member.source ~= playerId then
            TriggerClientEvent(_e("client:lobby:memberSelfRemoved"), member.source, {
                lobbyId = lobbyId,
                playerId = playerId,
                playerName = server.getPlayerCharacterName(playerId)
            })
        end
    end

    Lobby.leaveInternal(lobbyId, playerId)

    return true
end

-- Get a player's active task if they are in a lobby with an ongoing task.
function Lobby.getPlayerActiveTask(playerId)
    shared.debug("Lobby.getPlayerActiveTask", string.format("player: %s", playerId))
    local playerCid = server.getPlayerIdentifier(playerId)
    if selfRemovedPlayers[playerCid] then
        shared.debug("Lobby.getPlayerActiveTask", string.format("self-removed player found: %s", playerCid))
        local removeData = selfRemovedPlayers[playerCid]
        local lobby = Lobby.getLobbyById(removeData.lobbyId)

        if lobby and lobby.currentTask then
            selfRemovedPlayers[playerCid] = nil

            for _, member in ipairs(lobby.members) do
                TriggerClientEvent(_e("client:lobby:memberReturned"), member.source, {
                    lobbyId = removeData.lobbyId,
                    playerId = playerId,
                    playerName = server.getPlayerCharacterName(playerId)
                })
            end

            Lobby.join(removeData.lobbyId, {
                source = playerId,
                level = Profile.getBySource(playerId).level,
                name = server.getPlayerCharacterName(playerId),
                score = removeData.score or 0
            }, true)

            shared.debug("Player returned to lobby",
                string.format("%s - (%s) in lobby %s", playerId, playerCid, removeData.lobbyId))

            return {
                currentTask = lobby.currentTask,
                lobbyId = removeData.lobbyId,
                lobby = lobby
            }
        else
            selfRemovedPlayers[playerCid] = nil
        end
    end

    return nil
end

--[[ Callbacks ]]

-- Callback to get a player's profile data.
lib.callback.register(_e("server:lobby:invite"), function(source, lobbyId, targetSourceId)
    return Lobby.invite(lobbyId, source, targetSourceId)
end)

-- Callback to remove a member from a lobby.
lib.callback.register(_e("server:lobby:fireMember"), function(source, lobbyId, targetSourceId)
    local lobby = Lobby.getLobbyById(lobbyId)
    if not lobby then
        return { error = locale("lobby.lobby_not_found") }
    end

    local isSelfKick = source == targetSourceId
    local isLeader = lobby.owner == source

    if isSelfKick or isLeader then
        Lobby.leave(lobbyId, targetSourceId)

        if isSelfKick then
            TriggerClientEvent(_e("client:lobby:setPlayerLobby"), source, nil)
        else
            Lobby.updateMembers(lobbyId)
            TriggerClientEvent(_e("client:lobby:setPlayerLobby"), targetSourceId, nil)
        end

        return {}
    end

    return { error = locale("lobby.you_are_not_leader") }
end)

-- Callback to join a lobby.
lib.callback.register(_e("server:lobby:join"), function(source, lobbyId)
    local xPlayerProfile = Profile.getBySource(source)
    if not xPlayerProfile then
        xPlayerProfile = Profile.create(source)
    end
    return Lobby.join(lobbyId, {
        source = source,
        level = xPlayerProfile.level,
        name = server.getPlayerCharacterName(source),
        score = 0
    })
end)

-- Callback to get a player's active task if they are in a lobby with an ongoing task.
lib.callback.register(_e("server:lobby:getPlayerActiveTask"), function(source)
    return Lobby.getPlayerActiveTask(source)
end)
