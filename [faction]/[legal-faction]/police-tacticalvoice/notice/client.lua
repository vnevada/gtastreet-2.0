local drawMessage = {}

function notice2D(string, posY, alpha)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.3, 0.3)
	SetTextColour(136, 175, 128, alpha)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)
	BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(0.962, 0.9-posY)
end

RegisterNetEvent('TacticalRoom:client:ShowNotice', function(message)
    ShowNotice(message)
end)

function ShowNotice(message)
    table.insert(drawMessage, {msg = message, status = true, time = 127, alpha = 255, posY = 0.1})
    Citizen.CreateThread(function()
        while true do
            Citizen.Wait(1)
            for i = 1, #drawMessage do
                if drawMessage[i] then
                    if drawMessage[i].time > 0 then
                        notice2D(drawMessage[i].msg, drawMessage[i].posY, drawMessage[i].alpha)
                    end
                    if drawMessage[i].time == 0 then
                        table.remove(drawMessage, i)
                    end
                end
            end
        end
    end)
end

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1)
        for i = 1, #drawMessage do
            if drawMessage[i].time > 0 then
                drawMessage[i].time = drawMessage[i].time - 1
                drawMessage[i].alpha = drawMessage[i].alpha - 2
                drawMessage[i].posY = drawMessage[i].posY + 0.001
            end
        end
    end
end)
