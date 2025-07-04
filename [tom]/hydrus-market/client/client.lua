
-----------------------------------------------------------------------------------------------------------------------------------------
-- NUI CLOSE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback('closeNui',function()
	TransitionFromBlurred(1000)
	SetNuiFocus(false,false)
	SetCursorLocation(0.5,0.5)
	SendNUIMessage({ action = 'hideMenu' })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- NUI CALLBACK
-----------------------------------------------------------------------------------------------------------------------------------------



RegisterNUICallback('buyItem',function(data)


	local response = buyItem(data.item, data.amount, data.value)

	local PlayerData = getPlayerData()

	local wallet = getPlayerMoney(PlayerData, 'cash')
	local bank = getPlayerMoney(PlayerData, 'bank')
	local weight = getPlayerWeight(PlayerData)
	local backpack = getPlayerMaxWeight(PlayerData)
	local identity = getPlayerIdentity(PlayerData)


	if response then
		SendNUIMessage({ 
			action = 'hideModal',
			bank = bank,
			wallet = wallet,
			weight = weight, 
			backpack = backpack, 
			identity = identity
		})
	end	--]]
	


end) 
-----------------------------------------------------------------------------------------------------------------------------------------
-- NUI NOTIFY
-----------------------------------------------------------------------------------------------------------------------------------------
function shopNotify(type,message)
	SendNUIMessage({ 
		action = 'notifyMenu',
		type = type,
		message = message
	})
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- MAIN THREAD
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
	while true do
		local sleep = 1500
		local ped = PlayerPedId()
		local cds = GetEntityCoords(ped)
		for l,w in pairs(config.shops) do
			local selected = l
			for k,v in pairs(w.coords) do
				local distance = #(cds - v['blip'])
		
				if distance <= 10 then
				
					sleep = 0

					RequestStreamedTextureDict('icon_shops', true)
					while not HasStreamedTextureDictLoaded('icon_shops') do
						Citizen.Wait(0)
					end

						DrawMarker(
							9,
							v['blip'].x,
							v['blip'].y,
							v['blip'].z - 0.3,
							0.0,
							0.0,
							0.0,
							vec3(90.0,0.0,0.0),
							0.9,
							0.9,
							0.9,
							255,
							255,
							255,
							100,
							false, --rotate
							false,
							false,
							true,
							'icon_shops',
							'shops_icon'
						)

					if distance <= 1.0 then
						config.lang['PressE'](v['blip'].x,v['blip'].y,v['blip'].z)
					--	DrawText3D(v['blip'].x,v['blip'].y,v['blip'].z+0.2,'~w~Pressione ~g~[E]~w~ para acessar a loja')
						if IsControlJustPressed(0,38) then
							TransitionToBlurred(1000)
							SetNuiFocus(true,true)
							SetCursorLocation(0.5,0.5)

							local PlayerData = getPlayerData()

							local wallet = getPlayerMoney(PlayerData, 'cash')
							local bank = getPlayerMoney(PlayerData, 'bank')
							local weight = getPlayerWeight(PlayerData)
							local backpack = getPlayerMaxWeight(PlayerData)
							local identity = getPlayerIdentity(PlayerData)
							local listItems = listItems(l)

							
							SendNUIMessage({ 
								action = 'showMenu',
								bank = bank,
								wallet = wallet,
								weight = weight, 
								backpack = backpack, 
								identity = identity,
								items = listItems,
								shop = config.logos[v['identity']] or config.logos['default'],
								name = w['name'],
								host = config['imagesHost']
							})
							Citizen.Wait(2000)
						end
					end
				end
			end
		end
		Citizen.Wait(sleep)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- DRAWTEXT
-----------------------------------------------------------------------------------------------------------------------------------------

function DumpTable(table, nb)
	if nb == nil then
		nb = 0
	end

	if type(table) == 'table' then
		local s = ''
		for i = 1, nb + 1, 1 do
			s = s .. "    "
		end

		s = '{\n'
		for k,v in pairs(table) do
			if type(k) ~= 'number' then k = '"'..k..'"' end
			for i = 1, nb, 1 do
				s = s .. "    "
			end
			s = s .. '['..k..'] = ' .. DumpTable(v, nb + 1) .. ',\n'
		end

		for i = 1, nb, 1 do
			s = s .. "    "
		end

		return s .. '}'
	else
		return tostring(table)
	end
end