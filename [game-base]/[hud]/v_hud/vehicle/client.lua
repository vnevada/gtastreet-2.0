local PlayerHud = false

function SetHUDPlayer(boolen)
	PlayerHud = boolen
end

local dirVIE = false
local directionVIE = { [0] = 'B', [1] = 'TB', [2] = 'T', [3] = 'TN', [4] = 'N', [5] = 'DN', [6] = 'D', [7] = 'DB', [8] = 'B' } 
local direction = { [0] = 'N', [1] = 'NW', [2] = 'W', [3] = 'SW', [4] = 'S', [5] = 'SE', [6] = 'E', [7] = 'NE', [8] = 'N' } 
local zones = { ['AIRP'] = "Los Santos International Airport", ['ALAMO'] = "Alamo Sea", ['ALTA'] = "Alta", ['ARMYB'] = "Fort Zancudo", ['BANHAMC'] = "Banham Canyon Dr", ['BANNING'] = "Banning", ['BEACH'] = "Vespucci Beach", ['BHAMCA'] = "Banham Canyon", ['BRADP'] = "Braddock Pass", ['BRADT'] = "Braddock Tunnel", ['BURTON'] = "Burton", ['CALAFB'] = "Calafia Bridge", ['CANNY'] = "Raton Canyon", ['CCREAK'] = "Cassidy Creek", ['CHAMH'] = "Chamberlain Hills", ['CHIL'] = "Vinewood Hills", ['CHU'] = "Chumash", ['CMSW'] = "Chiliad Mountain State Wilderness", ['CYPRE'] = "Cypress Flats", ['DAVIS'] = "Davis", ['DELBE'] = "Del Perro Beach", ['DELPE'] = "Del Perro", ['DELSOL'] = "La Puerta", ['DESRT'] = "Grand Senora Desert", ['DOWNT'] = "Downtown", ['DTVINE'] = "Downtown Vinewood", ['EAST_V'] = "East Vinewood", ['EBURO'] = "El Burro Heights", ['ELGORL'] = "El Gordo Lighthouse", ['ELYSIAN'] = "Elysian Island", ['GALFISH'] = "Galilee", ['GOLF'] = "GWC and Golfing Society", ['GRAPES'] = "Grapeseed", ['GREATC'] = "Great Chaparral", ['HARMO'] = "Harmony", ['HAWICK'] = "Hawick", ['HORS'] = "Vinewood Racetrack", ['HUMLAB'] = "Humane Labs and Research", ['JAIL'] = "Bolingbroke Penitentiary", ['KOREAT'] = "Little Seoul", ['LACT'] = "Land Act Reservoir", ['LAGO'] = "Lago Zancudo", ['LDAM'] = "Land Act Dam", ['LEGSQU'] = "Legion Square", ['LMESA'] = "La Mesa", ['LOSPUER'] = "La Puerta", ['MIRR'] = "Mirror Park", ['MORN'] = "Morningwood", ['MOVIE'] = "Richards Majestic", ['MTCHIL'] = "Mount Chiliad", ['MTGORDO'] = "Mount Gordo", ['MTJOSE'] = "Mount Josiah", ['MURRI'] = "Murrieta Heights", ['NCHU'] = "North Chumash", ['NOOSE'] = "N.O.O.S.E", ['OCEANA'] = "Pacific Ocean", ['PALCOV'] = "Paleto Cove", ['PALETO'] = "Paleto Bay", ['PALFOR'] = "Paleto Forest", ['PALHIGH'] = "Palomino Highlands", ['PALMPOW'] = "Palmer-Taylor Power Station", ['PBLUFF'] = "Pacific Bluffs", ['PBOX'] = "Pillbox Hill", ['PROCOB'] = "Procopio Beach", ['RANCHO'] = "Rancho", ['RGLEN'] = "Richman Glen", ['RICHM'] = "Richman", ['ROCKF'] = "Rockford Hills", ['RTRAK'] = "Redwood Lights Track", ['SANAND'] = "San Andreas", ['SANCHIA'] = "San Chianski Mountain Range", ['SANDY'] = "Sandy Shores", ['SKID'] = "Mission Row", ['SLAB'] = "Stab City", ['STAD'] = "Maze Bank Arena", ['STRAW'] = "Strawberry", ['TATAMO'] = "Tataviam Mountains", ['TERMINA'] = "Terminal", ['TEXTI'] = "Textile City", ['TONGVAH'] = "Tongva Hills", ['TONGVAV'] = "Tongva Valley", ['VCANA'] = "Vespucci Canals", ['VESP'] = "Vespucci", ['VINE'] = "Vinewood", ['WINDF'] = "Ron Alternates Wind Farm", ['WVINE'] = "West Vinewood", ['ZANCUDO'] = "Zancudo River", ['ZP_ORT'] = "Port of South Los Santos", ['ZQ_UAR'] = "Davis Quartz" }


function Draw2DText(content, font, colour, scale, x, y, align)
    SetTextJustification(align)
    SetTextFont(font)
    SetTextScale(scale, scale)
    SetTextColour(colour[1],colour[2],colour[3], 255)
    SetTextEntry("STRING")
    SetTextDropShadow(0, 0, 0, 0,255)
    SetTextDropShadow()
    SetTextEdge(4, 0, 0, 0, 255)
    SetTextOutline()
    AddTextComponentString(content)
    DrawText(x, y)
end

function Draw2DText2(x, y, string, r, g, b, a)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.45, 0.45)
	SetTextColour(r, g, b, a)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()

	BeginTextCommandDisplayText("STRING")

    AddTextComponentSubstringPlayerName(string)
	-- if IsPedInAnyVehicle(PlayerPedId(), false) then
	-- 	EndTextCommandDisplayText(0.185, 0.796)
	-- else
	-- 	EndTextCommandDisplayText(0.185, 0.966)
	-- end

    EndTextCommandDisplayText(x, y)
end

Citizen.CreateThread(function()
    while true do
	local sleep = 1000
	local IsLoaded = ESX.IsPlayerLoaded()
	if IsLoaded and PlayerHud then
		UpdateVehicleHUD()
		sleep = 1
	end
	Wait(sleep)
    end
end)

RegisterCommand('direction', function(source)
    if dirVIE then dirVIE = false
    else dirVIE = true end
end)

function UpdateVehicleHUD()
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)

    local screenPosX = 0.185
    local screenPosY = 0.882

    local COLOR_WHITE = {255, 255, 255}
    local COLOR_GREEN = {160, 255, 160}
    local COLOR_RED   = {255, 96, 96}
    local COLOR_BLUE  = {255, 96, 96}

    local voiceMode = LocalPlayer.state.proximity.mode
    if voiceMode == 'Custom' then
        voiceMode = 'Megaphone'
    end
    DisplayRadar(true)
    
    local x, y = 0.185, 0.966
    if IsPedInAnyVehicle(PlayerPedId(), false) then
		x, y = 0.185, 0.852
	end

    if NetworkIsPlayerTalking(PlayerId()) then
		Draw2DText2(x, y, ('~w~Hunger: ~r~%s~w~ | Thirsty: ~b~%s~w~ | ~w~Voice: ~s~%s'):format(LocalPlayer.state.Hunger, LocalPlayer.state.Thirst, voiceMode), 160, 255, 160, 255)
	elseif not NetworkIsPlayerTalking(PlayerId()) then
		Draw2DText2(x, y, ('~w~Hunger: ~r~%s~w~ | Thirsty: ~b~%s~w~ | ~w~Voice: ~s~%s'):format(LocalPlayer.state.Hunger, LocalPlayer.state.Thirst, voiceMode), 255, 96, 96, 255)
	end
    local health = GetEntityHealth(PlayerPedId())
    if GetEntityMaxHealth(PlayerPedId()) == 200 then
        health = health - 100
    end
    Draw2DText2(x, y-0.025, ('~w~HP: ~r~%s~w~ | ~w~AR: ~b~%s~w~'):format(health, GetPedArmour(PlayerPedId())), 255, 96, 96, 255)

    if not IsPedInAnyVehicle(playerPed, false) then
    else
        local vehicleId = GetVehiclePedIsIn(playerPed, false)
        local mil = ("~w~%.2f mil"):format(exports['vehicle-mileage'].GetVehicleMileage())

        local currentSpeed = GetEntitySpeed(vehicleId)
        if ShouldUseMetricMeasurements() then
            local speed = currentSpeed*3.6
            Draw2DText(mil .. 'KPH ~b~' .. ("%.3d"):format(math.ceil(speed)), 4, COLOR_BLUE, 0.65, screenPosX + 0.000, screenPosY - 0.005, 1)
        else
            local speed = currentSpeed*2.23694
            Draw2DText(mil .. ' - ~w~MPH ~b~' ..  ("%.1d"):format(math.ceil(speed)), 4, COLOR_BLUE, 0.65, screenPosX + 0.000, screenPosY - 0.005, 1)
        end

        ----------------------- Seatbelt -----------------------
        local vehicleClass = GetVehicleClass(vehicleId)
        if vehicleClass ~= 8 then
            local seatbeltColor = exports.vehicleSeatbelt:GetPlayerSeatbelt() and COLOR_GREEN or COLOR_RED
            Draw2DText("Seatbelt", 2, seatbeltColor, 0.4, screenPosX + 0.019, 0.80) -- 0.019
        end


        ----------------------- Fuel -----------------------
        local currentFuel = nil
        
        if not currentFuel then
            currentFuel = Entity(GetVehiclePedIsIn(playerPed, false)).state.fuel or 1
        end

        if not currentFuel then
            currentFuel = Entity(GetVehiclePedIsIn(playerPed, false)).state.fuel or 1
        else
            local fuelColour = {255, 96, 96}
            if   currentFuel > 90 and currentFuel <= 100 then Draw2DText("~w~FUEL ~r~||~o~|||~g~|||||", 4, fuelColour, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
            elseif currentFuel > 80 and currentFuel < 90 then Draw2DText("~w~FUEL ~r~||~o~|||~g~||||", 4, fuelColour, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
            elseif currentFuel > 70 and currentFuel < 80 then Draw2DText("~w~FUEL ~r~||~o~|||~g~|||", 4, fuelColour, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
            elseif currentFuel > 60 and currentFuel < 70 then Draw2DText("~w~FUEL ~r~||~o~|||~g~|", 4, fuelColour, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
            elseif currentFuel > 50 and currentFuel < 60 then Draw2DText("~w~FUEL ~r~||~o~|||", 4, fuelColour, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
            elseif currentFuel > 40 and currentFuel < 50 then Draw2DText("~w~FUEL ~r~||~o~||", 4, fuelColour, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
            elseif currentFuel > 30 and currentFuel < 40 then Draw2DText("~w~FUEL ~r~||~o~|", 4, fuelColour, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
            elseif currentFuel > 20 and currentFuel < 30 then Draw2DText("~w~FUEL ~r~||", 4, fuelColour, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
            elseif currentFuel > 10 and currentFuel < 20 then Draw2DText("~w~FUEL ~r~|", 4, fuelColour, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
            elseif currentFuel >= 0 and currentFuel < 10 then Draw2DText("~w~FUEL ~r~0", 4, fuelColour, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
            end
        end

        -- Draw2DText(("%.2f mi."):format(exports['vehicle-mileage'].GetVehicleMileage()), 4, COLOR_WHITE, 0.65, screenPosX + 0.0, screenPosY + 0.028, 1)
        

        ----------------------- GPS -----------------------
        local heading        
        if dirVIE then  heading = directionVIE[math.floor((GetEntityHeading(playerPed) + 22.5) / 45.0)]
        else            heading = direction[math.floor((GetEntityHeading(playerPed) + 22.5) / 45.0)] end

        local ZoneName = zones[GetNameOfZone(playerCoords.x, playerCoords.y, playerCoords.z)]
        local StreetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z))

        local dist = 250.0
        local forwardCoords = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, dist, 0.0)
        local forwardZoneName = zones[GetNameOfZone(forwardCoords.x, forwardCoords.y, forwardCoords.z)]
        local forwardstreetName = GetStreetNameFromHashKey(GetStreetNameAtCoord(forwardCoords.x, forwardCoords.y, forwardCoords.z))

        local text = {
            heading = '~y~' .. heading,
            StreetName = (StreetName == "" or StreetName == nil) and ("") or ("" .. '~c~' .. StreetName),
            ZoneName = (ZoneName == "" or ZoneName == nil) and ("") or ("" .. ZoneName),
        }

        text.StreetName = ('%s / %s'):format(text.StreetName, forwardstreetName)
        text.ZoneName = ('%s / %s'):format(text.ZoneName, forwardZoneName)

        Draw2DText('|', 4, COLOR_WHITE, 1.0, screenPosX, screenPosY + 0.060, 1)
        Draw2DText('|', 4, COLOR_WHITE, 1.0, screenPosX + 0.036, screenPosY + 0.060, 1)
        Draw2DText(text.heading, 4, COLOR_WHITE, 1.0, screenPosX+ 0.022, screenPosY + 0.059, 0)
        Draw2DText(text.ZoneName, 4, COLOR_WHITE, 0.4, screenPosX + 0.045, screenPosY + 0.065, 1)
        Draw2DText(text.StreetName, 4, COLOR_WHITE, 0.4, screenPosX + 0.045, screenPosY + 0.088, 1)
    end
end