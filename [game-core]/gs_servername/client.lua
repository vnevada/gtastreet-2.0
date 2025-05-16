local showDraw2D = true;
local serverName = 'GTA:Street'
local serverVersion = 'v2.0'
local serverGameType = 'Heavy Roleplay';

function draw2D(text)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.5, 0.5)
	SetTextColour(255, 255, 255, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
    SetTextJustification(1)
	SetTextOutline()
	BeginTextCommandDisplayText("STRING")
	AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(0.4305, 0.966)
end

Citizen.CreateThread(function ()
    while true do
        local Sleep = 5000
		if not LocalPlayer.state.HideHUD then
        	draw2D(serverName .. '  - ~b~ ' .. serverGameType .. ' ' .. serverVersion)
			Sleep = 5
		end
		Citizen.Wait(Sleep)
    end
end)