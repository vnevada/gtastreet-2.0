if not lib then return end

local animOverride = 'GangFemale'
local defaultAnim = 'Default'

AddStateBagChangeHandler('vGunAim2_override', nil, function(bagName, key, value, _, replicated)
    local ply = GetPlayerFromStateBagName(bagName)
    if ply == 0 then return end

    local ped = GetPlayerPed(ply)
    if not ped then return end

    local animToSet = value and animOverride or defaultAnim
    SetWeaponAnimationOverride(ped, animToSet)
end)

lib.onCache('player', function(p)
    local override = p.state.vGunAim2_override
    if override then
        SetWeaponAnimationOverride(p.ped, animOverride)
    end
end)

RegisterCommand('gunholdstyle', function()
    if LocalPlayer.state.Premium then
        local currentState = LocalPlayer.state.vGunAim2_override or false
        LocalPlayer.state:set('vGunAim2_override', not currentState, true)
    end
end, false)