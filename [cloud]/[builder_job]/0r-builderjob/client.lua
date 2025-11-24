-- Main Client File

client = {
    framework = shared.getFrameworkObject(),
    load = false,
    uiLoad = false,
    uiOpen = false,
    currentTask = nil,
    ---@type Lobby[]
    lobby = {},
}

-- require

require "modules.bridge.init"

local Utils = require "modules.utils.client"

-- local variables

local isInfoBoxHidden = true
local infoBoxKeyBind = lib.addKeybind({
    name = "toggle_builder_job_info_box",
    description = "Toggle builder job info box",
    defaultKey = Config.InfoBox.toggleKey,
    onPressed = function(self)
        self:disable(true)
        client.sendReactMessage("ui:setInfoBox", { hidden = not isInfoBoxHidden })
        isInfoBoxHidden = not isInfoBoxHidden
        Citizen.SetTimeout(1000, function()
            self:disable(false)
        end)
    end,
    disabled = true,
})

-- helper functions

-- Hides the UI frame and resets related states.
local function hideFrame()
    client.sendReactMessage("ui:setVisible", false)
    SetNuiFocus(false, false)
    client.uiOpen = false
    Utils.toggleHud(true)
end

-- Checks if the player is fully loaded into the game.
local function onPlayerUnload()
    if client.uiOpen then hideFrame() end
    client.uiOpen = false
    client.sendReactMessage("ui:onUnload")

    BuilderJobClient.onUnload()

    client.currentTask = nil
    client.lobby = {}

    if SkillbarClient.isActive() then
        SkillbarClient.cancel()
    end

    TriggerServerEvent(_e("server:onPlayerLogout"))
end

-- Checks if the player is fully loaded into the game.
local function setupUI()
    if client.uiLoad then return end
    local defaultLocale = Config.locale or "en"
    client.sendReactMessage("ui:setupUI", {
        setLocale = lib.loadJson(("locales.%s"):format(defaultLocale)).ui,
        setConfig = {
            InfoBoxAlign = Config.InfoBox.align,
            InfoBoxKey = Config.InfoBox.toggleKey,
            ScoreBoxAlign = Config.ScoreBox and Config.ScoreBox.align or "bottom-right",
        },
    }, true)
end

-- Opens the the menu if conditions are met.
local function openMenu(byPassDistance)
    if not client.uiLoad then return end

    if not byPassDistance and not BuilderJobClient.isPlayerNearEmployer() then
        Utils.notify(locale("not_near_employer"), "error")
        return
    end

    if Config.BuilderMenu.allowedJobs and #Config.BuilderMenu.allowedJobs > 0 then
        if not client.hasPlayerGotGroup(Config.BuilderMenu.allowedJobs) then
            Utils.notify(locale("you_do_not_have_permission"), "error")
            return
        end
    end

    client.sendReactMessage("ui:setPage", "home")
    client.sendReactMessage("ui:setVisible", true)

    client.uiOpen = true

    if (Profile.get().source == -1) then
        Profile.fetch()
        Profile.updateUI()
    end

    Utils.toggleHud(false)

    SetNuiFocus(true, true)
end

-- functions

---@param action string
---@param data any
function client.sendReactMessage(action, data)
    SendNUIMessage({ action = action, data = data })
end

---@param text string
---@param type "error"|"success"
function client.sendReactAlert(text, type)
    client.sendReactMessage("ui:setAlert", { type = type, text = text })
end

-- Called when the player is loaded into the game.
function client.onPlayerLoad(isLoggedIn)
    if not isLoggedIn then
        onPlayerUnload()
        Utils.textUI(false)
    else
        Citizen.Wait(1000)
        BuilderJobClient.load()
    end

    client.load = isLoggedIn
end

-- Hides the UI frame and resets related states.
function client.hideUI()
    hideFrame()
end

-- Enables or disables the info box
function client.setInfoBoxDisabledState(state)
    infoBoxKeyBind:disable(state)
    isInfoBoxHidden = true
end

-- global function to open the menu
function client.openMenu(byPassDistance)
    openMenu(byPassDistance)
end

function client.setOutfit(outfit)
    local framework = shared.framework

    if outfit then
        if framework == "esx" then
            client.framework.TriggerServerCallback("esx_skin:getPlayerSkin", function(skin)
                if skin then
                    local uniform = skin.sex == 0 and (outfit.male or outfit.female) or {}
                    TriggerEvent("skinchanger:loadClothes", skin, uniform)
                end
            end)
        else
            local xPlayer = client.framework.Functions.GetPlayerData()
            local uniform = xPlayer.charinfo.gender == 1 and (outfit.female or outfit.male) or {}
            TriggerEvent("qb-clothing:client:loadOutfit", { outfitData = uniform })
        end
    else
        if framework == "esx" then
            client.framework.TriggerServerCallback("esx_skin:getPlayerSkin", function(skin)
                if skin then TriggerEvent("skinchanger:loadSkin", skin) end
            end)
        elseif framework == "qb" then
            TriggerServerEvent("qb-clothes:loadPlayerSkin")
        else
            TriggerEvent("illenium-appearance:client:reloadSkin", true)
        end
    end
end

-- events

RegisterNUICallback("nui:client:loadUI", function(_, resultCallback)
    resultCallback(true)
    setupUI()
end)

RegisterNUICallback("nui:client:onLoadUI", function(_, resultCallback)
    resultCallback(true)
    client.uiLoad = true
end)

RegisterNUICallback("nui:client:hideFrame", function(_, resultCallback)
    hideFrame()
    resultCallback(true)
end)

if Config.BuilderMenu.openWithCommand and Config.BuilderMenu.openWithCommand.active then
    RegisterCommand(Config.BuilderMenu.openWithCommand.command, function()
        openMenu()
    end, false)
end

if Config.BuilderMenu.openWithKey and Config.BuilderMenu.openWithKey.active then
    lib.addKeybind({
        name = "builder_menu_open",
        description = "Open menu",
        defaultKey = Config.BuilderMenu.openWithKey.key,
        onPressed = function()
            openMenu()
        end
    })
end

RegisterNetEvent("0r-builderjob:client:openMenu", function()
    if not client.uiLoad then
        setupUI()
    end
    openMenu()
end)

AddEventHandler("onResourceStart", function(resource)
    if resource ~= shared.resource then return end
    Citizen.Wait(2000)
    if not client.isPlayerLoaded() then return end
    client.onPlayerLoad(true)
end)

AddEventHandler("onResourceStop", function(resource)
    if resource ~= shared.resource then return end
    client.onPlayerLoad(false)
end)
