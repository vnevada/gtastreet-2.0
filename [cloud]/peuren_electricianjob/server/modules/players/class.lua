---@class Skill
---@field level number The current level
---@field xp number The amount of XP
---@field lastChanged number The timestamp of when the latest change was done

---@class Rank
---@field level number The current level
---@field xp number The amount of XP
---@field lastChanged number The timestamp of when the latest change was done

---@class Player
---@field identifier string
---@field name string
---@field skills { [string]: Skill }
---@field rank { [string]: Rank }

Players = {
    ---@type Player[]
    Data = {},

    ---Get the Player by ID
    ---@param id number | string
    ---@return Player
    Get = function(id)
        if type(id) == "number" then id = lib.Framework.GetIdentifier(id) end
        if not id then return end

        if not Players.Data[id] then
            Players.Load(id)
        end

        return Players.Data[id]
    end,

    ---Load the Player Data by ID
    ---@param id number | string
    ---@return nil
    Load = function(id)
        if type(id) == "number" then id = lib.Framework.GetIdentifier(id) end
        if not id then return end
        if Players.Data[id] then return end

        local pData = lib.Database.FetchSync("SELECT * FROM electrician_players WHERE identifier = ?", {id})
        if not pData or #pData < 1 then
            Players.Create(id)
            return
        end

        Players.Data[id] = {
            identifier = id,
            skills = json.decode(pData[1].skills),
            rank = json.decode(pData[1].rank),
        }

        local source = lib.Framework.GetIdentifierID(id)
        if not source then return end

        TriggerClientEvent("peuren_electricianjob:Cache:updatePlayer", source, Players.Data[id])
    end,

    ---Unload the Player Data by ID
    ---@param id number | string
    ---@return nil
    Unload = function(id)
        if type(id) == "number" then id = lib.Framework.GetIdentifier(id) end
        if not id then return end
        if not Players.Data[id] then return end

        Players.Data[id] = nil
    end,

    ---Save Player Data by ID
    ---@param id number | string
    Save = function(id)
        if type(id) == "number" then id = lib.Framework.GetIdentifier(id) end
        if not id then return end
        if not Players.Data[id] then return end

        local pData = Players.Data[id]

        lib.Database.ExecuteSync("UPDATE electrician_players SET skills = ?, rank = ? WHERE identifier = ?", {
            json.encode(pData.skills), json.encode(pData.rank), pData.identifier
        })

        local source = lib.Framework.GetIdentifierID(id)
        if not source then return end
        TriggerClientEvent("peuren_electricianjob:Cache:updatePlayer", source, Players.Data[id])
    end,

    ---Create new Data for Player by ID
    ---@param id number | string
    Create = function(id)
        if type(id) == "number" then id = lib.Framework.GetIdentifier(id) end
        if not id then return end
        if Players.Data[id] then return end

        local pObject = {
            identifier = id,
            name = lib.Framework.GetCharName(lib.Framework.GetIdentifierID(id)).full,
            skills = {},
            rank = {},
        }

        lib.Database.ExecuteSync("INSERT INTO electrician_players (identifier, skills, rank) VALUES (?, ?, ?)", {
            pObject.identifier, json.encode(pObject.skills), json.encode(pObject.rank)
        })

        Players.Data[id] = pObject

        local source = lib.Framework.GetIdentifierID(id)
        if not source then return end
        TriggerClientEvent("peuren_electricianjob:Cache:updatePlayer", source, Players.Data[id])
    end,

    GetSkillLevel = function(id, skill)
        local pData = Players.Get(id)
        if not pData then return 1 end

        if not pData.skills[skill] then
            pData.skills[skill] = {
                Level = 1,
                XP = 0,
                LastChanged = os.time()
            }
        end

        return pData.skills[skill].Level
    end,

    GetRankLevel = function(id, rank)
        local pData = Players.Get(id)
        if not pData then return 1 end

        if not pData.rank[rank] then
            pData.rank[rank] = {
                Level = 1,
                XP = 0,
                LastChanged = os.time()
            }
        end

        return pData.rank[rank].Level
    end,

    ---Calculates the level for the given skill from the XP amount
    ---@param skill string
    ---@param xp number
    ---@return number
    CalculateSkillLevel = function(skill, xp)
        if not Config.Skills[skill] then return -1 end

        local level = 0

        for i = 1, #Config.Skills[skill].Levels do
            if Config.Skills[skill].Levels[i].minXP <= xp then
                level += 1
            end
        end

        return level
    end,

    ---Calculates the level for the given rank from the XP amount
    ---@param rank string
    ---@param xp number
    ---@return number
    CalculateRankLevel = function(rank, xp)
        if not Config.Ranks[rank] then return -1 end

        local level = 0

        for i = 1, #Config.Ranks[rank].Levels do
            if Config.Ranks[rank].Levels[i].minXP <= xp then
                level += 1
            end
        end

        return level
    end,

    ---Adds given amount of XP to the given skill
    ---@param id number
    ---@param skill string
    ---@param xp number
    AddSkillXP = function(id, skill, xp)
        local pData = Players.Get(id)
        if not pData then return end

        if not pData.skills[skill] then
            pData.skills[skill] = {
                Level = 0,
                XP = 0,
                LastChanged = os.time()
            }
        end

        pData.skills[skill].XP += xp
        pData.skills[skill].Level = Players.CalculateSkillLevel(skill, pData.skills[skill].XP)
        pData.skills[skill].LastChanged = os.time()
        Players.Save(id)
    end,

    ---Removes given amount of XP from the given skill
    ---@param id number
    ---@param skill SkillName
    ---@param xp number
    RemoveSkillXP = function(id, skill, xp)
        local pData = Players.Get(id)
        if not pData then return end

        if not pData.skills[skill] then
            pData.skills[skill] = {
                Level = 1,
                XP = 0,
                LastChanged = os.time()
            }
        end

        pData.skills[skill].XP -= xp
        if pData.skills[skill].XP < 0 then pData.skills[skill].XP = 0 end
        pData.skills[skill].Level = Players.CalculateSkillLevel(skill, pData.skills[skill].XP)
        Players.Save(id)
    end,

    
    ---Checks if any skills should be taken away based on time passed since last interaction
    ---@param id number
    CheckSkillsOverTime = function(id)
        local pData = Players.Get(id)
        if not pData then return end

        local changed = false
        for k, v in pairs(pData.skills) do
            if not Config.Skills?[k]?.LoseOverTime then goto continue end

            if (os.time() - v.LastChanged) / 3600 > Config.Skills[k].LoseOverTime.minHours then
                local timeDiff = (os.time() - v.LastChanged) / 3600
                timeDiff -= Config.Skills[k].LoseOverTime.minHours
                if math.floor(timeDiff) > 0 then
                    v.XP -= math.floor(timeDiff) * Config.Skills[k].LoseOverTime.amount
                    if v.XP < 0 then v.XP = 0 end
                    v.Level = Players.CalculateSkillLevel(k, v.XP)
                    v.LastChanged = os.time()
                    changed = true
                end
            end

            ::continue::
        end
        
        if not changed then return end
        Players.Save(id)
    end,

    ---Gets players rank data
    ---@param id number
    ---@param rep string
    GetRank = function(id, rep)
        if not id then return end 

        local pData = Players.Get(id)
        if not pData then return end

        if not rep then
            return pData.rank
        end

        if not pData.rank[rep] then
            pData.rank[rep] = 0
        end

        return pData.rank[rep]
    end,

    ---Adds given amount of XP to the given rank
    ---@param id number
    ---@param rank string
    ---@param xp number
    AddRankXP = function(id, rank, xp)
        local pData = Players.Get(id)
        if not pData then return end

        if not pData.rank[rank] then
            pData.rank[rank] = {
                Level = 0,
                XP = 0,
                LastChanged = os.time()
            }
        end

        pData.rank[rank].XP += xp
        pData.rank[rank].Level = Players.CalculateRankLevel(rank, pData.rank[rank].XP)
        pData.rank[rank].LastChanged = os.time()
        Players.Save(id)
    end,

    ---Removes given amount of XP from the given skill
    ---@param id number
    ---@param skill SkillName
    ---@param xp number
    RemoveRankXP = function(id, rank, xp)
        local pData = Players.Get(id)
        if not pData then return end

        if not pData.rank[rank] then
            pData.rank[rank] = {
                Level = 1,
                XP = 0,
                LastChanged = os.time()
            }
        end

        pData.rank[rank].XP -= xp
        if pData.rank[rank].XP < 0 then pData.rank[rank].XP = 0 end
        pData.rank[rank].Level = Players.CalculateRankLevel(rank, pData.rank[rank].XP)
        Players.Save(id)
    end,

}