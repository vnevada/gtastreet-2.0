function ClientSideDispatch(coords, reason)
    -- Add your Client Side Dispatch (if needed)
    if reason == 'overdose' then
        -- Overdose Dispatch Here

    elseif reason == 'escaped_rehab' then
        -- Escaped Rehab Dispatch Here
    end
end

function ShowNotification(title, message, type, duration)
    if UIOpen then
        SendNUIMessage({
            action = 'showNotification',
            title = title,
            message = message,
            type = type or 'info',
            duration = duration or 5000
        })
    else
        Framework.Notify(message, type or 'info', duration or 5000)
    end
end

function ShowTextUI(text)
    lib.showTextUI(text)
end

function HideTextUI()
    lib.hideTextUI()
end