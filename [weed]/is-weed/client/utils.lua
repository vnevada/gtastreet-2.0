RegisterNetEvent("Weed:Chat_Message", function(Title, Text, Coords)
    local distance = #(GetEntityCoords(PlayerPedId()) - Coords)

    if distance <= 10.0 then
        TriggerEvent("chat:addMessage", {
            color = {255, 255, 255},
            multiline = true,
            args = {Title, Text},
        })
    end
end)

function rpm_to_distance(rpm)
    local max_rpm = cfg.Parts["ventilation_plus"].mode["Performance"].RPM
    local max_distance = 100.0

    local rpm_scale = max_rpm - rpm

    local distance = (rpm_scale / max_rpm) * max_distance

    return distance
end

function toggleWeedUI(pot, data)
    if not pot and not data and usingWeed then
        usingWeed = nil

        SendNUIMessage({
            action = "showPlantStatistics",
            showUI = false
        })
    end

    if pot and data then
        usingWeed = pot

        SendNUIMessage({
            action = "showPlantStatistics",
            temperatureUnit = cfg.Temperature_Unit,
            showUI = true,
            plantData = {
                name = cfg.Seed[data.seed].label,
                averageTemp = data.avg_temp,
                growProgress = data.progress,
                hydrationProgress = data.hydration
            }
        })
    end
end

function togglePartUI(part, data)
    if not part and not data and usingPart then
        usingPart = nil

        SendNUIMessage({
            action = "showObjectInfo",
            showUI = false
        })
    end

    if part and data then
        usingPart = part

        if part == "watering_can" then
            SendNUIMessage({
                action = "showObjectInfo",
                showUI = true,
                objectData = {
                  name = translate("client", "watering_can"),
                  imageSrc = 'img/waterCan.png',
                  color = '#7CB9E8',
                  infoDataHtml = '<span>'..roundTo(data, 2)..'</span> Liters'
                }
            })
        elseif part == "water_tank" then
            SendNUIMessage({
                action = "showObjectInfo",
                showUI = true,
                objectData = {
                  name = translate("client", "water_tank"),
                  imageSrc = 'img/waterTank.png',
                  color = '#208DE1',
                  infoDataHtml = '<span>'..roundTo(data, 2)..'</span> Liters'
                }
            })
        end
    end
end

RegisterNUICallback('getTranslations', function(data, cb)
    cb(translations['html'])
end)

function isEven(number)
    if number % 2 == 0 then
        return true
    else
        return false
    end
end

function loadAnimDict(dict)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        Wait(0)
    end
end
  
function playAnim(ped, dict, name, flag)
    TaskPlayAnim(ped, dict, name, 8.0, -8.0, -1, flag, 0, false, false, false)
end

function Create_Ped(model, coords, isNetwork)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(0)
    end

    local ped = CreatePed(1, model, coords.x, coords.y, coords.z, coords.w, isNetwork, true)

    while not DoesEntityExist(ped) do
        Wait(5)
    end

    SetPedDefaultComponentVariation(ped)
    SetModelAsNoLongerNeeded(model)

    FreezeEntityPosition(ped, true)
    local Height = coords.z - GetEntityHeightAboveGround(ped)
    SetEntityCoords(ped, coords.x, coords.y, Height + 1.0)

    return ped
end

function Create_Object(hash, x, y, z, rot, isNetwork)
    RequestModel(hash)
    
    while not HasModelLoaded(hash) do
        Wait(5)
    end

    local Object = CreateObject(hash, x, y, z, isNetwork, true, false)

    while not DoesEntityExist(Object) do
        Wait(5)
    end

    SetModelAsNoLongerNeeded(hash)
    FreezeEntityPosition(Object, true)
    SetEntityInvincible(Object, true)

    if rot then
        SetEntityRotation(Object, rot.p, rot.r, rot.y)
    end
    
    return Object
end

function Face_To_Coords(entity, coords)
    local p1 = GetEntityCoords(entity)
    local p2 = vector3(coords.x, coords.y, coords.z)

    local dx = p2.x - p1.x
    local dy = p2.y - p1.y

    local heading = GetHeadingFromVector_2d(dx, dy)

    return heading
end

function Face_To_Face(entity1, entity2)
    local p1 = GetEntityCoords(entity1, true)
    local p2 = GetEntityCoords(entity2, true)

    local dx = p2.x - p1.x
    local dy = p2.y - p1.y

    local heading = GetHeadingFromVector_2d(dx, dy)
    
    return heading
end

function roundTo(num, places)
    local shift = 10 ^ places
    return math.floor(num * shift + 0.5) / shift
end

function roundToThousand(num)
    return math.floor(num / 1000) * 1000
end

function reformatInt(i)
    return tostring(i):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", "")
end

function generateRandomString(length)
    local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local randomString = ""

    for i = 1, length do
        local randomIndex = math.random(#chars)
        local randomChar = chars:sub(randomIndex, randomIndex)
        randomString = randomString .. randomChar
    end

    return randomString
end

function DumpTable(table, nb)
	if nb == nil then
		nb = 0
	end

	if type(table) == 'table' then
		local s = ''
		for _ = 1, nb + 1, 1 do
			s = s .. "    "
		end

		s = '{\n'
		for k, v in pairs(table) do
			if type(k) ~= 'number' then k = '"' .. k .. '"' end
			for _ = 1, nb, 1 do
				s = s .. "    "
			end
			s = s .. '[' .. k .. '] = ' .. DumpTable(v, nb + 1) .. ',\n'
		end

		for _ = 1, nb, 1 do
			s = s .. "    "
		end

		return s .. '}'
	else
		return tostring(table)
	end
end

translations = json.decode(LoadResourceFile(GetCurrentResourceName(), 'locales/' .. cfg.Language .. '.json'))
function translate(category, key, ...) -- translate: Replace placeholders (%s) in a translation key with args; remove unused placeholders.
    if translations[category] and translations[category][key] then
        local result = translations[category][key]
        local args = {...}
        for i, arg in ipairs(args) do
            result = string.gsub(result, "%%s", arg, 1)
        end
        result = string.gsub(result, "%%s", "")
        return result
    else
        return 'Translation missing category: '..category..', key: '..key
    end
end

local RequestId = 0
local serverRequests = {}

local clientCallbacks = {}

---@param eventName string
---@param callback function
---@param ... any
TriggerServerCallback = function(eventName, callback, ...)
  serverRequests[RequestId] = callback
  
  TriggerServerEvent('inside-weed:triggerServerCallback', eventName, RequestId, GetInvokingResource() or "unknown", ...)

  RequestId = RequestId + 1
end

RegisterNetEvent('inside-weed:serverCallback', function(requestId, invoker, ...)
  if not serverRequests[requestId] then
    return print(('[^1ERROR^7] Server Callback with requestId ^5%s^7 Was Called by ^5%s^7 but does not exist.'):format(requestId, invoker))
  end

  serverRequests[requestId](...)
  serverRequests[requestId] = nil
end)