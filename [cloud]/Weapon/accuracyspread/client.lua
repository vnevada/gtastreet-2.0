

-- Table to store ped accuracy
local pedAccuracyStore = {}

RegisterCommand("setacc", function(source, args, rawCommand)
    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then return end

    -- Get new accuracy from command argument
    local newAccuracy = tonumber(args[1])
    if not newAccuracy or newAccuracy < 0 or newAccuracy > 100 then
        print("Usage: /setacc [0-100]")
        return
    end

    -- Get current accuracy (stored value or default 50)
    local currentAccuracy = GetPedAccuracy(ped --[[ Ped ]])

    -- Apply to ped
    SetPedAccuracy(ped, newAccuracy)

    TriggerEvent('chat:addMessage', { args = { "[INFO]", "Set Accuracy Old = " .. currentAccuracy .. " to New = " ..newAccuracy }})
    -- print(string.format("Ped Accuracy changed: %d -> %d", currentAccuracy, newAccuracy))
end, false)


-- RegisterCommand("givecomp", function(source, args)
--     local ped = PlayerPedId()
--     local weapon = GetSelectedPedWeapon(ped)

--     if not args[1] then
--         TriggerEvent('chat:addMessage', { args = { "[INFO]", "Usage: /givecomp <component>" } })
--         return
--     end

--     -- local compName = string.lower(args[1])
--     --local componentHash = componentMap[compName]

--     if weapon and weapon ~= `WEAPON_UNARMED` then
        
--         local retval = GetWeaponAccuracySpread(weapon)
--         SetWeaponAccuracySpread(weaponHash, spread)
		
-- 		TriggerEvent('chat:addMessage', {
-- 			args = { "[INFO]", "Set Accuracy Old = " .. retval .. " to New = " ..args[1] }
-- 		})

--     else
--         TriggerEvent('chat:addMessage', {
--             args = { "[INFO]", "You don't have a weapon equipped." }
--         })
--     end
-- end, false)