---@class ContractRewardRank
---@field amount number

---@class ContractRewardMoney
---@field account string
---@field amount number

---@class ContractRewards
---@field Rank ContractRewardRank
---@field Money ContractRewardMoney

---@class ContractLocation
---@field x number
---@field y number
---@field z number
---@field bags number
---@field type string?

---@class ContractStops
---@field pickup number
---@field deliver number

---@class ContractData
---@field level number
---@field type string
---@field cooldown number|false
---@field leftTime number|false
---@field bags number
---@field rewards ContractRewards
---@field location ContractLocation|table
---@field stops ContractStops
---@field pickup ContractLocation[]
---@field deliver ContractLocation[]

---@class ContractsTable
---@field [string] table<string, ContractData>

---@type ContractsTable
Contracts = {
    Data = {},

    ---@param id string
    ---@param contractType string?
    ---@return ContractData|table<string, ContractData>
    Get = function(id, contractType)
        if not Contracts.Data[id] then
            Contracts.Data[id] = Contracts.Load(id)
        end

        if not contractType then
            return Contracts.Data[id]
        end

        return Contracts.Data[id][contractType]
    end,

    ---@param totalBags number
    ---@param objects ContractLocation[]
    ---@return ContractLocation[]
    DistributeBags = function(totalBags, objects)
        local remaining = totalBags
        
        for i = 1, #objects do
            objects[i].bags = 1
            remaining -= 1
        end
        
        while remaining > 0 do
            local randomIndex = math.random(1, #objects)
            
            objects[randomIndex].bags += 1
            remaining -= 1
        end
        
        return objects
    end,

    ---@param locations ContractLocation[]
    ---@param count number
    ---@return ContractLocation[]
    GetRandomLocations = function(locations, count)
        if #locations < count then
            count = #locations
        end

        local pool = { table.unpack(locations) }
        local selectedObjects = {}

        for i = 1, count do
            local id = math.random(1, #pool)
            selectedObjects[i] = pool[id]
            pool[id] = nil
        end

        return selectedObjects
    end,

    ---@param cfg table
    ---@param data ContractData
    ---@return ContractLocation[], ContractLocation[]
    GenerateLocations = function(cfg, data)
        local pickups = Contracts.GetRandomLocations(cfg.pickup, data.stops.pickup)
        local pickup = Contracts.DistributeBags(data.bags, pickups)
        
        local deliveries = Contracts.GetRandomLocations(cfg.deliver, data.stops.deliver)
        local deliver = Contracts.DistributeBags(data.bags, deliveries)

        return pickup, deliver
    end,

    ---@param id string
    ---@param contractType string
    ---@param cfg table
    ---@return boolean
    Create = function(id, contractType, cfg)
        local rewards = cfg.rewards

        local pickup = math.random(cfg.stops.pickup.min, cfg.stops.pickup.max)
        local deliver = math.random(cfg.stops.deliver.min, cfg.stops.deliver.max)

        local data = {
            level = cfg.level,
            type = contractType,
            cooldown = false,
            leftTime = false,
            bags = math.random(cfg.bags.min, cfg.bags.max),
            rewards = {
                Rank = {
                    amount = math.random(rewards.Rank.amount.min, rewards.Rank.amount.max)
                },
                Money = {
                    account = rewards.Money.account,
                    amount = math.random(rewards.Money.amount.min, rewards.Money.amount.max)
                }
            },
            location = {},
            stops = {
                pickup = pickup,
                deliver = deliver,
            },
        }

        data.pickup, data.deliver = Contracts.GenerateLocations(cfg, data)
        Contracts.Data[id][contractType] = data

        return Contracts.Save(id)
    end,

    ---@param id string
    ---@param contractType string
    ---@return boolean|nil
    Remove = function(id, contractType)
        if not id or not contractType then return end

        local contract = Contracts.Get(id, contractType)
        local cfg = Utils.DeepCopy(Config.Contracts[contractType])
        local time = os.time()

        contract.cooldown = time + (cfg.cooldown.min * 60) + cfg.cooldown.sec
        contract.leftTime = contract?.cooldown - os.time()

        return Contracts.Save(id)
    end,

    ---@param id string
    ---@return table<string, ContractData>|nil
    CheckContracts = function(id)
        for jobType, data in pairs(Config.Contracts) do
            local contract = Contracts.Get(id, jobType)

            if type(contract.cooldown) == "number" and contract.cooldown < os.time() then
                contract = nil
                Contracts.Create(id, jobType, data)
            end
        end

        return Contracts.Get(id)
    end,

    ---@param id string
    ---@param contractType string
    ---@return ContractData|false
    GetNextLocation = function(id, contractType)
        local contract = Contracts.Get(id, contractType)

        if contract.pickup and next(contract.pickup) then
            if #contract.pickup == 0 then
                return false
            end

            local location = math.random(1, #contract.pickup)
            contract.location = contract.pickup[location]
            contract.location.type = 'pickup'
            Wait(100)
            
            contract.pickup[location] = contract.pickup[#contract.pickup]
            contract.pickup[#contract.pickup] = nil
            
            Contracts.Data[id][contractType] = contract

            return contract
        elseif contract.deliver and next(contract.deliver) then
            if #contract.deliver == 0 then
                return false
            end

            local location = math.random(1, #contract.deliver)
            contract.location = contract.deliver[location]
            contract.location.type = 'deliver'
            Wait(100)
            
            contract.deliver[location] = contract.deliver[#contract.deliver]
            contract.deliver[#contract.deliver] = nil

            Contracts.Data[id][contractType] = contract

            return contract
        end

        return false
    end,

    ---@param id string
    ---@return table<string, ContractData>
    Load = function(id)
        local result = lib.Database.FetchSync('SELECT contracts FROM `gruppe6_players` WHERE identifier = ?', { id })
        result = result[1]

        Contracts.Data[id] = {}

        if result and result.contracts then
            result.contracts = json.decode(result.contracts)
        end

        if not result or not result.contracts or #result.contracts == 0 then
            for jobType, data in pairs(Config.Contracts) do
                Contracts.Create(id, jobType, data)
            end

            return Contracts.Data[id]
        end

        Contracts.Data[id] = result.contracts
        return Contracts.Data[id]
    end,

    ---@param id string
    ---@return boolean
    Save = function(id)
        local contracts = Contracts.Get(id)
        return Users.Save(id, 'contracts', contracts)
    end
}