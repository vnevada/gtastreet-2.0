ESX = nil
local PlayerData, infected, isZombie = {}, false, false
local entitys, players, survivorBlips = {}, {}, {}

--------------------------------------------------
-- 🔧 ESX INIT
--------------------------------------------------
Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    PlayerData = xPlayer
    Citizen.Wait(1000)
    TriggerEvent("ZombieSync")
end)

--------------------------------------------------
-- ⚙️ CONFIG
--------------------------------------------------
Config = Config or {}
Config.SpawnZombie       = 25
Config.MinSpawnDistance  = 70
Config.MaxSpawnDistance  = 100
Config.DespawnDistance   = 150
Config.ZombieDamage      = 20
Config.InfectChance      = 30
Config.EnableDirectTransformOnKill = true

--------------------------------------------------
-- 🧟 MODEL & ANIM
--------------------------------------------------
local ZombieModels = {
    "a_m_m_tramp_01","a_f_m_tramp_01","a_m_m_trampbeac_01",
    "a_m_m_hillbilly_01","a_m_m_hillbilly_02","a_m_y_hippy_01","a_f_y_runner_01"
}
local WalkStyles = {
    "move_m@drunk@verydrunk","move_m@drunk@moderatedrunk","move_m@injured",
    "move_m@shadyped@a","move_m@gangster@var_i","move_lester_CaneUp"
}

--------------------------------------------------
-- 👥 PLAYER SYNC
--------------------------------------------------
RegisterNetEvent("esx_zombiesystem:playerupdate")
AddEventHandler("esx_zombiesystem:playerupdate", function(mPlayers)
    players = mPlayers
    UpdateSurvivorBlips()
end)

--------------------------------------------------
-- 🧠 SPAWN & AI ZOMBIE NPC
--------------------------------------------------
RegisterNetEvent("ZombieSync")
AddEventHandler("ZombieSync", function()
    AddRelationshipGroup("zombie")
    SetRelationshipBetweenGroups(5, GetHashKey("zombie"), GetHashKey("PLAYER"))
    SetRelationshipBetweenGroups(5, GetHashKey("PLAYER"), GetHashKey("zombie"))
    SetRelationshipBetweenGroups(0, GetHashKey("zombie"), GetHashKey("zombie"))

    Citizen.CreateThread(function()
        while true do
            Citizen.Wait(300)
            local playerPed = PlayerPedId()
            local px, py, pz = table.unpack(GetEntityCoords(playerPed))

            if #entitys < Config.SpawnZombie then
                local model = GetHashKey(ZombieModels[math.random(1, #ZombieModels)])
                RequestModel(model) while not HasModelLoaded(model) do Citizen.Wait(10) end

                local posX, posY, posZ, tries = px, py, pz + 30.0, 0
                repeat
                    tries += 1
                    local offX, offY = math.random(-Config.MaxSpawnDistance, Config.MaxSpawnDistance), math.random(-Config.MaxSpawnDistance, Config.MaxSpawnDistance)
                    posX, posY = px + offX, py + offY
                    local _, groundZ = GetGroundZFor_3dCoord(posX, posY, pz + 50.0, 1)
                    posZ = groundZ or (pz + 1.0)
                until #(vector3(posX, posY, posZ) - vector3(px, py, pz)) >= Config.MinSpawnDistance or tries > 15

                local zombie = CreatePed(4, model, posX, posY, posZ, math.random(0, 360), true, false)
                SetEntityAsMissionEntity(zombie, true, true)
                SetPedRelationshipGroupHash(zombie, GetHashKey("zombie"))

                -- 🧬 Thuộc tính
                SetEntityHealth(zombie, 850)
                SetPedArmour(zombie, 100)
                SetPedCanRagdoll(zombie, false)
                SetPedSuffersCriticalHits(zombie, false)
                SetEntityInvincible(zombie, false)
                SetPedMoveRateOverride(zombie, 1.5)
                SetEntityMaxSpeed(zombie, 7.0)
                SetPedCombatAttributes(zombie, 46, true)
                SetPedCombatAttributes(zombie, 5, true)
                SetPedCombatAttributes(zombie, 20, true)
                SetPedCombatAttributes(zombie, 142, true)
                SetPedFleeAttributes(zombie, 0, false)
                SetBlockingOfNonTemporaryEvents(zombie, false)
                DisablePedPainAudio(zombie, true)
                StopPedSpeaking(zombie, true)
                SetPedHearingRange(zombie, 9999.0)
                SetPedSeeingRange(zombie, 9999.0)
                SetPedAlertness(zombie, 3)

                local walk = WalkStyles[math.random(1, #WalkStyles)]
                RequestAnimSet(walk) while not HasAnimSetLoaded(walk) do Citizen.Wait(10) end
                SetPedMovementClipset(zombie, walk, 1.0)

                table.insert(entitys, zombie)

                -- Cho lao vào ngay
                local target = GetClosestPlayerToZombie(zombie)
                if target and not IsPedModel(target, GetHashKey("u_m_y_zombie_01")) then
                    TaskCombatPed(zombie, target, 0, 16)
                end
            end

            -- Dọn zombie xa
            for i, ped in pairs(entitys) do
                if DoesEntityExist(ped) then
                    if #(GetEntityCoords(ped) - vector3(px, py, pz)) > Config.DespawnDistance then
                        DeleteEntity(ped)
                        table.remove(entitys, i)
                    end
                else table.remove(entitys, i) end
            end
        end
    end)
end)

--------------------------------------------------
-- 🎯 CHỌN NGƯỜI GẦN NHẤT
--------------------------------------------------
function GetClosestPlayerToZombie(zombie)
    local zPos = GetEntityCoords(zombie)
    local closest, cDist = nil, 9999.0
    for id,_ in pairs(players) do
        local ply = GetPlayerFromServerId(id)
        if ply ~= -1 then
            local ped = GetPlayerPed(ply)
            if DoesEntityExist(ped) and not IsPedDeadOrDying(ped) then
                local dist = #(GetEntityCoords(ped) - zPos)
                if dist < cDist and dist < 100.0 then cDist, closest = dist, ped end
            end
        end
    end
    return closest or PlayerPedId()
end

--------------------------------------------------
-- 🩸 CẮN NGƯỜI & LÂY NHIỄM
--------------------------------------------------
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(500)
        if isZombie then goto continue end
        local player = PlayerPedId()
        for _, ped in pairs(entitys) do
            if DoesEntityExist(ped) and not IsPedDeadOrDying(ped) then
                if #(GetEntityCoords(ped) - GetEntityCoords(player)) < 1.4 then
                    SetEntityHealth(player, GetEntityHealth(player) - Config.ZombieDamage)
                    if math.random(1,100) <= Config.InfectChance then
                        TriggerEvent("zombie:Infected")
                    end
                    ShakeGameplayCam("SMALL_EXPLOSION_SHAKE", 0.05)
                end
            end
        end
        ::continue::
    end
end)

--------------------------------------------------
-- 🧟 ZOMBIE-PLAYER GIẾT NGƯỜI -> LÂY NHIỄM
--------------------------------------------------
if Config.EnableDirectTransformOnKill then
    Citizen.CreateThread(function()
        while true do
            Citizen.Wait(120)
            if isZombie and IsPedInMeleeCombat(PlayerPedId()) then
                local victim = GetMeleeTargetForPed(PlayerPedId())
                if victim and IsPedAPlayer(victim) then
                    if #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(victim)) < 2.0 then
                        if GetEntityHealth(victim) <= 120 then
                            local idx = NetworkGetPlayerIndexFromPed(victim)
                            if idx ~= -1 then
                                TriggerServerEvent("zombie:InfectPlayerByZombie", GetPlayerServerId(idx))
                            end
                        end
                    end
                end
            end
        end
    end)
end

--------------------------------------------------
-- ☣️ PHƠI NHIỄM & HÓA ZOMBIE
--------------------------------------------------
RegisterNetEvent("zombie:Infected")
AddEventHandler("zombie:Infected", function()
    if infected or isZombie then return end
    infected = true
    ESX.ShowNotification("⚠️ Bạn đã bị phơi nhiễm virus zombie!")
    Citizen.CreateThread(function()
        local t = 25
        while t > 0 and infected do
            Citizen.Wait(1000)
            t -= 1
            DrawTxt(("☣️ Sắp hóa zombie trong %d giây..."):format(t), 0.5, 0.93)
        end
        if infected then TransformToZombie() end
    end)
end)

--------------------------------------------------
-- 💀 HÓA ZOMBIE PLAYER + HIỆU ỨNG
--------------------------------------------------
function TransformToZombie()
    isZombie, infected = true, false
    TriggerServerEvent('zombie:setState', true)
    RequestModel("u_m_y_zombie_01") while not HasModelLoaded("u_m_y_zombie_01") do Citizen.Wait(10) end
    SetPlayerModel(PlayerId(), GetHashKey("u_m_y_zombie_01"))
    SetPedDefaultComponentVariation(PlayerPedId())

    SetEntityHealth(PlayerPedId(), 900)
    SetPedArmour(PlayerPedId(), 150)
    SetRunSprintMultiplierForPlayer(PlayerId(), 1.4)
    SetMeleeWeaponDamageModifier(PlayerId(), 1.5)

    -- 🌫️ Hiệu ứng
    ShakeGameplayCam("SMALL_EXPLOSION_SHAKE", 1.0)
    StartScreenEffect("DrugsMichaelAliensFightIn", 4000, false)
    StartScreenEffect("DrugsTrevorClownsFight", 6000, false)
    ESX.ShowNotification("☣️ Bạn đã hóa thành ZOMBIE!")

    AddRelationshipGroup("zombie")
    SetPedRelationshipGroupHash(PlayerPedId(), GetHashKey("zombie"))
    SetRelationshipBetweenGroups(0, GetHashKey("zombie"), GetHashKey("zombie"))
    SetRelationshipBetweenGroups(5, GetHashKey("PLAYER"), GetHashKey("zombie"))

    Citizen.CreateThread(function()
        while isZombie do
            Citizen.Wait(0)
            SetSuperJumpThisFrame(PlayerId())
            RestorePlayerStamina(PlayerId(), 1.0)
            RemoveAllPedWeapons(PlayerPedId(), true)
            if HasEntityBeenDamagedByAnyPed(PlayerPedId()) then
                ApplyForceToEntity(PlayerPedId(), 1, 0.0, -1.0, 0.2, 0.0, 0.0, 0.0, true, true, true, true)
                ClearEntityLastDamageEntity(PlayerPedId())
            end
            for _, key in ipairs({37,45,157,158,159,160,161,162,163,164,165,289,311,182,244,23,75}) do
                DisableControlAction(0, key, true)
            end
        end
    end)

    UpdateSurvivorBlips()
end

--------------------------------------------------
-- 💢 NPC ZOMBIE BỊ BẮN -> GIẬT LÙI
--------------------------------------------------
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(100)
        for i, z in pairs(entitys) do
            if DoesEntityExist(z) and not IsPedDeadOrDying(z) then
                if HasEntityBeenDamagedByAnyPed(z) or HasEntityBeenDamagedByAnyObject(z) then
                    local attacker = GetPedSourceOfDamage(z)
                    local zx, zy, zz = table.unpack(GetEntityCoords(z))
                    local fx, fy = 0.0, -1.0
                    if attacker and attacker ~= 0 and DoesEntityExist(attacker) then
                        local ax, ay, az = table.unpack(GetEntityCoords(attacker))
                        local dir = vector3(zx, zy, zz) - vector3(ax, ay, az)
                        local len = #(dir)
                        if len > 0.001 then
                            dir = dir / len
                            fx, fy = dir.x * 1.2, dir.y * 1.2
                        end
                    end
                    ApplyForceToEntity(z, 1, fx, fy, 0.3, 0.0, 0.0, 0.0, false, true, true, true, true, true)
                    ClearEntityLastDamageEntity(z)
                end
            end
        end
    end
end)

--------------------------------------------------
-- 📡 BLIP SONG PHƯƠNG
--------------------------------------------------
function UpdateSurvivorBlips()
    for _, b in pairs(survivorBlips) do if DoesBlipExist(b) then RemoveBlip(b) end end
    survivorBlips = {}

    for sid,_ in pairs(players) do
        local pid = GetPlayerFromServerId(sid)
        if pid ~= -1 and pid ~= PlayerId() then
            local ped = GetPlayerPed(pid)
            if DoesEntityExist(ped) then
                local blip = AddBlipForEntity(ped)
                SetBlipScale(blip, 0.8)
                if isZombie then
                    if not IsPedModel(ped, GetHashKey("u_m_y_zombie_01")) then
                        SetBlipSprite(blip, 1)
                        SetBlipColour(blip, 2)
                        BeginTextCommandSetBlipName("STRING")
                        AddTextComponentString("Survivor")
                        EndTextCommandSetBlipName(blip)
                    end
                else
                    if IsPedModel(ped, GetHashKey("u_m_y_zombie_01")) then
                        SetBlipSprite(blip, 84)
                        SetBlipColour(blip, 1)
                        BeginTextCommandSetBlipName("STRING")
                        AddTextComponentString("Zombie Player")
                        EndTextCommandSetBlipName(blip)
                    end
                end
                table.insert(survivorBlips, blip)
            end
        end
    end
end

Citizen.CreateThread(function() while true do Citizen.Wait(5000) UpdateSurvivorBlips() end end)

--------------------------------------------------
-- 🌎 XOÁ TOÀN BỘ NPC & XE
--------------------------------------------------
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        SetPedDensityMultiplierThisFrame(0.0)
        SetScenarioPedDensityMultiplierThisFrame(0.0, 0.0)
        SetVehicleDensityMultiplierThisFrame(0.0)
        SetRandomVehicleDensityMultiplierThisFrame(0.0)
        SetParkedVehicleDensityMultiplierThisFrame(0.0)
        SetGarbageTrucks(false); SetRandomBoats(false)
        SetCreateRandomCops(false)
        SetCreateRandomCopsNotOnScenarios(false)
        SetCreateRandomCopsOnScenarios(false)
        local pos = GetEntityCoords(PlayerPedId())
        ClearAreaOfPeds(pos.x, pos.y, pos.z, 500.0, 1)
        ClearAreaOfVehicles(pos.x, pos.y, pos.z, 500.0, false, false, false, false, false)
        RemoveVehiclesFromGeneratorsInArea(pos.x-500, pos.y-500, pos.z-500, pos.x+500, pos.y+500, pos.z+500)
    end
end)

--------------------------------------------------
-- UI
--------------------------------------------------
function DrawTxt(text,x,y)
    SetTextFont(4); SetTextScale(0.35,0.35)
    SetTextColour(255,0,0,255); SetTextCentre(true)
    SetTextEntry("STRING"); AddTextComponentString(text)
    DrawText(x,y)
end
