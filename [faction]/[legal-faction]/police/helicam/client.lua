





local fov_max           = PoliceCfg.HeliCam.FOVMax
local fov_min           = PoliceCfg.HeliCam.FOVMin
local zoomspeed         = PoliceCfg.HeliCam.ZoomSpeed
local speed_lr          = PoliceCfg.HeliCam.SpeedLR
local speed_ud          = PoliceCfg.HeliCam.SpeedUD
local maxtargetdistance = PoliceCfg.HeliCam.MaxTargetDist
local brightness        = PoliceCfg.HeliCam.Brightness
local spotradius        = PoliceCfg.HeliCam.SpotRadius
local speed_measure     = PoliceCfg.HeliCam.SpeedMeasure

heli = {
    "polmav",
    "as350",
}


local IsInHeliCam = false
local Fspotlight_state = false
local pause_Tspotlight = false
local target_vehicle = nil
local manual_spotlight = false
local tracking_spotlight = false
local isCameraHudVisible = true 
local fov = (fov_max + fov_min) * 0.5
local vision_state = 0 
local cam = nil
local scaleform = 0
local losLostTimer = 0
local Mspotlight_toggle = false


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
    register_mapping('light_up', 'HeliCam: Spotlight Brightness +', 'PAGEUP')
    register_mapping('light_down', 'HeliCam: Spotlight Brightness -', 'PAGEDOWN')
    register_mapping('radius_up', 'HeliCam: Spotlight Radius +', 'UP')
    register_mapping('radius_down', 'HeliCam: Spotlight Radius -', 'DOWN')
end)



function IsPlayerInPolmav()
	local lPed = GetPlayerPed(-1)
	local vehicle = GetVehiclePedIsIn(lPed)
	for i = 1,#heli do
		if IsVehicleModel(vehicle, GetHashKey(heli[i])) then
			return true
		end
	end
    return false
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
	if IsControlJustPressed(0,241) then 
		fov = math.max(fov - zoomspeed, fov_min)
	end
	if IsControlJustPressed(0,242) then
		fov = math.min(fov + zoomspeed, fov_max) 
	end
	local current_fov = GetCamFov(cam)
	if math.abs(fov-current_fov) < 0.1 then 
		fov = current_fov
	end
	SetCamFov(cam, current_fov + (fov - current_fov)*0.05) 
end

function GetVehicleInView(cam)
	local coords = GetCamCoord(cam)
	local forward_vector = RotAnglesToVec(GetCamRot(cam, 2))
	local rayhandle = CastRayPointToPoint(coords, coords+(forward_vector*200.0), 10, GetVehiclePedIsIn(GetPlayerPed(-1)), 0)
	local _, _, _, _, entityHit = GetRaycastResult(rayhandle)
	if entityHit>0 and IsEntityAVehicle(entityHit) then
		return entityHit
	else
		return nil
	end
end

function RenderVehicleInfo(vehicle)
	if DoesEntityExist(vehicle) then
		local direction = GetVehicleDirection(vehicle)
		local road = GetVehicleRoadName(vehicle)
		
		local model = GetEntityModel(vehicle)
		local displayName = GetDisplayNameFromVehicleModel(model)
		local vehname = GetLabelText(displayName)
		local licenseplate = GetVehicleNumberPlateText(vehicle)
		
		if vehname == "NULL" then
			vehname = displayName
		end

		if speed_measure == "MPH" then
			vehspeed = GetEntitySpeed(vehicle)*2.236936
		else
			vehspeed = GetEntitySpeed(vehicle)*3.6
		end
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

function RotAnglesToVec(rot) 
	local z = math.rad(rot.z)
	local x = math.rad(rot.x)
	local num = math.abs(math.cos(x))
	return vector3(-math.sin(z)*num, math.cos(z)*num, math.sin(x))
end

local entityEnumerator = {
  __gc = function(enum)
	if enum.destructor and enum.handle then
	  enum.destructor(enum.handle)
	end
	enum.destructor = nil
	enum.handle = nil
  end
}

local function EnumerateEntities(initFunc, moveFunc, disposeFunc)
  return coroutine.wrap(function()
	local iter, id = initFunc()
	if not id or id == 0 then
	  disposeFunc(iter)
	  return
	end
	
	local enum = {handle = iter, destructor = disposeFunc}
	setmetatable(enum, entityEnumerator)
	
	local next = true
	repeat
	  coroutine.yield(id)
	  next, id = moveFunc(iter)
	until not next
	
	enum.destructor, enum.handle = nil, nil
	disposeFunc(iter)
  end)
end

function EnumerateVehicles()
  return EnumerateEntities(FindFirstVehicle, FindNextVehicle, EndFindVehicle)
end

function FindVehicleByPlate(plate) 
	for vehicle in EnumerateVehicles() do
		if GetVehicleNumberPlateText(vehicle) == plate then
			return vehicle
		end
	end
end

function GetVehicleDirection(vehicle)
	if not vehicle or vehicle == 0 then
		vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
		if vehicle == 0 then return nil end
	end

	local heading = GetEntityHeading(vehicle) 
	heading = (heading + 360.0) % 360.0 

	if (heading >= 337.5 or heading < 22.5) then
		return "N"
	elseif (heading >= 22.5 and heading < 67.5) then
		return "NE"
	elseif (heading >= 67.5 and heading < 112.5) then
		return "E"
	elseif (heading >= 112.5 and heading < 157.5) then
		return "SE"
	elseif (heading >= 157.5 and heading < 202.5) then
		return "S"
	elseif (heading >= 202.5 and heading < 247.5) then
		return "SW"
	elseif (heading >= 247.5 and heading < 292.5) then
		return "W"
	elseif (heading >= 292.5 and heading < 337.5) then
		return "NW"
	end
end

function GetVehicleRoadName(vehicle)
	if not DoesEntityExist(vehicle) then return nil end

	local coords = GetEntityCoords(vehicle)
	local streetHash, crossingHash = GetStreetNameAtCoord(coords.x, coords.y, coords.z)

	local streetName = GetStreetNameFromHashKey(streetHash)
	local crossingName = GetStreetNameFromHashKey(crossingHash)

	if crossingName and crossingName ~= "" then
		return streetName .. " / " .. crossingName
	else
		return streetName
	end
end

function GetCamTargetStreetName(cam)
	if not DoesCamExist(cam) then return nil, "Unknown Road", nil end

	local heli = GetVehiclePedIsIn(PlayerPedId(), false)
	local camCoords = GetCamCoord(cam)
	camCoords = vector3(camCoords.x, camCoords.y, camCoords.z - 2.0)

	local forward = RotAnglesToVec(GetCamRot(cam, 2))
	local target = camCoords + forward * 1000.0

	local start = camCoords + forward * 2.5
	local handle = StartExpensiveSynchronousShapeTestLosProbe(
		start.x, start.y, start.z,
		target.x, target.y, target.z,
		-1, heli, 4
	)

	local _, hit, endCoords, _, entityHit = GetShapeTestResult(handle)

	if hit == 1 then
		local groundCoords = vector3(endCoords.x, endCoords.y, endCoords.z - 1.0)
		local streetHash, crossingHash = GetStreetNameAtCoord(groundCoords.x, groundCoords.y, groundCoords.z)
		local street = GetStreetNameFromHashKey(streetHash)
		local crossing = GetStreetNameFromHashKey(crossingHash)

		if (street == nil or street == "") then
			local success, nodeCoords, heading = GetClosestVehicleNodeWithHeading(groundCoords.x, groundCoords.y, groundCoords.z, 1, 3.0, 0)
			if success then
				local nodeStreetHash = GetStreetNameAtCoord(nodeCoords.x, nodeCoords.y, nodeCoords.z)
				street = GetStreetNameFromHashKey(nodeStreetHash)
				endCoords = nodeCoords
			else
				street = "Unknown Road"
			end
		end
		
		if (street == nil or street == "") then
			street = "Unknown Road"
		end

		local pedCoords = GetEntityCoords(PlayerPedId())
		local dist = #(pedCoords - endCoords)

		return endCoords, (crossing ~= "" and (street .. " / " .. crossing) or street), dist
	end

	return nil, "Unknown Road", nil
end



Citizen.CreateThread(function() 
	while true do
		Citizen.Wait(100)
		if NetworkIsSessionStarted() then
			DecorRegister("SpotvectorX", 3)
			DecorRegister("SpotvectorY", 3)
			DecorRegister("SpotvectorZ", 3)
			DecorRegister("Target", 3)
			return
		end
	end
end)

Citizen.CreateThread(function()
    local streetNameTimer = 0
    local camStreetName = "Unknown Road"
    local camStreetDist = 0.0
    local locked_on_vehicle = nil

    while true do
        local sleep = 1000
        local lPed = GetPlayerPed(-1)

        if LocalPlayer.state.factionCategory == 'police' and not IsEntityDead(lPed) then
            if IsPlayerInPolmav() then
                sleep = 5 
                local heli = GetVehiclePedIsIn(lPed)

                
                if actions.toggle_helicam then
                    actions.toggle_helicam = false
                    if IsHeliHighEnough(heli) then
                        IsInHeliCam = not IsInHeliCam
                        PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                        Citizen.Wait(100) 
                        if IsInHeliCam then
                            
                            SetTimecycleModifier("heliGunCam")
                            SetTimecycleModifierStrength(0.3)
                            scaleform = RequestScaleformMovie("HELI_CAM")
                            while not HasScaleformMovieLoaded(scaleform) do Citizen.Wait(10) end
                            cam = CreateCam("DEFAULT_SCRIPTED_FLY_CAMERA", true)
                            AttachCamToEntity(cam, heli, 0.0, 0.0, -1.5, true)
                            SetCamRot(cam, 0.0, 0.0, GetEntityHeading(heli))
                            SetCamFov(cam, fov)
                            RenderScriptCams(true, false, 0, 1, 0)
                            PushScaleformMovieFunction(scaleform, "SET_CAM_LOGO")
                            PushScaleformMovieFunctionParameterInt(0)
                            PopScaleformMovieFunctionVoid()
                            locked_on_vehicle = nil
                        end
                    end
                end

                if IsInHeliCam then
                    
                    if not IsPlayerInPolmav() or not IsHeliHighEnough(heli) then
                        IsInHeliCam = false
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
                            pause_Tspotlight = true
                            TriggerServerEvent("heli:pause.tracking.spotlight", pause_Tspotlight)
                            manual_spotlight = not manual_spotlight
                            if manual_spotlight then TriggerServerEvent("heli:manual.spotlight") else TriggerServerEvent("heli:manual.spotlight.toggle") end
                        elseif Fspotlight_state then
                            Fspotlight_state = false
                            TriggerServerEvent("heli:forward.spotlight", Fspotlight_state)
                            manual_spotlight = not manual_spotlight
                            if manual_spotlight then TriggerServerEvent("heli:manual.spotlight") else TriggerServerEvent("heli:manual.spotlight.toggle") end
                        else
                            manual_spotlight = not manual_spotlight
                            if manual_spotlight then TriggerServerEvent("heli:manual.spotlight") else TriggerServerEvent("heli:manual.spotlight.toggle") end
                        end
                    end
                    if actions.light_up then TriggerServerEvent("heli:light.up") end
                    if actions.light_down then TriggerServerEvent("heli:light.down") end
                    if actions.radius_up then TriggerServerEvent("heli:radius.up") end
                    if actions.radius_down then TriggerServerEvent("heli:radius.down") end

                    
                    if actions.toggle_display then
                        actions.toggle_display = false
                        isCameraHudVisible = not isCameraHudVisible
                    end

                    
                    if locked_on_vehicle then
                        if DoesEntityExist(locked_on_vehicle) then
                            PointCamAtEntity(cam, locked_on_vehicle, 0.0, 0.0, 0.0, true)
                            RenderVehicleInfo(locked_on_vehicle)

                            local hasLos = HasEntityClearLosToEntity(heli, locked_on_vehicle, 17)
                            if not hasLos then
                                if losLostTimer == 0 then losLostTimer = GetGameTimer() end
                                
                                local remainingTime = math.max(0, 2000 - (GetGameTimer() - losLostTimer)) / 1000.0
                                local warningText = string.format("~r~WARNING: LINE OF SIGHT LOST: %.1fs", remainingTime)
                                
                                PlaySoundFrontend(-1, "Beep_Red", "DLC_HEIST_HACKING_SNAKE_SOUNDS", true)
                                SetTextFont(4)
                                SetTextScale(0.55, 0.55)
                                SetTextColour(255, 0, 0, 255)
                                SetTextJustification(1)
                                SetTextEntry("STRING")
                                AddTextComponentString(warningText)
                                DrawText(0.5, 0.6)
                            else
                                losLostTimer = 0
                            end

                            local unlock = losLostTimer ~= 0 and (GetGameTimer() - losLostTimer) > 2000

                            local target_distance = GetDistanceBetweenCoords(GetEntityCoords(heli), GetEntityCoords(locked_on_vehicle), false)
                            if actions.toggle_lock_on or target_distance > maxtargetdistance or unlock then
                                losLostTimer = 0
                                PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                                DecorRemove(target_vehicle, "Target")
                                if tracking_spotlight then
                                    TriggerServerEvent("heli:tracking.spotlight.toggle")
                                    tracking_spotlight = false
                                end
                                target_vehicle = nil
                                locked_on_vehicle = nil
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
                            locked_on_vehicle = nil
                            target_vehicle = nil
                        end
                    else
                        local zoomvalue = (1.0 / (fov_max - fov_min)) * (fov - fov_min)
                        CheckInputRotation(cam, zoomvalue)
                        local vehicle_detected = GetVehicleInView(cam)
                        if DoesEntityExist(vehicle_detected) then
                            RenderVehicleInfo(vehicle_detected)
                            if actions.toggle_lock_on then
                                PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                                locked_on_vehicle = vehicle_detected
                                if target_vehicle then DecorRemove(target_vehicle, "Target") end
                                target_vehicle = vehicle_detected
                                NetworkRequestControlOfEntity(target_vehicle)
                                local target_netID = VehToNet(target_vehicle)
                                SetNetworkIdCanMigrate(target_netID, true)
                                DecorSetInt(locked_on_vehicle, "Target", 2)
                                if tracking_spotlight then
                                    TriggerServerEvent("heli:tracking.spotlight.toggle")
                                    if not pause_Tspotlight then
                                        local targetposx, targetposy, targetposz = table.unpack(GetEntityCoords(target_vehicle))
                                        tracking_spotlight = true
                                        TriggerServerEvent("heli:tracking.spotlight", VehToNet(target_vehicle), GetVehicleNumberPlateText(target_vehicle), targetposx, targetposy, targetposz)
                                    else
                                        tracking_spotlight = false
                                        pause_Tspotlight = false
                                    end
                                end
                            end
                        end
                    end
                    actions.toggle_lock_on = false 

                    
                    HandleZoom(cam)
                    if (GetGameTimer() - streetNameTimer) > 250 then
                        local _, sName, sDist = GetCamTargetStreetName(cam)
                        camStreetName = sName or "Unknown Road"
                        camStreetDist = sDist or 0.0
                        streetNameTimer = GetGameTimer()
                    end
                    if isCameraHudVisible and camStreetName ~= "Unknown Road" then
                        SetTextFont(0); SetTextScale(0.35, 0.35); SetTextOutline(); SetTextCentre(true); SetTextEntry("STRING")
                        AddTextComponentString(string.format("Camera: %s\nDist: %.2f m", camStreetName, camStreetDist))
                        DrawText(0.50, 0.50)
                    end

                    HideHUDThisFrame()
                    local zoomvalue = (1.0 / (fov_max - fov_min)) * (fov - fov_min)
                    PushScaleformMovieFunction(scaleform, "SET_ALT_FOV_HEADING")
                    PushScaleformMovieFunctionParameterFloat(GetEntityCoords(heli).z)
                    PushScaleformMovieFunctionParameterFloat(zoomvalue)
                    PushScaleformMovieFunctionParameterFloat(GetCamRot(cam, 2).z)
                    PopScaleformMovieFunctionVoid()
                    DrawScaleformMovieFullscreen(scaleform, 255, 255, 255, 255)

                    if manual_spotlight then
                        local rotation = GetCamRot(cam, 2)
                        local forward_vector = RotAnglesToVec(rotation)

                        
                        TriggerServerEvent('heli:sync.spotlight', forward_vector)

                        
                        DrawSpotLight(GetCamCoord(cam), forward_vector, 255, 255, 255, 800.0, 10.0, brightness, spotradius, 1.0, 1.0)
                    end

                else 
                    if actions.toggle_rappel then
                        actions.toggle_rappel = false
                        if GetPedInVehicleSeat(heli, 1) == lPed or GetPedInVehicleSeat(heli, 2) == lPed then
                            PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                            TaskRappelFromHeli(lPed, 1)
                        else
                            SetNotificationTextEntry("STRING"); AddTextComponentString("~r~Can't rappel from this seat"); DrawNotification(false, false)
                            PlaySoundFrontend(-1, "5_Second_Timer", "DLC_HEISTS_GENERAL_FRONTEND_SOUNDS", false)
                        end
                    end

                    if actions.toggle_spotlight and GetPedInVehicleSeat(heli, -1) == lPed then
                        actions.toggle_spotlight = false
                        PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                        if target_vehicle then
                            if tracking_spotlight then
                                pause_Tspotlight = not pause_Tspotlight
                                TriggerServerEvent("heli:pause.tracking.spotlight", pause_Tspotlight)
                            else
                                if Fspotlight_state then Fspotlight_state = false; TriggerServerEvent("heli:forward.spotlight", Fspotlight_state) end
                                local targetposx, targetposy, targetposz = table.unpack(GetEntityCoords(target_vehicle))
                                pause_Tspotlight = false
                                tracking_spotlight = true
                                TriggerServerEvent("heli:tracking.spotlight", VehToNet(target_vehicle), GetVehicleNumberPlateText(target_vehicle), targetposx, targetposy, targetposz)
                            end
                        else
                            if tracking_spotlight then tracking_spotlight = false; TriggerServerEvent("heli:tracking.spotlight.toggle") end
                            Fspotlight_state = not Fspotlight_state
                            TriggerServerEvent("heli:forward.spotlight", Fspotlight_state)
                        end
                    end


                    if target_vehicle and GetPedInVehicleSeat(heli, -1) == lPed then
                        local target_distance = GetDistanceBetweenCoords(GetEntityCoords(heli), GetEntityCoords(target_vehicle), false)
                        if actions.toggle_lock_on or target_distance > maxtargetdistance then
                            DecorRemove(target_vehicle, "Target")
                            if tracking_spotlight then TriggerServerEvent("heli:tracking.spotlight.toggle") end
                            tracking_spotlight = false
                            pause_Tspotlight = false
                            target_vehicle = nil
                            PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
                        end
                        RenderVehicleInfo(target_vehicle)
                    end
                    actions.toggle_lock_on = false
                end

                
                if not IsInHeliCam and cam ~= nil then
                    
                    if target_vehicle then
                        DecorRemove(target_vehicle, "Target")
                        target_vehicle = nil
                    end
                    locked_on_vehicle = nil

                    
                    if manual_spotlight then manual_spotlight = false; TriggerServerEvent("heli:manual.spotlight.toggle") end
                    if tracking_spotlight then tracking_spotlight = false; pause_Tspotlight = false; TriggerServerEvent("heli:tracking.spotlight.toggle") end
                    if Fspotlight_state then Fspotlight_state = false; TriggerServerEvent("heli:forward.spotlight", false) end
                    
                    
                    ClearTimecycleModifier()
                    fov = (fov_max + fov_min) * 0.5
                    RenderScriptCams(false, false, 0, true, false)
                    if scaleform ~= 0 then SetScaleformMovieAsNoLongerNeeded(scaleform) end
                    if cam ~= nil then DestroyCam(cam, false) end
                    SetNightvision(false)
                    SetSeethrough(false)
                    cam = nil
                    scaleform = 0
                end
            else
                sleep = 1000 
                if IsInHeliCam then IsInHeliCam = false end 
            end
        end
        Citizen.Wait(sleep)
    end
end)



RegisterNetEvent('heli:forward.spotlight')
AddEventHandler('heli:forward.spotlight', function(serverID, state)
	local heli = GetVehiclePedIsIn(GetPlayerPed(GetPlayerFromServerId(serverID)), false)
	SetVehicleSearchlight(heli, state, false)
end)

RegisterNetEvent('heli:Tspotlight')
AddEventHandler('heli:Tspotlight', function(serverID, target_netID, target_plate, targetposx, targetposy, targetposz)
	local target
	if GetVehicleNumberPlateText(NetToVeh(target_netID)) == target_plate then
		target = NetToVeh(target_netID)
	elseif GetVehicleNumberPlateText(DoesVehicleExistWithDecorator("Target")) == target_plate then
		target = DoesVehicleExistWithDecorator("Target")
	elseif GetVehicleNumberPlateText(GetClosestVehicle(targetposx, targetposy, targetposz, 25.0, 0, 70)) == target_plate then
		target = GetClosestVehicle(targetposx, targetposy, targetposz, 25.0, 0, 70)
	else
		target = FindVehicleByPlate(target_plate)
	end

    if not target then return end

	local heli = GetVehiclePedIsIn(GetPlayerPed(GetPlayerFromServerId(serverID)), false)
	local heliPed = GetPlayerPed(GetPlayerFromServerId(serverID))
	local Tspotlight_target = target
    local Tspotlight_toggle = true
    local Tspotlight_pause = false

	while not IsEntityDead(heliPed) and (GetVehiclePedIsIn(heliPed) == heli) and Tspotlight_target and Tspotlight_toggle do
		Citizen.Wait(20)
		if DoesEntityExist(Tspotlight_target) then
            local helicoords = GetEntityCoords(heli)
            local targetcoords = GetEntityCoords(Tspotlight_target)
            local spotVector = targetcoords - helicoords
            local target_distance = Vdist(targetcoords, helicoords)
            if not Tspotlight_pause then
                DrawSpotLight(helicoords['x'], helicoords['y'], helicoords['z'], spotVector['x'], spotVector['y'], spotVector['z'], 255, 255, 255, (target_distance+20), 10.0, brightness, 4.0, 1.0, 0.0)
            end
            if target_distance > maxtargetdistance then
                Tspotlight_toggle = false
            end
        else
            Tspotlight_toggle = false
        end
	end
    DecorRemove(Tspotlight_target, "Target")
    if GetPlayerPed(-1) == heliPed then
        target_vehicle = nil
        tracking_spotlight = false
        TriggerServerEvent("heli:tracking.spotlight.toggle")
    end
end)

RegisterNetEvent('heli:Tspotlight.toggle')
AddEventHandler('heli:Tspotlight.toggle', function(serverID)
	
end)

RegisterNetEvent('heli:pause.Tspotlight')
AddEventHandler('heli:pause.Tspotlight', function(serverID, pause)
    
end)


local remoteSpotlights = {}


Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        for id, data in pairs(remoteSpotlights) do
            if data.vector and data.heli and DoesEntityExist(data.heli) then
                local playerPed = GetPlayerPed(GetPlayerFromServerId(id))
                
                if playerPed and DoesEntityExist(playerPed) and not IsEntityDead(playerPed) and GetVehiclePedIsIn(playerPed, false) == data.heli then
                    local heliCoords = GetEntityCoords(data.heli)
                    
                    local spotOffset = heliCoords + vector3(0.0, 0.0, -1.5)
                    DrawSpotLight(spotOffset, data.vector, 255, 255, 255, 800.0, 10.0, brightness, spotradius, 1.0, 1.0)
                else
                    
                    remoteSpotlights[id] = nil
                end
            else
                
                remoteSpotlights[id] = nil
            end
        end
    end
end)

RegisterNetEvent('heli:update.spotlight')
AddEventHandler('heli:update.spotlight', function(serverID, direction)
    
    if GetPlayerServerId(PlayerId()) == serverID then return end

    if remoteSpotlights[serverID] then
        remoteSpotlights[serverID].vector = direction
    end
end)

RegisterNetEvent('heli:Mspotlight')
AddEventHandler('heli:Mspotlight', function(serverID)
	if GetPlayerServerId(PlayerId()) ~= serverID then
        local playerPed = GetPlayerPed(GetPlayerFromServerId(serverID))
        if playerPed and DoesEntityExist(playerPed) then
            local heli = GetVehiclePedIsIn(playerPed, false)
            if heli and DoesEntityExist(heli) then
                
                remoteSpotlights[serverID] = { heli = heli, vector = vector3(0.0, 0.0, 0.0) }
            end
        end
	end
end)

RegisterNetEvent('heli:Mspotlight.toggle')
AddEventHandler('heli:Mspotlight.toggle', function(serverID)
    if remoteSpotlights[serverID] then
        remoteSpotlights[serverID] = nil
    end
end)

RegisterNetEvent('heli:light.up')
AddEventHandler('heli:light.up', function()
	if brightness < 10 then brightness = brightness + 1.0; PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false) end
end)

RegisterNetEvent('heli:light.down')
AddEventHandler('heli:light.down', function()
	if brightness > 1.0 then brightness = brightness - 1.0; PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false) end
end)

RegisterNetEvent('heli:radius.up')
AddEventHandler('heli:radius.up', function()
	if spotradius < 10.0 then spotradius = spotradius + 1.0; PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false) end
end)

RegisterNetEvent('heli:radius.down')
AddEventHandler('heli:radius.down', function()
	if spotradius > 4.0 then spotradius = spotradius - 1.0; PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false) end
end)
