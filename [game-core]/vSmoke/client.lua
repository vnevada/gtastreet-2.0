local vlib 		= exports.core_function
local playerId	= GetPlayerServerId(PlayerId())

local PlayerData = {
    Use = false,
    Cooldown = 0,
    Entity = nil,
}

-- Citizen.CreateThread(function()
-- 	while true do
--         if PlayerData.Cooldown > 0 then
--             PlayerData.Cooldown = PlayerData.Cooldown - 5
--         end

--         if PlayerData.Lean == 'purple-lean' then
--             Draw2DText(('~w~Sips: ~y~%s ~w~- Cooldown: ~y~%s.'):format(PlayerData.Sips, PlayerData.Cooldown), 4, 0.020, 0.750, 1)
-- 			Draw2DText('~w~Bam ~y~[E]~w~ de uong - ~y~[H]~w~ de vut coc.', 4, 0.020, 0.775, 1)
--         end
-- 	    Wait(1)
-- 	end
-- end)

Citizen.CreateThread(function()
    LocalPlayer.state:set('UseItem', nil, true)
end)

exports('OpenCigarettesPack', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
            if LocalPlayer.state.UseItem == nil then
                OpenCigarettesPack()
            else
                if GetConvar('fiveguard_enable', 'true') == 'true' then
                    exports["fiveguard"]:ExecuteServerEvent("vSmoke:server:UpdateDurability", data.slot, data.metadata.durability)
                else TriggerServerEvent("vSmoke:server:UpdateDurability", data.slot, data.metadata.durability)
                end
            end
        end
	end)
end)

function OpenCigarettesPack()
    local dict = "amb@world_human_clipboard@male@idle_a"
    local anim = "idle_c"

	lib.requestAnimDict(dict, 500)
    ExecuteCommand('ame lay dieu thuoc ra tu goi thuoc.')
    if lib.progressBar({
        duration = 2000,
        label = 'Đang lấy điếu thuốc từ trong gói thuốc...',
        useWhileDead = false,
        canCancel = true,
        anim = {
            dict = dict,
            clip = anim,
        },
    }) then
        PlayerData.Use = true
        LocalPlayer.state:set('UseItem', 'cigarettes', true)
        local x,y,z = table.unpack(GetEntityCoords(PlayerPedId()))
        local prop_name = "prop_cs_ciggy_01"
        PlayerData.Entity = CreateObject(GetHashKey(prop_name), x, y, z+0.2,  true,  true, true)
        AttachEntityToEntity(PlayerData.Entity, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 28422), 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, true, true, false, true, 1, true)
        UseCigarettes()
    end
end

function UseCigarettes()
    local dict = "amb@world_human_aa_smoke@male@idle_a"
    local anim = "idle_c"

    PlayerData.Cooldown = 4000
    ExecuteCommand('ame dang hut thuoc.')
    if DoesEntityExist(PlayerPedId()) and not IsEntityDead(PlayerPedId()) then
        lib.requestAnimDict(dict, 500)
        TaskPlayAnim(PlayerPedId(), dict, anim, 8.00, -8.00, -1, (2 + 16 + 32), 0.00, 0, 0, 0)
        Wait(4000)
        TriggerServerEvent("vSmoke:server:eff_smokes", PedToNet(PlayerPedId()))
        Wait(4000)
        TriggerServerEvent("vSmoke:server:eff_smokes", PedToNet(PlayerPedId()))
    end
end

Citizen.CreateThread(function()
	while true do
        local sleep = 1000

        if PlayerData.Cooldown > 0 then
            PlayerData.Cooldown = PlayerData.Cooldown - 100
        end

        if PlayerData.Use then
            sleep = 100
            
            if IsControlPressed(0, 38) then
                if PlayerData.Cooldown < 1 then
                    UseCigarettes()
                end
            end
            if IsControlPressed(0, 74) then
                StopSmoking()
            end
        end
	    Wait(sleep)
	end
end)

Citizen.CreateThread(function()
	while true do
        local sleep = 10

        if PlayerData.Use then
            Draw2DText(('Cooldown: ~y~%s.'):format(PlayerData.Cooldown), 4, 0.020, 0.750, 1)
			Draw2DText('~w~Bam ~y~[E]~w~ de hut thuoc - ~y~[H]~w~ de vut dieu thuoc.', 4, 0.020, 0.775, 1)
        else
            sleep = 1000
        end
	    Wait(sleep)
	end
end)

function StopSmoking()
    LocalPlayer.state:set('UseItem', nil, true)

    PlayerData.Use = nil
    PlayerData.Cooldown = 0

	DeleteObject(PlayerData.Entity)
	ClearPedSecondaryTask(PlayerPedId())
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

local p_smoke_location 		 = { 20279 }
local p_smoke_particle 		 = "exp_grd_bzgas_smoke"
local p_smoke_particle_asset = "core" 
RegisterNetEvent("vSmoke:client:c_eff_smokes")
AddEventHandler("vSmoke:client:c_eff_smokes", function(c_ped)
	for _,bones in pairs(p_smoke_location) do
		if DoesEntityExist(NetToPed(c_ped)) and not IsEntityDead(NetToPed(c_ped)) then

            RemoveParticleFxFromEntity(NetToPed(c_ped))

			createdSmoke = UseParticleFxAssetNextCall(p_smoke_particle_asset)
			createdPart = StartParticleFxLoopedOnEntityBone(p_smoke_particle, NetToPed(c_ped), 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, GetPedBoneIndex(NetToPed(c_ped), bones), 0.5, 0.0, 0.0, 0.0)
			Wait(250)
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
			Wait(4000*3)
			RemoveParticleFxFromEntity(NetToPed(c_ped))
			break
		end
	end
end)
