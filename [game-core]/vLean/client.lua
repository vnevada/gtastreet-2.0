local vlib 		= exports.core_function
local playerId	= GetPlayerServerId(PlayerId())

local PlayerData = {
    Lean = nil,
    Entity = nil,
    Sips = 0,
    Cooldown = 0,
}

Citizen.CreateThread(function()
    LocalPlayer.state:set('UseItem', nil, true)
end)

exports('purple-lean', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
            if LocalPlayer.state.UseItem == nil then
                StartPurpleLean()
            else
                if GetConvar('fiveguard_enable', 'true') == 'true' then
                    exports["fiveguard"]:ExecuteServerEvent("vLean:server:UpdateDurability", data.slot, data.metadata.durability)
                else TriggerServerEvent("vLean:server:UpdateDurability", data.slot, data.metadata.durability)
                end
            end
		end
	end)
end)

RegisterNetEvent("PurpleLean:client:Use")
AddEventHandler("PurpleLean:client:Use", function()
    local dict = "mp_player_inteat@burger"
    local anim = "mp_player_int_eat_burger"

    if PlayerData.Sips > 0 then
        PlayerData.Cooldown = 4000
        PlayerData.Sips = PlayerData.Sips - 1
        TriggerEvent('PlayerStats:client:UpdatePlayerThirsty', GetPlayerServerId(PlayerId()), 2)
        ExecuteCommand('ame uong 1 ngum ly nuoc tren tay.')
        if DoesEntityExist(PlayerPedId()) and not IsEntityDead(PlayerPedId()) then
            while (not HasAnimDictLoaded(dict)) do
                RequestAnimDict(dict)
                Wait(1)
            end
            TaskPlayAnim(PlayerPedId(), dict, anim, 8.00, -8.00, -1, (2 + 16 + 32), 0.00, 0, 0, 0)
        end
    else
        StopPurpleLean()
    end
end)

Citizen.CreateThread(function()
	while true do
        local sleep = 1000

        if PlayerData.Cooldown > 0 then
            PlayerData.Cooldown = PlayerData.Cooldown - 100
        end

        if PlayerData.Lean == 'purple-lean' then
            sleep = 100
            
            if IsControlPressed(0, 38) then
                if PlayerData.Cooldown < 1 then
                    TriggerEvent('PurpleLean:client:Use')
                end
            end
            if IsControlPressed(0, 74) then
                StopPurpleLean()
            end
        end
	    Wait(sleep)
	end
end)

Citizen.CreateThread(function()
	while true do
        local sleep = 5
        if PlayerData.Lean == 'purple-lean' then
            Draw2DText(('~w~Sips: ~y~%s ~w~- Cooldown: ~y~%s.'):format(PlayerData.Sips, PlayerData.Cooldown), 4, 0.020, 0.750, 1)
			Draw2DText('~w~Bam ~y~[E]~w~ de uong - ~y~[H]~w~ de vut coc.', 4, 0.020, 0.775, 1)
        else
            sleep = 1000
        end
	    Wait(sleep)
	end
end)

function StartPurpleLean()
	PlayerData.Lean = 'purple-lean'
    PlayerData.Sips = 10

	-- local dict = "anim@heists@humane_labs@finale@keycards"
	-- local anim = "ped_a_enter_loop"

    local dict = "mp_player_inteat@burger"
    local anim = "mp_player_int_eat_burger"

    LocalPlayer.state:set('UseItem', 'purple-lean', true)

	while not HasAnimDictLoaded(dict) do
		RequestAnimDict(dict)
	    Wait(1)
	end
	TaskPlayAnim(PlayerPedId(), dict, anim, 8.00, -8.00, -1, (2 + 16 + 32), 0.00, 0, 0, 0)

	local x,y,z = table.unpack(GetEntityCoords(PlayerPedId()))
	local prop_name = "p_cs_bottle_01"
	PlayerData.Entity = CreateObject(GetHashKey(prop_name), x, y, z+0.2,  true,  true, true)
	AttachEntityToEntity(PlayerData.Entity, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 18905), 0.15, 0.05, 0.025, -104.0, 0.0, -18.0, true, true, false, true, 1, true)
end

function StopPurpleLean()
    LocalPlayer.state:set('UseItem', nil, true)
	PlayerData.Lean = nil
    PlayerData.Sips = 0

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