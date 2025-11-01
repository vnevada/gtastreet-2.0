ESX = nil
local PlayerData, isZombie = {}, false
local entitys, players, survivorBlips = {}, {}, {}

--------------------------------------------------
-- 🔧 ESX INIT
--------------------------------------------------
Citizen.CreateThread(function()
    while ESX == nil do
        ESX = exports["es_extended"]:getSharedObject()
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
Config = {
    SpawnZombie = 10,
    MinSpawnDistance = 70,
    MaxSpawnDistance = 100,
    DespawnDistance = 150,
    ZombieDamage = 20,
    EnableDirectTransformOnKill = true
}

--------------------------------------------------
-- 🧟 MODEL & ANIM
--------------------------------------------------
local ZombieModels = {
    "a_m_m_tramp_01","a_f_m_tramp_01","a_m_m_trampbeac_01",
    "a_m_m_hillbilly_01","a_m_m_hillbilly_02","a_m_y_hippy_01","a_f_y_runner_01"
}
local WalkStyles = {
    "move_m@drunk@verydrunk","move_m@drunk@moderatedrunk",
    "move_m@injured","move_m@shadyped@a","move_m@gangster@var_i","move_lester_CaneUp"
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
-- 🧠 SPAWN & AI ZOMBIE (ĐÃ THÊM SAFEZONE)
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
                    local offX, offY = math.random(-Config.MaxSpawnDistance, Config.MaxSpawnDistance),
                        math.random(-Config.MaxSpawnDistance, Config.MaxSpawnDistance)
                    posX, posY = px + offX, py + offY
                    local _, groundZ = GetGroundZFor_3dCoord(posX, posY, pz + 50.0, 1)
                    posZ = groundZ or (pz + 1.0)
                until #(vector3(posX, posY, posZ) - vector3(px, py, pz)) >= Config.MinSpawnDistance or tries > 15

                -- ⚠️ Không spawn zombie trong SAFEZONE
                if IsPlayerInSafeZone(vector3(posX, posY, posZ)) then
                    goto skip_spawn
                end

                local zombie = CreatePed(4, model, posX, posY, posZ, math.random(0, 360), true, false)
                SetEntityAsMissionEntity(zombie, true, true)
                SetPedRelationshipGroupHash(zombie, GetHashKey("zombie"))

                SetEntityHealth(zombie, 200)
                SetPedArmour(zombie, 100)
                SetPedCanRagdoll(zombie, false)
                SetPedSuffersCriticalHits(zombie, false)
                SetEntityInvincible(zombie, false)
                SetPedMoveRateOverride(zombie, 1.6)
                SetEntityMaxSpeed(zombie, 7.0)
                SetPedAlertness(zombie, 3)
                SetBlockingOfNonTemporaryEvents(zombie, true)
                DisablePedPainAudio(zombie, true)
                StopPedSpeaking(zombie, true)
                SetPedHearingRange(zombie, 9999.0)
                SetPedSeeingRange(zombie, 9999.0)

                local walk = WalkStyles[math.random(1, #WalkStyles)]
                RequestAnimSet(walk) while not HasAnimSetLoaded(walk) do Citizen.Wait(10) end
                SetPedMovementClipset(zombie, walk, 1.0)

                table.insert(entitys, zombie)
                ::skip_spawn::
            end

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
-- 👣 ZOMBIE ĐUỔI NGƯỜI GẦN NHẤT (CÓ SAFEZONE)
--------------------------------------------------
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(800)
        for _, ped in pairs(entitys) do
            if DoesEntityExist(ped) and not IsPedDeadOrDying(ped) then
                local target = GetClosestPlayerToZombie(ped)
                if target and not IsPedModel(target, GetHashKey("u_m_y_zombie_01")) then
                    local targetCoords = GetEntityCoords(target)
                    if not IsPlayerInSafeZone(targetCoords) then
                        TaskGoToEntity(ped, target, -1, 1.0, 2.0, 1073741824, 0)
                    else
                        ClearPedTasks(ped)
                        TaskWanderStandard(ped, 10.0, 10)
                    end
                else
                    ClearPedTasks(ped)
                end
            end
        end
    end
end)

--------------------------------------------------
-- 💀 ZOMBIE CHẠM NGƯỜI CHƠI → TRỪ MÁU, GIẾT = BIẾN ZOMBIE
--------------------------------------------------
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(200)
        if isZombie then goto continue end
        local player = PlayerPedId()
        local pCoords = GetEntityCoords(player)

        for _, ped in pairs(entitys) do
            if DoesEntityExist(ped) and not IsPedDeadOrDying(ped) then
                local dist = #(GetEntityCoords(ped) - pCoords)
                if dist < 1.4 then
                    if not IsPlayerInSafeZone(pCoords) then
                        SetEntityHealth(player, GetEntityHealth(player) - Config.ZombieDamage)
                        ShakeGameplayCam("SMALL_EXPLOSION_SHAKE", 0.1)
                    end
                end
            end
        end

        if not isZombie and GetEntityHealth(player) <= 101 then
            local coords = GetEntityCoords(player)
            NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, GetEntityHeading(player), true, true, false)
            ClearPedTasksImmediately(player)
            TriggerServerEvent('zombie:TransformByNPC')
        end

        ::continue::
    end
end)

--------------------------------------------------
-- ☣️ ZOMBIE-PLAYER GIẾT NGƯỜI CHƠI KHÁC
--------------------------------------------------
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

--------------------------------------------------
-- 💀 HÓA ZOMBIE PLAYER
--------------------------------------------------
RegisterNetEvent("zombie:TransformDirectly")
AddEventHandler("zombie:TransformDirectly", function()
    if not isZombie then TransformToZombie() end
end)

function TransformToZombie()
    isZombie = true
    TriggerServerEvent('zombie:setState', true)

    RequestModel("u_m_y_zombie_01") while not HasModelLoaded("u_m_y_zombie_01") do Citizen.Wait(10) end
    SetPlayerModel(PlayerId(), GetHashKey("u_m_y_zombie_01"))
    SetPedDefaultComponentVariation(PlayerPedId())

    SetEntityHealth(PlayerPedId(), 2000)
    SetPedArmour(PlayerPedId(), 300)
    SetRunSprintMultiplierForPlayer(PlayerId(), 1.4)
    if SetPlayerMeleeWeaponDamageModifier then
    SetPlayerMeleeWeaponDamageModifier(PlayerId(), 5.0)
 end
    StartScreenEffect("DrugsMichaelAliensFightIn", 4000, false)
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
            for _, key in ipairs({37,45,157,158,159,160,161,162,163,164,165,289,311,182,244,23,75}) do
                DisableControlAction(0, key, true)
            end
        end
    end)

    UpdateSurvivorBlips()
end

--------------------------------------------------
-- 📡 BLIP SONG PHƯƠNG
--------------------------------------------------
function UpdateSurvivorBlips()
    -- Xóa toàn bộ blip cũ
    for _, b in pairs(survivorBlips) do
        if DoesBlipExist(b) then RemoveBlip(b) end
    end
    survivorBlips = {}

    -- Kiểm tra danh sách người chơi hợp lệ
    if not players or type(players) ~= "table" then return end

    for sid, _ in pairs(players) do
        local pid = GetPlayerFromServerId(sid)
        if pid ~= -1 and pid ~= PlayerId() then
            local ped = GetPlayerPed(pid)
            if DoesEntityExist(ped) and not IsEntityDead(ped) then
                -- Tạo blip mới
                local blip = AddBlipForEntity(ped)
                SetBlipScale(blip, 0.8)
                SetBlipAsShortRange(blip, true)

                if isZombie then
                    -- Nếu mình là zombie, chỉ thấy người sống
                    if not IsPedModel(ped, GetHashKey("u_m_y_zombie_01")) then
                        SetBlipSprite(blip, 1) -- dot
                        SetBlipColour(blip, 2) -- xanh lá
                        BeginTextCommandSetBlipName("STRING")
                        AddTextComponentString("Survivor")
                        EndTextCommandSetBlipName(blip)
                    else
                        -- Nếu người kia cũng là zombie, xóa blip
                        RemoveBlip(blip)
                    end
                else
                    -- Nếu mình là người, chỉ thấy zombie
                    if IsPedModel(ped, GetHashKey("u_m_y_zombie_01")) then
                        SetBlipSprite(blip, 84) -- icon đầu lâu
                        SetBlipColour(blip, 1) -- đỏ
                        BeginTextCommandSetBlipName("STRING")
                        AddTextComponentString("Zombie Player")
                        EndTextCommandSetBlipName(blip)
                    else
                        -- Người - người thì không cần thấy nhau
                        RemoveBlip(blip)
                    end
                end

                table.insert(survivorBlips, blip)
            end
        end
    end
end

-- 🕒 Thread cập nhật blip mỗi 5 giây
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(5000)
        -- Gọi hàm cập nhật blip
        UpdateSurvivorBlips()
    end
end)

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
        SetGarbageTrucks(false)
        SetRandomBoats(false)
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
-- 🏰 SAFE ZONE SYSTEM
--------------------------------------------------
SafeZones = {
    {coords = vector3(293.45, -1383.38, 31.44), radius = 90.0, blip = {sprite = 280, color = 2, label = "Safe Zone"}},
    {coords = vector3(3053.84, -4716.13, 15.26), radius = 200.0, blip = {sprite = 280, color = 2, label = "Safe Zone"}},
    {coords = vector3(398.62, -1626.29, 29.49), radius = 90.0, blip = {sprite = 280, color = 2, label = "Safe Zone"}},
    {coords = vector3(-2199.22, 3069.94, 35.50), radius = 500.0, blip = {sprite = 280, color = 2, label = "Safe Zone"}}

}

function IsPlayerInSafeZone(coords)
    for _, zone in pairs(SafeZones) do
        if #(coords - zone.coords) < zone.radius then return true end
    end
    return false
end

Citizen.CreateThread(function()
    print("[SAFEZONE] Đã kích hoạt, không hiển thị trên bản đồ.")
end)

Citizen.CreateThread(function()
    local wasInside = false
    while true do
        Citizen.Wait(1000)
        local playerCoords = GetEntityCoords(PlayerPedId())
        local inside = IsPlayerInSafeZone(playerCoords)
        if inside and not wasInside then
            ESX.ShowNotification("🛡️ Bạn đã vào SAFE ZONE - Khu vực an toàn!")
            wasInside = true
        elseif not inside and wasInside then
            ESX.ShowNotification("⚠️ Bạn đã rời khỏi SAFE ZONE! Hãy cẩn thận!")
            wasInside = false
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000)
        if isZombie then
            local playerPed = PlayerPedId()
            if IsPedDeadOrDying(playerPed) then
                local deathCoords = GetEntityCoords(playerPed)
                ESX.ShowNotification("💀 Bạn đã chết... sẽ hồi sinh sau 15 giây.")

                Citizen.Wait(15000) -- đợi 15s
                -- Hồi sinh tại vị trí gần chỗ chết
                local offsetX = math.random(-10, 10)
                local offsetY = math.random(-10, 10)
                local newX, newY, newZ = deathCoords.x + offsetX, deathCoords.y + offsetY, deathCoords.z

                NetworkResurrectLocalPlayer(newX, newY, newZ, GetEntityHeading(playerPed), true, true, false)
                ClearPedTasksImmediately(playerPed)

                -- Đảm bảo player vẫn là zombie
                TriggerEvent("zombie:TransformDirectly")
                ESX.ShowNotification("☣️ Bạn đã hồi sinh với bản năng thây ma!")

                Citizen.Wait(5000) -- chống loop double respawn
            end
        end
    end
end)
