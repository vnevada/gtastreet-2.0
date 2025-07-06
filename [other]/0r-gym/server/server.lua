if Config.FrameWork == "ESX" then
    ESX = Config.FrameWorkExport()
elseif Config.FrameWork == "QBCore" then
    QBCore = Config.FrameWorkExport()
elseif Config.FrameWork == "QBX" then
    sharedConfig = Config.FrameWorkExport()
end

if Config.FrameWork == "ESX" then
    ESX = Config.FrameWorkExport()
    ESX.RegisterUsableItem(Config.ProteinItem, function(playerId)
       local xPlayer = ESX.GetPlayerFromId(playerId)
       xPlayer.removeInventoryItem(Config.ProteinItem, 1)
       TriggerClientEvent('s-gym:2xprotein', source)
     end)
     RegisterCommand(Config.PointsCommand, function(source)
        local xPlayer = ESX.GetPlayerFromId(source)
        local user = xPlayer.getIdentifier()
        local fetch = [[
            SELECT
                skillpoint
            FROM
                users
            WHERE
                identifier = @identifier
        ]]
        
        exports.oxmysql:scalar(fetch, {
            ["@identifier"] = user
        }, function(skillpoint)
            if skillpoint ~= nil then
                skillpoint = tonumber(skillpoint)
                Config.ServerNotification(source, skillpoint .. " points", "success")
            else
                Config.ServerNotification(source, Locales.Default["skillpointnotavailable"] .. " pts", "error")
            end
        end)
    end)
    
    ESX.RegisterServerCallback("s-gym:checkPoints", function(source, cb)
          local source = source
          local xPlayer = ESX.GetPlayerFromId(source)
          local user = xPlayer.getIdentifier()
          local fetch = [[
              SELECT
                  skillpoint
              FROM
                  users
              WHERE
              identifier = @identifier
          ]]
      
          exports.oxmysql:scalar(fetch, {
           ["@identifier"] = user
          }, function(status)
              if status ~= nil then
                  cb(json.decode(status))
              else
                  cb(nil)
              end
          end)
      end)
      
      RegisterNetEvent("s-gym:buySkill")
      AddEventHandler("s-gym:buySkill", function(skill, price, percent)
          local source = source
          local xPlayer = ESX.GetPlayerFromId(source)
          local user = xPlayer.getIdentifier()
          local fetch = [[
              SELECT
                  skillpoint
              FROM
                  users
              WHERE
              identifier = @identifier
          ]]
          
          exports.oxmysql:scalar(fetch, {
              ["@identifier"] = user
          }, function(skillpoint)
              if skillpoint ~= nil then
                  skillpoint = tonumber(skillpoint)
                  price = tonumber(price)
                  
                  if skillpoint >= price then
                      local newSkillpoint = skillpoint - price
                      
                      local update = [[
                          UPDATE users
                          SET skillpoint = @newSkillpoint
                          WHERE identifier = @identifier
                      ]]
                      
                      exports.oxmysql:execute(update, {
                          ["@newSkillpoint"] = newSkillpoint,
                          ["@identifier"] = user
                      }, function(affectedRows)
                         Config.ServerNotification(source, Locales.Default["successacquired"], "success")
                         TriggerClientEvent('s-gym:skillPurchased', source, skill, percent)
                      end)
                  else
                      Config.ServerNotification(source, Locales.Default["udontenough"] ..skillpoint.. "pts" , "error")
                  end
              else
                Config.ServerNotification(source, Locales.Default["skillpointnotavailable"] ..skillpoint.. "pts" , "error")
              end
          end)
      end)

      RegisterServerEvent("s-gym:checktebex")
      AddEventHandler("s-gym:checktebex", function(tbxid)
          local source = source
          local xPlayer = ESX.GetPlayerFromId(source)
          local user = xPlayer.getIdentifier()
          local result = exports.oxmysql:executeSync("SELECT * FROM gym_tebex WHERE tbx= '"..tbxid.."'")
      
          if result[1] ~= nil then
              if result[1].active == 1 then
               Config.ServerNotification(source, Locales.Default["tebexusedbefore"], "error")
              else
                sendCustomDiscordLog("Tebex ID Kullanıldı", tbxid, user)
                  -- gym_tebex tablosunda active durumunu güncelle
                  exports.oxmysql:execute('UPDATE gym_tebex SET active = 1 WHERE tbx = "'..tbxid..'"')
                  local fetch = [[
                    SELECT
                        skillpoint
                    FROM
                        users
                    WHERE
                    identifier = @identifier
                ]]
                    
                exports.oxmysql:scalar(fetch, {
                    ["@identifier"] = user
                }, function(skillpoint)
                    if skillpoint ~= nil then
                        skillpoint = tonumber(skillpoint)
                        
                        -- Config.TebexPackages içinden packname ile eşleşeni bul ve point değerini al
                        local additionalPoints = 0
                        for _, package in pairs(Config.TebexPackages) do
                            if package.packageName == result[1].packname then
                                additionalPoints = package.point
                                break
                            end
                        end
    
                        local newSkillpoint = skillpoint + additionalPoints
                            
                        local update = [[
                            UPDATE users
                            SET skillpoint = @newSkillpoint
                            WHERE identifier = @identifier
                        ]]
                            
                        exports.oxmysql:execute(update, {
                            ["@newSkillpoint"] = newSkillpoint,
                            ["@identifier"] = user
                        }, function(affectedRows)
                            Config.ServerNotification(source, Locales.Default["skillpointadded"], "success")
                        end)
                    else
                        Config.ServerNotification(source, Locales.Default["skillpointnotavailable"], "error")
                    end
                end)
                 
              end
          else
              Config.ServerNotification(source, Locales.Default["wecannotfindtbx"], "error")
          end
      end)


     RegisterCommand('gympo', function (source, args)
          if source > 0 then
              return
          end
          exports.oxmysql:execute(string.format("INSERT INTO `gym_tebex` (tbx, active, packname) VALUES (%q, %d, %q)", args[1], 0, args[2]))
      end)


      ESX.RegisterServerCallback("s-gym:fetchStatus", function(source, cb)
          local source = source
          local xPlayer = ESX.GetPlayerFromId(source)
          local user = xPlayer.getIdentifier()
          local fetch = [[
               SELECT
                    skills
               FROM
                    users
               WHERE
               identifier = @identifier
          ]]
     
          exports.oxmysql:scalar(fetch, {
               ["@identifier"] = user
     
          }, function(status)
               
               if status ~= nil then
                    cb(json.decode(status))
               else
                    cb(nil)
               end
          
          end)
     end)
     RegisterServerEvent("s-gym:update")
     AddEventHandler("s-gym:update", function(data)
          local src = source
          local xPlayer = ESX.GetPlayerFromId(src)
          if not xPlayer then return end
          local user = xPlayer.getIdentifier()
          local insert = [[
               UPDATE
                    users
               SET
                    skills = @skills
               WHERE
               identifier = @identifier]]
     
          exports.oxmysql:execute(insert, {
               ["@skills"] = data,
               ["@identifier"] = user
          })
     end)
     RegisterNetEvent("s-gym:addSkillPoints")
     AddEventHandler("s-gym:addSkillPoints", function(points)
         local source = source
         local xPlayer = ESX.GetPlayerFromId(source)
         local user = xPlayer.getIdentifier()
     
         points = tonumber(points) 
         if not points then
             Config.ServerNotification(source, Locales.Default["invalidpoints"], "error")
             return
         end
     
         local fetch = [[
             SELECT
                 skillpoint
             FROM
                 users
             WHERE
                 identifier = @identifier
         ]]
     
         exports.oxmysql:scalar(fetch, {
             ["@identifier"] = user
         }, function(skillpoint)
             if type(skillpoint) == "table" then
                 Config.ServerNotification(source, Locales.Default["invalidskillpoint"], "error")
                 return
             end
     
     
             if skillpoint ~= nil then
                 skillpoint = tonumber(skillpoint)
                 if not skillpoint then
                     Config.ServerNotification(source, Locales.Default["invalidskillpoint"], "error")
                     return
                 end
     
                 local newSkillpoint = skillpoint + points
     
     
                 local update = [[
                     UPDATE users
                     SET skillpoint = @skillpoint
                     WHERE identifier = @identifier
                 ]]
     
                 exports.oxmysql:execute(update, {
                     ["@skillpoint"] = newSkillpoint,
                     ["@identifier"] = user 
                 }, function(affectedRows)
     
                     affectedRows = tonumber(affectedRows)  -- Ensure affectedRows is a number
                     if not affectedRows then
                         Config.ServerNotification(source, Locales.Default["invalidaffectedrows"], "error")
                         return
                     end
     
                     if affectedRows > 0 then
                         Config.ServerNotification(source, Locales.Default["skillpointadded"], "success")
                     else
                         Config.ServerNotification(source, Locales.Default["skillpointnotavailable"], "error")
                     end
                 end)
             else
                 print("Error: Skillpoint is nil for user:", user)
                 Config.ServerNotification(source, Locales.Default["skillpointnotavailable"], "error")
             end
         end)
     end)
    
 elseif Config.FrameWork == "QBCore" then
     QBCore = Config.FrameWorkExport()
     QBCore.Functions.CreateUseableItem(Config.ProteinItem, function(source, item)
        local Player = QBCore.Functions.GetPlayer(source)
        if not Player.Functions.GetItemByName(Config.ProteinItem) then return end
        TriggerClientEvent('s-gym:2xprotein', source)
    end)
    RegisterCommand(Config.PointsCommand, function(source)
        local source = source
        local user = QBCore.Functions.GetIdentifier(source, 'license')
        local Player = QBCore.Functions.GetPlayer(source) 
        local citizenid = Player.PlayerData.citizenid
        local fetch = [[
            SELECT
                skillpoint
            FROM
                players
            WHERE
                citizenid = @citizenid
        ]]
        
        exports.oxmysql:scalar(fetch, {
            ["@citizenid"] = citizenid
        }, function(skillpoint)
            if skillpoint ~= nil then
                skillpoint = tonumber(skillpoint)
                Config.ServerNotification(source, skillpoint .. " points", "success")
            else
                Config.ServerNotification(source, Locales.Default["skillpointnotavailable"] .. " pts", "error")
            end
        end)
    end)
     QBCore.Functions.CreateCallback("s-gym:checkPoints", function(source, cb)
          local source = source
          local user = QBCore.Functions.GetIdentifier(source, 'license')
          local Player = QBCore.Functions.GetPlayer(source) 
          local citizenid = Player.PlayerData.citizenid
          local fetch = [[
              SELECT
                  skillpoint
              FROM
                  players
              WHERE
              citizenid = @citizenid
          ]]
      
          exports.oxmysql:scalar(fetch, {
              ["@citizenid"] = citizenid
          }, function(status)
              if status ~= nil then
                  cb(json.decode(status))
              else
                  cb(nil)
              end
          end)
      end)
      
      RegisterNetEvent("s-gym:buySkill")
      AddEventHandler("s-gym:buySkill", function(skill, price, percent)
          local source = source
          local user = QBCore.Functions.GetIdentifier(source, 'license')
          local Player = QBCore.Functions.GetPlayer(source) 
          local citizenid = Player.PlayerData.citizenid
          local fetch = [[
              SELECT
                  skillpoint
              FROM
                  players
              WHERE
              citizenid = @citizenid
          ]]
          
          exports.oxmysql:scalar(fetch, {
              ["@citizenid"] = citizenid
          }, function(skillpoint)
              if skillpoint ~= nil then
                  skillpoint = tonumber(skillpoint)
                  price = tonumber(price)
    
            
                  if skillpoint >= price then
                      local newSkillpoint = skillpoint - price
                      
                      local update = [[
                          UPDATE players
                          SET skillpoint = @newSkillpoint
                          WHERE citizenid = @citizenid
                      ]]
                      
                      exports.oxmysql:execute(update, {
                          ["@newSkillpoint"] = newSkillpoint,
                          ["@citizenid"] = citizenid
                      }, function(affectedRows)
                        Config.ServerNotification(source, Locales.Default["successacquired"], "success")
                         TriggerClientEvent('s-gym:skillPurchased', source, skill, percent)
                      end)
                  else
                    Config.ServerNotification(source, Locales.Default["udontenough"] ..skillpoint.. "pts" , "error")
                  end
              else
                  Config.ServerNotification(source, Locales.Default["skillpointnotavailable"] ..skillpoint.. "pts" , "error")
              end
          end)
      end)

      RegisterServerEvent("s-gym:checktebex")
      AddEventHandler("s-gym:checktebex", function(tbxid)
          local source = source
          local user = QBCore.Functions.GetIdentifier(source, 'license')
          local Player = QBCore.Functions.GetPlayer(source) 
          local citizenid = Player.PlayerData.citizenid
          local result = exports.oxmysql:executeSync("SELECT * FROM gym_tebex WHERE tbx= '"..tbxid.."'")
      
          if result[1] ~= nil then
              if result[1].active == 1 then
                Config.ServerNotification(source, Locales.Default["tebexusedbefore"], "error")
              else
                sendCustomDiscordLog( "Tebex ID Kullanıldı", tbxid, user)
                  exports.oxmysql:execute('UPDATE gym_tebex SET active = 1 WHERE tbx = "'..tbxid..'"')
                  local fetch = [[
                    SELECT
                        skillpoint
                    FROM
                        players
                    WHERE
                    citizenid = @citizenid
                ]]
                    
                exports.oxmysql:scalar(fetch, {
                    ["@citizenid"] = citizenid
                }, function(skillpoint)
                    if skillpoint ~= nil then
                        skillpoint = tonumber(skillpoint)
                        local additionalPoints = 0
                        for _, package in pairs(Config.TebexPackages) do
                            if package.packageName == result[1].packname then
                                additionalPoints = package.point
                                break
                            end
                        end
    
                        local newSkillpoint = skillpoint + additionalPoints
                            
                        local update = [[
                            UPDATE players
                            SET skillpoint = @newSkillpoint
                            WHERE citizenid = @citizenid
                        ]]
                            
                        exports.oxmysql:execute(update, {
                            ["@newSkillpoint"] = newSkillpoint,
                            ["@citizenid"] = citizenid
                        }, function(affectedRows)
                            Config.ServerNotification(source, Locales.Default["skillpointadded"], "success")
                        end)
                    else
                        Config.ServerNotification(source, Locales.Default["skillpointnotavailable"], "error")
                    end
                end)
                 
              end
          else
            Config.ServerNotification(source, Locales.Default["wecannotfindtbx"], "error")
          end
      end)


    RegisterCommand('gympo', function (source, args)
        if source > 0 then
            return
        end
        exports.oxmysql:execute(string.format("INSERT INTO `gym_tebex` (tbx, active, packname) VALUES (%q, %d, %q)", args[1], 0, args[2]))
    end)


     QBCore.Functions.CreateCallback("s-gym:fetchStatus", function(source, cb)
          local source = source
          local user = QBCore.Functions.GetIdentifier(source, 'license')
          local Player = QBCore.Functions.GetPlayer(source)
          local citizenid = Player.PlayerData.citizenid
          local fetch = [[
               SELECT
                    skills
               FROM
                    players
               WHERE
               citizenid = @citizenid
          ]]
     
          exports.oxmysql:scalar(fetch, {
               ["@citizenid"] = citizenid
     
          }, function(status)
               
               if status ~= nil then
                    cb(json.decode(status))
               else
                    cb(nil)
               end
          
          end)
     end)
     RegisterServerEvent("s-gym:update")
     AddEventHandler("s-gym:update", function(data)
          local src = source
          local Player = QBCore.Functions.GetPlayer(src) 
          if not Player then return end
          local citizenid = Player.PlayerData.citizenid
          local insert = [[
               UPDATE
                    players
               SET
                    skills = @skills
               WHERE
               citizenid = @citizenid]]
     
          exports.oxmysql:execute(insert, {
               ["@skills"] = data,
               ["@citizenid"] = citizenid
          })
     end)
     RegisterNetEvent("s-gym:addSkillPoints")
     AddEventHandler("s-gym:addSkillPoints", function(points)
        local source = source
        local user = QBCore.Functions.GetIdentifier(source, 'license')
        local Player = QBCore.Functions.GetPlayer(source)
        local citizenid = Player.PlayerData.citizenid
         points = tonumber(points) 
         if not points then
             Config.ServerNotification(source, Locales.Default["invalidpoints"], "error")
             return
         end
     
         local fetch = [[
             SELECT
                 skillpoint
             FROM
                 players
             WHERE
                 citizenid = @citizenid
         ]]
     
         exports.oxmysql:scalar(fetch, {
            ["@citizenid"] = citizenid
         }, function(skillpoint)
             if type(skillpoint) == "table" then
                 Config.ServerNotification(source, Locales.Default["invalidskillpoint"], "error")
                 return
             end
     
     
             if skillpoint ~= nil then
                skillpoint = tonumber(skillpoint)
                if not skillpoint then
                    Config.ServerNotification(source, Locales.Default["invalidskillpoint"], "error")
                    return
                end
     
                local newSkillpoint = skillpoint + points
     
     
                local update = [[
                    UPDATE players
                    SET skillpoint = @skillpoint
                    WHERE citizenid = @citizenid
                ]]
     
                exports.oxmysql:execute(update, {
                    ["@skillpoint"] = newSkillpoint,
                    ["@citizenid"] = citizenid
                }, function(affectedRows)
     
                    affectedRows = tonumber(affectedRows)
                    if not affectedRows then
                        Config.ServerNotification(source, Locales.Default["invalidaffectedrows"], "error")
                        return
                    end
     
                    if affectedRows > 0 then
                        Config.ServerNotification(source, Locales.Default["skillpointadded"], "success")
                    else
                        Config.ServerNotification(source, Locales.Default["skillpointnotavailable"], "error")
                    end
                end)
            else
                print("Error: Skillpoint is nil for user:", user)
                Config.ServerNotification(source, Locales.Default["skillpointnotavailable"], "error")
            end
        end)
    end)
end