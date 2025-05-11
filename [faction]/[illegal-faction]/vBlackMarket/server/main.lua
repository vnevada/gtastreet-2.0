local DealerData = {
    Status = true,
    Coords = nil,
    CoordsId = nil,
    Cooldown = -1,
}

local SpawnCoords = {
    [1]  = vec4(564.794, -498.040, 25.891, 168.589),
    [2]  = vec4(709.169, -868.017, 23.882, 264.191),
    [3]  = vec4(652.558, -1108.665, 22.602, 105.128),
    [4]  = vec4(1125.629, -1241.880, 21.366, 129.402),
    [5]  = vec4(923.103, -1303.958, 26.064, 299.646),
    [6]  = vec4(696.450, -808.778, 43.522, 351.424),
    [7]  = vec4(478.939, -912.882, 35.972, 354.057),
    [8]  = vec4(484.728, -622.829, 33.510, 350.769),
    [9]  = vec4(355.374, -795.222, 29.295, 267.596),
    [10] = vec4(774.094, -1862.405, 49.306, 1.127),
    [11] = vec4(1249.625, -2577.365, 42.880, 187.689),
    [12] = vec4(528.361, -1966.080, 24.983, 214.43),
    [13] = vec4(121.446, -2181.714, 5.952, 185.981),
    [14] = vec4(115.407, -2076.858, 11.656, 174.7),
    [15] = vec4(-355.863, -2267.979, 7.608, 88.733),
    [16] = vec4(-1297.737, -1613.556, 4.096, 210.629),
    [17] = vec4(-1131.148, -486.917, 34.775, 119.548),
    [18] = vec4(-1207.006, -348.198, 37.289, 205.187),
    [19] = vec4(-1371.232, -460.192, 34.477, 5.676),
    [20] = vec4(-859.310, 878.908, 201.914, 1.883),
    [21] = vec4(-60.680, -316.182, 45.691, 260.041),
    [22] = vec4(-1597.498, -852.671, 9.954, 49.306),
    [23] = vec4(-1975.487, -248.337, 34.911, 52.184),
    [24] = vec4(-1480.630, -335.079, 45.909, 124.828),
    [25] = vec4(195.213, 271.923, 141.477, 162.391),
    [26] = vec4(1305.202, 300.004, 80.990, 238.503),
    [27] = vec4(807.568, 1181.704, 323.667, 80.988),
    [28] = vec4(-401.662, 179.078, 80.250, 353.244),
    [29] = vec4(1533.258, 792.779, 77.514, 152.418),
    [30] = vec4(-2956.171, 385.376, 15.020, 259.063),
    
    -- [1] = vec4(574.064, -1433.956, 19.917, 287.18),
    -- [2] = vec4(620.527, -425.371, 24.747, 265.179),
    -- [3] = vec4(702.766, -620.587, 27.028, 157.407),
    -- [4] = vec4(685.256, -957.560, 23.258, 182.388),
    -- [5] = vec4(830.968, -1057.460, 28.661, 82.695),
    -- [6] = vec4(728.928, -1148.257, 23.340, 179.457),
    -- [7] = vec4(958.895, -1150.239, 25.497, 273.9),
    -- [8] = vec4(1217.705, -1507.265, 34.843, 359.935),
    -- [9] = vec4(1458.976, -2623.556, 48.693, 348.91),
    -- [10] = vec4(986.201, -2572.179, 10.412, 179.814),
    -- [11] = vec4(485.508, -3383.381, 6.069, 355.234),
    -- [12] = vec4(1380.954, -2448.299, 55.256, 292.093),
    -- [13] = vec4(1046.717, -2435.909, 28.603, 263.514),
    -- [14] = vec4(119.747, -2076.142, 11.629, 188.183),
    -- [15] = vec4(18.167, -2035.707, 8.059, 266.961),
    -- [16] = vec4(-20.422, -580.462, 17.917, 186.501),
    -- [17] = vec4(32.499, -627.056, 10.768, 201.486),
    -- [18] = vec4(329.808, -1186.844, 29.467, 187.747),
    -- [19] = vec4(-474.454, -723.657, 40.200, 184.478),
    -- [20] = vec4(-890.575, -774.833, 15.910, 1.152),
    -- [21] = vec4(-1202.210, -1308.565, 4.915, 112.215),
    -- [22] = vec4(-1695.183, -264.533, 51.883, 244.357),
    -- [23] = vec4(181.842, 703.046, 206.681, 283.779),
    -- [24] = vec4(-969.128, -500.486, 37.146, 119.434),
    -- [25] = vec4(-231.699, -2670.274, 6.000, 269.367),
    -- [2] = vec4(-1274.668, -1109.104, 7.104, 268.136),
    -- [3] = vec4(-1245.610, -1195.153, 7.673, 27.315),
    -- [4] = vec4(-1277.123, -1303.715, 4.056, 110.089),
    -- [5] = vec4(-1155.326, -1570.458, 4.428, 42.014),
    -- [6] = vec4(-1075.337, -1648.032, 4.501, 128.712),
    -- [7] = vec4(-913.172, -1298.939, 5.201, 19.503),
    -- [8] = vec4(-1151.169, -1136.527, 2.734, 121.77),
    -- [9] = vec4(-1242.228, -931.446, 2.150, 309.435),
    -- [10] = vec4(-807.813, -770.417, 21.117, 88.209),
    -- [11] = vec4(-61.701, -1219.732, 28.702, 259.775),
    -- [12] = vec4(1137.290, -1334.784, 34.656, 281.765),
    -- [13] = vec4(2355.296, 2566.309, 46.667, 30.131),
    -- [14] = vec4(2547.171, 2580.694, 37.944, 106.469),
    -- [15] = vec4(2432.769, 3158.490, 48.156, 169.809),
    -- [16] = vec4(3726.830, 4541.235, 21.402, 352.603),
    -- [17] = vec4(443.916, 6456.343, 28.750, 235.691),
    -- [18] = vec4(-247.297, 6068.107, 32.344, 137.921),
    -- [19] = vec4(-387.827, 4338.561, 56.091, 0.000),
    -- [20] = vec4(1725.496, 4723.882, 42.155, 290.047),
    -- [21] = vec4(1334.022, 4269.829, 31.503, 354.033),
    -- [22] = vec4(1664.591, 4968.834, 42.245, 307.588),
    -- [23] = vec4(1955.713, 3823.261, 32.178, 115.712),
    -- [24] = vec4(2380.457, 3348.673, 47.957, 231.631),
    -- [25] = vec4(429.745, 3071.552, 41.944, 175.181),
    -- [26] = vec4(35.193, 1950.914, 190.554, 112.984),
    -- [27] = vec4(30.393, 3634.167, 39.919, 29.207),
    -- [28] = vec4(1390.460, 3599.494, 38.962, 13.802),
    -- [29] = vec4(2327.410, 2569.943, 46.676, 241.462),
    -- [30] = vec4(2974.810, 3479.731, 71.442, 80.632),
    -- [31] = vec4(2939.025, 4624.198, 48.720, 249.427),
    -- [32] = vec4(2384.103, 5029.718, 45.965, 140.486),
    -- [33] = vec4(1984.476, 5176.490, 47.639, 136.28),
    -- [34] = vec4(1644.576, 4858.193, 42.014, 93.313),
    -- [35] = vec4(1344.614, 4391.342, 44.365, 176.698),
    -- [36] = vec4(-659.895, -634.846, 25.306, 356.803),
    -- [37] = vec4(-813.279, -585.756, 30.276, 316.829),
    -- [38] = vec4(-722.499, -730.373, 26.983, 189.582),
    -- [39] = vec4(-1455.248, -173.395, 48.816, 43.944),
    -- [40] = vec4(-1246.776, -629.230, 40.357, 127.427),
    -- [41] = vec4(1113.520, -325.449, 67.095, 5.062),
    -- [42] = vec4(1083.505, -1284.155, 20.181, 351.36),
    -- [43] = vec4(803.122, -104.023, 80.605, 153.919),
    -- [44] = vec4(771.236, -1642.938, 30.146, 78.85),
    -- [45] = vec4(1029.974, -1923.676, 31.062, 261.842),
    -- [46] = vec4(1249.516, -2578.661, 42.867, 15.135),
    -- [47] = vec4(435.409, 274.729, 103.170, 162.024),
    -- [48] = vec4(120.004, 281.091, 109.974, 159.337),
    -- [49] = vec4(-235.001, 308.776, 92.166, 270.989),
    -- [50] = vec4(-858.378, 879.266, 202.072, 1.021),
    -- [51] = vec4(-1807.724, -124.003, 78.786, 210.138),
}

local ExtCoords = {
    [0] = vec4(-519.936, -2903.901, 6.256, 300.265),
    [1] = vec4(-753.738, -2574.884, 13.940, 151.585),
    [2] = vec4(1205.866, -3328.387, 5.527, 3.897),
}

AddEventHandler('onResourceStart', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
        return
    end
    RandomCoords()
end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    TriggerClientEvent('vBlackMarket:client:LoadDealerData', player, DealerData)
end)

lib.callback.register('vBlackMarket:callback:GetDealderData', function(source)
    return DealerData
end)

lib.callback.register('vBlackMarket:callback:NewRequest', function(source, data, total)
    local xPlayer = ESX.GetPlayerFromId(source)
    local Code = Client.Function.RandomString(10)
    local Coords = ExtCoords[math.random(#SpawnCoords)] or vec4(-519.936, -2903.901, 6.256, 300.265)
    if xPlayer then
        local response = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', {xPlayer.identifier})
        if response[1].id then

            if Client.Function.HasResource(Config.Inventory) then
                if Config.Inventory == 'ox_inventory' then
                    for item, count in pairs(total) do
                        if exports[Config.Inventory]:GetItemCount(source, item) < count then
                            RequestError(xPlayer.getName(), data, Coords, 3)
                            return { ErrorCode = 3 }
                        else
                            exports[Config.Inventory]:RemoveItem(source, item, count)
                        end
                    end
                else
                    -- Your code...
                end
            end

            local PayItem = ''
            for i, count in pairs(total) do
                PayItem = ('%sx%s %s, '):format(PayItem, Client.Function.FormatNumber(count), Until.Function.FirstToUpper(i))
            end
            
            MySQL.insert('INSERT INTO bm_request (id, auth, item, status, pay, code, coords) VALUES (?, ?, ?, 0, ?, ?, ?)', {
                response[1].id,
                xPlayer.getName(),
                json.encode(data),
                string.sub(PayItem, 0, -2),
                Code,
                json.encode(Coords)
            })
            if Config.Logs.Enable then
                local item = ''
                for i, v in pairs(data) do
                    if v.item then
                        item = ('%s%s. %s (Số lượng: %s | Chi trả: x%s)\n'):format(item, i, v.label, v.count, Client.Function.FormatNumber(math.floor(v.required.count*v.count)), Until.Function.FirstToUpper(v.required.item))
                    end
                end
                local content = ('Auth: %s\nItem:\n%s\nCoords: %s'):format(xPlayer.getName(), item, Coords)
                TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'request', 'green', ('Đơn hàng: %s'):format(Code), content)
            end
            return { Code = Code }
        else
            RequestError(xPlayer.getName(), data, Coords, 2)
            return { ErrorCode = 2 }
        end
    else
        RequestError(xPlayer.getName(), data, Coords, 1)
        return { ErrorCode = 1 }
    end
end)

function RequestError(playerName, data, Coords, ErrorCode)
    if Config.Logs.Enable then
        local item = ''
        for i, v in pairs(data) do
            if v.item then
                item = ('%s%s. %s (Số lượng: %s | Chi trả: x%s)\n'):format(item, i, v.label, v.count, Client.Function.FormatNumber(math.floor(v.required.count*v.count)), Until.Function.FirstToUpper(v.required.item))
            end
        end
        local content = ('Auth: %s\nItem:\n%s\nCoords: %s'):format(playerName, item, Coords)
        TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'request', 'red', ('Đơn hàng lỗi (#%s)'):format(ErrorCode), content)
    end
end

function RandomCoords(cooldown, reason)
    local random = math.random(#SpawnCoords)

    if DealerData.CoordsId then
        while random == DealerData.CoordsId do
            random = math.random(#SpawnCoords)
            Wait(5)
        end
    end

    for i, v in pairs(SpawnCoords) do
        if i == random then
            DealerData.Coords = v
            DealerData.CoordsId = i
            if cooldown then
                DealerData.Cooldown = cooldown
            end
        end
    end

    for i, v in pairs(GetPlayers()) do
        TriggerClientEvent('vBlackMarket:client:LoadDealerData', v, DealerData)
    end

    if Config.Logs.Enable then
        local spawn = 'Đã Spawn'
        if cooldown then  spawn = ('%s giây nữa'):format(cooldown) end
        local content = ('Coords: %s\nReason: %s\nThời gian: %s'):format(DealerData.Coords, reason or 'Tự động', spawn)
        TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'coords', 'green', 'Random Coords', content)
    end
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if DealerData.Cooldown >= 0 then
            if DealerData.Cooldown > 0 then
                DealerData.Cooldown -= 1
            else
                DealerData.Cooldown = -1
                RandomCoords()
            end
        end
        Wait(Sleep)
    end
end)

lib.callback.register('vBlackMarket:callback:GetAllRequest', function(source)
    local response = MySQL.query.await('SELECT * FROM bm_request')
    return response
end)

lib.callback.register('vBlackMarket:callback:GetRequestFromCode', function(source, code)
    local response = MySQL.query.await('SELECT * FROM bm_request WHERE code = ?', {code})
    return response
end)

lib.callback.register('vBlackMarket:callback:SetRequestStatus', function(source, code, status)
    local response = MySQL.query.await('SELECT * FROM bm_request WHERE code = ?', {code})
    local xPlayer = ESX.GetPlayerFromId(source)

    if json.encode(response) ~= '[]' then
        MySQL.query.await('UPDATE bm_request SET status = ? WHERE code = ?', {status, code})

        for i, v in pairs(GetPlayers()) do
            if Player(v).state.playerName == response[1].auth then
                TriggerClientEvent('vBlackMarket:client:SendClientMessage', v, ('~y~[Black Market]~s~ Đơn hàng ~y~%s~s~ của bạn đã được chấp nhận.'):format(response[1].code))
            end
        end
        if Config.Logs.Enable then
            TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'request', 'green', ('%s đã chấp nhận đơn hàng (%s)'):format(xPlayer.getName(), code), '')
        end
        return { code = 0 }
    else
        return { code = 1 }
    end
end)

lib.callback.register('vBlackMarket:callback:RemoveRequest', function(source, code)
    local response = MySQL.query.await('SELECT * FROM bm_request WHERE code = ?', {code})
    local xPlayer = ESX.GetPlayerFromId(source)

    if json.encode(response) ~= '[]' then
        MySQL.query.await('DELETE FROM bm_request WHERE code = ?', {code})

        for i, v in pairs(GetPlayers()) do
            if Player(v).state.playerName == response[1].auth then
                TriggerClientEvent('vBlackMarket:client:SendClientMessage', v, ('~y~[Black Market]~s~ Đơn hàng ~y~%s~s~ của bạn đã bị từ chối.'):format(response[1].code))
            end
        end
        if Config.Logs.Enable then
            TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'request', 'red', ('%s đã từ chối đơn hàng (%s)'):format(xPlayer.getName(), code), '')
        end
        return { code = 0 }
    else
        return { code = 1 }
    end
end)

lib.callback.register('vBlackMarket:callback:AddToCart', function(source, item, stock)
    local response = MySQL.query.await('SELECT * FROM bm_items WHERE item = ?', {item})
    local xPlayer = ESX.GetPlayerFromId(source)

    if json.encode(response) ~= '[]' then
        if response[1].stock < stock then return { code = 2 } end
        if (response[1].stock - stock) < 0 then return { code = 3 } end
        MySQL.update('UPDATE bm_items SET stock = ? WHERE item = ?', {response[1].stock - stock, item})
        if Config.Logs.Enable then
            TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'order', 'yellow', ('%s đã thêm x%s %s vào giỏ hàng'):format(xPlayer.getName(), stock, item), ('Black Market hiện tại còn: x%s %s'):format(response[1].stock - stock, item))
        end
        return { success = true }
    else
        return { code = 1 }
    end
end)

lib.callback.register('vBlackMarket:callback:ReturnStock', function(source, data)
    local response = MySQL.query.await('SELECT * FROM bm_items')
    local xPlayer = ESX.GetPlayerFromId(source)

    if json.encode(response) ~= '[]' then
        for i, v in pairs(data) do
            for _, value in pairs(response) do
                if value.item == v.item then
                    value.stock =  value.stock + (v.count or 0)
                    MySQL.query.await('UPDATE bm_items SET stock = ? WHERE item = ? AND type = ?', {value.stock or 0, v.item, v.type})

                    if Config.Logs.Enable then
                        local content = ('Đã trả lại cho Black Market x%s %s'):format(v.count, v.item)
                        TriggerEvent('vBlackMarket:server:SendDiscordEmbed', 'order', 'yellow', ('%s đã hủy giao dịch Black Market'):format(xPlayer.getName()), content)
                    end
                end
            end
        end
    end
end)

lib.callback.register('vBlackMarket:callback:GetMyRequest', function(source, data)
    local response = MySQL.query.await('SELECT * FROM bm_request WHERE auth = ?', {Player(source).state.playerName})
    return response
end)