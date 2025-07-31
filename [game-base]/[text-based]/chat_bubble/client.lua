-- @desc Client-side /me handling
-- @author Elio
-- @version 3.0

local c = Config -- Pre-load the config
local lang = Languages[Config.language] -- Pre-load the language
local peds = {}

-- Localization
local GetGameTimer = GetGameTimer

-- @desc Draw text in 3d
-- @param coords world coordinates to where you want to draw the text
-- @param text the text to display

-- local function draw3dText(coords, text, r, b, g, x, y, z)
--     local camCoords = GetGameplayCamCoord()
--     local dist = #(coords - camCoords)
    
--     -- Experimental math to scale the text down
--     --local scale = 200 / (GetGameplayCamFov() * dist)

--     -- Format the text
--     SetTextColour(r, b, g, 255)
--     SetTextScale(0.0, c.scale)
--     SetTextFont(c.font)
--     SetTextDropshadow(0, 0, 0, 0, 255)
--     SetTextDropShadow()
--     SetTextOutline()
--     SetTextCentre(true)

--     -- Diplay the text
--     BeginTextCommandDisplayText("STRING")
--     AddTextComponentSubstringPlayerName(text)
--     SetDrawOrigin(coords.x+x, coords.y+y, coords.z+z, 0)
--     EndTextCommandDisplayText(0.0, 0.0)
--     ClearDrawOrigin()
-- end

function draw3dText(coords, text, r, b, g, x, y, z)
    SetTextScale(0.3, 0.3)
    SetTextFont(c.font)
    SetTextProportional(1)
    SetTextColour(r, b, g, 255)		-- You can change the text color here
    SetTextDropshadow(1, 1, 1, 1, 255)
    SetTextEdge(2, 0, 0, 0, 150)
    SetTextDropShadow()
    SetTextOutline()
    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString('<font face="Roboto">'..text..'</font>')
    SetDrawOrigin(coords.x+x, coords.y+y, coords.z+z, 0)
    DrawText(0.0, 0.0)
    ClearDrawOrigin()
end

-- @desc Display the text above the head of a ped
-- @param ped the target ped
-- @param text the text to display
function displayText(ped, text, r, b, g, x, y, z, timer, distance)
    local playerPed = PlayerPedId()
    local playerPos = GetEntityCoords(playerPed)
    local targetPos = GetEntityCoords(ped)
    local dist = #(playerPos - targetPos)
    local los = HasEntityClearLosToEntity(playerPed, ped, 17)

    if dist <= (distance or c.dist) and los then
        local exists = peds[ped] ~= nil

        peds[ped] = {
            time = GetGameTimer() + timer,
            text = text
        }

        if not exists then
            local display = true

            while display do
                Wait(0)
                local pos = GetOffsetFromEntityInWorldCoords(ped, 0.0, 0.0, 1.05)
                draw3dText(pos, peds[ped].text, r, b, g, x, y, z)
                display = GetGameTimer() <= peds[ped].time
            end

            peds[ped] = nil
        end

    end
end

-- @desc Trigger the display of teh text for a player
-- @param text text to display
-- @param target the target server id
function onShareDisplay(text, target, r, b, g, x, y, z, timer, distance)
    local player = GetPlayerFromServerId(target)
    if player ~= -1 or target == GetPlayerServerId(PlayerId()) then
        local ped = GetPlayerPed(player)
        displayText(ped, text, r, b, g, x, y, z, timer, distance)
    end
end

-- Register the event
RegisterNetEvent('3dme:shareDisplay', onShareDisplay)

-- Add the chat suggestion
-- TriggerEvent('chat:addSuggestion', '/' .. lang.commandName, lang.commandDescription, lang.commandSuggestion)


