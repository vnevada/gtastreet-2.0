local fov_max = PoliceCfg.HeliCam.FOVMax
local fov_min = PoliceCfg.HeliCam.FOVMin
local zoomspeed = PoliceCfg.HeliCam.ZoomSpeed
local speed_lr = PoliceCfg.HeliCam.SpeedLR
local speed_ud = PoliceCfg.HeliCam.SpeedUD
local maxtargetdistance = PoliceCfg.HeliCam.MaxTargetDist 
local maxstreetdistance = PoliceCfg.HeliCam.MaxStreetDetect 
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
    local endCoords = coords + (forward_vector * 400.0)
	local rayhandle = StartShapeTestCapsule(coords.x, coords.y, coords.z, endCoords.x, endCoords.y, endCoords.z, 1.0, 10, GetVehiclePedIsIn(PlayerPedId()), 7)
	local _, hit, _, _, entityHit = GetShapeTestResult(rayhandle)
	if hit > 0 and entityHit > 0 and IsEntityAVehicle(entityHit) then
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

function GetVehicleRoadName(vehicle)
	if not DoesEntityExist(vehicle) then return "Unknown" end
	local coords = GetEntityCoords(vehicle)
	local streetHash, crossingHash = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
	local streetName = GetStreetNameFromHashKey(streetHash)
	local crossingName = GetStreetNameFromHashKey(crossingHash)
	if crossingName and crossingName ~= "" then return streetName .. " / " .. crossingName
	else return streetName end
end

function GetVehicleInfoData(vehicle)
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

        return {
            model = vehname,
            plate = licenseplate,
            speed = math.ceil(vehspeed) .. " " .. speed_measure,
            road = road,
            dir = direction
        }
	end
    return nil
end

function GetCamTargetStreetName(cam)
	if not DoesCamExist(cam) then return "", 0.0 end
	local heli = GetVehiclePedIsIn(PlayerPedId(), false)
	local camCoords = GetCamCoord(cam)
	local forward = RotAnglesToVec(GetCamRot(cam, 2))
	local target = camCoords + forward * maxstreetdistance
	local handle = StartExpensiveSynchronousShapeTestLosProbe(camCoords.x, camCoords.y, camCoords.z, target.x, target.y, target.z, -1, heli, 4)
	local _, hit, endCoords, _, _ = GetShapeTestResult(handle)
    
    if hit == 1 then
        local sHash, _ = GetStreetNameAtCoord(endCoords.x, endCoords.y, endCoords.z)
		local street = GetStreetNameFromHashKey(sHash) or ""
        local dist = #(GetEntityCoords(PlayerPedId()) - endCoords)
        return street, dist
    end
	return "", 0.0
end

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
        Citizen.Wait(1000) 
        if IsInHeliCam and show3DLabels and cam then
            local camCoords = GetCamCoord(cam)
            local forward = RotAnglesToVec(GetCamRot(cam, 2))
            local target = camCoords + (forward * 400.0) 
            
            if #(target - lastScanCoords) > 40.0 and not isScanning then
                lastScanCoords = target
                isScanning = true 
                
                local foundLabels = {}
                local scanRadius = 150.0
                local step = 60.0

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
                            Citizen.Wait(0) 
                        end
                    end
                    visibleStreetLabels = foundLabels
                    isScanning = false 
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
    if GetGameTimer() - lastStateUpdate < 50 then return end
    
    local state = Entity(heli).state
    TriggerServerEvent('heli:updateSpotlight', VehToNet(heli), {
        active = isActive,
        manual = isManual,
        vector = vector,
        radius = radius,
        brightness = bright
    })
    lastStateUpdate = GetGameTimer()
end

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local drawnVehicles = {} 
        local players = GetActivePlayers()
        local myPed = PlayerPedId()
        local myPos = GetEntityCoords(myPed)
        local myVeh = GetVehiclePedIsIn(myPed, false)
        
        for i = 1, #players do
            local ped = GetPlayerPed(players[i])
            if ped ~= myPed then
                local pedPos = GetEntityCoords(ped)
                if #(myPos - pedPos) < 800.0 then
                    if IsPedInAnyVehicle(ped, false) then
                        local veh = GetVehiclePedIsIn(ped, false)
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
        end
    end
end)

local streetNameTimer = 0
local camStreetName = ""
local camStreetDist = 0.0
local vehicleDetectTimer = 0
local nuiUpdateTimer = 0

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        local lPed = PlayerPedId()

        if LocalPlayer.state.factionCategory == 'police' and not IsEntityDead(lPed) then
            if IsPlayerInPolmav() then
                sleep = 5 
                local heli = GetVehiclePedIsIn(lPed)

                if actions.toggle_helicam then
                    actions.toggle_helicam = false
                    if IsHeliHighEnough(heli) then
                        IsInHeliCam = not IsInHeliCam
                        PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                        
                        if IsInHeliCam then
                            SetTimecycleModifier("heliGunCam")
                            SetTimecycleModifierStrength(0.3)
                            cam = CreateCam("DEFAULT_SCRIPTED_FLY_CAMERA", true)
                            AttachCamToEntity(cam, heli, 0.0, 0.0, -1.5, true)
                            SetCamRot(cam, 0.0, 0.0, GetEntityHeading(heli))
                            SetCamFov(cam, fov)
                            RenderScriptCams(true, false, 0, 1, 0)
                            target_vehicle = nil
                            
                            SendNUIMessage({type = "ui", display = true})
                        else
                            SendNUIMessage({type = "ui", display = false})
                        end
                    end
                end

                if IsInHeliCam then
                    if not IsPlayerInPolmav() or not IsHeliHighEnough(heli) then
                        IsInHeliCam = false
                        SendNUIMessage({type = "ui", display = false})
                    end

                    if actions.toggle_vision then
                        actions.toggle_vision = false
                        PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                        ChangeVision()
                    end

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

                    if actions.light_up and brightness < 10.0 then brightness = brightness + 0.5 end
                    if actions.light_down and brightness > 1.0 then brightness = brightness - 0.5 end
                    if actions.radius_up and spotradius < 10.0 then spotradius = spotradius + 0.5 end
                    if actions.radius_down and spotradius > 4.0 then spotradius = spotradius - 0.5 end

                    if actions.toggle_display then
                        actions.toggle_display = false
                        isCameraHudVisible = not isCameraHudVisible
                        SendNUIMessage({type = "ui", display = isCameraHudVisible})
                    end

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

                    local targetData = nil
                    local isLockPressed = actions.toggle_lock_on
                    local lostSight = false
                    actions.toggle_lock_on = false 

                    if target_vehicle then
                        if DoesEntityExist(target_vehicle) then
                            PointCamAtEntity(cam, target_vehicle, 0.0, 0.0, 0.0, true)
                            targetData = GetVehicleInfoData(target_vehicle)

                            local hasLos = HasEntityClearLosToEntity(heli, target_vehicle, 17)
                            if not hasLos then
                                if losLostTimer == 0 then losLostTimer = GetGameTimer() end
                                lostSight = true
                            else
                                losLostTimer = 0
                            end

                            local unlock = losLostTimer ~= 0 and (GetGameTimer() - losLostTimer) > 2000
                            local target_distance = #(GetEntityCoords(heli) - GetEntityCoords(target_vehicle))
                            
                            if isLockPressed or (target_distance > maxtargetdistance) or unlock then
                                PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                                target_vehicle = nil
                                tracking_spotlight = false
                                losLostTimer = 0
                                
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
                            target_vehicle = nil 
                        end
                    else
                        local zoomvalue = (1.0 / (fov_max - fov_min)) * (fov - fov_min)
                        CheckInputRotation(cam, zoomvalue)

                        local vehicle_detected = nil
                        if GetGameTimer() - vehicleDetectTimer > 10 then
                            vehicle_detected = GetVehicleInView(cam)
                            vehicleDetectTimer = GetGameTimer()
                        end
                        
                        if DoesEntityExist(vehicle_detected) then
                            targetData = GetVehicleInfoData(vehicle_detected)
                            local detected_dist = #(GetEntityCoords(heli) - GetEntityCoords(vehicle_detected))

                            if isLockPressed then
                                if detected_dist <= maxtargetdistance then
                                    PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                                    target_vehicle = vehicle_detected
                                    if manual_spotlight then
                                        tracking_spotlight = true 
                                        manual_spotlight = false
                                    end
                                end
                            end
                        end
                    end

                    if GetGameTimer() - nuiUpdateTimer > 50 then
                        if targetData then
                            targetData.type = "target"
                            targetData.active = true
                            targetData.isLocked = (target_vehicle ~= nil)
                            targetData.lostSight = lostSight
                            SendNUIMessage(targetData)
                        else
                            SendNUIMessage({type = "target", active = false})
                        end

                        if (GetGameTimer() - streetNameTimer) > 500 then
                            camStreetName, camStreetDist = GetCamTargetStreetName(cam)
                            streetNameTimer = GetGameTimer()
                        end
                        
                        local zoomPct = 100 * (1.0 - (fov - fov_min) / (fov_max - fov_min))
                        local hSpeed = GetEntitySpeed(heli)
                        if speed_measure == "MPH" then hSpeed = hSpeed * 2.236936 else hSpeed = hSpeed * 3.6 end
                        
                        local camRot = GetCamRot(cam, 2)
                        local camHeading = (camRot.z + 360.0) % 360.0

                        SendNUIMessage({
                            type = "update",
                            street = camStreetName,
                            zoom = zoomPct,
                            visionState = vision_state,
                            heliSpeed = math.ceil(hSpeed),
                            heliAlt = math.ceil(GetEntityCoords(heli).z * 3.28084),
                            heliHeading = GetEntityHeading(heli),
                            camHeading = camHeading,
                            
                            spotlightActive = (manual_spotlight or tracking_spotlight),
                            brightness = brightness,
                            radius = spotradius,
                            
                            show3DLabels = show3DLabels
                        })
                        
                        SendNUIMessage({type = "pilot_ui", display = false})
                        nuiUpdateTimer = GetGameTimer()
                    end

                    HandleZoom(cam)
                    HideHUDThisFrame()
                    
                    local spotVector = nil
                    if tracking_spotlight and target_vehicle then
                        spotVector = GetEntityCoords(target_vehicle) - GetEntityCoords(heli)
                    elseif manual_spotlight then
                        local rotation = GetCamRot(cam, 2)
                        spotVector = RotAnglesToVec(rotation)
                    end

                    if spotVector then
                        DrawSpotLight(GetCamCoord(cam), spotVector, 255, 255, 255, 800.0, 10.0, brightness, spotradius, 1.0, 1.0)
                        UpdateHeliState(heli, true, manual_spotlight, spotVector, spotradius, brightness)
                    else
                        UpdateHeliState(heli, false, false, nil, 1.0, 1.0)
                    end

                else 
                    
                    if GetGameTimer() - nuiUpdateTimer > 50 then
                        if GetPedInVehicleSeat(heli, -1) == lPed then
                            local hSpeed = GetEntitySpeed(heli)
                            if speed_measure == "MPH" then hSpeed = hSpeed * 2.236936 else hSpeed = hSpeed * 3.6 end
                            
                            SendNUIMessage({
                                type = "pilot_update",
                                speed = math.ceil(hSpeed),
                                alt = math.ceil(GetEntityCoords(heli).z * 3.28084),
                                heading = GetEntityHeading(heli)
                            })
                            SendNUIMessage({type = "pilot_ui", display = true})
                        else
                            SendNUIMessage({type = "pilot_ui", display = false})
                        end
                        nuiUpdateTimer = GetGameTimer()
                    end

                    if actions.toggle_rappel then
                        actions.toggle_rappel = false
                        if GetPedInVehicleSeat(heli, 1) == lPed or GetPedInVehicleSeat(heli, 2) == lPed then
                            PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                            TaskRappelFromHeli(lPed, 1)
                        end
                    end

                    if cam ~= nil then
                        ClearTimecycleModifier()
                        fov = (fov_max + fov_min) * 0.5
                        RenderScriptCams(false, false, 0, true, false)
                        if cam ~= nil then DestroyCam(cam, false) end
                        SetNightvision(false)
                        SetSeethrough(false)
                        cam = nil
                        UpdateHeliState(heli, false, false, nil, 1.0, 1.0)
                        SendNUIMessage({type = "ui", display = false})
                    end
                end
            else
                if IsInHeliCam then 
                    IsInHeliCam = false 
                    SendNUIMessage({type = "ui", display = false})
                end
                if GetGameTimer() - nuiUpdateTimer > 1000 then 
                    SendNUIMessage({type = "pilot_ui", display = false})
                    nuiUpdateTimer = GetGameTimer()
                end
            end
        end
        Citizen.Wait(sleep)
    end
end)