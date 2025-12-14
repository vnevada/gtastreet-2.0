local Actor = {}

local ESX = exports['es_extended']:getSharedObject()

local function validateAmount(amount)
    return type(amount) == 'number' and math.floor(amount) or 0
end

--- Get current reputation for a player with a specific NPC
---@param source number Player Server ID
---@param npcUid string The unique name of the NPC
---@return number
function Actor.GetReputation(source, npcUid)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return 0 end

    local result = MySQL.scalar.await('SELECT reputation FROM actor_interact WHERE identifier = ? AND npc_id = ?', {
        xPlayer.identifier, npcUid
    })

    return result or 0
end

--- Add reputation to a player
---@param source number Player Server ID
---@param npcUid string The unique name of the NPC
---@param amount number Amount to add
---@return number newReputation
function Actor.AddReputation(source, npcUid, amount)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return 0 end
    
    amount = validateAmount(amount)
    if amount <= 0 then return Actor.GetReputation(source, npcUid) end

    -- 1. Try to UPDATE first using a specific WHERE clause
    local affectedRows = MySQL.update.await('UPDATE actor_interact SET reputation = reputation + ? WHERE identifier = ? AND npc_id = ?', {
        amount, xPlayer.identifier, npcUid
    })

    -- 2. If no row was updated (affectedRows == 0), it means the row doesn't exist yet. INSERT it.
    if affectedRows == 0 then
        MySQL.insert.await('INSERT INTO actor_interact (identifier, npc_id, reputation, data) VALUES (?, ?, ?, ?)', {
            xPlayer.identifier, npcUid, amount, '{}'
        })
    end

    -- Notify
    TriggerClientEvent('ox_lib:notify', source, {
        type = 'success',
        title = 'Reputation Increased',
        description = ('You gained %d rep with %s'):format(amount, npcUid)
    })

    return Actor.GetReputation(source, npcUid)
end

--- Remove reputation from a player
---@param source number Player Server ID
---@param npcUid string The unique name of the NPC
---@param amount number Amount to remove
---@return number newReputation
function Actor.RemoveReputation(source, npcUid, amount)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return 0 end

    amount = validateAmount(amount)
    if amount <= 0 then return Actor.GetReputation(source, npcUid) end

    -- 1. Try to UPDATE first
    -- GREATEST(0, ...) ensures we don't go below 0
    local affectedRows = MySQL.update.await('UPDATE actor_interact SET reputation = GREATEST(0, reputation - ?) WHERE identifier = ? AND npc_id = ?', {
        amount, xPlayer.identifier, npcUid
    })

    -- 2. If row doesn't exist, we generally don't need to insert (0 - amount is 0 anyway).
    -- But if you want to track that they met the NPC, you can insert 0.
    if affectedRows == 0 then
        MySQL.insert.await('INSERT INTO actor_interact (identifier, npc_id, reputation, data) VALUES (?, ?, ?, ?)', {
            xPlayer.identifier, npcUid, 0, '{}'
        })
    end

    TriggerClientEvent('ox_lib:notify', source, {
        type = 'error',
        title = 'Reputation Decreased',
        description = ('You lost %d rep with %s'):format(amount, npcUid)
    })

    return Actor.GetReputation(source, npcUid)
end

CreateThread(function()
    while not _G.vCore or not vCore.RegisterModule do
        Wait(100)
    end

    vCore.RegisterModule('Actor', Actor)
end)

exports('GetActorReputation', Actor.GetReputation)
exports('AddActorReputation', Actor.AddReputation)
exports('RemoveActorReputation', Actor.RemoveReputation)