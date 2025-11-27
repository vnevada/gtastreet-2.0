local firemode = 0
local rifleGroupHash = GetHashKey("GROUP_RIFLE")
local smgGroupHash = GetHashKey("GROUP_SMG")

-- Biến để theo dõi trạng thái của luồng chế độ bắn
local isFiringModeThreadActive = false

local firemode_options = {
    { text = "~y~GUN MODE:~w~ FULL AUTO", logic = function() end },
    { text = "~y~GUN MODE:~w~ SEMI-AUTO", logic = function(ped, weaponHash)
        if IsControlJustPressed(0, 24) then
            Wait(300)
            while (IsControlPressed(0, 24) or IsDisabledControlPressed(0, 24)) and GetSelectedPedWeapon(ped) == weaponHash do
                DisablePlayerFiring(PlayerId(), true)
                Wait(0)
            end
        end
    end },
    { text = "~y~GUN MODE:~w~ SINGLE", logic = function(ped, weaponHash)
        if IsControlJustPressed(0, 24) then
            while (IsControlPressed(0, 24) or IsDisabledControlPressed(0, 24)) and GetSelectedPedWeapon(ped) == weaponHash do
                DisablePlayerFiring(PlayerId(), true)
                Wait(0)
            end
        end
    end },
    { text = "~y~GUN MODE:~w~ SAFETY", logic = function()
        DisablePlayerFiring(PlayerId(), true)
        if IsDisabledControlJustPressed(0, 24) then
            PlaySoundFrontend(-1, "Place_Prop_Fail", "DLC_Dmod_Prop_Editor_Sounds", false)
        end
    end }
}

function IsAutomaticWeapon(weaponHash)
    if IsPedInAnyVehicle(PlayerPedId(), false) then
        return false
    end
    local weaponGroup = GetWeapontypeGroup(weaponHash)
    return weaponGroup == rifleGroupHash or weaponGroup == smgGroupHash
end

function draw2DText(x, y, string)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextScale(0.4, 0.4)
    SetTextColour(136, 175, 128, 255)
    SetTextDropShadow(0, 0, 0, 0, 255)
    SetTextEdge(1, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextJustification(1)
    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(x, y)
end

-- Hàm chứa logic của luồng chế độ bắn
function firingModeThread()
    while isFiringModeThreadActive do
        Wait(0)
        local ped = PlayerPedId()
        local weaponHash = GetSelectedPedWeapon(ped)

        if IsAutomaticWeapon(weaponHash) then
            local current_mode = firemode_options[firemode + 1]
            current_mode.logic(ped, weaponHash)
            draw2DText(0.92, 0.05, current_mode.text)
        else
            isFiringModeThreadActive = false
        end
    end
end

RegisterKeyMapping("+firingmode_toggle", "Thay đổi chế độ bắn", "keyboard", "O")

RegisterCommand("+firingmode_toggle", function()
    if IsAutomaticWeapon(GetSelectedPedWeapon(PlayerPedId())) then
        firemode = (firemode + 1) % #firemode_options
        PlaySoundFrontend(-1, "Place_Prop_Success", "DLC_Dmod_Prop_Editor_Sounds", false)
    end
end, false)

RegisterCommand("-firingmode_toggle", function() end, false)

AddEventHandler('ox_inventory:currentWeapon', function(currentWeapon)
    if currentWeapon then
        local weaponHash = currentWeapon.hash
        if IsAutomaticWeapon(weaponHash) then
            if not isFiringModeThreadActive then
                isFiringModeThreadActive = true
                CreateThread(firingModeThread)
            end
        else
            if isFiringModeThreadActive then
                isFiringModeThreadActive = false
            end
        end
    else
        if isFiringModeThreadActive then
            isFiringModeThreadActive = false
        end
    end
end)