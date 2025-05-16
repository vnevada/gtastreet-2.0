local MoneyHUD = false

function SetHUDMoney(boolen)
	MoneyHUD = boolen
end

local fixHud = 0

Citizen.CreateThread(function()
    while true do
		local sleep = 1000
		local IsLoaded = ESX.IsPlayerLoaded()
		if IsLoaded and MoneyHUD and LocalPlayer.state.ToggleHUD ~= 1 then
			UpdateMoneyHUD()
			fixHud = fixHud + 1 

			if fixHud > 10000 then
				if LocalPlayer.state.ToggleHUD ~= 1 then
					exports['0r-hud-v3']:ToggleVisible(false)
				end
				fixHud = 0
			end

			sleep = 1
		end
		Wait(sleep)
    end
end)

function draw2DCash(string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.8, 0.8)
	SetTextColour(136, 175, 128, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)

	BeginTextCommandDisplayText("STRING")
	

    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(0.965, 0.05)
end

function draw2DBank(string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.7, 0.7)
	SetTextColour(255, 255, 255, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)

	BeginTextCommandDisplayText("STRING")
	

    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(0.965, 0.090)
end

function formatInt(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

function UpdateMoneyHUD()
    local count = exports.ox_inventory:Search('count', 'money')
	draw2DCash('$' .. formatInt(count))

	ESX.PlayerData = ESX.GetPlayerData()

	for i=1, #ESX.PlayerData.accounts, 1 do
		if ESX.PlayerData.accounts[i].name == 'bank' then
			local currentCash = ESX.PlayerData.accounts[i].money
			draw2DBank('$' .. formatInt(currentCash))
			break
		end
	end
end