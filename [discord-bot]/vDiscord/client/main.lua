local Client = {}

local adminRanks = {
    Founder = 5,
    Management = 5,
    Admins = 5
}

local moderatorRanks = {
    ['Quality Assurance'] = 3,
    ['Senior Supporter'] = 2,
    ['Supporter'] = 1
}

local donatorRanks = {
    ['Diamond Donator'] = 'Diamond',
    ['Platinum Donator'] = 'Platinum',
    ['Gold Donator'] = 'Gold',
    ['Silver Donator'] = 'Silver',
    ['Bronze Donator'] = 'Bronze'
}

RegisterNetEvent('vDiscord:client:LoadStateBag', function(roles)
    local roleSet = {}
    for _, v in pairs(roles) do
        roleSet[v] = true
    end

    for id, data in pairs(Config.Role) do
        if roleSet[id] then
            Client.SetPlayerStatebag(data.Label)
        end
    end
end)

function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else
        TriggerServerEvent(event, ...)
    end
end

Client.SetPlayerStatebag = function(label)
    if adminRanks[label] then
        LocalPlayer.state:set('AdminRank', adminRanks[label], true)
        TriggerNetEvent('vDiscord:server:SetPlayerAdmin')
    elseif moderatorRanks[label] then
        LocalPlayer.state:set('Moderator', moderatorRanks[label], true)
    elseif donatorRanks[label] then
        LocalPlayer.state:set('Donator', donatorRanks[label], true)
    end
end