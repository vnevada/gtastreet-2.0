--[[
    Handles player profile data and updates.
    Communicates with the server to fetch and update profile information.]]

Profile = {}

local playerProfile = {
    level = 0,
    exp = 0,
    nextLevelExp = 0,
    name = nil,
    source = -1,
}

--[[ functions ]]

-- Get the current player profile

function Profile.get()
    return playerProfile
end

-- Fetch the player profile from the server
function Profile.fetch()
    local response = lib.callback.await(_e("server:profile:get"), false)
    if not response then return false end
    playerProfile = response
    return playerProfile
end

-- Send updated profile data to the UI
function Profile.updateUI()
    client.sendReactMessage("ui:setUserProfile", playerProfile)
end

--[[ events ]]

-- Event triggered when a profile update occurs
RegisterNetEvent(_e("client:profile:onUpdate"), function(newProfile)
    playerProfile.exp = newProfile.exp
    playerProfile.level = newProfile.level
    playerProfile.nextLevelExp = newProfile.nextLevelExp
    client.sendReactMessage("ui:setUserProfile", playerProfile)
end)
