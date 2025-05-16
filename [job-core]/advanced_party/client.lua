local playerId = GetPlayerServerId(PlayerId())
local vlib = exports.core_function


if Config.Commands.Enable then
    RegisterCommand('party', function(source)
        
        local count = 0
        local data = {
            garbage = LocalPlayer.state.GarbageCollector,
            gopostal = LocalPlayer.state.GoPostal,
        }

        vlib:SendClientMessage(playerId, 255, 255, 255, '[============== ~b~JOB GROUP~w~ ==============]')
        if data.garbage then
            if data.garbage.Party.ID ~= '' and data.garbage.Party.ID then
                local response = lib.callback.await('AdvancedParty:callback:GetGarbageParty', source, data.garbage.Party.ID)
                vlib:SendClientMessage(playerId, 255, 255, 255, '__________________________________________')
                vlib:SendClientMessage(playerId, 255, 255, 255, '[Party Job: ~b~Garbage Collector~w~]')
                vlib:SendClientMessage(playerId, 255, 255, 255, ('Tag/ID: ~b~%s~w~.'):format(response.PartyTag))
                vlib:SendClientMessage(playerId, 255, 255, 255, ('Leaders: ~b~%s~w~.'):format(response.Leader))
                vlib:SendClientMessage(playerId, 255, 255, 255, ('Members: ~b~%s~w~.'):format(response.Members))
                vlib:SendClientMessage(playerId, 255, 255, 255, '__________________________________________')
                count += 1
            end
        end

        if data.gopostal then
            local response = lib.callback.await('AdvancedParty:callback:GetGoPostalParty', source, data.gopostal.Party.ID)
            vlib:SendClientMessage(playerId, 255, 255, 255, '__________________________________________')
            vlib:SendClientMessage(playerId, 255, 255, 255, '[Party Job: ~b~GoPostal~w~]')
            vlib:SendClientMessage(playerId, 255, 255, 255, ('Tag/ID: ~b~%s~w~.'):format(response.PartyTag))
            vlib:SendClientMessage(playerId, 255, 255, 255, ('Leaders: ~b~%s~w~.'):format(response.Leader))
            vlib:SendClientMessage(playerId, 255, 255, 255, ('Members: ~b~%s~w~.'):format(response.Members))
            vlib:SendClientMessage(playerId, 255, 255, 255, '__________________________________________')
            count += 1
        end

        if count == 0 then
            vlib:SendClientMessage(playerId, 255, 255, 255, '~r~Bạn không có trong nhóm công việc nào cả.~w~')
        end

    end)
end