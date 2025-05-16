local weathers = {
    'CLEAR', -- 0
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR',
    'CLEAR', -- 23
}

local WeatherList = {
    "CLEAR",
    "EXTRASUNNY",
    "CLOUDS",
    "OVERCAST",
    "RAIN",
    "CLEARING",
    "THUNDER",
    "SMOG",
    "FOGGY",
    "XMAS",
    "SNOW",
    "SNOWLIGHT",
    "BLIZZARD",
    "HALLOWEEN",
    "NEUTRAL",
}

local AdminWeather = nil

-- RegisterCommand('weather', function(src, args)
--     local weather = tostring(args[1])
--     SetWeatherTypeNowPersist(weather)
--     SetWeatherTypePersist(weather)
--     NetworkOverrideClockTime(tonumber(args[2]), tonumber(args[2]), tonumber(args[2]))
-- end)

local serverHour = nil
local LightOff = false

RegisterNetEvent('AdvancedWeather:client:UpdateTime', function(hour, weather)
    serverHour = hour
    AdminWeather = weather
end)

function CheckWeather(weather)
    local results = false
    for i, v in pairs(WeatherList) do
        if v == weather or string.match(weather, v) then
            results = true
        end
    end
    return results
end

RegisterCommand('setweather', function(source, args)
    if exports.core_function:GetPlayerAdmin() < 5 then return exports.core_function:noAccess(5) end

    if args[1] == nil then return exports.core_function:ArgsNull('/setweather [weather]', 'CLEAR, EXTRASUNNY, CLOUDS, OVERCAST, RAIN, CLEARING, THUNDER, SMOG, FOGGY, XMAS, SNOW, SNOWLIGHT, BLIZZARD, HALLOWEEN, NEUTRAL.') end

    if not CheckWeather(args[1]) then return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Thời tiết không hợp lệ.') end
    exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', ('Đã thiết lập sang thời tiết %s.'):format(args[1]))
    TriggerServerEvent('AdvancedWeather:server:SetNewWeather', args[1])
end)


Citizen.CreateThread(function()
    while true do
        while not serverHour do
            serverHour = lib.callback.await('AdvancedWeather:server:GetServerTime')
            Wait(1000)
        end
        local year, month, day, hour, minute, second = GetLocalTime()
        NetworkOverrideClockTime(serverHour, minute, second)
        SetClockTime(serverHour, minute, second)
        AdvanceClockTimeTo(serverHour, minute, second)
        AddToClockTime(serverHour, minute, second)

        if LightOff then
            SetArtificialLightsState(true)
        else
            SetArtificialLightsState(false)
        end

        Wait(1000)
    end
end)

Citizen.CreateThread(function()
    while true do
        while not serverHour do
            serverHour = lib.callback.await('AdvancedWeather:server:GetServerTime')
            Wait(1000)
        end
        if serverHour then
            if LightOff then
                SetWeatherTypeOvertimePersist('CLEAR', 10.0)
            else
                if AdminWeather then
                    SetWeatherTypeOvertimePersist(AdminWeather, 10.0) -- weathers[serverHour]
                else
                    SetWeatherTypeOvertimePersist(weathers[serverHour], 10.0) -- weathers[serverHour]
                end
            end
            Wait(60000)
        end
    end
end)