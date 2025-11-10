local selectedAnimations = {}
local isDataLoaded = false

local function populateAnimations(savedAnims)
    savedAnims = savedAnims or {}
    for _, groupName in ipairs(Config.Groups) do
        local groupHash = GetHashKey(groupName)
        local animKey = savedAnims[groupName] or Config.DefaultAnimations[groupName]
        
        if animKey and Config.Animations[animKey] then
            selectedAnimations[groupHash] = Config.Animations[animKey].anim
        else
            selectedAnimations[groupHash] = Config.FallbackAnim
        end
    end
end

CreateThread(function()
    -- Wait until the player has loaded into the game world
    while not NetworkIsPlayerActive(PlayerId()) do
        Wait(500)
    end
    
    isDataLoaded = false
    populateAnimations({}) 
    TriggerServerEvent('lavie_animdraw:server:loadAnims')
end)

RegisterNetEvent('lavie_animdraw:client:loadAnims', function(savedAnims)
    populateAnimations(savedAnims)
    isDataLoaded = true
end)

exports('getWeaponAnim', function(weaponGroup)
    while not isDataLoaded do
        Wait(10)
    end
    return selectedAnimations[weaponGroup] or Config.FallbackAnim
end)

local function openGroupAnimationMenu(group)
    local options = {}
    for animKey, animData in pairs(Config.Animations) do
        table.insert(options, {
            title = animData.title,
            description = animData.description,
            onSelect = function()
                local groupHash = GetHashKey(group)
                selectedAnimations[groupHash] = animData.anim
                TriggerServerEvent('lavie_animdraw:server:saveAnim', group, animKey)
                lib.notify({
                    title = 'Đã lưu Animation',
                    description = ('Đã thiết lập animation %s cho nhóm %s'):format(animData.title, group),
                    type = 'success'
                })
            end
        })
    end

    lib.registerContext({
        id = 'group_animation_menu',
        title = 'Chọn Animation cho ' .. group,
        options = options
    })
    lib.showContext('group_animation_menu')
end

local function openAnimationMenu()
    local options = {}
    for _, groupName in ipairs(Config.Groups) do
        table.insert(options, {
            title = groupName,
            description = "Chọn animation cho nhóm vũ khí này",
            onSelect = function()
                openGroupAnimationMenu(groupName)
            end
        })
    end

    lib.registerContext({
        id = 'animation_menu',
        title = 'Chọn Nhóm Vũ Khí',
        options = options
    })
    lib.showContext('animation_menu')
end

RegisterCommand('selanim', function()
    openAnimationMenu()
end, false)