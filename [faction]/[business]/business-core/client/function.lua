function SetPlayerStateBag(data)
    local bData = LocalPlayer.state.Business
    local statebag = {
        name     = data.name or bData.name,
        tag      = data.tag or bData.tag,
        type     = data.type or bData.type,
        category = data.category or bData.category,
        rank     = data.rank or bData.rank,
        division = data.division or bData.division,
        colour   = data.colour or bData.colour,
    }
    LocalPlayer.state:set('Business', statebag, true)
end

function GetPlayerData()
    local data = LocalPlayer.state.Business
    return { name = data.name, tag = data.tag, rank = data.rank, division = data.division, colour = data.colour }
end

function GetRank(value)
    local data = LocalPlayer.state.Business
    local BusinessData = lib.callback.await('BusinessCore:callback:GetBusinessFromTag', source, data.tag)
    for i, v in pairs(json.decode(BusinessData[1].rank)) do
        if v.id == value or v.name == value then
            return {id = v.id, name = v.name}
        end
    end
end

function GetPlayerPermission(playerName)
    local results
    local BusinessData = lib.callback.await('BusinessCore:callback:GetBusinessFromTag', source, LocalPlayer.state.Business.tag)
    for i, v in pairs(json.decode(BusinessData[1].permission)) do
        if playerName == v.name then
            results = v
        end
    end
    return results
end