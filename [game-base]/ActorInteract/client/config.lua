Config = Config or {}

Config.Debug = true

function Debug(...)
    if Config.Debug then
        print('^3[DEBUG]^7', ...)
    end
end