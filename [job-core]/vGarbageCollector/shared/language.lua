Language = {}

local Error = {
    ['en'] = {
        ['NOT_VALID_CONFIG_LAN'] = 'Config.Language doesnt exist in config.Language',
        ['NOT_VALID_TRANSLATION'] = '%s doesnt exist in translations.',
        ['NOT_VALID_TRANSLATES'] = '%s doesnt exist in translates [%s]',
    },
    ['vi'] = {
        ['NOT_VALID_CONFIG_LAN'] = 'Config.Language chưa được thiết lập.',
        ['NOT_VALID_TRANSLATION'] = 'Không thể tìm thấy ngôn ngữ %s.',
        ['NOT_VALID_TRANSLATES'] = '%s không có trong phần ngôn ngữ của %s.',
    }
}

Languages = function(str, ...)
    if not Config.Language then
        return Error[Config.Language]['NOT_VALID_CONFIG_LAN']
    end
    if not Language[Config.Language] then
        return ('%s doesnt exist in translations.'):format(Config.Language:upper())
    end
    if Language[Config.Language][str] then
        return string.format(Language[Config.Language][str] , ...)
    else
        return (Error[Config.Language]['NOT_VALID_TRANSLATES']):format(str, Config.Language:upper())
    end
end