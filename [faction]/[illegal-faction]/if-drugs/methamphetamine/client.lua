-- exports('meth', function(data, slot)
--     exports.ox_inventory:useItem(data, function(data)
-- 		if data then
-- 			TriggerEvent('DrugCore:client:UseMethamphetamine')
-- 		end
-- 	end)
-- end)

-- RegisterNetEvent('DrugCore:client:UseMethamphetamine', function()
--     local addiction = GetPlayerAddiction()

--     for i, effect in pairs(Config.DrugEffect['methamphetamine']) do
--         if effect.level == addiction then
--             LocalPlayer.state:set('UsingMethamphetamine', effect.sec, true)
--         end
--     end

--     SetPlayerUsed(1)
--     -- SetDrugEffect()
--     TriggerEvent('vDrug:client:SetDrugEffect')
-- end)

-- Citizen.CreateThread(function()
--     while true do
--         Wait(1000)
--         if not LocalPlayer.state.isInjured and not LocalPlayer.state.isDead then

--             if LocalPlayer.state.UsingMethamphetamine then
--                 if LocalPlayer.state.UsingMethamphetamine > 0 then
--                     local useTime = LocalPlayer.state.UsingMethamphetamine
--                     LocalPlayer.state:set('UsingMethamphetamine', useTime - 1, true)

--                     local playerArmour = GetPedArmour(PlayerPedId())
--                     if playerArmour < 40 then
--                         SetPedArmour(PlayerPedId(), playerArmour + 1)
--                     end
--                 end
--             end
--         end
--     end
-- end)