-- vCore unified system

local vCore = {}
local isServer = IsDuplicityVersion()

-- Register module function (shared for both)
function vCore.RegisterModule(name, module)
    vCore[name] = module
    local side = isServer and "Server" or "Client"
    print(('[vCore] [%s] Module registered: %s'):format(side, name))
end

-- Export depending on runtime
if isServer then
    exports('getCore', function()
        return vCore
    end)
else
    exports('getCore', function()
        return vCore
    end)
end

-- Set global
_G.vCore = vCore
