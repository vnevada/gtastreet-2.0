-- firescript_client.lua (optimized)

Fire = {
	active = {}, -- fireId → {
	--   flames = { [flameIndex] = handle },
	--   particles = { [flameIndex] = { fx1, fx2, ... } },
	--   coords = { [flameIndex] = vec3 },
	--   sound = { [flameIndex] = soundId },
	--   weakening = { [flameIndex] = true/false }
	-- }
}

-- ⚠️ Các mảng toàn cục dùng cho hiệu ứng phụ/nhẹ
local fireParticlesFlat = {} -- vẫn giữ nếu muốn stop-all nhanh
local fireCoordsList = {} -- danh sách vùng cháy để loop đốt entity (đã chống trùng)
local fireFXMap = {} -- debug marker map (không dùng cũng được)
local extinguishedFireIds = {}
local fadingParticles = {} -- không dùng trong bản này, giữ để tương thích
local fireExtinguished = false

-- ==========
-- Utils
-- ==========
local function SafeNumber(v)
	if type(v) == "number" then
		return v
	end
	if type(v) == "string" then
		local n = tonumber(v)
		if n ~= nil then
			return n
		end
	end
	return nil
end

-- Nhận: vector3 userdata, hoặc table {x,y,z} / {posX,posY,posZ}
local function ToVec3(p)
	if type(p) == "vector3" then
		return p
	end
	if type(p) == "table" then
		local x = SafeNumber(p.x or p.posX)
		local y = SafeNumber(p.y or p.posY)
		local z = SafeNumber(p.z or p.posZ)
		if x and y and z then
			return vector3(x, y, z)
		end
	end
	return nil
end

local function vecEqual(a, b, eps)
	eps = eps or 0.05
	return a and b and #(a - b) <= eps
end

-- thêm coords vào danh sách toàn cục, chống trùng
local function addUniqueFireCoord(v3)
	for _, c in ipairs(fireCoordsList) do
		if vecEqual(c, v3, 0.05) then
			return
		end
	end
	table.insert(fireCoordsList, v3)
end

-- ✅ Lấy ground Z an toàn
local function GetSafeGroundZ(x, y, startZ)
	for z = startZ + 10.0, startZ - 10.0, -0.5 do
		local found, groundZ = GetGroundZFor_3dCoord(x, y, z)
		if found then
			return groundZ
		end
	end
	return startZ
end

-- Trả về (isInterior:boolean, interiorId:number)
local function IsInteriorAtCoords(coords)
	local interiorId = GetInteriorAtCoords(coords.x, coords.y, coords.z)
	return (interiorId ~= 0), interiorId
end

-- Nếu interior → giữ nguyên Z; nếu ngoài trời → lấy ground Z
local function ComputeFireZ(coords)
	local isInterior, interiorId = IsInteriorAtCoords(coords)
	if isInterior then
		PinInteriorInMemory(interiorId) -- tránh tụt streaming
		return coords.z, interiorId
	else
		local groundZ = GetSafeGroundZ(coords.x, coords.y, coords.z)
		return groundZ, 0
	end
end

-- ==========
-- Events
-- ==========

-- Server yêu cầu client tạo cụm lửa
RegisterNetEvent("firefighter:clientCreateCluster")
AddEventHandler("firefighter:clientCreateCluster", function(fireId, coordsList)
	-- Không bắn syncFireForJobUI nữa (đường sync mới đã có)
	-- TriggerServerEvent("firefighter:syncFireForJobUI", fireId, coordsList) -- GIỮ TẮT

	if not coordsList or #coordsList == 0 then
		return
	end

	for _, coords in ipairs(coordsList) do
		CreateFireAtCoords(coords, fireId)
	end

	-- Tuỳ chọn: spawn nạn nhân 1 lần tại vị trí đầu tiên
	if coordsList[1] then
		TriggerEvent("firefighter:spawnVictimsForFire", fireId, coordsList[1])
	end
end)

RegisterNetEvent("firefighter:returnFireId")
AddEventHandler("firefighter:returnFireId", function(fireId, coords)
	if not coords then
		return
	end
	CreateFireAtCoords(coords, fireId)
	TriggerEvent("firefighter:spawnVictimsForFire", fireId, coords)
end)

-- Đã dập xong toàn đám (server báo)
RegisterNetEvent("firefighter:fireExtinguished")
AddEventHandler("firefighter:fireExtinguished", function(fireId)
	if not extinguishedFireIds[fireId] then
		extinguishedFireIds[fireId] = true
		TriggerEvent("tNotif:show", {
			type = "success",
			title = "🔥 Đám cháy đã dập",
			message = ("Đám cháy #%d đã được xử lý hoàn toàn."):format(fireId),
			duration = 6,
		})
	end
end)

-- Thông báo tên đường (đẹp UI thôi)
RegisterNetEvent("firefighter:notifyStreetName")
AddEventHandler("firefighter:notifyStreetName", function(data)
	local coords = data.coords
	local stage = data.stage or 1
	local streetHash = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
	local streetName = GetStreetNameFromHashKey(streetHash)
	local message = ("🔥 Phát hiện một đám cháy ở %s với cấp độ %d"):format(
		streetName or "khu vực không xác định",
		stage
	)
	TriggerEvent("tNotif:show", {
		type = "lsfd",
		title = "Cảnh báo cháy",
		message = message,
		duration = 8,
	})
end)

-- ==========
-- Discord log (nếu cần dùng ở client)
-- ==========
local function sendDiscordLog(title, message, color)
	local discordWebhook = Config.Discordlog
	if not discordWebhook or discordWebhook == "" then
		return
	end
	local embed = { { title = title, description = message, color = color or 16711680 } }
	PerformHttpRequest(
		discordWebhook,
		function() end,
		"POST",
		json.encode({ username = "FireScript Logger", embeds = embed }),
		{ ["Content-Type"] = "application/json" }
	)
end

-- ==========
-- Lệnh clear local fx (dev)
-- ==========
RegisterCommand("clearfire", function()
	-- stop tất cả particle local
	for _, fx in ipairs(fireParticlesFlat) do
		StopParticleFxLooped(fx, false)
	end
	fireParticlesFlat = {}
	fireCoordsList = {}

	-- dập lửa thật trên entity nếu đang cháy
	for _, ped in ipairs(GetGamePool("CPed")) do
		if IsEntityOnFire(ped) then
			StopEntityFire(ped)
		end
	end
	for _, veh in ipairs(GetGamePool("CVehicle")) do
		if IsEntityOnFire(veh) then
			StopEntityFire(veh)
		end
	end
end, false)

-- ==========
-- Tạo/dập lửa
-- ==========

-- ✅ Tạo flame (1 điểm cháy) cho fireId
function CreateFireAtCoords(coords, fireId)
	if not coords or not fireId then
		return
	end

	local flame = { dict = "core", particle = "fire_object", stack = 3, height = 0.4, scale = 3.0 }
	local smoke =
		{ dict = "des_gas_station", particle = "ent_ray_paleto_gas_plume_L", stack = 2, height = 6.0, scale = 1.0 }

	RequestNamedPtfxAsset(flame.dict)
	RequestNamedPtfxAsset(smoke.dict)
	while not HasNamedPtfxAssetLoaded(flame.dict) or not HasNamedPtfxAssetLoaded(smoke.dict) do
		Wait(0)
	end

	-- init container
	Fire.active[fireId] = Fire.active[fireId]
		or {
			flames = {},
			particles = {},
			coords = {},
			sound = {},
			weakening = {},
		}

	Citizen.CreateThread(function()
		local fireZ = ComputeFireZ(coords)

		-- Tạo 1 flame mới
		local flameIndex = #Fire.active[fireId].flames + 1
		Fire.active[fireId].particles[flameIndex] = {} -- mảng fx cho riêng flame này

		-- 1) Particle FLAME
		for i = 0, flame.stack - 1 do
			UseParticleFxAssetNextCall(flame.dict)
			local fx = StartParticleFxLoopedAtCoord(
				flame.particle,
				coords.x,
				coords.y,
				fireZ + i * flame.height,
				0.0,
				0.0,
				0.0,
				flame.scale,
				false,
				false,
				false,
				false
			)
			table.insert(Fire.active[fireId].particles[flameIndex], fx)
			table.insert(fireParticlesFlat, fx)
		end

		-- 2) Particle SMOKE
		for i = 0, smoke.stack - 1 do
			UseParticleFxAssetNextCall(smoke.dict)
			local fx = StartParticleFxLoopedAtCoord(
				smoke.particle,
				coords.x,
				coords.y,
				fireZ + i * smoke.height,
				0.0,
				0.0,
				0.0,
				smoke.scale,
				false,
				false,
				false,
				false
			)
			table.insert(Fire.active[fireId].particles[flameIndex], fx)
			table.insert(fireParticlesFlat, fx)
		end

		-- 3) Script fire + coords (coords chỉ thêm 1 lần cho flame, KHÔNG thêm theo layer particle)
		local fireHandle = StartScriptFire(coords.x, coords.y, fireZ, 25, true)
		Fire.active[fireId].flames[flameIndex] = fireHandle

		local v3 = ToVec3(spot)
		if v3 then
			SpawnVictimNPC(fireId, v3)
			Wait(50)
		end
		Fire.active[fireId].coords[flameIndex] = v3
		addUniqueFireCoord(v3)

		-- 4) Âm thanh
		local sid = GetSoundId()
		PlaySoundFromCoord(sid, "LAMAR1_WAREHOUSE_FIRE", coords.x, coords.y, fireZ, 0, 0, 0, 0)
		Fire.active[fireId].sound[flameIndex] = sid
	end)
end

-- ✅ Dập 1 flame
function RemoveFlame(fireId, flameIndex)
	local data = Fire.active[fireId]
	if not data then
		return
	end

	-- 1) Tắt script fire
	local fh = data.flames[flameIndex]
	if fh then
		RemoveScriptFire(fh)
		data.flames[flameIndex] = nil
	end

	-- 2) Fade-out đúng các fx của flameIndex
	local list = data.particles[flameIndex]
	if list then
		for _, fxHandle in ipairs(list) do
			for alpha = 255, 0, -25 do
				SetParticleFxLoopedAlpha(fxHandle, alpha, false)
				Wait(10)
			end
			StopParticleFxLooped(fxHandle, false)
		end
		data.particles[flameIndex] = nil
	end

	-- 3) Gỡ sound đúng flameIndex
	if data.sound[flameIndex] then
		local sid = data.sound[flameIndex]
		StopSound(sid)
		ReleaseSoundId(sid)
		data.sound[flameIndex] = nil
	end

	-- 4) Xoá marker/coords của flameIndex khỏi danh sách toàn cục (nếu không còn ngọn nào dùng cùng coords)
	local removed = data.coords[flameIndex]
	data.coords[flameIndex] = nil
	if removed then
		-- chỉ xoá khỏi fireCoordsList nếu không flame nào khác còn dùng toạ độ này
		local stillUsed = false
		for _, other in pairs(data.coords) do
			if vecEqual(other, removed, 0.05) then
				stillUsed = true
				break
			end
		end
		if not stillUsed then
			for i = #fireCoordsList, 1, -1 do
				if vecEqual(fireCoordsList[i], removed, 0.05) then
					table.remove(fireCoordsList, i)
					break
				end
			end
		end
	end

	-- 5) Nếu đám đã hết flame → báo server kết thúc
	local anyLeft = false
	for _, handle in pairs(data.flames) do
		if handle ~= nil then
			anyLeft = true
			break
		end
	end

	if not anyLeft then
		TriggerServerEvent("firefighter:extinguishFire", fireId)
		Fire.active[fireId] = nil
	end
end

-- ==========
-- Weakening (yếu ngọn trước khi tắt hẳn)
-- ==========

local sprayCounters = {} -- key "fireId_flameIndex" → count
Citizen.CreateThread(function()
	while true do
		Wait(250)

		local ped = PlayerPedId()
		local pos = GetEntityCoords(ped)
		local weapon = GetSelectedPedWeapon(ped)

		local isExtinguisherShoot = (weapon == GetHashKey("WEAPON_FIREEXTINGUISHER") and IsPedShooting(ped))
		local sprayingWithTruck = false
		local origin = pos
		local threshold = 5.0

		if IsPedInAnyVehicle(ped, false) then
			local veh = GetVehiclePedIsIn(ped, false)
			local modelHash = GetEntityModel(veh)
			if modelHash == GetHashKey("firetruk") or modelHash == GetHashKey("firehawk") then
				if IsControlPressed(0, 25) then
					sprayingWithTruck = true
					origin = GetOffsetFromEntityInWorldCoords(veh, 0.0, 4.0, 1.5)
					threshold = 20.0
				end
			end
		end

		if not isExtinguisherShoot and not sprayingWithTruck then
			sprayCounters = {}
		else
			for fireId, data in pairs(Fire.active) do
				for flameIndex, flameCoords in pairs(data.coords or {}) do
					local dist = #(origin - flameCoords)
					local key = ("%d_%d"):format(fireId, flameIndex)
					if dist < threshold then
						local c = (sprayCounters[key] or 0) + 1
						sprayCounters[key] = c

						-- bắt đầu weaken ở mốc ~17 tick (~4s)
						if c == 17 and not (data.weakening and data.weakening[flameIndex]) then
							data.weakening = data.weakening or {}
							data.weakening[flameIndex] = true
							StartWeakeningEffect(fireId, flameIndex)
						end

						-- dập hẳn ở mốc ~34 tick (~8.5s)
						if c >= 34 then
							RemoveFlame(fireId, flameIndex)
							TriggerServerEvent("firefighter:extinguishFlame", fireId, flameIndex)
							sprayCounters[key] = nil
							if data.weakening then
								data.weakening[flameIndex] = nil
							end
						end
					else
						sprayCounters[key] = nil
						if data.weakening then
							data.weakening[flameIndex] = nil
						end
					end
				end
			end
		end
	end
end)

function StartWeakeningEffect(fireId, flameIndex)
	local data = Fire.active[fireId]
	if not data then
		return
	end
	local list = data.particles and data.particles[flameIndex]
	if not list or not list[1] then
		return
	end

	Citizen.CreateThread(function()
		-- chỉ scale/alpha 1 fx đại diện (nhẹ tài nguyên), hoặc vòng toàn bộ nếu muốn
		local fx = list[1]
		for i = 10, 0, -1 do
			local alpha = i / 10.0
			local scale = 3.0 * alpha
			SetParticleFxLoopedAlpha(fx, alpha)
			SetParticleFxLoopedScale(fx, scale)
			Wait(200)
		end
	end)
end

-- ==========
-- Đốt entity quanh vùng cháy (nhẹ tải hơn)
-- ==========

Citizen.CreateThread(function()
	while true do
		-- tần suất thấp hơn; nếu nhiều điểm cháy, tự động tăng delay 1 chút
		local delay = 1200 + (math.min(#fireCoordsList, 20) * 30)
		Wait(delay)

		if #fireCoordsList == 0 then
			goto continue
		end

		-- 1) Ped
		local peds = GetGamePool("CPed")
		if peds and #peds > 0 then
			for _, ped in ipairs(peds) do
				if DoesEntityExist(ped) and not IsPedDeadOrDying(ped, true) then
					local pedPos = GetEntityCoords(ped)
					for _, fpos in ipairs(fireCoordsList) do
						if #(pedPos - fpos) < 3.0 then
							if not IsEntityOnFire(ped) then
								StartEntityFire(ped)
							end
							break
						end
					end
				end
			end
		end

		-- 2) Vehicle (đừng dùng IsPedAPlayer cho vehicle!)
		local vehs = GetGamePool("CVehicle")
		if vehs and #vehs > 0 then
			for _, veh in ipairs(vehs) do
				if DoesEntityExist(veh) then
					local vehPos = GetEntityCoords(veh)
					for _, fpos in ipairs(fireCoordsList) do
						if #(vehPos - fpos) < 3.5 then
							if not IsEntityOnFire(veh) then
								StartEntityFire(veh)
							end
							break
						end
					end
				end
			end
		end

		::continue::
	end
end)

-- ==========
-- Bảo hộ khi mặc đồ cứu hỏa
-- ==========

local isBurning = false
local lastDamage = 0
Citizen.CreateThread(function()
	while true do
		Wait(250)
		local ped = PlayerPedId()
		if not DoesEntityExist(ped) then
			goto cont
		end

		local pos = GetEntityCoords(ped)
		local health = GetEntityHealth(ped)

		-- 👕 Kiểm tra trang phục bảo hộ (tuỳ server của bạn)
		local jacket = GetPedDrawableVariation(ped, 11)
		local pants = GetPedDrawableVariation(ped, 4)
		local helmet = GetPedPropIndex(ped, 0)
		local isWearingFireSuit = (jacket == 314 or jacket == 315) and pants == 120 and helmet == 137

		-- Gần ngọn lửa?
		local nearFire = false
		for _, data in pairs(Fire.active) do
			for _, flameCoords in pairs(data.coords or {}) do
				if #(pos - flameCoords) < 1.5 then
					nearFire = true
					break
				end
			end
			if nearFire then
				break
			end
		end

		if isWearingFireSuit then
			if IsEntityOnFire(ped) then
				StopEntityFire(ped)
			end
			SetEntityInvincible(ped, true)
			SetPedSuffersCriticalHits(ped, false)
			SetEntityProofs(ped, true, true, true, true, true, true, true, true)

			if nearFire then
				local now = GetGameTimer()
				if now - lastDamage >= Config.Timedamage then
					lastDamage = now
					if health > 1 then
						SetEntityHealth(ped, health - Config.Healthprotect)
					end
				end
			end
		else
			-- tắt bảo hộ
			if GetPlayerInvincible(PlayerId()) then
				SetEntityInvincible(ped, false)
				SetPedSuffersCriticalHits(ped, true)
				SetEntityProofs(ped, false, false, false, false, false, false, false, false)
			end
		end

		::cont::
	end
end)
