Notify = Notify or {}
local notifyType = Config.NotifySystem
local helptextType = Config.ShowHelpText

---This will send a notify message of the type and time passed
---@param message string
---@param _type string
---@param time number
---@return nil
Notify.SendNotify = function(message, _type, time)
    time = time or 3000
    if notifyType == 'qb' then
        return Framework.Notify(message, nil, time)
    elseif notifyType == 'mythic' then
        return exports['mythic_notify']:SendAlert('inform', message, time)
    elseif notifyType == 'pNotify' then
        return exports['pNotify']:SendNotification({ text = message, type = _type, timeout = time, layout = 'centerRight' })
    elseif notifyType == 'esx' then
        return Framework.Notify(message, _type, time)
    elseif notifyType == 'ox' then
        return exports.ox_lib:notify({ description = message, type = _type, position = 'top-right' })
    elseif notifyType == 'okok' then
        return exports['okokNotify']:Alert('Notification', message, time, _type, false)
    elseif notifyType == 't-notify' then
        return exports['t-notify']:Alert({ style = 'info', message = message, duration = time, })
    elseif notifyType == 'wasabi' then
        return exports.wasabi_notify:notify(_type, message, time, _type)
    elseif notifyType == 'r_notify' then
        return exports.r_notify:notify({title = 'Notification', content = message, type = _type, icon = "fas fa-check", duration = time, position = 'top-right', sound = false})
    elseif notifyType == 'custom' then
        return Prints.Error("You have not set up a custom notify in 0r-houserobbery")
    else
        return Prints.Error("You have not configured a notify in 0r-houserobbery")
    end
end

---This will show a help text message at the screen position passed
---@param message string
---@param _position string
---@return nil
Notify.ShowHelpText = function(message, _position)
    if helptextType == 'ox' then
        if _position == nil then _position = 'left-center' end
        return exports.ox_lib:showTextUI(message, { position = _position })
    elseif helptextType == 'jg' then
        return exports['jg-textui']:DrawText(message)
    elseif helptextType == 'qb' then
        if _position == nil then _position = 'left' end
        return Framework.ShowHelpText(message, _position)
    elseif helptextType == 'okok' then
        if _position == nil then _position = 'left' end
        return exports['okokTextUI']:Open(message, 'darkblue', _position, false)
    elseif helptextType == 'cd' then
        return TriggerEvent('cd_drawtextui:ShowUI', 'show', message)
    elseif helptextType == 'lab' then
        return exports['lab-HintUI']:Show(message, "Hint Text")
    elseif helptextType == 'custom' then
        return Prints.Error("You have not set up a custom ShowHelpText in 0r-houserobbery")
    else
        return Prints.Error("You have not configured a ShowHelpText in 0r-houserobbery")
    end
end

---This will hide the help text message on the screen
---@return nil
Notify.HideHelpText = function()
    if helptextType == 'ox' then
        return exports.ox_lib:hideTextUI()
    elseif helptextType == 'jg' then
        return exports['jg-textui']:HideText()
    elseif helptextType == 'qb' then
        return Framework.HideHelpText()
    elseif helptextType == 'okok' then
        return exports['okokTextUI']:Close()
    elseif helptextType == 'cd' then
        return TriggerEvent('cd_drawtextui:HideUI')
    elseif helptextType == 'lab' then
        return exports['lab-HintUI']:Hide()
    elseif helptextType == 'custom' then
        return Prints.Error("You have not set up a custom HideHelpText in 0r-houserobbery")
    else
        return Prints.Error("You have not configured a HideHelpText in 0r-houserobbery")
    end
end

RegisterNetEvent('0r-houserobbery:client:Notify', function(message, _type, time)
    Notify.SendNotify(message, _type, time)
end)

RegisterNetEvent('0r-houserobbery:client:ShowHelpText', function(message, position)
    Notify.ShowHelpText(message, position)
end)

RegisterNetEvent('0r-houserobbery:client:HideHelpText', function()
    Notify.HideHelpText()
end)