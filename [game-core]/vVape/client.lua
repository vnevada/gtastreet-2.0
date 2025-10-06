local vlib 		= exports.core_function
local playerId	= GetPlayerServerId(PlayerId())

local PlayerData = {
	UseVape  = false,
	Cooldown = 0,

	RestingAnimTime = 0,
	HoldTime = 0,
}

RegisterNetEvent("Vape:StartVaping")
RegisterNetEvent("Vape:VapeAnimFix")
RegisterNetEvent("Vape:StopVaping")
RegisterNetEvent("Vape:Drag")

exports('vape', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			if LocalPlayer.state.UseItem == nil then
				TriggerEvent('Vape:StartVaping')
			else
                if GetConvar('fiveguard_enable', 'true') == 'true' then
                    exports["fiveguard"]:ExecuteServerEvent("vVape:server:UpdateDurability", data.slot, data.metadata.durability)
                else TriggerServerEvent("vVape:server:UpdateDurability", data.slot, data.metadata.durability)
                end
			end
		end
	end)
end)

AddEventHandler("Vape:StartVaping", function(source)
	if DoesEntityExist(PlayerPedId()) and not IsEntityDead(PlayerPedId()) and not LocalPlayer.state.isInjured and not LocalPlayer.state.isHelpup and not LocalPlayer.state.isDead then
		if not IsPedOnFoot(PlayerPedId()) then
			return vlib:Notify(playerId, 6000, 'error', 'Không thể sử dụng Vape', 'Bạn không thể sử dụng Vape khi đang ngồi trên phương tiện.')
		end
		if PlayerData.UseVape then
			return vlib:Notify(playerId, 6000, 'error', 'Bạn đang sử dụng Vape', 'Nhân vật của bạn đang sử dụng Vape, bạn không thể sử dụng lại.')
		end
		PlayerIsAbleToVape()
	else
		vlib:Notify(playerId, 6000, 'error', 'Không thể sử dụng Vape', 'Bạn không thể sử dụng Vape khi đang ở trạng thái bị thương hoặc đã chết.')
	end
end)
AddEventHandler("Vape:VapeAnimFix", function(source)
	local ped = PlayerPedId()
	local ad = "anim@heists@humane_labs@finale@keycards"
	local anim = "ped_a_enter_loop"
	while (not HasAnimDictLoaded(ad)) do
		RequestAnimDict(ad)
	  Wait(1)
	end
	-- TaskPlayAnim(ped, ad, anim, 8.00, -8.00, -1, (2 + 16 + 32), 0.00, 0, 0, 0)
end)

AddEventHandler("Vape:StopVaping", function(source)
	if PlayerData.UseVape then
		PlayerIsUnableToVape()
		vlib:Notify(playerId, 6000, 'success', 'Bạn đã ngưng sử dụng Vape', 'Nếu muốn sử dụng lại hãy mở túi đồ và sử dụng.')
	else
		vlib:Notify(playerId, 6000, 'error', 'Bạn chưa sử dụng Vape', 'Bạn chưa sử dụng Vape để tiến hành thực hiện hành động này')
	end
end)

AddEventHandler("Vape:Drag", function()
	if PlayerData.UseVape then
		local ped = PlayerPedId()
		local PedPos = GetEntityCoords(ped)
		local ad = "mp_player_inteat@burger"
		local anim = "mp_player_int_eat_burger"
		if (DoesEntityExist(ped) and not IsEntityDead(ped)) then
			while (not HasAnimDictLoaded(ad)) do
				RequestAnimDict(ad)
			  Wait(1)
			end
			local VapeFailure = math.random(1,Config.FailureOdds)
			if VapeFailure == 1 then
				-- TaskPlayAnim(ped, ad, anim, 8.00, -8.00, -1, (2 + 16 + 32), 0.00, 0, 0, 0)
				PlaySoundFrontend(-1, "Beep_Red", "DLC_HEIST_HACKING_SNAKE_SOUNDS", 1)
				Wait(250)
				AddExplosion(PedPos.x, PedPos.y, PedPos.z+1.00, 34, 0.00, true, false, 1.00)
				ApplyDamageToPed(ped, 200, false)
				TriggerServerEvent("Vape:Failure", 0)
				ClearPedSecondaryTask(ped)
			else
				TaskPlayAnim(ped, ad, anim, 8.00, -8.00, -1, (2 + 16 + 32), 0.00, 0, 0, 0)
				PlaySoundFrontend(-1, "Beep_Red", "DLC_HEIST_HACKING_SNAKE_SOUNDS", 1)
			  		Wait(950)
				TriggerServerEvent("vVape:server:eff_smokes", PedToNet(ped))
			  		Wait(Config.VapeHangTime-1000)
				TriggerEvent("Vape:VapeAnimFix", 0)
				ClearPedSecondaryTask(ped)
			end
		end
	else
		ShowNotification("~r~You must be holding your vape to do this.")
	end
end)


local p_smoke_location 		 = { 20279 }
local p_smoke_particle 		 = "exp_grd_bzgas_smoke"
local p_smoke_particle_asset = "core" 
RegisterNetEvent("vVape:client:c_eff_smokes")
AddEventHandler("vVape:client:c_eff_smokes", function(c_ped)
	for _,bones in pairs(p_smoke_location) do
		if DoesEntityExist(NetToPed(c_ped)) and not IsEntityDead(NetToPed(c_ped)) then
			createdSmoke = UseParticleFxAssetNextCall(p_smoke_particle_asset)
			createdPart = StartParticleFxLoopedOnEntityBone(p_smoke_particle, NetToPed(c_ped), 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, GetPedBoneIndex(NetToPed(c_ped), bones), Config.SmokeSize, 0.0, 0.0, 0.0)
			Wait(Config.VapeHangTime)
			--Wait(250)
			while DoesParticleFxLoopedExist(createdSmoke) do
				StopParticleFxLooped(createdSmoke, 1)
			  	Wait(0)
			end
			while DoesParticleFxLoopedExist(createdPart) do
				StopParticleFxLooped(createdPart, 1)
			  	Wait(0)
			end
			while DoesParticleFxLoopedExist(p_smoke_particle) do
				StopParticleFxLooped(p_smoke_particle, 1)
			  	Wait(0)
			end
			while DoesParticleFxLoopedExist(p_smoke_particle_asset) do
				StopParticleFxLooped(p_smoke_particle_asset, 1)
			 	Wait(0)
			end
			Wait(Config.VapeHangTime*3)
			RemoveParticleFxFromEntity(NetToPed(c_ped))
			break
		end
	end
end)

Citizen.CreateThread(function()
	while true do
		local sleep = 100
		local ped = PlayerPedId()
		if PlayerData.UseVape then
			
			if PlayerData.Cooldown > 0 then
				PlayerData.Cooldown = PlayerData.Cooldown - 100
			end

			if IsPedInAnyVehicle(ped, true) then
				PlayerIsEnteringVehicle()
			end

			if PlayerData.Cooldown == 0 then
				if IsControlPressed(0, Config.DragControl) then
					if PlayerData.HoldTime < Config.ButtonHoldTime then
						PlayerData.HoldTime = PlayerData.HoldTime + 25
					else
						if IsControlPressed(0, Config.DragControl) then
							TriggerEvent("Vape:Drag", 0)
							PlayerData.Cooldown = Config.VapeCoolDownTime
							PlayerData.HoldTime = 0
						end
					end
				else
					PlayerData.HoldTime = 0
				end

				if IsControlPressed(0, Config.RestingAnim) then
					if PlayerData.RestingAnimTime < Config.ButtonHoldTime then
						PlayerData.RestingAnimTime = PlayerData.RestingAnimTime + 25
					else
						if IsControlPressed(0, Config.RestingAnim) then
							TriggerEvent("Vape:VapeAnimFix", 0)
							PlayerData.RestingAnimTime = 0
						end
					end
					Wait(1000)
				else
					PlayerData.RestingAnimTime = 0
				end

				if IsControlPressed(0, 74) then
					TriggerEvent('Vape:StopVaping')
				end
			end
		else
			sleep = 1000
		end
		Wait(sleep)
	end
end)

Citizen.CreateThread(function()
    while true do
		local sleep = 10
        if PlayerData.UseVape then
			Draw2DText(('~w~Cooldown: ~y~%s.'):format(PlayerData.Cooldown), 4, 0.020, 0.750, 1)
			Draw2DText('~w~Giu ~y~[E]~w~ de hut - ~y~[H]~w~ de cat vape.', 4, 0.020, 0.775, 1)
		else
			sleep = 1000
		end
		Wait(sleep)
    end
end)


function PlayerIsAbleToVape()
	PlayerData.UseVape = true
	local ped = PlayerPedId()
	local ad = "anim@heists@humane_labs@finale@keycards"
	local anim = "ped_a_enter_loop"

	LocalPlayer.state:set('UseItem', 'vape', true)

	while (not HasAnimDictLoaded(ad)) do
		RequestAnimDict(ad)
	  Wait(100)
	end
	-- TaskPlayAnim(ped, ad, anim, 8.00, -8.00, -1, (2 + 16 + 32), 0.00, 0, 0, 0)

	local x,y,z = table.unpack(GetEntityCoords(ped))
	local prop_name = "ba_prop_battle_vape_01"
	-- local prop_name = "p_cs_bottle_01"
	VapeMod = CreateObject(GetHashKey(prop_name), x, y, z+0.2,  true,  true, true)
	AttachEntityToEntity(VapeMod, ped, GetPedBoneIndex(ped, 18905), 0.08, -0.00, 0.03, -150.0, 90.0, -10.0, true, true, false, true, 1, true)
end

function PlayerIsEnteringVehicle()
	PlayerData.UseVape = false
	local ped = PlayerPedId()
	local ad = "anim@heists@humane_labs@finale@keycards"
	DeleteObject(VapeMod)
	TaskPlayAnim(ped, ad, "exit", 8.00, -8.00, -1, (2 + 16 + 32), 0.00, 0, 0, 0)
end

function PlayerIsUnableToVape()
	PlayerData.UseVape = false

	LocalPlayer.state:set('UseItem', nil, true)
	local ped = PlayerPedId()
	DeleteObject(VapeMod)
	ClearPedSecondaryTask(ped)
end

function Draw2DText(content, font, x, y, align)
    SetTextJustification(align)
    SetTextFont(font)
    SetTextScale(0.4, 0.4)
    SetTextColour(255, 255, 255, 255)
    SetTextEntry("STRING")
    SetTextDropShadow(0, 0, 0, 0,255)
    SetTextDropShadow()
    SetTextEdge(4, 0, 0, 0, 255)
    SetTextOutline()
    AddTextComponentString(content)
    DrawText(x, y)
end