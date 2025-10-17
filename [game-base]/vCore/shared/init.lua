if IsDuplicityVersion() then
    -- Running on server
    CreateThread(function()
        while not _G.vCore or not vCore.RegisterModule do
            Wait(100)
        end
        print("[vCore] Shared Init (Server) loaded.")
        _G.vSharedSide = "server"
    end)
else
    -- Running on client
    CreateThread(function()
        while not _G.vClientCore or not vClientCore.RegisterModule do
            Wait(100)
        end
        print("[vCore] Shared Init (Client) loaded.")
        _G.vSharedSide = "client"
    end)
end
