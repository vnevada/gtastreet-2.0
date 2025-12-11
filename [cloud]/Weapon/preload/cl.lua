-- Helper function for notifications (Uncomment if you want on-screen notifies later)
-- local function Notify(msg)
--     SetNotificationTextEntry('STRING')
--     AddTextComponentString(msg)
--     DrawNotification(false, true)
-- end

local function PreloadWeapons()
    print("Starting Weapon Preload...")
    
    local loadedCount = 0
    local failedCount = 0

    for _, weaponName in ipairs(Config.Preload.Weapons) do
        local weaponHash = GetHashKey(weaponName)

        if IsWeaponValid(weaponHash) then
            if not HasWeaponAssetLoaded(weaponHash) then
                RequestWeaponAsset(weaponHash, 31, 0)
                
                local timer = 0
                while not HasWeaponAssetLoaded(weaponHash) and timer < Config.Preload.LoadTimeout do
                    Wait(10)
                    timer = timer + 10
                end

                if HasWeaponAssetLoaded(weaponHash) then
                    loadedCount = loadedCount + 1
                    if Config.Debug then print('^2Loaded: ^7' .. weaponName) end
                else
                    failedCount = failedCount + 1
                    print('^1Failed (Timeout): ^7' .. weaponName .. ' - Asset exists but refused to load.')
                end
            else
                loadedCount = loadedCount + 1
                if Config.Debug then print('^3Already Loaded: ^7' .. weaponName) end
            end
        else
            failedCount = failedCount + 1
            print('^1Invalid Weapon Name: ^7' .. weaponName) 
        end
    end

    print("Preload Complete. Loaded: " .. loadedCount .. " | Failed: " .. failedCount)
end

local function ReleaseWeapons()
    print("Releasing Preloaded Weapons...")
    
    local releasedCount = 0

    for _, weaponName in ipairs(Config.Preload.Weapons) do
        local weaponHash = GetHashKey(weaponName)

        if IsWeaponValid(weaponHash) then
            RemoveWeaponAsset(weaponHash)
            releasedCount = releasedCount + 1
            
            if Config.Debug then 
                print('^3Released Asset: ^7' .. weaponName) 
            end
        end
    end

    print("Release Complete. Freed memory for " .. releasedCount .. " weapons.")
end


RegisterCommand('weap:pre', function()
    CreateThread(function()
        PreloadWeapons()
    end)
end, false)


RegisterCommand('weap:rel', function()
    CreateThread(function()
        ReleaseWeapons()
    end)
end, false)