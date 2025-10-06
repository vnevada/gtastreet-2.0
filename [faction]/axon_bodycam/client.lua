local dogbodycam = false

CreateThread(function()
    while true do
        local sleep = 5000

        if LocalPlayer.state.factionCategory == 'police' then
            sleep = 1000

            if LocalPlayer.state.factionDuty and not LocalPlayer.state.HideHUD then
                if not dogbodycam then
                    dogbodycam = true
                else
                    TriggerEvent('dog-bodycam:show')
                end
            else
                if dogbodycam then
                    dogbodycam = false
                    TriggerEvent('dog-bodycam:close')
                end
            end
        end

        Wait(sleep)
    end
end)


RegisterNetEvent("dog-bodycam:show")
AddEventHandler("dog-bodycam:show", function()
    local year , month, day , hour , minute , second  = GetLocalTime()
    if dogbodycam == true then
        if string.len(tostring(minute)) < 2 then
            minute = '0' .. minute
        end
        if string.len(tostring(second)) < 2 then
            second = '0' .. second
        end
        SendNUIMessage({
            date = day .. '/'.. month .. '/' .. year .. ' ' .. hour .. ':' .. minute .. ':' .. second,
            daneosoby = ('%s [%s]'):format(LocalPlayer.state.playerName, LocalPlayer.state.factionBadgeNum),
            ranga = '',
            open = true,
        })
    end
end)

RegisterNetEvent("dog-bodycam:close")
AddEventHandler("dog-bodycam:close", function()
    SendNUIMessage({
        open = false
    })
end)
