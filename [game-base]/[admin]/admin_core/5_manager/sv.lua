local ESX = exports['es_extended']:getSharedObject()



ESX.RegisterServerCallback('AdminCore:server:MakeAdmin', function(source, callback, targetId, AdminLevel)
    local xTarget = ESX.GetPlayerFromId(targetId)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xTarget then
        MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xTarget.identifier}, function(results)
            local playerData = json.decode(results[1].admin)
            playerData.rank = AdminLevel

            MySQL.Async.fetchAll('UPDATE users SET admin = ? WHERE identifier = ?', {json.encode(playerData), xTarget.identifier})

            data = {
                rank = playerData.rank,
                name = playerData.name,
            }
            TriggerClientEvent('AdminCore:client:UpdateState', targetId, targetId, data)
            callback({targetName = xTarget.getName(), playerName = xPlayer.getName()})
        end)
    else callback(false) end
end)

ESX.RegisterServerCallback('AdminCore:server:MakeFaction', function(source, callback, targetId, tag, type)
    local xTarget = ESX.GetPlayerFromId(targetId)
    local xPlayer = ESX.GetPlayerFromId(source)

    if xTarget then
        MySQL.Async.fetchAll('SELECT * FROM faction WHERE tag = ?', {tag}, function(results)
            local factionName = results[1].name

            MySQL.Async.fetchAll('SELECT * FROM users WHERE identifier = ?', {xTarget.identifier}, function(pData)
                if type == 'gov' then
                    local pData = json.decode(pData[1].faction)
                    pData.name = factionName
                    pData.rank = 1
                    pData.division = 0
                    pData.badgeNum = 0
                    MySQL.Async.fetchAll('UPDATE users SET faction = ? WHERE identifier = ?', {json.encode(pData), xTarget.identifier})
                    TriggerEvent('FactionEvent:server:UpdatePlayerStatebag', targetId)
                    callback({targetName = xTarget.getName(), playerName = xPlayer.getName()})
                elseif type == 'company' then
                elseif type == 'gang' then
                    local pData = json.decode(pData[1].gang)
                    pData.name = factionName
                    pData.rank = 1
                    pData.division = 0
                    print(json.encode(pData))
                    MySQL.Async.fetchAll('UPDATE users SET gang = ? WHERE identifier = ?', {json.encode(pData), xTarget.identifier})
                    TriggerEvent('GangEvent:server:UpdatePlayerStatebag', targetId)
                    callback({targetName = xTarget.getName(), playerName = xPlayer.getName()})
                end
            end)

        end)
    else callback(false) end
end)


local AdminDuty = {}

RegisterServerEvent('AdminCore:server:AdminDuty', function(playerId, name, status)
    local xPlayer = ESX.GetPlayerFromId(source)
    if status then
        Player(playerId).state:set('AdminOnDuty', name, true)
        xPlayer.setGroup('admin')
    else
        Player(playerId).state:set('AdminOnDuty', nil, true)
        xPlayer.setGroup('user')
    end
end)

RegisterNetEvent('esx:playerLoaded', function(player, xPlayer, isNew)
    TriggerClientEvent('AdminCore:server:UpdateAdminDuty', player, AdminDuty)
end)

RegisterNetEvent('AdminCore:server:ExportsCoords', function(pos, heading, note)
    local xPlayer = ESX.GetPlayerFromId(source)
    local coords = ('%s - Coords: %.3f, %.3f, %.3f - Heading: %.3f'):format(pos, pos.x, pos.y, pos.z, heading)
    local file = io.open(("%s.txt"):format(xPlayer.getName()), "a")
    io.output(file)
    local output = ("[%s] %s\n"):format(note, coords)
    io.write(output)
    io.close(file)
end)


lib.callback.register('AdminCore:server:BringCar', function(source, plate)
    local returnValue = nil
    local vehicle = GetAllVehicles()
    for i = 1, #vehicle do
        if string.match(GetVehicleNumberPlateText(vehicle[i]), plate) then
            returnValue = GetEntityCoords(vehicle[i])
            break
        end
    end
    return returnValue
end)

lib.callback.register('AdminCore:server:GotoCar', function(source, plate)
    local coords = nil
    local vehicle = GetAllVehicles()
    for i = 1, #vehicle do
        if string.match(GetVehicleNumberPlateText(vehicle[i]), plate) then
            coords = GetEntityCoords(vehicle[i])
            break
        end
    end
    return coords
end)

local allEvents = {
    ["AdminCore:server:RevivePlayer"]       = false,
    ["AdminCore:server:FixVehicle"]         = false,
    ["AdminCore:server:TurnOffVerify"]      = false,
    ["AdminCore:server:SetPlayerPed"]       = false,
    ["AdminCore:server:RandomName"]         = false,
}

local fiveguard_resource = ""
AddEventHandler("fg:ExportsLoaded", function(fiveguard_res, res)
    if res == "*" or res == GetCurrentResourceName() then
        fiveguard_resource = fiveguard_res
        for event,cross_scripts in pairs(allEvents) do
            local retval, errorText = exports[fiveguard_res]:RegisterSafeEvent(event, {
                ban = true,
                log = true
            }, cross_scripts)
            if not retval then
                print("[fiveguard safe-events] "..errorText)
            end
        end
    end
end)

RegisterNetEvent('AdminCore:server:RandomName', function()
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end

    local players = GetPlayers()
    local results = Player(players[math.random(#players)]).state.playerName
    print(json.encode(players))

    local count = 0
    print(not results, results)
    while not results do
        count += 1
        if count < 3 then
            results = Player(players[math.random(#players)]).state.playerName
        else
            for i, v in pairs(GetPlayers()) do
                local xPlayer = ESX.GetPlayerFromId(v)
                if xPlayer then
                    results = xPlayer.getName()
                end
            end
        end
        Wait(1000)
    end
    TriggerClientEvent('CoreFunction:client:SendClientMessage', -1, -1, 255, 210, 48, ('(( Người chơi %s là người may mắn được chọn trong %s người chơi sẽ nhận được phần quà từ Admin ))'):format(results, #players))

    -- exports.core_function:SendClientMessage(-1, 255, 255, 255, ('~o~(( Người chơi %s là người may mắn được chọn trong %s người chơi sẽ nhận được phần quà từ Admin ))'):format(results, #players))
end)

RegisterServerEvent('AdminCore:server:CreateSociety', function(playerId, job ,society)
    local source = source
    
    -- exports['esx_addonaccount']:AddSharedAccount(('society_%s'):format(mData.job), mName, 0)
    TriggerEvent('esx_society:registerSociety', job, job, society, society, society, {
        type = 'private'
    })
end)


RegisterServerEvent('AdminCore:server:Society:addMoney', function(playerId, job, amount)
    if not job or not amount then return end

    local society = "society_" .. job

    TriggerEvent('esx_addonaccount:getSharedAccount', society, function(account)
        print('Adding money to society account:', society, amount)
        if account then
            print('Before adding money, account balance:', account.money)
            account.addMoney(amount)
        end
    end)
end)


RegisterNetEvent('admin_core:checkBossMenuPermission')
AddEventHandler('admin_core:checkBossMenuPermission', function()
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then
        TriggerClientEvent('admin_core:openBossMenuCallback', source, false, nil)
        return
    end

    local job = xPlayer.getJob()
    if not job or not job.name then
        print('No job found for player:', xPlayer.getName())
        TriggerClientEvent('admin_core:openBossMenuCallback', source, false, nil)
        return
    end

    local society = job.name
    -- local highest = tonumber(GetHighestJobGrade(society))
    -- if not highest then
    --     print('No highest grade found for job:', society, highest)
    --     TriggerClientEvent('admin_core:openBossMenuCallback', source, false, nil)
    --     return
    -- end

    -- if job.grade < highest then
    --     print(('Player %s does not have boss grade for job %s (grade: %d, highest: %d)'):format(xPlayer.getName(), society, job.grade, highest))
    --     TriggerClientEvent('admin_core:openBossMenuCallback', source, false, nil)
    --     return
    -- end

    TriggerClientEvent('admin_core:openBossMenuCallback', source, true, society)
end)



RegisterNetEvent('AdminCore:server:GiveTax', function(targetId, amount, reason)
    local source = source
    exports["ic3d_tax_billing"]:TaxBillPlayer(targetId, "Tax System", "society_tax_system", reason, amount)
end)

RegisterNetEvent('AdminCore:server:SetPlayerPed', function(playerId, model)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    TriggerClientEvent('AdminCore:client:SetPlayerPed', playerId, model)
end)

RegisterServerEvent('AdminCore:server:RevivePlayer', function(playerId)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    TriggerClientEvent('esx_ambulancejob:revive', playerId)
end)

RegisterServerEvent('AdminCore:server:FixVehicle', function(playerId)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    TriggerClientEvent('esx:repairPedVehicle', playerId)
end)

RegisterServerEvent('AdminCore:server:RemoveVehicleFromDistance', function(PlayerPed, Distance)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    
    local PedVehicle = GetVehiclePedIsIn(PlayerPed, false)
	if DoesEntityExist(PedVehicle) then
		DeleteEntity(PedVehicle)
	end
	local Vehicles = ESX.OneSync.GetVehiclesInArea(GetEntityCoords(PlayerPed),
		tonumber(Distance) or 5.0)
	for i = 1, #Vehicles do
		local Vehicle = NetworkGetEntityFromNetworkId(Vehicles[i])
		if DoesEntityExist(Vehicle) then
			DeleteEntity(Vehicle)
		end
	end
end)


RegisterServerEvent('AdminCore:server:TurnOffVerify', function(firstname, lastname)
    local source = source
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        if not exports[fiveguard_resource]:VerifyToken(source) then return end
    end
    
    MySQL.query.await('UPDATE users SET vSecurity = 0 WHERE firstname = ? AND lastname = ?', {firstname, lastname})
end)


lib.callback.register('AdminCore:server:ToggleVerified', function(source, firstname, lastname)

    local res = MySQL.query.await('SELECT vSecurity FROM users WHERE firstname = ? AND lastname = ?', {firstname, lastname})

    if json.encode(res) ~= '[]' then
        if res[1].vSecurity == 1 then
            MySQL.query.await('UPDATE users SET vSecurity = 0 WHERE firstname = ? AND lastname = ?', {firstname, lastname})
            return {results = 'success', type = 'success', title = 'Đã tắt bảo mật nhân vật', content = ('Bạn đã tắt bảo mật nhân vật %s %s.'):format(firstname, lastname)}
        else
            MySQL.query.await('UPDATE users SET vSecurity = 1 WHERE firstname = ? AND lastname = ?', {firstname, lastname})
            return {results = 'success', type = 'success', title = 'Đã bật bảo mật nhân vật', content = ('Bạn đã bật bảo mật nhân vật %s %s.'):format(firstname, lastname)}
        end
    else
        return {results = 'fail', type = 'error', title = ('Không thể tìm thấy nhân vật %s %s trong dữ liệu'):format(firstname, lastname)}
    end
end)

RegisterServerEvent('AdminCore:server:SendSTAFFMessage', function(playerId, message)
    local xPlayer = ESX.GetPlayerFromId(playerId)
    local playerName = xPlayer.getName()
        
    local OOCRank = 'STAFF'
    if Player(playerId).state.AdminRank > 0 then
        OOCRank = 'Admin'
    elseif Player(playerId).state.AdminRank == 5 then
        OOCRank = 'High Admin'
    else
        if Player(playerId).state.Moderator == 1 then
            OOCRank = 'Supporter'
        elseif Player(playerId).state.Moderator == 2 then
            OOCRank = 'Senior Supporter'
        elseif Player(playerId).state.Moderator == 3 then
            OOCRank = 'Quality Assurance'
        end
    end
    if Player(playerId).state.playerName == 'Dasion Tran' then
        OOCRank = 'Lead Developer'
    elseif Player(playerId).state.playerName == 'Damien Chou' then
        OOCRank = 'Anh Cả'
    elseif Player(playerId).state.playerName == 'James Hwang' then
        OOCRank = 'Ngài'
    elseif Player(playerId).state.playerName == 'Won Park' then
        OOCRank = 'Ngài'
    elseif Player(playerId).state.playerName == 'Rafaelson Lamar' then
        OOCRank = 'Trùm'
    end
    

    message = ('** (( %s %s (%s): %s ))'):format(OOCRank, playerName, playerId, message)

    for i, v in pairs(GetPlayers()) do
        local xPlayer = ESX.GetPlayerFromId(v)
        if xPlayer then
            if Player(v).state.AdminRank or Player(v).state.Moderator then
                if Player(v).state.AdminRank > 0 then
                    TriggerClientEvent('AdminCore:client:SendSTAFFMessage', v, message)
                else
                    if Player(v).state.Moderator > 0 then
                        TriggerClientEvent('AdminCore:client:SendSTAFFMessage', v, message)
                    end        
                end
            end
        end
    end
end)

lib.callback.register('AdminCore:server:CheckAccessCode', function(source, code)
    local res = MySQL.query.await('SELECT * FROM accesscode WHERE code = ?', {code})
    
    if json.encode(res) == '[]' then
        return false
    end

    local content = ('**%s** đang cố sử dụng mã %s.'):format(Player(source).state.playerName, code)
	TriggerEvent('AdminLog:server:AddLog', 'accesscode', 'red', 'Access Code - Behaviour', content)

    return res
end)


lib.callback.register('AdminCore:server:CreateVehicle', function(source, data, code)

    local res = MySQL.query.await('SELECT id, identifier FROM users WHERE firstname = ? AND lastname = ?', {data[1], data[2]})

    if json.encode(res) == '[]' then
        return 'invalid_player'
    end

    
	local chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
    local length = 8
    local randomString = ''

    charTable = {}
    for c in chars:gmatch"." do
        table.insert(charTable, c)
    end

    for i = 1, length do
        randomString = randomString .. charTable[math.random(1, #charTable)]
    end

    local vehicleHealth = {
        ['engine'] = 1000.0,
        ['body'] = 1000.0,
        ['tank'] = 1000.0,
    }

	local coords = {
		posX 	= -58.255501,
		posY 	= -1108.519653,
		posZ 	= 26.435665,
		heading = 72.101615905762,
	}

	local content = ('**%s** đã tạo phương tiện cho **%s %s**\nModel: **%s** (Plate: **%s**).'):format(Player(source).state.playerName, data[1], data[2], data[3], randomString)
	TriggerEvent('AdminLog:server:AddLog', 'createveh', 'yellow', ('Tạo phương tiện (%s)'):format(code), content)

    MySQL.insert.await('INSERT INTO vehicle_core (identifier, name, type, plate, status, coords, health, owner) VALUES\n\
                                                 (@identifier, @name, @type, @plate, 0, @coords, @health, @owner)', {
        ['@identifier'] = res[1].id,
        ['@name'] = data[3],
        ['@type'] = 'personal',
        ['@plate'] = randomString,
        ['@coords'] = json.encode(coords),
        ['@health'] = json.encode(vehicleHealth),
        ['@owner'] = res[1].identifier,
    })

    print('Đã tạo phương tiện '..data[3]..' cho '..data[1]..' '..data[2]..' (Plate: '..randomString ..')' .. res[1].identifier)

    MySQL.query.await('UPDATE accesscode SET status = 1, claimby = ?, reason = ? WHERE code = ?', {Player(source).state.playerName, 'Create Vehicle', code})
end)


-- CreateThread(function()
--     for d = 0, 20 do
--         local chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
--         local length = 10
--         local randomString = ''

--         charTable = {}
--         for c in chars:gmatch"." do
--             table.insert(charTable, c)
--         end

--         for i = 1, length do
--             randomString = randomString .. charTable[math.random(1, #charTable)]
--         end

--         MySQL.insert.await('INSERT INTO accesscode (code, createby) VALUES\n\
--                                                     (?, ?)', {randomString, 'Nevada'})
--     end
-- end)

lib.callback.register('AdminCore:callback:RespawnCar', function(source, plate, coords)
    local res = MySQL.query.await('SELECT * FROM vehicle_core WHERE plate = ?', {plate})

    if json.encode(res) == '[]' or not res then
        return { code = 1 }
    else
        for i, v in pairs(GetAllVehicles()) do
            if string.match(GetVehicleNumberPlateText(v), plate) then
                DeleteEntity(v)
            end
        end
        local vCoords = {
            posX = coords.x,
            posY = coords.y,
            posZ = coords.z,
            heading = 0.0,
        }
        MySQL.query.await('UPDATE vehicle_core SET status = 0, coords = ? WHERE plate = ?', {json.encode(vCoords), plate})
        return { code = 0 }
    end
    return { code =  2 }
end)

lib.callback.register('AdminCore:callback:SetAllMoney', function(source, money, code)
    local res = MySQL.query.await('SELECT * FROM users')
    local count = 0
    if res[1] then
        for i, v in pairs(res) do
            if v.accounts then
                local accounts = json.decode(v.accounts)
                local CurrentMoney, AfterMoney = accounts.bank, accounts.bank + money
                print(v.firstname, v.lastname, CurrentMoney, AfterMoney)
                accounts.bank = accounts.bank + money

                MySQL.query.await('UPDATE users SET accounts = ? WHERE id = ?', {json.encode(accounts), v.id})
                file = io.open(("SetAllMoney-%s.txt"):format(Player(source).state.playerName or 'Damien Chou'), "a")
                if file then
                    file:write(("(SQL ID: %s) %s %s - After Bank: %s - Before Bank: %s\n"):format(v.id, v.firstname, v.lastname, CurrentMoney, AfterMoney))
                end
                file:close()
                count = count + 1
            end
        end
        MySQL.query.await('UPDATE accesscode SET status = 1, claimby = ?, reason = ? WHERE code = ?', {Player(source).state.playerName, ('Set All Money (%s)'):format(code), code})
        return { code =  1, count = count }
    end

    return { code =  2 }
end)

RegisterServerEvent('admin:makefaction:getFactions', function(targetId)
    local src = source
    local factions = MySQL.query.await('SELECT * FROM faction WHERE type = "gov"')
    TriggerClientEvent('admin:makefaction:showFactionMenu', src, factions, targetId)
end)
RegisterServerEvent('admin:makefaction:assignFaction', function(targetId, faction)
    local src = source
    local targetPlayer = ESX.GetPlayerFromId(targetId)
    if not targetPlayer then return end

    local data = {
        name = faction.name,
        rank = 1,
        division = 0
    }

    if faction.type == 'gov' then
        MySQL.query.await('UPDATE users SET faction = ? WHERE identifier = ?', {json.encode(data), targetPlayer.identifier})
    elseif faction.type == 'gang' then
        MySQL.query.await('UPDATE users SET gang = ? WHERE identifier = ?', {json.encode(data), targetPlayer.identifier})
    elseif faction.type == 'business' then
        MySQL.query.await('UPDATE users SET business = ? WHERE identifier = ?', {json.encode(data), targetPlayer.identifier})
    end

    local FactionData = MySQL.query.await('SELECT * FROM faction WHERE id = ?', {faction.id})
    local permissions = json.decode(FactionData[1].permission or '[]')

    for i = #permissions, 1, -1 do
        if permissions[i].name == targetPlayer.getName() then
            table.remove(permissions, i)
        end
    end

    table.insert(permissions, {
        name = targetPlayer.getName(),
        leader = true,
        members = true,
        role = true,
        radio = true,
        gun = true
    })

    MySQL.query.await('UPDATE faction SET permission = ? WHERE id = ?', {
        json.encode(permissions), faction.id
    })


    TriggerEvent('FactionEvent:server:UpdatePlayerStatebag', targetId)

    TriggerClientEvent('chat:addMessage', src, {
        color = {0, 255, 0},
        args = {'[Admin]', 'Đã thêm người chơi vào faction ' .. faction.name}
    })

    TriggerClientEvent('chat:addMessage', targetId, {
        color = {255, 255, 0},
        args = {'[Faction]', 'Bạn đã được thêm vào ' .. faction.name .. ' với đầy đủ quyền.'}
    })
end)


lib.callback.register('AdminCore:callback:GetPlayerVehicleData', function(source, option, data)
    local firstname, lastname = data[1], data[2]
    if option == 1 then
        local cResults = MySQL.query.await('SELECT id FROM users WHERE firstname = ? AND lastname = ?', {firstname, lastname})
        if not cResults[1].id then return { succes = false, type = 'error', title = 'Không thể tim thấy tên người chơi', content = '' } end 
        local vResults = MySQL.query.await('SELECT * FROM old_vehicle_core WHERE identifier = ?', {cResults[1].id})
        return { success = true, results = vResults }
    end

end)


-- Citizen.CreateThread(function()
--     local firstname, lastname = 'Damien', 'Chou'
--     local cResults = MySQL.query.await('SELECT id FROM users WHERE firstname = ? AND lastname = ?', {firstname, lastname})
--     local vResults = MySQL.query.await('SELECT * FROM vehicle_core WHERE identifier = ?', {cResults[1].id})
--     print(('Dữ liệu Vehicle Data của %s %s hiện tại:'):format(firstname, lastname))
--     for i, v in pairs(vResults) do
--         print(i, v.name, v.garage)
--     end
    
--     local vResults = MySQL.query.await('SELECT * FROM old_vehicle_core WHERE identifier = ?', {cResults[1].id})
--     print(('Dữ liệu Vehicle Data của %s %s vào phiên bản 1.0:'):format(firstname, lastname))
--     for i, v in pairs(vResults) do
--         print(i, v.name, v.garage)
--     end
-- end)





RegisterNetEvent('admin_core:giveItemWithMetadata', function(targetId, item, count, rawMetadata)
    local src = source

    -- 1. Permission Check (CRITICAL SECURITY)
    -- Assuming ESX here. If using QBCore/Ace, change this line.
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer or xPlayer.getGroup() == 'user' then 
        print(('[^1WARNING^7] Unauthorized ID %s tried to give items!'):format(src))
        return 
    end

    -- 2. Ensure numbers are numbers (Fixes "invalid number" errors)
    targetId = tonumber(targetId)
    count = tonumber(count)

    print('[DEBUG] Event called by:', src)
    print('[DEBUG] Target:', targetId, 'Item:', item, 'Count:', count)
    print('[DEBUG] Raw Metadata String:', rawMetadata)

    -- 3. Validate Target existence
    if not targetId or not GetPlayerName(targetId) then
        TriggerClientEvent('chat:addMessage', src, {
            color = { 255, 0, 0 },
            args = { "[Error]", "Target player not online or invalid." }
        })
        return
    end

    -- 4. JSON Decoding
    -- We removed the replace "'" for '"' logic because it breaks words like "Dad's Phone".
    local ok, metadata = pcall(json.decode, rawMetadata)

    print('[DEBUG] JSON decode success:', ok)
    
    if not ok or type(metadata) ~= "table" then
        print('[DEBUG] JSON Error:', metadata) -- When pcall fails, 'metadata' holds the error message
        TriggerClientEvent('chat:addMessage', src, {
            color = { 255, 100, 0 },
            args = { "[Error]", "Invalid JSON. Make sure to wrap keys in double quotes." }
        })
        return
    end

    -- 5. Give Item via Ox Inventory
    -- Ox Inventory returns (success, response), so we capture both.
    local success, response = exports.ox_inventory:AddItem(targetId, item, count, metadata)

    if success then
        TriggerClientEvent('chat:addMessage', src, {
            color = { 0, 255, 0 },
            args = { "[GiveItem]", ("Gave %d x %s to ID %s."):format(count, item, targetId) }
        })
    else
        TriggerClientEvent('chat:addMessage', src, {
            color = { 255, 0, 0 },
            args = { "[Error]", "Failed: " .. (response or "Inventory full or invalid item.") }
        })
    end
end)



function GetHighestJobGrade(jobname)
    local job = ESX.Jobs[jobname]
    if not job then return nil end

    local highest = nil
    for grade, data in pairs(job.grades) do
        if not highest or grade > highest then
            highest = grade
        end
    end

    return highest
end