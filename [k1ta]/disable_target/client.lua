local config = {
    distanceThreshold = 2.0, 
    enableTargetChance = 50, 
    fastCheckInterval = 250, 
    slowCheckInterval = 1000 
}

local alwaysDisableWeapons = {}

local function InitializeWeapons()
    alwaysDisableWeapons[GetHashKey("WEAPON_KNIFE")] = true
    alwaysDisableWeapons[GetHashKey("WEAPON_SWITCHBLADE")] = true
    alwaysDisableWeapons[GetHashKey("WEAPON_DAGGER")] = true
end

local function ApplyCombatSettings()
    local playerId = PlayerId()
    local playerPed = PlayerPedId()
    if not DoesEntityExist(playerPed) then return end
    SetCanAttackFriendly(playerPed, true, true)
    NetworkSetFriendlyFireOption(true)
    DisablePlayerVehicleRewards(playerId)             
    DisplayHud(true)
    DisplayRadar(true)
    for i = 0, 22 do ShowHudComponentThisFrame(i) end
end
AddEventHandler('playerSpawned', function()
    Wait(1000)
    ApplyCombatSettings()
    SetPlayerLockon(PlayerId(), false)
end)
AddEventHandler('onClientResourceStart', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    InitializeWeapons()
    Wait(1000)
    ApplyCombatSettings()
    SetPlayerLockon(PlayerId(), false)
end)
CreateThread(function()
    local isLockonEnabled = false
    local currentWaitTime = config.slowCheckInterval
    while true do
        Wait(currentWaitTime)

        local myPed = PlayerPedId()
        if not DoesEntityExist(myPed) then
            currentWaitTime = config.slowCheckInterval
            goto continue
        end

        local currentWeapon = GetSelectedPedWeapon(myPed)
        if alwaysDisableWeapons[currentWeapon] then
            if isLockonEnabled then
                SetPlayerLockon(PlayerId(), false)
                isLockonEnabled = false
            end
            DisableControlAction(0, 140, true)
            DisableControlAction(0, 141, true)
            DisableControlAction(0, 142, true)
            currentWaitTime = config.slowCheckInterval
            goto continue
        end

        local myCoords = GetEntityCoords(myPed)
        local shouldBeEnabled = false 
        local isPlayerNearby = false

        local players = GetActivePlayers()
        for i = 1, #players do
            local player = players[i]
            local otherPed = GetPlayerPed(player)

            if otherPed ~= myPed then
                local otherCoords = GetEntityCoords(otherPed)
                local distance = #(myCoords - otherCoords)

                if distance < config.distanceThreshold then
                    isPlayerNearby = true
                    if math.random(1, 100) <= config.enableTargetChance then
                        shouldBeEnabled = true
                        break 
                    end
                end
            end
        end

        if isPlayerNearby then
            currentWaitTime = config.fastCheckInterval
        else
            currentWaitTime = config.slowCheckInterval
        end

        if shouldBeEnabled and not isLockonEnabled then
            SetPlayerLockon(PlayerId(), true)
            isLockonEnabled = true
        elseif not shouldBeEnabled and isLockonEnabled then
            SetPlayerLockon(PlayerId(), false)
            isLockonEnabled = false
        end

        if not isLockonEnabled then
            DisableControlAction(0, 140, true) 
            DisableControlAction(0, 141, true) 
            DisableControlAction(0, 142, true) 
        end

        ::continue::
    end
end)