local function draw3dText(coords, text, r, b, g, z, font, scale)
    SetTextColour(r, b, g, 255)
    SetTextScale(0.0, scale)
    SetTextFont(font)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z + z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()

end

local peds = {}

function displayText(ped, text, r, b, g, z, font, scale, timer)
    local playerPed = PlayerPedId()
    local playerPos = GetEntityCoords(playerPed)
    local targetPos = GetEntityCoords(ped)
    local dist = #(playerPos - targetPos)
    local los = HasEntityClearLosToEntity(playerPed, ped, 17)

    if dist <= 20 and los then
        local exists = peds[ped] ~= nil

        peds[ped] = {
            time = GetGameTimer() + timer,
            text = text
        }

        if not exists then
            local display = true

            while display do
                Wait(0)
                local pos = GetOffsetFromEntityInWorldCoords(ped, 0.0, 0.0, 0.0)
                draw3dText(pos, text, r, b, g, z, font, scale)
                display = GetGameTimer() <= peds[ped].time
            end

            peds[ped] = nil
        end

    end
end


function onShareDisplay(text, target, r, b, g, z, font, scale, timer)
    local player = GetPlayerFromServerId(target)
    if player ~= -1 or target == GetPlayerServerId(PlayerId()) then
        local ped = GetPlayerPed(player)
        displayText(ped, text, r, b, g, z, font, scale, timer)
    end
end

RegisterNetEvent('afk_bubble:ShowPlayerStatus', onShareDisplay)

