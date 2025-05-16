RegisterNUICallback("effectName", function(data, cb)
    if IsActiveMixerValid() then
        TriggerServerEvent("xdiskjockey_beta:sendEffectStatus", ActiveMixer, data)
    end
    if cb then cb(true) end
end)