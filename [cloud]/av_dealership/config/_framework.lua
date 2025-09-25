Config = Config or {}
Config.Framework = nil
Core = nil

CreateThread(function()
    if GetResourceState('qbx_core') == "started" then
        Config.Framework = "qbox"
        Core = true
        dbug("Using QBox Framework")
        print([[^5If using qbox uncomment the qbox imports from fxmanifest.lua,
You can remove this print in config/_framework.lua line 10-11^7]])
        return
    end
    if GetResourceState('qb-core') == "started" then
        Config.Framework = "qb"
        while not Core do
            Core = exports['qb-core']:GetCoreObject()
            Wait(10)
        end
        dbug("Using QB Core Framework")
        return
    end
    if GetResourceState('es_extended') == "started" then
        Config.Framework = "esx"
        while not Core do
            Core = exports['es_extended']:getSharedObject()
            Wait(10)
        end
        dbug("Using ESX Framework")
        return
    end
    Config.Framework = "custom"
end)