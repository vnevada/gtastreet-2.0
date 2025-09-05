RegisterNetEvent('GoPostal:server:SetPlayerStateBag', function(source, statebag, data)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    Player(source).state:set(statebag, data, true)
end)