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

function GetSafeGroundZ(x, y, startZ)
	for z = startZ + 10.0, startZ - 10.0, -0.5 do
		local found, groundZ = GetGroundZFor_3dCoord(x, y, z, true) -- <== thêm true
		if found then
			return groundZ - 0.02 -- ép xuống nhẹ để không lơ lửng
		end
	end
	return startZ
end

-- Trả về (isInterior:boolean, interiorId:number)
local function IsInteriorAtCoords(coords)
	local interiorId = GetInteriorAtCoords(coords.x, coords.y, coords.z)
	return (interiorId ~= 0), interiorId
end

-- Tìm mặt sàn/đồ vật dưới chân (ưu tiên “thấp nhất” trong cột dọc)
local function RaycastDown(x, y, zTop, zBottom)
	local ray = StartExpensiveSynchronousShapeTestLosProbe(x, y, zTop, x, y, zBottom, -1, 0, 4)
	local _, hit, endCoords = GetShapeTestResult(ray)
	if hit then
		return endCoords.z
	end
	return nil
end

local function ComputeFireZ(coords)
	local x, y, z = coords.x, coords.y, coords.z

	-- 1) Nếu là INTERIOR: GIỮ Z BẠN SET (chỉ trừ nhẹ để không “bay”)
	local interiorId = GetInteriorAtCoords(x, y, z)
	if interiorId ~= 0 then
		return z - 0.02
	end

	-- 2) Ngoài trời/không interior: raycast xuống trước
	local ray = StartExpensiveSynchronousShapeTestLosProbe(x, y, z + 10.0, x, y, z - 50.0, -1, 0, 4)
	local _, hit, endCoords = GetShapeTestResult(ray)
	if hit then
		return endCoords.z - 0.02
	end

	-- 3) Fallback ground
	local ok, gz = GetGroundZFor_3dCoord(x, y, z, true)
	if ok then
		return gz - 0.02
	end

	return z
end

local function ExtinguisherHasDurability()
	local items = exports.ox_inventory:Search("slots", "WEAPON_FIREEXTINGUISHER")
	if items and items[1] then
		local durability = items[1].metadata and items[1].metadata.durability or 0
		return durability > 0
	end
	return false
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
	-- if coordsList[1] then
	-- 	TriggerEvent("firefighter:spawnVictimsForFire", fireId, coordsList[1])
	-- end
end)

RegisterNetEvent("firefighter:returnFireId")
AddEventHandler("firefighter:returnFireId", function(fireId, coords)
	if not coords then
		return
	end
	CreateFireAtCoords(coords, fireId)
	-- TriggerEvent("firefighter:spawnVictimsForFire", fireId, coords)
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
	RemoveEntireFire(fireId)
end)

-- Server yêu cầu client xoá 1 flame cụ thể (đồng bộ đa người chơi)
RegisterNetEvent("firefighter:remoteRemoveFlame")
AddEventHandler("firefighter:remoteRemoveFlame", function(fireId, flameIndex)
	local data = Fire.active[fireId]
	if not data or not data.flames or not data.flames[flameIndex] then
		return
	end
	-- dùng RemoveFlame để giữ hiệu ứng fade-out & dọn sạch đúng chuẩn
	RemoveFlame(fireId, flameIndex)
end)

-- Xoá toàn bộ flame/particle/sound của 1 fireId
local function RemoveEntireFire(fireId)
	local data = Fire.active[fireId]
	if not data then
		return
	end

	-- Quét qua tất cả flameIndex hiện có để gọi RemoveFlame (có fade/cleanup)
	for idx, fh in pairs(data.flames or {}) do
		if fh then
			RemoveFlame(fireId, idx)
		end
	end

	-- Dọn entry để tránh leak
	Fire.active[fireId] = nil
end

-- Server báo: dọn sạch toàn bộ khi đám cháy kết thúc (đồng bộ mọi client)
RegisterNetEvent("firefighter:remoteRemoveFire")
AddEventHandler("firefighter:remoteRemoveFire", function(fireId)
	RemoveEntireFire(fireId)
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

-- firescript_client.lua
function CreateFireAtCoords(coords, fireId)
	if not coords or not fireId then
		return
	end

	local flame = { dict = "core", particle = "fire_object", stack = 3, height = 0.40, scale = 3.0 }
	local smoke =
		{ dict = "des_gas_station", particle = "ent_ray_paleto_gas_plume_L", stack = 2, height = 6.0, scale = 1.0 }

	RequestNamedPtfxAsset(flame.dict)
	RequestNamedPtfxAsset(smoke.dict)
	while not HasNamedPtfxAssetLoaded(flame.dict) or not HasNamedPtfxAssetLoaded(smoke.dict) do
		Wait(0)
	end

	-- init container
	Fire.active[fireId] = Fire.active[fireId]
		or { flames = {}, particles = {}, coords = {}, sound = {}, weakening = {} }

	Citizen.CreateThread(function()
		local x, y, z = coords.x, coords.y, coords.z
		local fireZ

		-- ✓ Nếu là interior: raycast NGẮN xuống để bắt đúng bề mặt sàn (không dùng ground ngoài trời)
		if GetInteriorAtCoords(x, y, z) ~= 0 then
			-- quét theo “bậc thang” từ ngay trên xuống dưới ~2m để hốt sàn nội thất (tránh dính trần/mái)
			local hitZ
			for topOff = 0.50, -0.50, -0.25 do
				local ray = StartExpensiveSynchronousShapeTestLosProbe(
					x,
					y,
					z + topOff, -- điểm cao hơn Z set 0.5
					x,
					y,
					z - 2.00, -- quét xuống sâu 2m
					-1,
					0,
					4
				)
				local _, hit, endCoords = GetShapeTestResult(ray)
				if hit then
					hitZ = endCoords.z
					break
				end
			end
			fireZ = (hitZ or z) - 0.06 -- ép nhẹ xuống để không “bay”; offset nhỏ hơn cho interior
		else
			-- ✓ Ngoài trời: raycast sâu để bám nền
			local ray = StartExpensiveSynchronousShapeTestLosProbe(x, y, z + 10.0, x, y, z - 50.0, -1, 0, 4)
			local _, hit, endCoords = GetShapeTestResult(ray)
			if hit then
				fireZ = endCoords.z - 0.02
			else
				local ok, gz = GetGroundZFor_3dCoord(x, y, z, true)
				fireZ = ok and (gz - 0.02) or (z - 0.02)
			end
		end

		-- Tạo 1 flame mới
		local flameIndex = #Fire.active[fireId].flames + 1
		Fire.active[fireId].particles[flameIndex] = {}

		-- 1) Particle FLAME
		for i = 0, flame.stack - 1 do
			UseParticleFxAssetNextCall(flame.dict)
			local fx = StartParticleFxLoopedAtCoord(
				flame.particle,
				x,
				y,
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
				x,
				y,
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

		-- 3) Script fire + coords (dùng isGasFire=false để không “đội” hiệu ứng)
		local fireHandle = StartScriptFire(x, y, fireZ, 25, false)
		Fire.active[fireId].flames[flameIndex] = fireHandle

		local v3 = vector3(x, y, fireZ)
		Fire.active[fireId].coords[flameIndex] = v3
		addUniqueFireCoord(v3)

		-- 4) Sound
		local sid = GetSoundId()
		PlaySoundFromCoord(sid, "LAMAR1_WAREHOUSE_FIRE", x, y, fireZ, 0, 0, 0, 0)
		Fire.active[fireId].sound[flameIndex] = sid

		-- DEBUG (giữ lại nếu cần)
		print(
			("[🔥 DEBUG FIRE] set:(%.2f, %.2f, %.2f) | interior:%s | usedZ:%.2f"):format(
				x,
				y,
				z,
				GetInteriorAtCoords(x, y, z),
				fireZ
			)
		)
	end)
end

local function FadeOutFlameAndRemove(fireId, flameIndex)
	local data = Fire.active[fireId]
	if not data then
		return
	end

	local particles = data.particles and data.particles[flameIndex]
	local c = data.coords and data.coords[flameIndex]
	local fh = data.flames and data.flames[flameIndex]

	Citizen.CreateThread(function()
		-- 1) Vừa fade particle vừa dập vùng để “yếu dần”
		local alpha = 255
		while alpha > 0 do
			if particles then
				for _, fx in ipairs(particles) do
					SetParticleFxLoopedAlpha(fx, alpha / 255.0)
				end
			end
			if c then
				StopFireInRange(c.x, c.y, c.z, 3.0)
			end
			alpha = alpha - 25
			Wait(200) -- tổng ~2s fade
		end

		-- 2) Lúc này mới xóa handle script fire để không "bùng lại"
		if fh then
			RemoveScriptFire(fh)
		end
		if data.flames then
			data.flames[flameIndex] = nil
		end

		-- 3) Tắt âm + xóa particles hẳn
		if particles then
			for _, fx in ipairs(particles) do
				StopParticleFxLooped(fx, false)
			end
			data.particles[flameIndex] = nil
		end
		if data.sound and data.sound[flameIndex] then
			StopSound(data.sound[flameIndex])
			ReleaseSoundId(data.sound[flameIndex])
			data.sound[flameIndex] = nil
		end
	end)
end

-- ✅ Dập 1 flame
function RemoveFlame(fireId, flameIndex)
	local data = Fire.active[fireId]
	if not data then
		return
	end

	-- đánh dấu weakening để các nơi khác biết ngọn này đang tắt dần
	data.weakening[flameIndex] = true

	-- Gọi fade-out (tự StopFireInRange từng nhịp, rồi RemoveScriptFire ở cuối)
	FadeOutFlameAndRemove(fireId, flameIndex)

	-- 👇 THÊM đoạn này để check hết flame thì báo server & xoá coords
	Citizen.SetTimeout(2500, function() -- đợi fade-out xong
		local hasFlame = false
		for _, fh in pairs(data.flames or {}) do
			if fh then
				hasFlame = true
				break
			end
		end

		if not hasFlame then
			-- Xoá toàn bộ coords fire này khỏi danh sách toàn cục
			for i = #fireCoordsList, 1, -1 do
				local c = fireCoordsList[i]
				for _, cc in pairs(data.coords or {}) do
					if vecEqual(c, cc, 0.05) then
						table.remove(fireCoordsList, i)
					end
				end
			end

			-- Báo server là đã dập xong toàn bộ
			TriggerServerEvent("firefighter:extinguishFire", fireId)
		end
	end)
end

-- ==========
-- Weakening (yếu ngọn trước khi tắt hẳn)
-- ==========

local sprayCounters = {} -- key "fireId_flameIndex" → count
Citizen.CreateThread(function()
	while true do
		local sleep = 250
		

		local ped = PlayerPedId()
		local pos = GetEntityCoords(ped)
		local weapon = GetSelectedPedWeapon(ped)
		local WEAPON_FIREEXT = GetHashKey("WEAPON_FIREEXTINGUISHER")
		local isExtinguisher = (weapon == WEAPON_FIREEXT)
		local isFiring = (IsControlPressed(0, 24) or IsPedShooting(ped))
		local isExtinguisherShoot = (weapon == GetHashKey("WEAPON_FIREEXTINGUISHER") and IsPedShooting(ped))
		local sprayingWithTruck = false
		local origin = pos
		local threshold = 5.0

		if not isExtinguisher then
			sleep = 1000
		end

		if IsPedInAnyVehicle(ped, false) then
			local veh = GetVehiclePedIsIn(ped, false)
			local modelHash = GetEntityModel(veh)
			if modelHash == GetHashKey("firetruk") or modelHash == GetHashKey("firehawk") then
				sleep = 250
				if IsControlPressed(0, 25) then
					sprayingWithTruck = true
					origin = GetOffsetFromEntityInWorldCoords(veh, 0.0, 4.0, 1.5)
					threshold = 20.0
				end
			end
		end

		-- CHẶN khi bình hết durability (ox_inventory)
		local hasDurability = isExtinguisher and ExtinguisherHasDurability() or false
		local canSpray = (isExtinguisher and hasDurability and (IsPedShooting(ped) or IsControlPressed(0, 24)))
			or sprayingWithTruck

		if not canSpray then
			-- không cho “tiến độ” chạy tiếp khi đã hết bình / không bắn
			for k, v in pairs(sprayCounters) do
				sprayCounters[k] = math.max(0, v - 1) -- hoặc đặt =0 nếu muốn
			end
			-- bỏ weakening nếu ngừng xịt / hết bình
			for _, data in pairs(Fire.active) do
				if data.weakening then
					for idx, _ in pairs(data.weakening) do
						data.weakening[idx] = nil
					end
				end
			end
		else
			-- PHẦN CŨ GIỮ NGUYÊN: cộng tiến độ, mốc 17 (weaken) & 34 (RemoveFlame)
			for fireId, data in pairs(Fire.active) do
				for flameIndex, flameCoords in pairs(data.coords or {}) do
					local dist = #(origin - flameCoords)
					local key = ("%d_%d"):format(fireId, flameIndex)
					if dist < threshold then
						local c = (sprayCounters[key] or 0) + 1
						sprayCounters[key] = c

						if c == 17 and not (data.weakening and data.weakening[flameIndex]) then
							data.weakening = data.weakening or {}
							data.weakening[flameIndex] = true
							StartWeakeningEffect(fireId, flameIndex)
						end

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
		Wait(sleep)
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
		local sleep
		sleep = 250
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
					sleep = 250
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
			else
				sleep = 1000
			end
		else
			-- tắt bảo hộ
			if GetPlayerInvincible(PlayerId()) then
				SetEntityInvincible(ped, false)
				SetPedSuffersCriticalHits(ped, true)
				SetEntityProofs(ped, false, false, false, false, false, false, false, false)
			end
		end
		Wait(sleep)
		::cont::
	end
end)
