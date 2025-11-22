-- Check Framework
if Config.Framework ~= 'Custom' then return end

-- Calling Object Framework
local Custom 

-- // Functions \\ -- 
---@return table pData
function getPlayerData()
    
end

---@return boolean isPlayerLoaded
function isLogin()
    
end

---@return table Custom
function getCoreObject()
    
end


-- // Events \\ --  dont forget change text event to your custom login and logout event
RegisterNetEvent('sf_lib:Custom', function()
    TriggerEvent('sf_lib:client:onPlayerLoaded')
end)

RegisterNetEvent('sf_lib:Custom2', function()
    TriggerEvent('sf_lib:client:onPlayerUnload')
end)