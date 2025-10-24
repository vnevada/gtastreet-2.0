Stock = {
    Data = {},

    ---Gets stock
    ---@param type string | nil
    Get = function(type)
        if not Stock.Data then return end
        if not type then return Stock.Data end
        return Stock.Data[type]
    end,

    ---Loads stock data
    Load = function()
        local file = LoadResourceFile("peuren_deliveries", "stock.json")
        if not file then
            return warn("Couldn't load the stock.json file !!! \n PawnShop will not work.")
        end

        Stock.Data = json.decode(file)
        if not Stock.Data then Stock.Data = {} end

        for type, stock in pairs(Config.Center.Stock) do      
            if not Stock.Data[type] then
                Stock.Data[type] = {
                    label = stock.label,
                    limit = stock.limit,
                    amount = stock.limit
                }
            end
        end

        Stock.Save()
    end,

    ---Saves stock data 
    Save = function()
        SaveResourceFile("peuren_deliveries", "stock.json", json.encode(Stock.Data, {indent=true}), -1)
    end,

    ---Adds stock
    ---@param type string
    ---@param amount number
    ---@return boolean | nil
    AddStock = function(type, amount)
        if not type or not amount then return end
        if not Stock.Data then return end
        if not Stock.Data[type] then return end

        local stock = Stock.Data[type]
        if stock.amount + amount >= stock.limit then return false end

        Stock.Data[type].amount += amount
        Stock.Save()
        return true
    end,

    ---Removes stock
    ---@param type string
    ---@param amount number
    ---@return boolean | nil
    RemoveStock = function(type, amount)
        if not type or not amount then return end
        if not Stock.Data then return end
        if not Stock.Data[type] then return end

        local stock = Stock.Data[type]
        if stock.amount - amount <= 0 then return false end

        Stock.Data[type].amount -= amount
        Stock.Save()
        return true
    end,
}