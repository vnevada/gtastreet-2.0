Interface = {
    States = {},
    Data = {},

    Open = function(type, data)
        if Interface.States.open then Interface.Close(type, data) return end
        if not type then return end 
        if not Interface.Data[type] then Interface.Data[type] = {} end

        SetNuiFocus(true, true)
        SendNUIMessage({ type = "visible", value = type })

        if data then
            SendNUIMessage({ type = "pageData", value = data })
            Interface.Data[type] = data
        end

        Interface.States.open = true
    end,

    OpenTextUi = function(text, progress)
        if not text then return end

        if not Interface.States.loaded then
            SendNUIMessage({ type = "loadLocale", data = lib.Locale("ui") })
            Interface.States.loaded = true
        end
        
        if not Config.JobTextUI.enabled then
            return
        end

        SendNUIMessage({
            type = "showTask",
            text = text,
            progress = progress?.min,
            max = progress?.max,
            position = Config.JobTextUI.position or 'middle-right'
        })

        Interface.States.TextUi = true
    end,

    HideTextUi = function()
        if not Config.JobTextUI.enabled or not Interface.States.TextUi then
            return
        end

        SendNUIMessage({ type = "hideTask" })
    end,

    UpdateTextUiProgress = function(progress)
        if not Config.JobTextUI.enabled or not Interface.States.TextUi then
            return
        end

        SendNUIMessage({ type = "updateTaskProgress", progress = progress })
    end,

    Update = function(type, data)
        if not type or not data then return end 
        if not Interface.Data[type] then return end         

        for k,v in pairs(data) do
            Interface.Data[type][k] = v
        end

        SendNUIMessage({ type = "pageData", value = Interface.Data[type] })

        if Config.LaptopScript == 'lb-tablet' then
            local id = GetCurrentResourceName()
            exports["lb-tablet"]:SendCustomAppMessage(id, "pageData", {
                type = "pageData", value = Interface.Data[type]
            })
        end
    end,

    SendEvent = function(event, data)
        if not event then return end

        SendNUIMessage({
            type = event,
            data = data
        })

        if Config.LaptopScript == 'lb-tablet' then
            local id = GetCurrentResourceName()
            print("Sending event to lb-tablet:", id, event)
            exports["lb-tablet"]:SendCustomAppMessage(id, event, {
                type = event, data = data
            })
        end
    end,

    Close = function(type, data)
        if not type then return end

        SetNuiFocus(false, false)
        SendNUIMessage({ type = "visible", value = nil })

        if data then 
            SendNUIMessage({ type = "pageData", value = {} })
        end

        Interface.States.open = false
    end
}