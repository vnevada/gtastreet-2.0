framework = Framework()
BP = exports["bp_core"]:GetCoreObject()
local yeahigotthis = false
local globalid;
local globalsrc;
local globaljob;
local globalmechanicid;
local globalname;
local oldvehprops;

MechanicZones = {}

ordertotal = {}

totalprice = 0

gameplaycam = nil
cam = nil
control = nil


extracontrols = {
    color_1  = false,
    color_1_type = false,
    color_2 = false,
    color_2_type = false,
    neonColor = false,
    smokeColor = false,
    wheelColor = false,
    pearlescent = false

}

Keys = BP.TESS_K()

local MechanicZones = {}


extralist = nil
-----------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()

	while true do 

        if yeahigotthis == true then
			break
		end


		if yeahigotthis == false then
			
			TriggerServerEvent('bp_mechanic:loadscript')
		end

	

		

	  Citizen.Wait(3000)
	end
end)


RegisterNetEvent('bp_mechanic:loadscript:client')
AddEventHandler('bp_mechanic:loadscript:client', function(playersrc,playerid,playername)
    yeahigotthis = true
	globalid = playerid
	globalsrc = playersrc
    globalname = playername


	WriteAllMechanics()


end)



RegisterNetEvent('bp_mechanic:openSettings', function(mechanicid)

    if Config.Mechanics[tostring(mechanicid)].mechanicvault == false then 
        return 
    end
    globalmechanicid = mechanicid

    TriggerServerCallback_("bp_mechanic:getInfo", function(infos)

        local jobstate = checkjob(mechanicid, infos)


        
        if jobstate == false then 
            TriggerEvent('bp_mechanic:notify', Config.Notifys.joberror, 2000, 'base', "error")
            return 
        end

        OpenSettings(infos)
    end, mechanicid)
end)

function OpenSettings(info)
    SetNuiFocus(true, true)
   SendNUIMessage({ action = 'openSettings',  info = info, config = Config.Mechanics[tostring(globalmechanicid)] })
end

RegisterNetEvent('bp_mechanic:openMenu', function(mechanicid)
    local playerpd = PlayerPedId()
    local veh = GetVehiclePedIsUsing(playerpd)
    globalveh = veh
    globalmechanicid = mechanicid

    if veh == 0 or GetPedInVehicleSeat(veh, -1) ~= playerpd then
        TriggerEvent('bp_mechanic:notify', Config.Notifys.driver, 2000, 'base', "error")
        return
    end

  TriggerServerCallback_("bp_mechanic:getInfo", function(infos)
 
    local jobstate = checkjob(mechanicid, infos)

    if jobstate == false then 
        TriggerEvent('bp_mechanic:notify', Config.Notifys.joberror, 2000, 'base', "error")
        return 
    end
 
    if veh == 0 then
        TriggerEvent('bp_mechanic:notify', Config.Notifys.noinvehicle, 2000, 'base', "error")
        return
    end


    local vehmenu = GetvehMenu(veh, infos,mechanicid)

    oldvehprops = GetVehicleProp(veh)
   
 

   
    OpenCamera()
    OpenMechanicMenu(vehmenu, infos)


  end, mechanicid)

end)



function OpenMechanicMenu(data, info)
    local engine = 0
    local body   = 0
    local wheels = {}

    if DoesEntityExist(globalveh) then
        engine = math.floor(GetVehicleEngineHealth(globalveh)) 
        body   = math.floor(GetVehicleBodyHealth(globalveh))   
      

       
        for i = 0, 7 do
            if IsVehicleTyreBurst(globalveh, i, false) then
                wheels[i] = "burst"
            else
                wheels[i] = "ok"
            end
        end
    end

    

    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'openMenu',
        data = data,
        info = info,
        orders = {
            list = ordertotal,
            totalprice = totalprice
        },
        vehicle = {
            engine = engine,
            body   = body,
            wheels = wheels
        }
    })
end

function reOrderList()
   SendNUIMessage({ action = 'reOrder', orders = {list = ordertotal, totalprice = totalprice}})
end

function GetvehMenu(veh, jobinfo, mechanicid)
    local mechanic = Config.Mechanics[tostring(mechanicid)]
    local custom = {}
    local livery = false
    local vehicle_val = GetVehicleValue(GetEntityModel(veh)) * mechanic.vehiclevaluepercent

    for k,v in pairs(VehicleModsList) do
        local available = GetNumVehicleMods(veh, k)

        if jobinfo.name ~= nil and jobinfo.grade ~= nil and v.jgrade ~= "all" and v.jgrade[jobinfo.name] ~= nil and jobinfo.grade >= v.jgrade[jobinfo.name] or v.jgrade == "all" then 
            if custom[v.type:upper()] == nil then 
                custom[v.type:upper()] = {} 
                custom[v.type:upper()].index = k 
            end

            local max = GetNumVehicleMods(veh, tonumber(v.index)) + 1
            if k == 48 and max <= 1 then
                max = GetVehicleLiveryCount(veh) + 1
                livery = true
            end

            if k == 'extra' then
                v.list = GetVehExtras()

                extralist = GetVehExtras()

                
            end

           

            local list = {}
            local upgrades = 0
            if max > 0 then
                for i = 0, max do
                    if livery and i >= 1 and GetLabelText(GetLiveryName(veh,i-1)) ~= 'NULL' then
                        list[i] = GetLabelText(GetLiveryName(veh,i-1))
                    elseif GetLabelText(GetModTextLabel(veh, v.index, i-1)) ~= 'NULL' and i >= 1 then
                        list[i] = GetLabelText(GetModTextLabel(veh, v.index, i-1))
                    elseif i >= 1 then
                        list[i] = v.name.." Lvl "..i
                    else
                        list[i] = 'Default'
                    end
                    upgrades = i
                end
            end

            local cost = v.cost + (vehicle_val / v.percent_cost) * 1.0
            if not mechanic.vehiclevalue then
                cost = v.cost
            end
            if mechanic.enablediscount and jobinfo.name ~= nil and v.discountrate[jobinfo.name] ~= nil then
                cost = cost * (1-tonumber(v.discountrate[jobinfo.name]))
            end
            if mechanic.freeupgradeclass[GetVehicleClass(veh)] then
                cost = 0
            end

           
            local currentMod = nil
            if k == 48 then 
                currentMod = GetVehicleLivery(veh)
            elseif k == 'extra' then
                currentMod = {}
                for extraId, _ in pairs(v.list or {}) do
                    currentMod[extraId] = IsVehicleExtraTurnedOn(veh, tonumber(extraId))
                end
            elseif v.name == "wheels" then
                currentMod = GetVehicleWheelType(veh)
            elseif v.name == "windowtint" then
                currentMod = GetVehicleWindowTint(veh)
            elseif v.name == "plateindex" then
                currentMod = GetVehicleNumberPlateTextIndex(veh)
            else
                currentMod = GetVehicleMod(veh, v.index)
            end

            custom[v.name] = {
                label = v.label or nil, 
                index = v.index, 
                name = v.name, 
                max = max or 0, 
                cost = cost,
                list = v.list or {}, 
                type = v.type or 'cosmetic', 
                mod = list or {}, 
                action = v.action or false, 
                multicostperlvl = v.multicostperlvl or false,
                current = currentMod 
            }
        end
    end

    return custom
end


RegisterNUICallback("getWheelMods", function(data, cb)
    local veh = GetVehiclePedIsIn(PlayerPedId(), false)
    local wheelType = tonumber(data.wheelType)


    SetVehicleWheelType(veh, wheelType)

    local wheelMods = {}
    local maxMods = GetNumVehicleMods(veh, 23)

    for i = -1, maxMods - 1 do
        local modLabel = (i == -1 and "Stock") or GetLabelText(GetModTextLabel(veh, 23, i))
        wheelMods[i+1] = modLabel
    end

    

    cb({
        label = "Wheels",
        index = 23,
        mods = wheelMods,
        cost = 500,
        current = GetVehicleMod(veh, 23),
        max = maxMods
    })
end)


RegisterNUICallback('selectSubItem', function(data, cb)
    local newdata = data.mechanic
    local vehicle = GetVehiclePedIsIn(PlayerPedId())
    if vehicle == 0 then
        vehicle = GetVehiclePedIsIn(PlayerPedId(),true)
    end

    

    PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
    
    if data.wheeltype ~= nil then
        SetVehicleWheelType(vehicle,data.wheeltype)
    end
    if newdata.index == 48 and GetVehicleLiveryCount(vehicle) > 0 then
        SetVehicleLivery(vehicle,tonumber(data.sira) - 1)


    elseif newdata.index == 18 then  ---- Turbo
        
        ToggleVehicleMod(vehicle,18,tonumber(data.sira))
       
    elseif newdata.index == 104 then   --- window tint
        
        SetVehicleWindowTint(vehicle,tonumber(data.sira))
    elseif newdata.index == 102 then   --- plate color 
        SetVehicleNumberPlateTextIndex(vehicle,data.sira)
    elseif newdata.index == 101 then ---- xenon far
        if data.sira == -1 then 
            SetVehicleLights(vehicle,2)
            ToggleVehicleMod(vehicle,22,false)
            SetVehicleXenonLightsColour(vehicle,0)
        else
            SetVehicleLights(vehicle,2)
            ToggleVehicleMod(vehicle,22,true)
            SetVehicleXenonLightsColour(vehicle,tonumber(data.sira))
        end
    elseif newdata.index == 103 then    ----- neon 
        if data.sira == 0 then 
            for i = 0, 3 do
                SetVehicleNeonLightEnabled(vehicle,i,false)
            end
        else
            for i = 0, 3 do
                SetVehicleNeonLightEnabled(vehicle,i,true)
            end

            SetVehicleNeonLightsColour(vehicle,255,255,0)
        end
   

        
    else
  
        SetVehicleMod(vehicle, tonumber(newdata.index), tonumber(data.sira) - 1, false)
        
    end
    if newdata.index == 14 then
        local count = 500
        while count > 1 do
            SetControlNormal(0,86,1.0)
            Wait(1)
            count = count - 1
        end
        StartVehicleHorn(vehicle, 2000, "HELDDOWN", true)
    end
    cb(true)
    
end)

RegisterNUICallback('othersChangeOption', function(data, cb)
    local ped = PlayerPedId()
    local veh = globalveh

    SetVehicleModKit(veh,0)

    if veh == 0 then
        veh = GetVehiclePedIsIn(ped, true) 
    end

    if veh ~= 0 then
        local paintId = tonumber(data.id) or -1
        local paintType = data.key 

        if paintType == "Metallic" or paintType == "Matte" or paintType == "Metal" then
           
         
            local _, secColor = GetVehicleColours(veh)
            
            ClearVehicleCustomPrimaryColour(veh)
            SetVehicleColours(veh, paintId, secColor)

            extracontrols.color_1 = paintId
            extracontrols.color_1_type = 'index'

        elseif paintType == "Metallic2" or paintType == "Matte2" or paintType == "Metal2" then    
           local PrimaryColor, _ = GetVehicleColours(veh)
           ClearVehicleCustomSecondaryColour(veh)

           SetVehicleColours(veh, PrimaryColor, paintId)

            extracontrols.color_2 = paintId
            extracontrols.color_2_type = 'index'

        elseif paintType == "Wheel" then
            SetVehicleModKit(veh,0)
            local pearlColor, _ = GetVehicleExtraColours(veh)

            SetVehicleExtraColours(veh, pearlColor, paintId)

            extracontrols.wheelColor = paintId
           

        elseif paintType == "Pearlescent" then
            SetVehicleModKit(veh,0)
            local _, wheelColor = GetVehicleExtraColours(veh)
            SetVehicleExtraColours(veh, paintId, wheelColor)

            extracontrols.pearlescent = paintId
        end

      

        if paintType == 'SmokeColor' then 
            if paintId == 1 then
                ToggleVehicleMod(veh, 20, true)
                TriggerEvent('bp_mechanic:notify', Config.Notifys.tyresmokeon, 2000, 'ui', "success")
            else
                ToggleVehicleMod(veh, 20, false)
                TriggerEvent('bp_mechanic:notify', Config.Notifys.tyresmokeoff, 2000, 'ui', "error")
            end

        elseif paintType == 'BulletProof' then     
            if paintId == 1 then
                SetVehicleTyresCanBurst(veh, false) 
                TriggerEvent('bp_mechanic:notify', Config.Notifys.bulletprofon, 2000, 'ui', "success")
            else
                SetVehicleTyresCanBurst(veh, true)
                TriggerEvent('bp_mechanic:notify', Config.Notifys.bulletprofoff, 2000, 'ui', "error")
            end

        elseif paintType == 'DriftTire' then
            if paintId == 1 then
                SetDriftTyresEnabled(veh, true)
                SetReduceDriftVehicleSuspension(veh, true)
                TriggerEvent('bp_mechanic:notify',Config.Notifys.driftwheelon , 2000, 'ui', "success")
            else
                SetDriftTyresEnabled(veh, false)
                SetReduceDriftVehicleSuspension(veh, false)
                TriggerEvent('bp_mechanic:notify', Config.Notifys.driftwheeloff, 2000, 'ui', "error")
            end
        end
    end
    PlaySoundFrontend(-1, "Faster_Click", "RESPAWN_ONLINE_SOUNDSET", true)
    cb(true)
end)


RegisterNUICallback('settingbutton', function(data, cb)
   if (data.action == 'repair') then 
    cb(Config.Settings.repair)
   elseif (data.action == 'clean') then 
    cb(Config.Settings.clean)
   end
end)

RegisterNUICallback('colorbuttons', function(data, cb)
  cb(Config.Settings[data.action])
end)



RegisterNUICallback('addlistextra', function(data, cb)
    local orderItem = {
        name  = data.which,
        label = Config.Settings[data.which].label,
        price = Config.Settings[data.which].price,
        type  = data.which
    }

    if globalveh then
        if data.which == "color1" then
            
            orderItem.color = { value = extracontrols.color_1, type = extracontrols.color_1_type }

        elseif data.which == "color2" then
           orderItem.color = { value = extracontrols.color_2, type = extracontrols.color_2_type }

        elseif data.which == "neonColor" then
            
            orderItem.color = { r = extracontrols.neonColor.r, g = extracontrols.neonColor.g, b = extracontrols.neonColor.b, type = "rgb" }

        elseif data.which == "smokeColor" then
            
            orderItem.color = { r = extracontrols.smokeColor.r, g = extracontrols.smokeColor.g, b = extracontrols.smokeColor.b, type = "rgb" }

        elseif data.which == "pearlescent" or data.which == "wheelColor" then
            local pearlescent, wheel = GetVehicleExtraColours(globalveh)
            if data.which == "pearlescent" then
                orderItem.color = { value = pearlescent, type = "index" }
            else
                orderItem.color = { value = wheel, type = "index" }
            end
        end
    end

    local found = false
    for i, v in ipairs(ordertotal) do
        if v.name == orderItem.name then
            ordertotal[i] = orderItem
            found = true
            break
        end
    end

    if not found then
        table.insert(ordertotal, orderItem)
    end

    totalprice = 0
    for _, v in ipairs(ordertotal) do
        totalprice = totalprice + (v.price or 0)
    end
    PlaySoundFrontend(-1, "CONFIRM_BEEP", "HUD_MINI_GAME_SOUNDSET", true)

    reOrderList()
end)



RegisterNUICallback('restartmech', function()
    ordertotal = {}

    totalprice = 0

    reOrderList()
    ClearVehicleCustomPrimaryColour(globalveh)
    ClearVehicleCustomSecondaryColour(globalveh)
    SetVehicleProp(globalveh, oldvehprops)
    TriggerEvent('bp_mechanic:notify', Config.Notifys.restarting, 2000, 'ui', "error")
end)

RegisterNUICallback('addOrderItem', function(data, cb)
    local mechanic = data.mechanic
    local index = data.index
    local price = data.price

  
    local orderItem = {
        name = mechanic.name,
        label = mechanic.label,
        category = mechanic.index,
        index = index,
        price = price,
        type = mechanic.type,
        wheeltype = data.wheeltype
    }


    local found = false
    for i, v in ipairs(ordertotal) do
        if v.name == orderItem.name then
            ordertotal[i] = orderItem
            found = true
            break
        end
    end
    if not found then
        table.insert(ordertotal, orderItem)
    end


    totalprice = 0
    for _, v in ipairs(ordertotal) do
        totalprice = totalprice + (v.price or 0)
    end

   
   PlaySoundFrontend(-1, "CONFIRM_BEEP", "HUD_MINI_GAME_SOUNDSET", true)
  

    if cb then 
        cb({
            status = 'ok',
            totalprice = totalprice,
            list = ordertotal
        }) 
    end
end)

RegisterNUICallback('getorders', function(data, cb)
    cb({
        status = 'ok',
        totalprice = totalprice,
        list = ordertotal
    }) 
end)


RegisterNUICallback("getHandling", function(data, cb)
    local veh = globalveh

    if Config.Mechanics[tostring(globalmechanicid)].handlingsettings == false then 
        cb(false)
        return
    end

    if veh ~= 0 then
        local handling = {}
        local keys = {
            "fInitialDriveForce",
            "fInitialDriveMaxFlatVel",
            "fDriveInertia",
            "fClutchChangeRateScaleUpShift",
            "fClutchChangeRateScaleDownShift",
            "fBrakeForce",
            "fBrakeBiasFront",
            "fHandBrakeForce",
            "fSuspensionRaise",
            "fSuspensionForce",
            "fSuspensionCompDamp",
            "fSuspensionReboundDamp",
            "fTractionCurveMin",
            "fTractionCurveMax",
            "fLowSpeedTractionLossMult",
            "fMass",
            "fInitialDragCoeff"
        }

        for _, key in ipairs(keys) do
            handling[key] = GetVehicleHandlingFloat(veh, 'CHandlingData', key)
        end

        -- SendNUIMessage({
        --     type = "loadHandling",
        --     handling = handling
        -- })
        cb(handling)
    end
    
end)



RegisterNUICallback("changeHandling", function(data, cb)
    local veh = globalveh
    if veh ~= 0 and DoesEntityExist(veh) then
        local key = data.key
        local value = tonumber(data.value) or 0.0
        SetVehicleHandlingFloat(veh, "CHandlingData", key, value)
    end
    cb(true)
end)


RegisterNUICallback('colorChanged', function(data)
    

    if (data.types == 'color1') then 
        ClearVehicleCustomPrimaryColour(globalveh)
		SetVehicleCustomPrimaryColour(globalveh, tonumber(data.r), tonumber(data.g), tonumber(data.b))

        extracontrols.color_1 = {r = tonumber(data.r), g = tonumber(data.g), b= tonumber(data.b)}
        extracontrols.color_1_type = 'rgb'
    elseif (data.types == 'color2') then 
        ClearVehicleCustomSecondaryColour(globalveh)
        SetVehicleCustomSecondaryColour(globalveh, tonumber(data.r), tonumber(data.g), tonumber(data.b))

        extracontrols.color_2 = {r = tonumber(data.r), g = tonumber(data.g), b= tonumber(data.b)}
        extracontrols.color_2_type = 'rgb'

    elseif (data.types == 'neonColor') then 
        SetVehicleNeonLightsColour(globalveh,data.r,data.g,data.b)
        extracontrols.neonColor = {r = tonumber(data.r), g = tonumber(data.g), b= tonumber(data.b)}
        
    elseif (data.types == 'smokeColor') then 
        SetVehicleTyreSmokeColor(globalveh,data.r,data.g,data.b)

        extracontrols.smokeColor = {r = tonumber(data.r), g = tonumber(data.g), b= tonumber(data.b)}

    end

    
    TriggerEvent('bp_mechanic:client:soundactivewithout', 'respray.ogg', 0.3)
    
end)


RegisterNUICallback('toggleExtra', function(data, cb)
    local veh = globalveh
    local extraId = tonumber(data.id)
    local state = data.state 

    if veh ~= 0 and DoesExtraExist(veh, extraId) then
      
        if state then
            SetVehicleExtra(veh, extraId, 0) 
        else
            SetVehicleExtra(veh, extraId, 1) 
        end

       
        if extralist == nil then extralist = {} end
        extralist[extraId] = {
            label = "Extra - " .. tostring(extraId),
            state = state and 1 or 0, 
            id = extraId
        }
    end

    cb('ok')
end)


function GetVehExtras()
    local vehicle = GetVehiclePedIsIn(PlayerPedId())
    local extras = {}
    local count = 1

    for extraId = 0, 12 do
        if DoesExtraExist(vehicle, extraId) then
            extras[count] = {
                label = 'Extra - ' .. tostring(extraId),
                state = IsVehicleExtraTurnedOn(vehicle, extraId),
                id = extraId
            }
            count = count + 1
        end
    end
    
    return extras
end

function checkjob(mekanikid, jobinfo)
    local mechanic = Config.Mechanics[tostring(mekanikid)]
    if not mechanic then return false end


    if not mechanic.job_access or next(mechanic.job_access) == nil then
        return true
    end

    for jobName, grade in pairs(mechanic.job_access) do
        if jobinfo.name == jobName then
            if jobinfo.grade >= grade then
                return true
            end
        end
    end

    return false
end


function WriteAllMechanics()
    for k, v in pairs(Config.Mechanics) do
       
        if v.opentype == 'target' then
            SetupTarget(k, v)
        elseif v.opentype == 'drawtext' then
            SetupDrawtext(k, v)
        end

        
        if v.blips and v.blips.coord then
            local blip = AddBlipForCoord(v.blips.coord.x, v.blips.coord.y, v.blips.coord.z)
            SetBlipSprite(blip, v.blips.sprite or 446)
            SetBlipDisplay(blip, 4)
            SetBlipScale(blip, v.blips.scale or 0.6)
            SetBlipColour(blip, v.blips.color or 4)
            SetBlipAsShortRange(blip, true)

            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(v.blips.label or v.label or "Mechanic")
            EndTextCommandSetBlipName(blip)
        end
    end
end


function SetupDrawtext(key, data)
    if not data.coords or #data.coords == 0 then return end

   
    for i, coord in ipairs(data.coords) do
        local zoneName = "mechanic_drawtext_" .. key .. "_" .. i

        local zone = BoxZone:Create(
            vector3(coord.x, coord.y, coord.z),
            data.opensettings.drawtextsize or 2.0,
            data.opensettings.drawtextsize or 2.0,
            {
                name = zoneName,
                heading = coord.w or 0,
                minZ = coord.z - 1.0,
                maxZ = coord.z + 1.5,
                debugPoly = false
            }
        )

        zone:onPlayerInOut(function(isInside)
            if isInside then
                ShowUI(data.opensettings.drawtext, data.opensettings.key)

                CreateThread(function()
                    while zone:isPointInside(GetEntityCoords(PlayerPedId())) do
                        if IsControlJustPressed(0, Keys[data.opensettings.key]) then
                            TriggerEvent('bp_mechanic:openMenu', key)
                        end
                        Wait(0)
                    end
                end)
            else
                HideUI()
            end
        end)

        MechanicZones[zoneName] = zone
    end

    
    if data.settingscoord then
        local zoneName = "mechanic_settings_drawtext_" .. key

        local sCoord = data.settingscoord
        local zone = BoxZone:Create(
            vector3(sCoord.x, sCoord.y, sCoord.z),
            2.0, 2.0,
            {
                name = zoneName,
                heading = sCoord.w or 0,
                minZ = sCoord.z - 1.0,
                maxZ = sCoord.z + 1.5,
                debugPoly = false
            }
        )

        zone:onPlayerInOut(function(isInside)
            if isInside then
                ShowUI(data.opensettings.settingsdrawtext, data.opensettings.key)

                CreateThread(function()
                    while zone:isPointInside(GetEntityCoords(PlayerPedId())) do
                        if IsControlJustPressed(0, Keys[data.opensettings.key]) then
                            TriggerEvent('bp_mechanic:openSettings', key)
                        end
                        Wait(0)
                    end
                end)
            else
                HideUI()
            end
        end)

        MechanicZones[zoneName] = zone
    end
end


RegisterNetEvent('bp_mechanic:notify')
AddEventHandler('bp_mechanic:notify', function(text, time, types, notifytype)
    if types == 'ui' then 
        SendNUIMessage({
            action = 'opennotify',
            text = text,
            time = time
        })

    elseif types == 'base' then 
        
        if Config.notifytype == "qbnotify" then
            if notifytype == 'info' then notifytype = 'success' end
            QBCore.Functions.Notify(text, notifytype or "error", time)

        elseif Config.notifytype == "esxnotify" then
            ESX.ShowNotification(text, notifytype or "info")

        elseif Config.notifytype == "oxnotify" then
           

            if notifytype == 'info' then notifytype = 'inform' end
            lib.notify({
                title = 'Garage',
                description = text,
                type = notifytype or 'inform', 
                duration = time or 5000
            })

        elseif Config.notifytype == "customnotify" then
            notifycustom(text, time, notifytype or 'info')
        end
    end
end)



function GetVehicleValue(modelhash)
    local hash = modelhash
    local value = 0
    for k,v in pairs(Config.VehicleValueList) do
        if hash == GetHashKey(v.model) then
            value = v.value
            break
        end
    end
    return tonumber(value)
end


----------------------------------------------- cam ------------------------------------------------------------------
-------------------- FreeCam ---------------------------------

local freecamActive = false
local freecam = {
    angleX = 0.0,
    angleY = 0.0,
    distance = 5.0,
    offsetX = 0.0,
    offsetY = 0.0,
}
local cam = nil

RegisterNUICallback("updateFreecam", function(data, cb)
    if not freecamActive then return end
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle == 0 then return end

    if data.action == "zoom" then
        freecam.distance = tonumber(data.value)
    elseif data.action == "pan" then
        freecam.offsetX = freecam.offsetX + data.dx * 0.01
        freecam.offsetY = freecam.offsetY + data.dy * 0.01
    elseif data.action == "orbit" then
        freecam.angleX = freecam.angleX + data.dx * 0.3
        freecam.angleY = math.max(-30.0, math.min(60.0, freecam.angleY + data.dy * 0.3))
    end

    UpdateFreecam(vehicle)
end)

RegisterNUICallback("toggleFreecam", function(data, cb)
    local state = data.state
    ToggleFreecam(state, true)
    cb("ok")
end)

function ToggleFreecam(state, first)
    freecamActive = state
    if state then
        local ped = PlayerPedId()
        local vehicle = GetVehiclePedIsIn(ped, false)
        if vehicle == 0 then return end
        cam = CreateCam("DEFAULT_SCRIPTED_CAMERA", true)
        freecam.angleX, freecam.angleY = 0.0, 10.0
        freecam.distance = 5.0
        SetCamActive(cam, true)
        RenderScriptCams(true, false, 0, true, true)
        UpdateFreecam(vehicle)
        TriggerEvent('bp_mechanic:notify', Config.Notifys.freecamon, 2000, 'ui', "error")
        OpenFreeCamKeys(true)
    else
        RenderScriptCams(false, false, 0, true, true)
        DestroyCam(cam, false)
        cam = nil
        freecamActive = false
        if first then 
          OpenCamera()
        end
        OpenFreeCamKeys(false)
    end
end

function OpenFreeCamKeys(state)
    SendNUIMessage({
        action = 'showinfo',
        state = state
    })
end

function UpdateFreecam(vehicle)
    if not cam or vehicle == 0 then return end
    local vehCoords = GetEntityCoords(vehicle)
    local radius = freecam.distance

    local offsetX = freecam.offsetX
    local offsetY = freecam.offsetY

    -- Orbit hesaplama
    local camX = vehCoords.x + radius * math.cos(math.rad(freecam.angleX)) * math.cos(math.rad(freecam.angleY))
    local camY = vehCoords.y + radius * math.sin(math.rad(freecam.angleX)) * math.cos(math.rad(freecam.angleY))
    local camZ = vehCoords.z + radius * math.sin(math.rad(freecam.angleY)) + 1.0

    SetCamCoord(cam, camX + offsetX, camY + offsetY, camZ)
    PointCamAtEntity(cam, vehicle, 0.0, 0.0, 0.5, true)
end


--------------------------------------- ---------------------------------


function OpenCamera()
    gameplaycam = GetRenderingCam()
    if not IsCamActive(cam) then
        cam = CreateCam("DEFAULT_SCRIPTED_CAMERA",true,2)
        CreateModCam()
        ControlCam('front',-2.5,0.5,2.3)
    else
        CreateModCam()
        SetCamActive(cam, true)
        ControlCam('front',-2.5,0.1,1.3)
    end
end

function ControlCam(val,x,y,z)
    control = val
	SetCamActive(cam, true)
	local entity = GetVehiclePedIsIn(PlayerPedId())
	local dimension = GetModelDimensions(GetEntityModel(entity))
	local l,w,h = dimension.y*-2, dimension.x*-2, dimension.z*-2
	SetCamCoord(cam, CamOption(val,x,y,z,entity,w,l,h))
	PointCamAtCoord(cam,GetOffsetFromEntityInWorldCoords(entity, 0, 0, 0))
	RenderScriptCams( 1, 1, 1500, 0, 0)
end

function BoneCamera(bone)
    CreateModCam()
	SetCamActive(cam, true)
	local vehicle = GetVehiclePedIsIn(PlayerPedId())
    local boneindex = GetEntityBoneIndexByName(vehicle, bone)
    if boneindex == -1 and bone == 'wheel_rf' then
        bone = 'engine'
    end
	if bone ~= -1 then
		local offset = GetOffsetFromEntityGivenWorldCoords(vehicle, GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, bone)))
		local x,y,z = table.unpack(GetOffsetFromEntityInWorldCoords(vehicle, offset.x + 1, offset.y + 1, offset.z +1))
		SetCamCoord(cam, x, y, z)
		PointCamAtCoord(cam,GetOffsetFromEntityInWorldCoords(vehicle, 0, offset.y, offset.z))
		RenderScriptCams( 1, 1, 1100, 0, 0)
	end
end


function CreateModCam()
    SetCamCoord(cam,GetGameplayCamCoords())
	SetCamRot(cam, GetGameplayCamRot(2), 2)
	RenderScriptCams( 0, 1, 1000, 0, 0)
	SetCamActive(gameplaycam, true)
	EnableGameplayCam(true)
	SetCamActive(cam, false)
end

function CamOption(val,x,y,z,entity,w,l,h)
    local view = {
        ['left'] = {-(w/2) + x, y, z},
        ['right'] = {(w/2) + x, y, z},
        ['front'] = {x, (l/2)+ y, z},
        ['front-top'] = {x, (l/2) + y,(h) + z},
        ['back'] = {x, -(l/2) + y,z},
        ['back-top'] = {x, -(l/2) + y,(h/2) + z},
        ['middle'] = {x, y, (h/2) + z},
    }
    local x,y,z = table.unpack(GetOffsetFromEntityInWorldCoords(entity, table.unpack(view[val])))
    return x,y,z
end

function DestroyCamera()
    RenderScriptCams(false, true, 500, true, true)
    --SetCamActive(cam, false)
    --RenderScriptCams( 0, 1, 1000, 0, 0)
	--SetCamActive(gameplaycam, false)
	--SetCamActive(cam, false)
    DestroyCam(cam, true)
    DestroyCam(gameplaycam, true)
    ClearFocus()
end


function CloseDoor(vehicle)
  
    if vehicle == 0 then
        vehicle = GetVehiclePedIsIn(PlayerPedId(),true)
    end
    for i = 0, 5 do
        SetVehicleDoorShut(vehicle, i, false) 
    end
end

RegisterNUICallback('cameraChange', function(data)

   
    local data = data.category
    if data.index == 99 or data.index == nil then return end
    local vehicle = GetVehiclePedIsIn(PlayerPedId())
    CloseDoor(vehicle)

    
    if data.index == 104 then 
      data.index = 'window'
    elseif data.index == 102 then  
      data.index = 'plate'
    elseif data.index == 103 then  
      data.index = 'neon'
    elseif data.index == 101 then  
      data.index = 'headlight'
    elseif data.index == 105 then 
      data.index = 'extra'
    end
    
    if VehicleModsList[data.index].action ~= nil then
        if VehicleModsList[data.index].action == 'openhood' then
            SetVehicleDoorOpen(vehicle,4,false,false)
        elseif VehicleModsList[data.index].action == 'opendriver' then 
            SetVehicleDoorOpen(vehicle,0,false,false)
        end
    end

    if freecamActive then 
        return
    end

    if not IsCamActive(gameplaycam) then
        SetCamActive(gameplaycam, false)
        EnableGameplayCam(false)
    end
    if not IsCamActive(cam) then
        cam = CreateCam("DEFAULT_SCRIPTED_CAMERA",true,2)
        CreateModCam()
        ControlCam('front',-2.5,0.1,1.3)
    else
        CreateModCam()
        SetCamActive(cam, true)
        ControlCam('front',-2.5,0.1,1.3)
    end
    BoneCamera(VehicleModsList[data.index].bone,0.0,0.0,0.0)
    if VehicleModsList[data.index].camera ~= nil then
        local v = VehicleModsList[data.index].camera
        ControlCam(v.val,v.x,v.y,v.z)
    else
        control = nil
    end
end)


RegisterNUICallback("getPayInfo", function(data, cb)
    local src = source

    
    
    
    cb({
        amount = totalprice,
        billstate = Config.Mechanics[tostring(globalmechanicid)].mechanicvault
    })
end)

RegisterNUICallback("getplayerlist", function(data, cb)
    TriggerServerCallback_("bp_mechanic:getplayerlist", function(players)
       cb({ players = players})
    end)
end)




RegisterNUICallback("confirmnopay", function(data, cb)

  TriggerServerEvent('bp_mechanic:nopay', ordertotal, totalprice, globalmechanicid)
end)

RegisterNUICallback("payconfirm", function(data, cb)
    local veh = GetVehiclePedIsIn(PlayerPedId(), false)
    local plate = nil
    local modelName = nil

    if veh and veh ~= 0 then
        plate = GetVehicleNumberPlateText(veh)

        local model = GetEntityModel(veh)
        modelName = GetDisplayNameFromVehicleModel(model)
    end

    if data.state == 'none' then 
        TriggerServerEvent('bp_mechanic:pay', ordertotal, totalprice, globalmechanicid, plate, modelName)
        cb(false)
    else
        TriggerServerEvent('bp_mechanic:sendbilltoplayer', ordertotal, totalprice, globalmechanicid, data.state, plate, modelName)
        cb(true)
    end
end)


RegisterNUICallback("billquestiongo", function(data, cb)
    SetNuiFocus(false, false)
   TriggerServerEvent('bp_mechanic:confirmpay', data.state, billdata)
end)


RegisterNetEvent('bp_mechanic:billquestionstart')
AddEventHandler('bp_mechanic:billquestionstart', function(data,totalprice,senderid,mecid)
   OpenBillQuestion(data, totalprice)
   billdata = {data = data, totalprice = totalprice, senderid = senderid, mechanicid = mecid}
end)



RegisterNetEvent('bp_mechanic:successpay')
AddEventHandler('bp_mechanic:successpay', function()
  SuccessBillPay()
end)

function SuccessBillPay()
   TriggerEvent('bp_mechanic:notify', Config.Notifys.confirmbill, 2000, 'base', "success")
   SendNUIMessage({ 
        action = 'successwaitingbill',

    })

end


RegisterNetEvent('bp_mechanic:cancelpay')
AddEventHandler('bp_mechanic:cancelpay', function()
    CloseWaitingBill()
end)


function CloseWaitingBill()
   TriggerEvent('bp_mechanic:notify', Config.Notifys.noconfirmbill, 2000, 'base', "error")
   SendNUIMessage({ 
        action = 'closewaitingbill',

    })


end

function OpenBillQuestion(data,totalprice)
   SetNuiFocus(true, true)
   SendNUIMessage({ 
        action = 'openbillquestion',
        data = data,
        totalprice = totalprice,
        percent = Config.JobBillPercent
    })
end

RegisterNetEvent('bp_mechanic:correct')
AddEventHandler('bp_mechanic:correct', function(data, totalCost)
    local veh = globalveh

    print(DumpTable(data))
    print(DumpTable(totalCost))

    CloseMechanic()
    
    if not DoesEntityExist(veh) then return end
    NetworkRequestControlOfEntity(veh)

    local timeout = 0
    while not NetworkHasControlOfEntity(veh) and timeout < 50 do
        Citizen.Wait(0)
        NetworkRequestControlOfEntity(veh)
        timeout = timeout + 1
    end

   
    if NetworkHasControlOfEntity(veh) then
       CloseDoor(veh)
       Wait(100)
       insertvehicledatas(data, veh)
       TriggerEvent('bp_mechanic:client:soundactivewithout', 'wrench.ogg', 0.3)

       if Config.saveDataBase then 
        local getvehmod = GetVehicleProp(veh)

        -- print(DumpTable(getvehmod))

        if getvehmod and getvehmod.modLivery then
            local liveryCount = GetVehicleLiveryCount(veh)
            if liveryCount > 0 and GetVehicleLivery(veh) == -1 then
                getvehmod.modLivery = -1
            end
        end

        TriggerServerEvent('bp_mechanic:saveMods', getvehmod)
       end
    end
end)

function insertvehicledatas(newdata, thisvehicle)
    local vehicle = thisvehicle
    if vehicle == 0 then
        vehicle = GetVehiclePedIsIn(PlayerPedId(), true)
    end

    for k, data in pairs(newdata) do
        
        if data.name == "repair" then
            SetVehicleFixed(vehicle)
            SetVehicleDeformationFixed(vehicle)

      
        elseif data.name == "clean" then
            SetVehicleDirtLevel(vehicle, 0.0)

    
        elseif data.name == "color1" then
            ClearVehicleCustomPrimaryColour(vehicle)
            if data.color and data.color.type == "rgb" then
                
                SetVehicleCustomPrimaryColour(vehicle, data.color.value.r, data.color.value.g, data.color.value.b)
            elseif data.color and data.color.type == "index" then
                local _, sec = GetVehicleColours(vehicle)
                SetVehicleColours(vehicle, data.color.value, sec)
            end

       
        elseif data.name == "color2" then
            ClearVehicleCustomSecondaryColour(vehicle)
            if data.color and data.color.type == "rgb" then
                SetVehicleCustomSecondaryColour(vehicle, data.color.value.r,data.color.value.g,data.color.value.b)
            elseif data.color and data.color.type == "index" then
                local pri, _ = GetVehicleColours(vehicle)
                SetVehicleColours(vehicle, pri, data.color.value)
            end

       
        elseif data.name == "pearlescent" or data.name == "wheelColor" then
            local pearl, wheel = GetVehicleExtraColours(vehicle)
            if data.name == "pearlescent" then
                SetVehicleExtraColours(vehicle, data.color.value, wheel)
            else
                SetVehicleExtraColours(vehicle, pearl, data.color.value)
            end

    
        elseif data.name == "neonColor" then
            if data.color then
                SetVehicleNeonLightsColour(vehicle, data.color.r, data.color.g, data.color.b)
            end

        elseif data.name == "smokeColor" then
            if data.color then
                ToggleVehicleMod(vehicle, 20, true) 
                SetVehicleTyreSmokeColor(vehicle, data.color.r, data.color.g, data.color.b)
            end
      

   
        elseif data.category == 48 and GetVehicleLiveryCount(vehicle) > 0 then
            SetVehicleLivery(vehicle, tonumber(data.index) - 1)

   
        elseif data.category == 18 then
            ToggleVehicleMod(vehicle, 18, tonumber(data.index))

    
        elseif data.category == 104 then
            SetVehicleWindowTint(vehicle, tonumber(data.index))

    
        elseif data.category == 102 then
            SetVehicleNumberPlateTextIndex(vehicle, data.index)

   
        elseif data.category == 101 then
            if data.index == -1 then 
                SetVehicleLights(vehicle, 2)
                ToggleVehicleMod(vehicle, 22, false)
                SetVehicleXenonLightsColour(vehicle, 0)
            else
                SetVehicleLights(vehicle, 2)
                ToggleVehicleMod(vehicle, 22, true)
                SetVehicleXenonLightsColour(vehicle, tonumber(data.index))
            end

      
        elseif data.category == 103 then
            if data.index == 0 then 
                for i = 0, 3 do
                    SetVehicleNeonLightEnabled(vehicle, i, false)
                end
            else
                for i = 0, 3 do
                    SetVehicleNeonLightEnabled(vehicle, i, true)
                end
            end

        
        else
            
            if tonumber(data.category) == 23 then 
               
                SetVehicleWheelType(vehicle, data.wheeltype)
            end
            SetVehicleMod(vehicle, tonumber(data.category), tonumber(data.index) - 1, false)
        end
    end


    for k,v in pairs(extralist) do
       if DoesExtraExist(vehicle, v.id) then
            if tonumber(v.state) == 1 then
                SetVehicleExtra(vehicle, v.id, 0) 
            else
                SetVehicleExtra(vehicle, v.id, 1) 
            end
        end
    end
end


RegisterNUICallback('safeMoneyAction', function(data)
  TriggerServerEvent('bp_mechanic:safemoneyaction', globalmechanicid, data)

end)


RegisterNetEvent('bp_mechanic:writenewmoney')
AddEventHandler('bp_mechanic:writenewmoney', function(newmoney, types)
    SendNUIMessage({ action = 'refreshmoney', money = newmoney})

    TriggerEvent('bp_mechanic:notify', Config.Notifys[types], 2000, 'ui', "error")
end)

---------------------------------- sound --------------------------------------------------------


RegisterNetEvent('bp_mechanic:client:soundactive')
AddEventHandler('bp_mechanic:client:soundactive', function(maxDistance, soundname, soundvolume, soundcoords)
    local myCoords = GetEntityCoords(PlayerPedId())

    local distance = #(myCoords - vector3(soundcoords.x, soundcoords.y,soundcoords.z))

    if distance < maxDistance then
        SendNUIMessage({
            action = 'playSound',
            transactionFile  = soundname,
            transactionVolume = soundvolume or 0.5
        })
    end
  
end)


RegisterNetEvent('bp_mechanic:client:soundactivewithout')
AddEventHandler('bp_mechanic:client:soundactivewithout', function(soundname, soundvolume)


 
    SendNUIMessage({
        action = 'playSound',
        transactionFile  = soundname,
        transactionVolume = soundvolume or 0.5
    })
 
  
end)


----------------------------------- exit --------------------------------------------------------------------------------------------------------------------------------

function CloseMechanic()
    SendNUIMessage({ action = 'closemechanic'})
    SetNuiFocus(false, false)
    ClearVehicleCustomPrimaryColour(globalveh)
    ClearVehicleCustomSecondaryColour(globalveh)
    SetVehicleProp(globalveh, oldvehprops)
    DestroyCamera()

    ToggleFreecam(false, false)

    ordertotal = {}

    totalprice = 0
end


RegisterNUICallback('closesettings', function()
SetNuiFocus(false, false)

end)


RegisterNUICallback('close', function(data)

    SetNuiFocus(false, false)
    ClearVehicleCustomPrimaryColour(globalveh)
    ClearVehicleCustomSecondaryColour(globalveh)
    SetVehicleProp(globalveh, oldvehprops)
    DestroyCamera()

    ToggleFreecam(false, false)

    ordertotal = {}

    totalprice = 0
   
end)


SendDiscordLog = function(color, title, content)
    if Config.Logs.Enable then
        TriggerServerEvent('bp_mechanic:server:SendDiscordEmbed', color, title, content)
    end
end


function LogOrder(playerName, playerId, orderList, totalprice)
    local lines = {}
    for _, item in ipairs(orderList) do
        local label = Config.ModsName[item.type] or item.label or item.name
        table.insert(lines, ("**%s**: %s (Giá: %s)"):format(label, item.index or '-', item.price))
    end

    local content = ("👤 Người chơi: %s [ID: %s]\n💰 Tổng giá: %s\n\n📦 Danh sách mod:\n%s"):format(
        playerName,
        playerId,
        totalprice,
        table.concat(lines, "\n")
    )

    SendDiscordLog('green', "🚗 Xác nhận độ xe", content) 
end

function DumpTable(tbl, indent)
    indent = indent or 0
    local spacing = string.rep("  ", indent)

    if type(tbl) ~= "table" then
        print(spacing .. tostring(tbl))
        return
    end

    for k, v in pairs(tbl) do
        if type(v) == "table" then
            print(spacing .. tostring(k) .. " = {")
            DumpTable(v, indent + 1)
            print(spacing .. "}")
        else
            print(spacing .. tostring(k) .. " = " .. tostring(v))
        end
    end
end