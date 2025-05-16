RegisterNetEvent('sellFishData:server:CreatePoint', function(source)
    MySQL.Async.insert('INSERT INTO fish_sellzone (posX, posY, posZ) VALUES (@posX, @posY, @posZ)', {
        ['@posX'] = 100000.0,
        ['@posY'] = 100000.0,
        ['@posZ'] = 100000.0,
    },function(result)
    end)
end)

ESX.RegisterServerCallback('sellFishData:server:SetFishData', function(source, cb, dataID, dataInput, fishType)
    if fishType == 'Casual' then
        MySQL.Async.fetchAll('SELECT CasualFish FROM fish_sellzone WHERE id = ?', {dataID}, function(results)
            Casual = json.decode(results[1].CasualFish)
            fishName = ''
            for i, v in ipairs(Casual) do
                if json.encode(v.tag):gsub('"', '') == dataInput.tag then
                    Casual[i].price = dataInput.price
                    fishName = ('%s'):format(json.encode(v.fishName):gsub('"', ''))
                    break
                end
            end
            MySQL.update('UPDATE fish_sellzone SET `CasualFish` = @CasualFish WHERE `id` = @dataID',
            {
                ['@dataID'] = dataID,
                ['@CasualFish'] = json.encode(Casual),
            }, function(results)
                cb({results = true, fishName = fishName, price = dataInput.price })
            end)
        end)
    elseif fishType == 'Mid' then
        MySQL.Async.fetchAll('SELECT MidFish FROM fish_sellzone WHERE id = ?', {dataID}, function(results)
            Mid = json.decode(results[1].MidFish)
            fishName = ''
            for i, v in ipairs(Mid) do
                if json.encode(v.tag):gsub('"', '') == dataInput.tag then
                    Mid[i].price = dataInput.price
                    fishName = ('%s'):format(json.encode(v.fishName):gsub('"', ''))
                    break
                end
            end
            MySQL.update('UPDATE fish_sellzone SET `MidFish` = @MidFish WHERE `id` = @dataID',
            {
                ['@dataID'] = dataID,
                ['@MidFish'] = json.encode(Mid),
            }, function(results)
                cb({results = true, fishName = fishName, price = dataInput.price })
            end)
        end)
    elseif fishType == 'Top' then
        MySQL.Async.fetchAll('SELECT TopFish FROM fish_sellzone WHERE id = ?', {dataID}, function(results)
            Top = json.decode(results[1].TopFish)
            fishName = ''
            for i, v in ipairs(Top) do
                if json.encode(v.tag):gsub('"', '') == dataInput.tag then
                    Top[i].price = dataInput.price
                    fishName = ('%s'):format(json.encode(v.fishName):gsub('"', ''))
                    break
                end
            end
            MySQL.update('UPDATE fish_sellzone SET `TopFish` = @TopFish WHERE `id` = @dataID',
            {
                ['@dataID'] = dataID,
                ['@TopFish'] = json.encode(Top),
            }, function(results)
                cb({results = true, fishName = fishName, price = dataInput.price })
            end)
        end)
    end
end)

ESX.RegisterServerCallback('sellFishData:server:UpdateStatus', function(source, cb, dataID, fishType)
    if fishType == 'Casual' then
        MySQL.Async.fetchAll('SELECT Casual FROM fish_sellzone WHERE id = ?', {dataID}, function(results)
            local status = 0

            if results[1].Casual == 0 then
                status = 1
            elseif results[1].Casual == 1 then
                status = 0
            end

            MySQL.update('UPDATE fish_sellzone SET `Casual` = @Casual WHERE `id` = @dataID',
            {
                ['@dataID'] = dataID,
                ['@Casual'] = status
            }, function(results)
                cb({results = true})
            end)
        end)
    elseif fishType == 'Mid' then
        MySQL.Async.fetchAll('SELECT Mid FROM fish_sellzone WHERE id = ?', {dataID}, function(results)
            local status = 0

            if results[1].Mid == 0 then
                status = 1
            elseif results[1].Mid == 1 then
                status = 0
            end

            MySQL.update('UPDATE fish_sellzone SET `Mid` = @Mid WHERE `id` = @dataID',
            {
                ['@dataID'] = dataID,
                ['@Mid'] = status
            }, function(results)
                cb({results = true})
            end)
        end)
    elseif fishType == 'Top' then
        MySQL.Async.fetchAll('SELECT Top FROM fish_sellzone WHERE id = ?', {dataID}, function(results)
            local status = 0

            if results[1].Top == 0 then
                status = 1
            elseif results[1].Top == 1 then
                status = 0
            end

            MySQL.update('UPDATE fish_sellzone SET `Top` = @Top WHERE `id` = @dataID',
            {
                ['@dataID'] = dataID,
                ['@Top'] = status
            }, function(results)
                cb({results = true})
            end)
        end)
    end
end)

ESX.RegisterServerCallback('sellFishData:server:GetFishData', function(source, cb, dataID, fishType)
    MySQL.Async.fetchAll('SELECT * FROM fish_sellzone WHERE id = ?', {dataID}, function(results)
        Casual = json.decode(results[1].CasualFish)
        Mid = json.decode(results[1].MidFish)
        Top = json.decode(results[1].TopFish)
        cb({Casual = Casual, Mid = Mid, Top = Top})
    end)
end)

ESX.RegisterServerCallback('sellFishData:server:RemoveData', function(source, cb, dataID)
    MySQL.update('DELETE FROM fish_sellzone WHERE id = ?', {dataID})
    cb({results = true})
end)

ESX.RegisterServerCallback('sellFishData:server:SetPlayerPos', function(source, cb, dataID)
    MySQL.Async.fetchAll('SELECT * FROM fish_sellzone WHERE id = @dataID', {['@dataID'] = dataID}, function(results)
        cb({results = true; x = results[1].posX, y = results[1].posY, z = results[1].posZ})
    end)
end)

ESX.RegisterServerCallback('sellFishData:server:UpdatePosition', function(source, cb, dataID, playerCoords)
    MySQL.update('UPDATE fish_sellzone SET posX = @posX, posY = @posY, posZ = @posZ WHERE id = @dataID', {
        ['@posX'] = playerCoords.x,
        ['@posY'] = playerCoords.y,
        ['@posZ'] = playerCoords.z,
        ['@dataID']   = dataID
    }, function(results)
        cb({results = true, posX = playerCoords.x, posY = playerCoords.y, posZ = playerCoords.z})
    end)
end)


------------------------------
------ AUTO UPDATE DRAW ------
------------------------------

lib.callback.register('Fishing:server:GetDataFromId', function(source, id)
    local response = MySQL.query.await('SELECT * FROM fish_sellzone WHERE id = ?', {id})
    return response
end)

lib.callback.register('Fishing:server:GetData', function()
    local response = MySQL.query.await('SELECT * FROM fish_sellzone')
    return response
end)

RegisterNetEvent("Fishing:server:UpdateDataToAll", function()
    local response = MySQL.query.await('SELECT * FROM fish_sellzone')
    TriggerClientEvent('Fishing:client:UpdateData', -1, response)
end)

------------------------------
------------------------------
------------------------------


RegisterServerEvent('sellFish:server:RemoveItem', function(playerId, item, count)
    exports.ox_inventory:RemoveItem(playerId, item, count)
end)

ESX.RegisterServerCallback('sellFish:server:GetBoatItems', function(source, cb, plate, itemName)
    local count = exports.ox_inventory:GetItemCount('glove'..plate, itemName)
    if count > 0 then
        exports.ox_inventory:RemoveItem('glove'..plate, itemName, count)
    end
    cb({count = count})
end)