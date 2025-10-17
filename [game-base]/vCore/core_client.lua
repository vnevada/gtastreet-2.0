local vClientCore = {}

function vClientCore.RegisterModule(name, module)
    vClientCore[name] = module
    print(('[vCore] [Client] Module registered: %s'):format(name))
end

exports('getClientCore', function()
    return vClientCore
end)

_G.vClientCore = vClientCore
