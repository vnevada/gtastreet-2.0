local fov_max = PoliceCfg.HeliCam.FOVMax
local fov_min = PoliceCfg.HeliCam.FOVMin
local zoomspeed = PoliceCfg.HeliCam.ZoomSpeed
local speed_lr = PoliceCfg.HeliCam.SpeedLR
local speed_ud = PoliceCfg.HeliCam.SpeedUD
local maxtargetdistance = PoliceCfg.HeliCam.MaxTargetDist
local brightness = PoliceCfg.HeliCam.Brightness
local spotradius = PoliceCfg.HeliCam.SpotRadius
local speed_measure = PoliceCfg.HeliCam.SpeedMeasure

local heliModels = {
    [GetHashKey("polmav")] = true,
    [GetHashKey("as350")] = true,
}

local IsInHeliCam = false
local target_vehicle = nil
local manual_spotlight = false
local tracking_spotlight = false
local isCameraHudVisible = true 
local fov = (fov_max + fov_min) * 0.5
local vision_state = 0 
local cam = nil
local scaleform = 0
local losLostTimer = 0

local actions = {
    toggle_helicam = false,
    toggle_vision = false,
    toggle_rappel = false,
    toggle_spotlight = false,
    toggle_lock_on = false,
    toggle_display = false,
    light_up = false,
    light_down = false,
    radius_up = false,
    radius_down = false,
    toggle_streetlabels = false,
}

-- INPUT MAPPING
Citizen.CreateThread(function()
    local function register_mapping(command, description, key)
        RegisterCommand("+" .. command, function() actions[command] = true end, false)
        RegisterCommand("-" .. command, function() actions[command] = false end, false)
        RegisterKeyMapping("+" .. command, description, 'keyboard', key)
    end
    register_mapping('toggle_helicam', 'HeliCam: Toggle Camera', 'E')
    register_mapping('toggle_vision', 'HeliCam: Toggle Vision', 'V')
    register_mapping('toggle_rappel', 'HeliCam: Rappel From Heli', 'X')
    register_mapping('toggle_spotlight', 'HeliCam: Toggle Spotlight', 'H')
    register_mapping('toggle_lock_on', 'HeliCam: Lock On Target', 'R')
    register_mapping('toggle_display', 'HeliCam: Toggle Camera HUD', 'U')
    register_mapping('toggle_streetlabels', 'HeliCam: Toggle 3D Street Labels', 'L')
    register_mapping('light_up', 'HeliCam: Spotlight Brightness +', 'PAGEUP')
    register_mapping('light_down', 'HeliCam: Spotlight Brightness -', 'PAGEDOWN')
    register_mapping('radius_up', 'HeliCam: Spotlight Radius +', 'UP')
    register_mapping('radius_down', 'HeliCam: Spotlight Radius -', 'DOWN')
end)

-- UTILS
function IsPlayerInPolmav()
	local lPed = PlayerPedId()
	local vehicle = GetVehiclePedIsIn(lPed)
    if vehicle == 0 then return false end
    local model = GetEntityModel(vehicle)
    return heliModels[model] == true
end

function IsHeliHighEnough(heli)
	return GetEntityHeightAboveGround(heli) > 1.5
end

function ChangeVision()
	if vision_state == 0 then
		SetNightvision(true)
		vision_state = 1
	elseif vision_state == 1 then
		SetNightvision(false)
		SetSeethrough(true)
		vision_state = 2
	else
		SetSeethrough(false)
		vision_state = 0
	end
end

function HideHUDThisFrame()
	HideHelpTextThisFrame()
	HideHudComponentThisFrame(19) 
	HideHudComponentThisFrame(1) 
	HideHudComponentThisFrame(2) 
	HideHudComponentThisFrame(3) 
	HideHudComponentThisFrame(4) 
	HideHudComponentThisFrame(13) 
	HideHudComponentThisFrame(11) 
	HideHudComponentThisFrame(12) 
	HideHudComponentThisFrame(15) 
	HideHudComponentThisFrame(18) 
end

function CheckInputRotation(cam, zoomvalue)
	local rightAxisX = GetDisabledControlNormal(0, 220)
	local rightAxisY = GetDisabledControlNormal(0, 221)
	local rotation = GetCamRot(cam, 2)
	if rightAxisX ~= 0.0 or rightAxisY ~= 0.0 then
		new_z = rotation.z + rightAxisX*-1.0*(speed_ud)*(zoomvalue+0.1)
		new_x = math.max(math.min(20.0, rotation.x + rightAxisY*-1.0*(speed_lr)*(zoomvalue+0.1)), -89.5) 
		SetCamRot(cam, new_x, 0.0, new_z, 2)
	end
end

function HandleZoom(cam)
	if IsControlJustPressed(0,241) then fov = math.max(fov - zoomspeed, fov_min) end
	if IsControlJustPressed(0,242) then fov = math.min(fov + zoomspeed, fov_max) end
	local current_fov = GetCamFov(cam)
	if math.abs(fov-current_fov) < 0.1 then fov = current_fov end
	SetCamFov(cam, current_fov + (fov - current_fov)*0.05) 
end

function GetVehicleInView(cam)
	local coords = GetCamCoord(cam)
	local forward_vector = RotAnglesToVec(GetCamRot(cam, 2))
	local rayhandle = CastRayPointToPoint(coords, coords+(forward_vector*200.0), 10, GetVehiclePedIsIn(PlayerPedId()), 0)
	local _, _, _, _, entityHit = GetRaycastResult(rayhandle)
	if entityHit>0 and IsEntityAVehicle(entityHit) then
		return entityHit
	else
		return nil
	end
end

function RotAnglesToVec(rot) 
	local z = math.rad(rot.z)
	local x = math.rad(rot.x)
	local num = math.abs(math.cos(x))
	return vector3(-math.sin(z)*num, math.cos(z)*num, math.sin(x))
end

function GetVehicleDirection(vehicle)
	local heading = GetEntityHeading(vehicle) 
	heading = (heading + 360.0) % 360.0 
	if (heading >= 337.5 or heading < 22.5) then return "N"
	elseif (heading >= 22.5 and heading < 67.5) then return "NE"
	elseif (heading >= 67.5 and heading < 112.5) then return "E"
	elseif (heading >= 112.5 and heading < 157.5) then return "SE"
	elseif (heading >= 157.5 and heading < 202.5) then return "S"
	elseif (heading >= 202.5 and heading < 247.5) then return "SW"
	elseif (heading >= 247.5 and heading < 292.5) then return "W"
	elseif (heading >= 292.5 and heading < 337.5) then return "NW"
	end
    return "N"
end

function GetCameraDirection(cam)
    if not DoesCamExist(cam) then return "N" end
    local rot = GetCamRot(cam, 2)
    local heading = (rot.z + 360.0) % 360.0 -- Z-rotation is heading
    
	if (heading >= 337.5 or heading < 22.5) then return "N"
	elseif (heading >= 22.5 and heading < 67.5) then return "NE"
	elseif (heading >= 67.5 and heading < 112.5) then return "E"
	elseif (heading >= 112.5 and heading < 157.5) then return "SE"
	elseif (heading >= 157.5 and heading < 202.5) then return "S"
	elseif (heading >= 202.5 and heading < 247.5) then return "SW"
	elseif (heading >= 247.5 and heading < 292.5) then return "W"
	elseif (heading >= 292.5 and heading < 337.5) then return "NW"
	end
    return "N"
end

function GetVehicleRoadName(vehicle)
	if not DoesEntityExist(vehicle) then return "Unknown" end
	local coords = GetEntityCoords(vehicle)
	local streetHash, crossingHash = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
	local streetName = GetStreetNameFromHashKey(streetHash)
	local crossingName = GetStreetNameFromHashKey(crossingHash)
	if crossingName and crossingName ~= "" then return streetName .. " / " .. crossingName
	else return streetName end
end

function RenderVehicleInfo(vehicle)
	if DoesEntityExist(vehicle) then
		local direction = GetVehicleDirection(vehicle)
		local road = GetVehicleRoadName(vehicle)
		local model = GetEntityModel(vehicle)
		local displayName = GetDisplayNameFromVehicleModel(model)
		local vehname = GetLabelText(displayName)
		local licenseplate = GetVehicleNumberPlateText(vehicle)
		if vehname == "NULL" then vehname = displayName end
		
        local vehspeed = GetEntitySpeed(vehicle)
		if speed_measure == "MPH" then vehspeed = vehspeed*2.236936
		else vehspeed = vehspeed*3.6 end

		SetTextFont(0)
		SetTextProportional(1)
		SetTextScale(0.0, 0.3)
		SetTextColour(255, 255, 255, 255)
		SetTextDropshadow(0, 0, 0, 0, 255)
		SetTextEdge(1, 0, 0, 0, 255)
		SetTextDropShadow()
		SetTextOutline()
		SetTextJustification(1)
		SetTextEntry("STRING")
		AddTextComponentString("Direction: "..direction.." - "..road.."\nSpeed: " .. math.ceil(vehspeed) .. " " .. speed_measure .. "\nModel: " .. vehname .. " - Plate: " .. licenseplate)
		DrawText(0.42, 0.918)
	end
end

function GetCamTargetStreetName(cam)
	if not DoesCamExist(cam) then return "Unknown Road", 0.0 end
	local heli = GetVehiclePedIsIn(PlayerPedId(), false)
	local camCoords = GetCamCoord(cam)
	local forward = RotAnglesToVec(GetCamRot(cam, 2))
	local target = camCoords + forward * 1000.0
	local handle = StartExpensiveSynchronousShapeTestLosProbe(camCoords.x, camCoords.y, camCoords.z, target.x, target.y, target.z, -1, heli, 4)
	local _, hit, endCoords, _, _ = GetShapeTestResult(handle)
    
    if hit == 1 then
        local sHash, _ = GetStreetNameAtCoord(endCoords.x, endCoords.y, endCoords.z)
		local street = GetStreetNameFromHashKey(sHash) or "Unknown Road"
        local dist = #(GetEntityCoords(PlayerPedId()) - endCoords)
        return street, dist
    end
	return "Unknown Road", 0.0
end

-- OPTIMIZED STREET LABELS
local show3DLabels = false
local visibleStreetLabels = {}
local lastScanCoords = vector3(0,0,0)
local isScanning = false 

function DrawText3D(coords, text, scale)
    local onScreen, _x, _y = World3dToScreen2d(coords.x, coords.y, coords.z)
    if onScreen then
        SetTextScale(scale, scale)
        SetTextFont(0)
        SetTextProportional(1)
        SetTextColour(255, 255, 255, 255)
        SetTextDropshadow(0, 0, 0, 0, 255)
        SetTextEdge(2, 0, 0, 0, 150)
        SetTextDropShadow()
        SetTextOutline()
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x, _y)
    end
end

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000) -- Slow update for scanning (1 sec)
        if IsInHeliCam and show3DLabels and cam then
            local camCoords = GetCamCoord(cam)
            local forward = RotAnglesToVec(GetCamRot(cam, 2))
            local target = camCoords + (forward * 400.0) 
            
            -- Only rescan if moved significantly AND not currently scanning
            if #(target - lastScanCoords) > 40.0 and not isScanning then
                lastScanCoords = target
                isScanning = true -- Lock
                
                local foundLabels = {}
                local scanRadius = 150.0
                local step = 60.0 -- Increased step size for performance

                -- Async-like scanning with Wait
                Citizen.CreateThread(function()
                    for x = -scanRadius, scanRadius, step do 
                        for y = -scanRadius, scanRadius, step do
                            local scanPos = vector3(target.x + x, target.y + y, target.z)
                            local success, nodeCoords, _ = GetClosestVehicleNodeWithHeading(scanPos.x, scanPos.y, scanPos.z, 1, 3.0, 0)
                            
                            if success then
                                local sHash, cHash = GetStreetNameAtCoord(nodeCoords.x, nodeCoords.y, nodeCoords.z)
                                local sName = GetStreetNameFromHashKey(sHash)
                                local cName = GetStreetNameFromHashKey(cHash)
                                
                                if sName and sName ~= "" and sName ~= "Unknown Road" then
                                    local labelText = sName
                                    local labelScale = 0.18
                                    if cName and cName ~= "" then
                                        labelText = sName .. " / " .. cName
                                        labelScale = 0.20
                                    end

                                    local isDuplicate = false
                                    for _, v in pairs(foundLabels) do
                                        if v.name == labelText and #(v.coords - nodeCoords) < 70.0 then
                                            isDuplicate = true
                                            break
                                        end
                                    end
                                    
                                    if not isDuplicate then
                                        table.insert(foundLabels, {name = labelText, coords = nodeCoords, scale = labelScale})
                                    end
                                end
                            end
                            -- Prevent freezing by yielding every row
                            Citizen.Wait(0) 
                        end
                    end
                    visibleStreetLabels = foundLabels
                    isScanning = false -- Unlock
                end)
            end
        else
            if #visibleStreetLabels > 0 then visibleStreetLabels = {} end
        end
    end
end)

local lastStateUpdate = 0
function UpdateHeliState(heli, isActive, isManual, vector, radius, bright)
    if not DoesEntityExist(heli) then return end
    -- Debounce updates to prevent network spam (max 10 times/sec)
    if GetGameTimer() - lastStateUpdate < 50 then return end
    
    local state = Entity(heli).state
    
    -- Only update if data changed
    TriggerServerEvent('heli:updateSpotlight', VehToNet(heli), {
        active = isActive,
        manual = isManual,
        vector = vector,
        radius = radius,
        brightness = bright
    })
    
    lastStateUpdate = GetGameTimer()
end

-- RENDER REMOTE SPOTLIGHTS (OPTIMIZED)
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local drawnVehicles = {} -- Prevent duplicate drawing
        local players = GetActivePlayers()
        local myPed = PlayerPedId()
        local myVeh = GetVehiclePedIsIn(myPed, false)
        
        for i = 1, #players do
            local ped = GetPlayerPed(players[i])
            -- Only check if they are in a vehicle and NOT us
            if ped ~= myPed and IsPedInAnyVehicle(ped, false) then
                local veh = GetVehiclePedIsIn(ped, false)
                
                -- LOGIC FIX: 
                -- 1. Prevent duplicate drawing (drawnVehicles check)
                -- 2. If this is MY vehicle (veh == myVeh) AND I am using the camera (IsInHeliCam), 
                --    SKIP drawing the state bag version. I draw it locally in the main loop.
                local isMyVeh = (veh == myVeh) and (myVeh ~= 0)
                local shouldSkip = isMyVeh and IsInHeliCam

                if DoesEntityExist(veh) and not drawnVehicles[veh] and not shouldSkip then
                    drawnVehicles[veh] = true
                    local state = Entity(veh).state.heliSpotlight
                    if state and state.active then
                        local vehCoords = GetEntityCoords(veh)
                        local spotOffset = vehCoords + vector3(0.0, 0.0, -1.5)
                        local direction = state.vector
                        if direction then
                            DrawSpotLight(spotOffset, direction, 255, 255, 255, 800.0, 10.0, state.brightness or 1.0, state.radius or 4.0, 1.0, 1.0)
                        end
                    end
                end
            end
        end
    end
end)

local streetNameTimer = 0
local camStreetName = "Unknown Road"
local camStreetDist = 0.0
local _cachedHudText = ""

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        local lPed = PlayerPedId()

        if LocalPlayer.state.factionCategory == 'police' and not IsEntityDead(lPed) then
            if IsPlayerInPolmav() then
                sleep = 5 
                local heli = GetVehiclePedIsIn(lPed)

                -- TOGGLE CAM
                if actions.toggle_helicam then
                    actions.toggle_helicam = false
                    if IsHeliHighEnough(heli) then
                        IsInHeliCam = not IsInHeliCam
                        PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                        
                        if IsInHeliCam then
                            SetTimecycleModifier("heliGunCam")
                            SetTimecycleModifierStrength(0.3)
                            scaleform = RequestScaleformMovie("HELI_CAM")
                            while not HasScaleformMovieLoaded(scaleform) do Citizen.Wait(0) end
                            cam = CreateCam("DEFAULT_SCRIPTED_FLY_CAMERA", true)
                            AttachCamToEntity(cam, heli, 0.0, 0.0, -1.5, true)
                            SetCamRot(cam, 0.0, 0.0, GetEntityHeading(heli))
                            SetCamFov(cam, fov)
                            RenderScriptCams(true, false, 0, 1, 0)
                            PushScaleformMovieFunction(scaleform, "SET_CAM_LOGO")
                            PushScaleformMovieFunctionParameterInt(0)
                            PopScaleformMovieFunctionVoid()
                            target_vehicle = nil
                        end
                    end
                end

                if IsInHeliCam then
                    -- Exit conditions
                    if not IsPlayerInPolmav() or not IsHeliHighEnough(heli) then
                        IsInHeliCam = false
                    end

                    -- Vision
                    if actions.toggle_vision then
                        actions.toggle_vision = false
                        PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                        ChangeVision()
                    end

                    -- Spotlight Toggle
                    if actions.toggle_spotlight then
                        actions.toggle_spotlight = false
                        PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                        
                        if tracking_spotlight then
                            tracking_spotlight = false
                            manual_spotlight = true
                        elseif manual_spotlight then
                            manual_spotlight = false
                        else
                            manual_spotlight = true
                        end
                    end

                    -- Spotlight Adjustments
                    if actions.light_up and brightness < 10.0 then brightness = brightness + 0.5 end
                    if actions.light_down and brightness > 1.0 then brightness = brightness - 0.5 end
                    if actions.radius_up and spotradius < 10.0 then spotradius = spotradius + 0.5 end
                    if actions.radius_down and spotradius > 4.0 then spotradius = spotradius - 0.5 end

                    -- HUD
                    if actions.toggle_display then
                        actions.toggle_display = false
                        isCameraHudVisible = not isCameraHudVisible
                    end

                    -- Labels
                    if actions.toggle_streetlabels then
                        actions.toggle_streetlabels = false
                        show3DLabels = not show3DLabels
                        PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                    end
                    
                    if show3DLabels then
                        for _, label in pairs(visibleStreetLabels) do
                            DrawText3D(label.coords, label.name, label.scale)
                        end
                    end

                    -- LOGIC: LOCK ON & TRACKING
                    if target_vehicle then
                        if DoesEntityExist(target_vehicle) then
                            PointCamAtEntity(cam, target_vehicle, 0.0, 0.0, 0.0, true)
                            RenderVehicleInfo(target_vehicle)

                            -- LOS Check
                            local hasLos = HasEntityClearLosToEntity(heli, target_vehicle, 17)
                            if not hasLos then
                                if losLostTimer == 0 then losLostTimer = GetGameTimer() end
                                local remainingTime = math.max(0, 2000 - (GetGameTimer() - losLostTimer)) / 1000.0
                                SetTextFont(4); SetTextScale(0.55, 0.55); SetTextColour(255, 0, 0, 255); SetTextEntry("STRING")
                                AddTextComponentString(string.format("~r~WARNING: LINE OF SIGHT LOST: %.1fs", remainingTime))
                                DrawText(0.5, 0.6)
                            else
                                losLostTimer = 0
                            end

                            -- Lost target or manual unlock
                            local unlock = losLostTimer ~= 0 and (GetGameTimer() - losLostTimer) > 2000
                            local target_distance = #(GetEntityCoords(heli) - GetEntityCoords(target_vehicle))
                            
                            if actions.toggle_lock_on or target_distance > maxtargetdistance or unlock then
                                PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                                target_vehicle = nil
                                tracking_spotlight = false
                                losLostTimer = 0
                                -- Reset cam rotation to current to prevent snapping
                                local rot = GetCamRot(cam, 2)
                                local fov_val = GetCamFov(cam)
                                DestroyCam(cam, false)
                                cam = CreateCam("DEFAULT_SCRIPTED_FLY_CAMERA", true)
                                AttachCamToEntity(cam, heli, 0.0, 0.0, -1.5, true)
                                SetCamRot(cam, rot, 2)
                                SetCamFov(cam, fov_val)
                                RenderScriptCams(true, false, 0, 1, 0)
                            end
                        else
                            target_vehicle = nil -- Entity invalid
                        end
                    else
                        -- Manual Look
                        local zoomvalue = (1.0 / (fov_max - fov_min)) * (fov - fov_min)
                        CheckInputRotation(cam, zoomvalue)
                        local vehicle_detected = GetVehicleInView(cam)
                        
                        if DoesEntityExist(vehicle_detected) then
                            RenderVehicleInfo(vehicle_detected)
                            if actions.toggle_lock_on then
                                PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                                target_vehicle = vehicle_detected
                                if manual_spotlight then
                                    tracking_spotlight = true 
                                    manual_spotlight = false
                                end
                            end
                        end
                    end
                    actions.toggle_lock_on = false 

                    -- CROSSHAIR INFO (Street & Dist)
                    if (GetGameTimer() - streetNameTimer) > 500 then
                        camStreetName, camStreetDist = GetCamTargetStreetName(cam)
                        
                        local displayDirection = ""
                        if target_vehicle and DoesEntityExist(target_vehicle) then
                            displayDirection = GetVehicleDirection(target_vehicle)
                        else
                            displayDirection = GetCameraDirection(cam)
                        end
                        
                        _cachedHudText = string.format("Camera: %s (%s)\nDist: %.2f m", camStreetName, displayDirection, camStreetDist)

                        streetNameTimer = GetGameTimer()
                    end
                    
                    if isCameraHudVisible and camStreetName ~= "Unknown Road" and _cachedHudText ~= "" then
                        SetTextFont(0); SetTextScale(0.35, 0.35); SetTextOutline(); SetTextCentre(true); SetTextEntry("STRING")
                        AddTextComponentString(_cachedHudText)
                        DrawText(0.50, 0.50)
                    end

                    HandleZoom(cam)
                    HideHUDThisFrame()
                    
                    -- Scaleform
                    local zoomvalue = (1.0 / (fov_max - fov_min)) * (fov - fov_min)
                    PushScaleformMovieFunction(scaleform, "SET_ALT_FOV_HEADING")
                    PushScaleformMovieFunctionParameterFloat(GetEntityCoords(heli).z)
                    PushScaleformMovieFunctionParameterFloat(zoomvalue)
                    PushScaleformMovieFunctionParameterFloat(GetCamRot(cam, 2).z)
                    PopScaleformMovieFunctionVoid()
                    DrawScaleformMovieFullscreen(scaleform, 255, 255, 255, 255)

                    -- SPOTLIGHT CALCULATION
                    local spotVector = nil
                    if tracking_spotlight and target_vehicle then
                        spotVector = GetEntityCoords(target_vehicle) - GetEntityCoords(heli)
                    elseif manual_spotlight then
                        local rotation = GetCamRot(cam, 2)
                        spotVector = RotAnglesToVec(rotation)
                    end

                    -- SYNC & DRAW LOCAL
                    if spotVector then
                        DrawSpotLight(GetCamCoord(cam), spotVector, 255, 255, 255, 800.0, 10.0, brightness, spotradius, 1.0, 1.0)
                        UpdateHeliState(heli, true, manual_spotlight, spotVector, spotradius, brightness)
                    else
                        UpdateHeliState(heli, false, false, nil, 1.0, 1.0)
                    end

                else 
                    -- NOT IN CAM (Pilot view)
                    if actions.toggle_rappel then
                        actions.toggle_rappel = false
                        if GetPedInVehicleSeat(heli, 1) == lPed or GetPedInVehicleSeat(heli, 2) == lPed then
                            PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                            TaskRappelFromHeli(lPed, 1)
                        else
                            SetNotificationTextEntry("STRING"); AddTextComponentString("~r~Can't rappel from this seat"); DrawNotification(false, false)
                        end
                    end

                    -- Cleanup state if we just exited
                    if cam ~= nil then
                        ClearTimecycleModifier()
                        fov = (fov_max + fov_min) * 0.5
                        RenderScriptCams(false, false, 0, true, false)
                        if scaleform ~= 0 then SetScaleformMovieAsNoLongerNeeded(scaleform) end
                        if cam ~= nil then DestroyCam(cam, false) end
                        SetNightvision(false)
                        SetSeethrough(false)
                        cam = nil
                        scaleform = 0
                        
                        -- Turn off spotlight state
                        UpdateHeliState(heli, false, false, nil, 1.0, 1.0)
                    end
                end
            else
                -- Not in Polmav
                if IsInHeliCam then IsInHeliCam = false end 
            end
        end
        Citizen.Wait(sleep)
    end
end)
