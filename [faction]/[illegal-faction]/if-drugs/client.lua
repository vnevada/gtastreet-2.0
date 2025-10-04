local v = exports.core_function

RegisterNetEvent('DrugCore:client:SendErrorMessage', function(playerId, message)
    v:SendErrorMessage(playerId, message)
end)

RegisterNetEvent('DrugCore:client:SendClientMessage', function(playerId, message)
    v:SendClientMessage(playerId, 255, 255, 255, message)
end)

function GetPlayerAddiction()
    local playerId = GetPlayerServerId(PlayerId())
    local addiction = 0
    ESX.TriggerServerCallback('DrugCore:client:GetPlayerAddiction', function(cb)
        addiction = cb
    end, playerId)
    Wait(100)
    local level = 1
    for i = 1, #Config.Addiction do
        if tonumber((addiction or 0)) < tonumber(Config.Addiction[i]) then
            level = i
            break
        end
    end
    return level
end

function SetPlayerUsed(value)
    local playerId = GetPlayerServerId(PlayerId())
    TriggerServerEvent('DrugCore:client:SetPlayerAddiction', playerId, value)
end

-------------------------------------------------- BASIC EFFECT --------------------------------------------------
local ped = nil

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if not LocalPlayer.state.isInjured and not LocalPlayer.state.isDead and LocalPlayer.state.BasicEffect ~= nil and LocalPlayer.state.BasicEffect > 0 then
            local effectTime = LocalPlayer.state.BasicEffect
            LocalPlayer.state:set('BasicEffect', effectTime - 1, true)
        end
    end
end)

function SetEntityLookAtEntity(entity1, entity2)
    local p1 = GetEntityCoords(entity1, true)
    local p2 = GetEntityCoords(entity2, true)

    local dx = p2.x - p1.x
    local dy = p2.y - p1.y

    local heading = GetHeadingFromVector_2d(dx, dy)
    SetEntityHeading( entity1, heading )
end

function CreatePedEffect()
    if ped then
        DeletePed(ped)
        DeleteEntity(ped)
    end
    local modelRand = math.random(1, 13)
    local model = 'a_c_chimp'
    if modelRand < 2 then model = 'a_c_chimp'
    elseif modelRand > 1 and modelRand < 7 then model = 's_m_y_prismuscl_01'
    elseif modelRand > 6 and modelRand < 10 then model = 'hc_gunman'
    else model = 's_m_y_cop_01'
    end

    local x = math.random(2, 5)
    local y = math.random(2, 5)
    local playerCoords = GetEntityCoords(PlayerPedId())

    DoScreenFadeOut(800)

    while not IsScreenFadedOut() do
        Wait(500)
    end
    RequestModel(GetHashKey(model))
    while not HasModelLoaded(GetHashKey(model)) do
        Citizen.Wait(1)
    end
    while not HasAnimDictLoaded('divined@tdances@new') do RequestAnimDict('divined@tdances@new') Citizen.Wait(0) end
    ped = CreatePed(0, GetHashKey(model), playerCoords.x+x, playerCoords.y+y, playerCoords.z-1.0, 1.0, false, false)
    SetEntityLookAtEntity(ped, PlayerPedId())
    TaskPlayAnim(ped, "divined@tdances@new", "dtdance1", 8.0, -8.0, -1, 1, 0, false, false, false)
    DoScreenFadeIn(800)
end

local TimecycLeft = -1

RegisterNetEvent('vDrug:client:SetDrugEffect', function()
    SetDrugEffect()
end)

function SetDrugEffect()
    local playerPed = PlayerPedId()

    local effectTime = LocalPlayer.state.BasicEffect or 0
    LocalPlayer.state:set('BasicEffect', effectTime + 40, true)

    RequestAnimSet("move_m@hipster@a") 
    while not HasAnimSetLoaded("move_m@hipster@a") do
      Citizen.Wait(0)
    end    

    DoScreenFadeOut(300)

    while not IsScreenFadedOut() do
        Wait(500)
    end
    TaskStartScenarioInPlace(playerPed, "WORLD_HUMAN_SMOKING_POT", 0, 1)
    Citizen.Wait(1000)
    SetTimecycleModifier("spectator5")
    SetPedIsDrunk(playerPed, true)
    SetPedMotionBlur(playerPed, true)
    SetPedMovementClipset(playerPed, "move_m@hipster@a", true)

    RequestAnimSet("MOVE_M@DRUNK@SLIGHTLYDRUNK") 
    while not HasAnimSetLoaded("MOVE_M@DRUNK@SLIGHTLYDRUNK") do
      Citizen.Wait(0)
    end    
    SetPedMotionBlur(PlayerPedId(), true)
    SetPedMovementClipset(PlayerPedId(), "MOVE_M@DRUNK@SLIGHTLYDRUNK", true)
    SetPedIsDrunk(PlayerPedId(), true)
    SetPedAccuracy(PlayerPedId(), 0)
    TimecycLeft = 60
    DoScreenFadeIn(300)
end

Citizen.CreateThread(function()
    while true do
        Wait(100)
        if LocalPlayer.state.BasicEffect ~= nil and LocalPlayer.state.BasicEffect > 0 then
            if ped then
                Wait(3000)
                DoScreenFadeOut(800)
                while not IsScreenFadedOut() do
                    Wait(500)
                end
                local x = math.random(-5, 5)
                local y = math.random(-5, 5)
                local playerCoords = GetEntityCoords(PlayerPedId())
                SetEntityCoords(ped, playerCoords.x+x, playerCoords.y+y, playerCoords.z-1.0)
                SetEntityLookAtEntity(ped, PlayerPedId())
                -- TriggerServerEvent('InteractSound_SV:PlayOnOne', GetPlayerServerId(PlayerId()), ('sound-drug-%s'):format(math.random(1, 2)), 0.6)
                DoScreenFadeIn(800)
            end
        else
            if ped then
                DeletePed(ped)
                DeleteEntity(ped)
                SetTimecycleModifier()
            end
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        Wait(1000)
        if TimecycLeft > 0 then
            TimecycLeft = TimecycLeft - 1
        else
            SetTimecycleModifier()
        end

        if TimecycLeft == 0 then
            TimecycLeft = -1
            SetTimecycleModifier()
        end
    end
end)
