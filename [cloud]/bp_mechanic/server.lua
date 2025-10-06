
local framework = Initialized()
local BP = exports["bp_core"]:GetCoreObject()
local setupdata = false


--------------------------------------------------------------------------------------------------------------------------------------------------------------
CreateThread(function()
    -- LoadGarageData()
end)




---@param mechanicId string
---@return table | nil
function GetMechanicVault(mechanicId)
    local path = ('vaults/%s.json'):format(mechanicId)
    local file = LoadResourceFile(GetCurrentResourceName(), path)

    if file then
        local data = json.decode(file)
        
        return data
    else
        local data = {money = 0, history = {}, status = {daily = 0, invo = 0, employ = 0}}
       
        SaveMechanicVault(mechanicId,data)
        return data
    end
end


---@param mechanicId string
---@param data table
function SaveMechanicVault(mechanicId, data)
    local path = ('vaults/%s.json'):format(mechanicId)
    SaveResourceFile(GetCurrentResourceName(), path, json.encode(data, { indent = true }), -1)
    
end



--------------------------------------------------------------------------------------------------------------------------------------------------------------


RegisterNetEvent('bp_mechanic:loadscript')
AddEventHandler('bp_mechanic:loadscript', function()
    local src = source 
    local player = GetPlayerFromId(src)
    if player ~= nil and player.identifier ~= nil then 

        
        local playername = player.getPlayerName()
        
        TriggerClientEvent('bp_mechanic:loadscript:client', src, src,player.identifier, playername)
    end
end)




RegisterServerCallBack_("bp_mechanic:getInfo", function(source, cb, id)
    local src = source
    local player = GetPlayerFromId(src)
    local jname = player.getplayerjob()
    local jgrade = player.getplayergrade()
    local bank =  player.getBank()

    local infos = {name = jname, grade = jgrade, bank = bank}
    

    if Config.Mechanics[tostring(id)].mechanicvault then 
        local vault = GetMechanicVault(id)
        infos.bank = vault.money
        infos.history = vault.history
        infos.status = vault.status
        cb(infos)
    else
     
        cb(infos)
    end

    


end)



RegisterNetEvent('bp_mechanic:safemoneyaction')
AddEventHandler('bp_mechanic:safemoneyaction', function(id,data)
    local src = source
    local player = GetPlayerFromId(src)
    local vault = GetMechanicVault(id)
    local bank =  player.getBank()


    if data.type == 'DEPOSIT' then 
        local newprice = tonumber(vault.money) + tonumber(data.amount)
       
        if tonumber(data.amount) > bank then 
            TriggerClientEvent('bp_mechanic:notify', src,Config.Notifys.nomoney, 2000, 'ui', "error")
            return
        end

        if newprice > Config.Mechanics[tostring(id)].mechanicmaxvault then 
            TriggerClientEvent('bp_mechanic:notify', src,Config.Notifys.safemaxprice, 2000, 'ui', "error")
            return
        end
        
        vault.money = newprice

        table.insert( vault.history, {text = Config.Notifys.deposit , amount = tonumber(data.amount)})
        SaveMechanicVault(id, vault)

        TriggerClientEvent('bp_mechanic:writenewmoney', src, newprice, "successdeposit")

    else
        local newprice = tonumber(vault.money) - tonumber(data.amount)

        if tonumber(data.amount) > tonumber(vault.money) then 
          TriggerClientEvent('bp_mechanic:notify', src,Config.Notifys.safemaxprice, 2000, 'ui', "error")
          return
        end
        vault.money = newprice
        table.insert( vault.history, {text = Config.Notifys.withdraw , amount = -math.abs(tonumber(data.amount))})
        SaveMechanicVault(id, vault)
        TriggerClientEvent('bp_mechanic:writenewmoney', src, newprice, "successwithdraw")
    end

end)


RegisterNetEvent('bp_mechanic:nopay')
AddEventHandler('bp_mechanic:nopay', function(orderlist, totalprice,id)
    local src = source
    local player = GetPlayerFromId(src)
    TriggerClientEvent('bp_mechanic:correct',src,orderlist, totalprice)
end)

RegisterNetEvent('bp_mechanic:pay')
AddEventHandler('bp_mechanic:pay', function(orderlist, totalprice, id, plate, model)
    local src = source
    local player = GetPlayerFromId(src)
    local paystate = false
    if Config.Mechanics[tostring(id)].mechanicvault then 
        local vault = GetMechanicVault(id)
        if tonumber(vault.money) >= tonumber(totalprice) then 
            vault.money = vault.money - totalprice
            table.insert( vault.history, {text = Config.Notifys.partbuy , amount = -math.abs(totalprice)})
            SaveMechanicVault(id, vault)
            paystate = true
        else
          
            paystate = false
        end
    else
        local bank =  player.getBank()
        if tonumber(bank) >= tonumber(totalprice) then 
        
            player.removeBank(totalprice)
          
            paystate = true
        else
            
            paystate = false
        end
    end

    if (paystate) then 
       TriggerClientEvent('bp_mechanic:correct',src, orderlist, totalprice)
       LogOrder(player.getPlayerName(), player.identifier, plate, model, orderlist, totalprice)

    else
      TriggerClientEvent('bp_mechanic:notify', src,Config.Notifys.nomoney, 2000, 'ui', "error")
    end
end)

RegisterNetEvent('bp_mechanic:sendbilltoplayer')
AddEventHandler('bp_mechanic:sendbilltoplayer', function(orderlist, totalprice,id,target)
    local src = source
    local player = GetPlayerFromId(src)

    TriggerClientEvent('bp_mechanic:billquestionstart',tonumber(target),orderlist,totalprice,src,id)
end)



RegisterNetEvent('bp_mechanic:confirmpay')
AddEventHandler('bp_mechanic:confirmpay', function(state, data)
  local src = source
  local player = GetPlayerFromId(src)
   if state then 
        local bank =  player.getBank()
        if tonumber(bank) >= tonumber(data.totalprice) then 
        
            player.removeBank(data.totalprice)
            
            local vault = GetMechanicVault(data.mechanicid)
            vault.money = vault.money + (data.totalprice * (Config.JobBillPercent / 100))
            local bune = (data.totalprice * (Config.JobBillPercent / 100))
            table.insert( vault.history, {text = Config.Notifys.partbuycustomer , amount = bune})
            SaveMechanicVault(data.mechanicid, vault)

            TriggerClientEvent('bp_mechanic:successpay', tonumber(data.senderid))
        else
            
          TriggerClientEvent('bp_mechanic:notify', src,Config.Notifys.nomoney, 2000, 'base', "error")
          TriggerClientEvent('bp_mechanic:cancelpay', tonumber(data.senderid))
        end
   else
       TriggerClientEvent('bp_mechanic:cancelpay', tonumber(data.senderid))
   end

end)


RegisterNetEvent('bp_mechanic:saveMods')
AddEventHandler('bp_mechanic:saveMods', function(vehprops)
   UpdateVehicleModsOnly(vehprops)
end)


RegisterServerCallBack_("bp_mechanic:getplayerlist", function(source, cb)
    local src = source
    local ped = GetPlayerPed(src)
    local coords = GetEntityCoords(ped)

    local players = {}
    for _, playerId in pairs(GetPlayers()) do
        local targetPed = GetPlayerPed(playerId)
        local targetCoords = GetEntityCoords(targetPed)

        
        if #(coords - targetCoords) < 10.0 and tonumber(playerId) ~= src then
            local player = GetPlayerFromId(tonumber(playerId))
            table.insert(players, {
                id = tonumber(playerId),
                name = player.getPlayerName()
            })
        end
    end

 

    cb(players)
end)

local hex = {
	['green'] 	= 6533230,
	['yellow'] 	= 16763661,
	['red']		= 10375233,
}

function SendDiscordEmbed(color, title, content)
	local timestamp = os.date("%X - %d/%m/%Y");
	local embed = {
			{
				['color']       = hex[color],
				['title']       = title,
				['description'] = content,
				['footer']      = {
					['text']    = timestamp,
				},
			}
		}
	PerformHttpRequest(Config.Logs.Hooks, function(err, text, headers)
	end, 'POST', json.encode({username = Config.Logs.Name, embeds = embed}), { ['Content-Type'] = 'application/json' })
end

RegisterServerEvent('bp_mechanic:server:SendDiscordEmbed', function(color, title, content)
	SendDiscordEmbed(color, title, content)
end)


function LogOrder(playerName, playerId, plate, modelName, orderList, totalprice)
    if type(orderList) == "string" then
        local decoded = json.decode(orderList)
        if decoded and type(decoded) == "table" then
            orderList = decoded
        else
            print("[bp_mechanic] ERROR: orderList string decode failed ->", orderList)
            orderList = {}
        end
    end

    if type(orderList) ~= "table" then
        print("[bp_mechanic] ERROR: LogOrder expected table, got", type(orderList))
        return
    end

    local lines = {}
    for _, item in pairs(orderList) do
        local label = Config.ModsName[item.name] or item.label or item.type or "Unknown"
        table.insert(lines, ("**%s** (Index: %s) - **$%s**"):format(
            label,
            item.index or "-",
            item.price or 0
        ))
    end

    local content = ("%s upgraded vehicle: **%s (%s)**\n💰 Total: **$%s**\n\n📦 Mods:\n%s"):format(
        playerName,
        modelName or "Unknown",
        plate or "N/A",
        totalprice or 0,
        #lines > 0 and table.concat(lines, "\n") or "No mods"
    )

    SendDiscordEmbed("green", "Vehicle Upgrade Confirmed", content)
end






function DumpTable(tbl, indent)
    indent = indent or 0
    local spacing = string.rep("  ", indent)

    if type(tbl) ~= "table" then
        print(spacing .. tostring(tbl))
        return
    end

    for k, v in pairs(tbl) do
        if type(v) == "table" then
            print(spacing .. tostring(k) .. " = {")
            DumpTable(v, indent + 1)
            print(spacing .. "}")
        else
            print(spacing .. tostring(k) .. " = " .. tostring(v))
        end
    end
end