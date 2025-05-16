local blindfold = false

RegisterCommand('blindfold', function()
    SetPlayerBlindfold(not blindfold)
end)

function SetPlayerBlindfold(boolen)
    if blindfold then
        SendNUIMessage({display = false})
    else
        SendNUIMessage({display = true})
    end
    blindfold = boolen
end