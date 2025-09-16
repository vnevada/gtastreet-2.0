-- Opens the storage/stash for the given storage marker in the mechanic shop
---@param shopId number unique shop identifier
---@param markerId string unique marker identifier
function StorageMain(shopId, markerId, stash)
    _API.Stash.Open(stash.id, stash.label, stash.slots, stash.weight, nil)
end