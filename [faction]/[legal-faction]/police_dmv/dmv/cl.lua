local v = exports.core_function
local DMV = {}
DMV.Location = vec3(409.058594, -1622.738525, 29.291927)
DMV.InPoint = false
local playerId = GetPlayerServerId(PlayerId())

function GetPlayerFromDistance(playerPed, coords)
    local playerCoords = GetEntityCoords(playerPed)
    return #(playerCoords - coords)
end

function format_int(amount)
	local formatted = amount
	while true do  
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if (k==0) then
			break
		end
	end
	return formatted
end

Citizen.CreateThread(function()
	while true do
		Wait(0)
		local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
			local playerCoords = GetEntityCoords(PlayerPedId())
			
			local dist = #(DMV.Location - playerCoords)
            if dist < 15 then
                if dist > 5 then DMV.InPoint = false end
                if dist < 2 then 
                    if not DMV.InPoint then
                        v:SendClientMessage(playerId, 255, 255, 255, '~g~DMV~s~: Sử dụng lệnh ~g~/dmv~s~ để kiểm tra các phương tiện đang bị giam.')
                        DMV.InPoint = true
                    end
                else
                    if DMV.InPoint then DMV.InPoint = false end
                end
                DrawMarker(1, DMV.Location - vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 255, 255, 255, 255, false, false, 2, true, false, false, false)
            end
		end
	end
end)

RegisterCommand('dmv', function(source)
    if GetPlayerFromDistance(PlayerPedId(), DMV.Location) > 2 then return v:SendErrorMessage(playerId, 'Bạn không đứng gần ~r~trung tâm DMV~w~.') end
    DMV:ShowMenu(playerId)
end)

function DMV:ShowMenu(playerId)
    local elements = {
        head = {'Phương tiện', 'Bị giam lúc', 'Officer Impound', 'Phí đóng phạt', ''},
        rows = {}
    }
    local data = {}
    local impounds = false
    ESX.TriggerServerCallback('PoliceDMV:server:CheckVehicle', function(data)
        if json.encode(data) ~= '[]' then
            for i = 1, #data do
                if data[i].impound ~= '[]' then
                    impounds = true
                    local impound_data = json.decode(data[i].impound)
                    table.insert(elements.rows, {
                        data = {plate = data[i].plate, results = impound_data.reason, price = impound_data.price},
                        cols = {
                            tostring(data[i].name):upper() .. (' (%s)'):format(data[i].plate), impound_data.date, impound_data.officer, '$'..format_int(impound_data.price), '{{Nội dung|view_results}} {{Đóng phạt|payment}}',
                        }
                    })
                end
            end
        end
    end, playerId)
    Wait(100)
    if not impounds then
        ESX.UI.Menu.CloseAll()
        return v:SendErrorMessage(playerId, 'Bạn ~r~không có~w~ phương tiện nào bị giam.')
    end
    ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'DMV_MainMenu', elements, function(data, menu)
        if data.value == 'view_results' then
            local elements = {
                head = {'Lý do bị giam phương tiện'},
                rows = {}
            }
            table.insert(elements.rows, {
                data = {},
                cols = {
                    data.data.results,
                }
            })
            ESX.UI.Menu.Open('list', GetCurrentResourceName(), 'DMV_MainMenu_ViewResults', elements, function(data, menu)
            end, function(data, menu)
                menu.close()
            end)
        elseif data.value == 'payment' then
            local impound_data = {
                price = data.data.price,
                plate = data.data.plate
            }
            ESX.TriggerServerCallback('PoliceDMV:server:Payment', function(callback)
                if callback.results == 'false-money' then
                    return v:SendErrorMessage(playerId, 'Bạn ~r~không có đủ tiên~w~ để thanh toán tiền phạt, số tiền còn thiếu là ~r~$'..format_int(callback.money)..'~w~.')
                elseif callback.results == true then
                    return v:SendClientMessage(playerId, 255, 255, 255,'~g~DMV Released~s~: Bạn đã ~g~đóng phạt~s~ cho DMV, ~g~/my veh~s~ để lấy phương tiện ra.')
                end

            end, impound_data)
        end
    end, function(data, menu)
        menu.close()
    end)
end