














CreateThread(function()
    while not _G.vCore or not vCore.RegisterModule do
        print("[vCore Test] Client Waiting for vCore...")
        Wait(1000)
    end
    print("[vCore Test] Client test script running.")
    print(vCore.Util.format_number(1000))
    print(vCore.Util.dumpTable({test = "test"}))

end)