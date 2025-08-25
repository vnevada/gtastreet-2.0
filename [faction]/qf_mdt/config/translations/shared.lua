TRANSLATIONS = {}

_L = function(str, ...)
    if not Config.Locale then
        return 'Config.Locale doesnt exist in config'
    end
    if not TRANSLATIONS[Config.Locale] then
        return Config.Locale .. ' doesnt exist in translations'
    end
    if TRANSLATIONS[Config.Locale][str] then
        return string.format(TRANSLATIONS[Config.Locale][str] , ...)
    else
        return str .. ' doesnt exist in translates'
    end
end