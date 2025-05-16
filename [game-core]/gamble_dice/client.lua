local v = exports.core_function

-- RegisterCommand('asethp', function(source, args)
--     if v:GetPlayerAdmin() < 5  then return v:noAccess(5) end

--     if tostring(args[1]) == 'xiu' then    
--         local random1 = math.random(1, 5)
--         ExecuteCommand(('me đã tung xúc xắc và ra %s nút.'):format(random1))
--         ExecuteCommand(('ame da tung xuc xac va ra %s nut.'):format(random1))
--         Wait(100)
--         local random2 = math.random(1, 5)
--         if random2 > random1 then random2 = random2 - 2 end
--         ExecuteCommand(('me đã tung xúc xắc và ra %s nút.'):format(random2))
--         ExecuteCommand(('ame da tung xuc xac va ra %s nut.'):format(random2))
--         Wait(100)
--         if random3 > random1 then random2 = random2 - 2 end
--         local random3 = math.random(1, 5)
--         ExecuteCommand(('me đã tung xúc xắc và ra %s nút.'):format(random3))
--         ExecuteCommand(('ame da tung xuc xac va ra %s nut.'):format(random3))
--     elseif tostring(args[1]) == 'tai' then
--         local random = math.random(4, 6)
--         ExecuteCommand(('me đã tung xúc xắc và ra %s nút.'):format(random))
--         ExecuteCommand(('ame da tung xuc xac va ra %s nut.'):format(random))

--         local random = math.random(3, 6)
--         ExecuteCommand(('me đã tung xúc xắc và ra %s nút.'):format(random))
--         ExecuteCommand(('ame da tung xuc xac va ra %s nut.'):format(random))

--         local random = math.random(4, 6)
--         ExecuteCommand(('me đã tung xúc xắc và ra %s nút.'):format(random))
--         ExecuteCommand(('ame da tung xuc xac va ra %s nut.'):format(random))
--     end
-- end)

-- RegisterCommand('flip', function(source)
--     local random = math.random(1, 2)
--     if random == 1 then random = 'sắp'
--     else  random = 'ngửa' end
--     ExecuteCommand(('me đã tung đồng xu ra mặt %s.'):format(random))
--     if random == 'sắp' then random = 'sap'
--     else  random = 'ngua' end
--     ExecuteCommand(('ame da tung dong xu ra mat %s.'):format(random))
-- end)

exports('dice', function(data, slot)
    exports.ox_inventory:useItem(data, function(data)
		if data then
			local random = math.random(1, 6)
            -- ExecuteCommand(('me đã tung xúc xắc và ra %s nút.'):format(random))

            for i, v in pairs(ESX.Game.GetPlayers()) do
                local id = GetPlayerServerId(v)
                local anyCoords = GetEntityCoords(GetPlayerPed(v))
                if #(anyCoords - GetEntityCoords(PlayerPedId())) < 10.0 then
                    TriggerServerEvent('RoleplayCommands:server:ProxMessage', GetPlayerServerId(PlayerId()), id, 'me', ('đã tung xúc xắc và ra %s nút.'):format(random))
                end
            end

		end
	end)
end)


local coords = vector3(-424.084, 1128.572, 326.991)
local micro = false

function Draw3DText(coords, text)
    SetTextColour(95, 123, 153, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end


Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local playerCoords = GetEntityCoords(PlayerPedId())
        if #(coords - playerCoords) < 3 then
            if not micro then
                Draw3DText(coords+vector(0.0,0.0,0.2), '~w~Bam phim ~g~[E]~w~ de su dung Microphone')
            else
                Draw3DText(coords+vector(0.0,0.0,0.2), '~w~Ban ~g~dang su dung Microphone~w~~n~ di chuyen ra xa de ngat ket noi microphone')
            end
            if IsControlPressed(1, 38) then
                micro = true
                MumbleSetTalkerProximity(200.0)
            end
            Sleep = 0
        else
            if micro then
                micro = false
                MumbleSetTalkerProximity(8.0)
            end
        end
        Wait(Sleep)
    end
end)

