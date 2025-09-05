local RegisterNetEvent, TriggerServerEvent = RegisterNetEvent, TriggerServerEvent
local LocalPlayer = LocalPlayer

EDITABLE = {}

---@return boolean
EDITABLE.CanOpenMDT = function()
    return not LocalPlayer.state.dead and not LocalPlayer.state.isHandcuffed
end

RegisterNetEvent('qf_mdt/pickleSent', function (zPlayersource, datajail)
    if not Config.Jails.pickle_prisons then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent("pickle_prisons:jailPlayer", zPlayersource, datajail)
end)

RegisterNetEvent('qf_mdt/brutalSend', function (zPlayersource, datareason, datajail)
    if not Config.Jails.brutal_policejob_jail then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('brutal_policejob:server:policeMenuEvent', zPlayersource, 'jail', datajail, datareason)
end)

RegisterNetEvent('qf_mdt/s7packJail', function (tgsrc, time, rsn)
    if not Config.Jails.s7pack_jail then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('7pack-jail:jailPlayer', tgsrc, time, rsn)
end)

RegisterNetEvent('qf_mdt/peleg_billing', function (data)
    if not Config.Billings.peleg_billing then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('peleg-billing:server:billPlayer', data)
end)