--[[
    Handles the skillbar UI interactions.
    Uses lib.skillCheck for the skillbar implementation.
]]

SkillbarClient = {}

---@type promise?
local skillbar

-- Show the skillbar with the specified theme.
---@param theme string
---@return boolean
function SkillbarClient.show(theme)
    if skillbar then return end
    skillbar = promise:new()

    SetNuiFocus(true, true)
    SendNUIMessage({
        action = "ui:showSkillbar",
        data = { theme = theme }
    })

    return Citizen.Await(skillbar)
end

-- Cancel the active skillbar.
function SkillbarClient.cancel()
    if not skillbar then
        error("No skillbar is active")
    end

    SendNUIMessage({ action = "ui:cancelSkillbar" })
end

-- Check if a skillbar is currently active.
---@return boolean
function SkillbarClient.isActive()
    return skillbar ~= nil
end

-- NUI callback for when the skillbar is completed or cancelled.
RegisterNUICallback("nui:skillbarOver", function(success, cb)
    cb(1)

    if skillbar then
        SetNuiFocus(false, false)

        skillbar:resolve(success)
        skillbar = nil
    end
end)
