local Client = {}

RegisterNetEvent('vDiscord:client:LoadStateBag', function(roles)
    for id, data in pairs(Config.Role) do
        for _, v in pairs(roles) do
            print(id, v, id == v, data.Label)
            if id == v then
                Client.SetPlayerStatebag(data.Label)
            end
        end
    end
end)

function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end

Client.SetPlayerStatebag = function(label)
    if label == 'Founder' or label == 'Management' or label == 'Admins' then
        LocalPlayer.state:set('AdminRank', 5, true)
        TriggerNetEvent('vDiscord:server:SetPlayerAdmin')
    elseif label == 'Quality Assurance' then
        LocalPlayer.state:set('Moderator', 3, true)
    elseif label == 'Senior Supporter' then
        LocalPlayer.state:set('Moderator', 2, true)
    elseif label == 'Supporter' then
        LocalPlayer.state:set('Moderator', 1, true)
    
    elseif label == 'Diamond Donator' then
        LocalPlayer.state:set('Donator', 'Diamond', true)
    elseif label == 'Platinum Donator' then
        LocalPlayer.state:set('Donator', 'Platinum', true)
    elseif label == 'Gold Donator' then
        LocalPlayer.state:set('Donator', 'Gold', true)
    elseif label == 'Silver Donator' then
        LocalPlayer.state:set('Donator', 'Silver', true)
    elseif label == 'Bronze Donator' then
        LocalPlayer.state:set('Donator', 'Bronze', true)
    end
end