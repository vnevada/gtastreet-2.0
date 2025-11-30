
local ESX = nil

if Config.UI.Notify == 'esx' then
    ESX = exports['es_extended']:getSharedObject()
end

UI = {}

if not IsDuplicityVersion() then
    ---@param msgOrData string|table The message string OR a config table
    ---@param msgType? string 'success', 'error', 'inform', 'warning'
    ---@param title? string Title
    ---@param duration? number Time in ms
    function UI.Notify(msgOrData, msgType, title, duration)
        vCore.Util.dumpTable(msgOrData)
        local data = {}

        if type(msgOrData) == 'string' then
            data = {
                description = msgOrData,
                type = msgType,
                title = title,
                duration = duration,
            }
        else
            data = msgOrData
        end

        data.type = data.type or 'inform'
        data.title = data.title or 'Notification'
        data.duration = data.duration or 5000
        data.position = data.position or 'top'
        data.icon = data.icon or 'info'

        vCore.Util.dumpTable(data)

        if Config.UI.Notify == 'ox' then
            lib.notify(data)

        elseif Config.UI.Notify == 'esx' then
            ESX.ShowNotification(data.description)

        else
            TriggerEvent('chat:addMessage', {
                args = { '^4['..(data.title or 'System')..'] ^0' .. (data.description or '') }
            })
        end
    end

    RegisterNetEvent('vCore:UI:Notify', function(msgOrData, msgType, title, duration)
        UI.Notify(msgOrData, msgType, title, duration)
    end)

else
    print("[vCore UI] Server UI Notify module loaded.")
    ---@param source number The player ID
    ---@param msgOrData string|table
    ---@param msgType? string
    ---@param title? string
    ---@param duration? number
    function UI.Notify(source, msgOrData, msgType, title, duration)
        if not source or source == 0 then return end

        if type(msgOrData) == 'string' then
            TriggerClientEvent('vCore:UI:Notify', source, msgOrData, msgType, title, duration)
        else
            TriggerClientEvent('vCore:UI:Notify', source, msgOrData)
        end
        
    end
end


CreateThread(function()
    while not _G.vCore or not vCore.RegisterModule do
        Wait(100)
    end
    vCore.RegisterModule('UI', UI)
end)