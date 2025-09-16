Core.GetSharedAccount = function(society)
    if Config.SocietyAccount == 'esx_addonaccount' then
        return exports['esx_addonaccount']:GetSharedAccount('society_'..society)
    elseif Config.SocietyAccount == 'qb-banking' then
        return exports['qb-banking']:GetAccount(society)
    elseif Config.SocietyAccount == 'qb-management' then
        return exports['qb-management']:GetAccount(society)
    elseif Config.SocietyAccount == 'renewed-banking' then
        return exports['Renewed-Banking']:getAccountMoney(society)
    elseif Config.SocietyAccount == 'custom' then
        -- insert export to get account data, just like I did above.
    end
end

Core.CreateSharedAccount = function(society, startBalance)
    local account = Core.GetSharedAccount(society.name)
    if not account or account == nil then -- create shared account:
        if Config.SocietyAccount == 'esx_addonaccount' then
            society.name = 'society_'..society.name
            return exports['esx_addonaccount']:AddSharedAccount(society, startBalance)
        elseif Config.SocietyAccount == 'qb-banking' then
            exports['qb-banking']:CreateJobAccount(society.name, startBalance)
        elseif Config.SocietyAccount == 'qb-management' then
            exports['qb-management']:CreateManagementAccount(society.name, startBalance)
        elseif Config.SocietyAccount == 'renewed-banking' then
            return exports['Renewed-Banking']:CreateJobAccount(society, startBalance)
        elseif Config.SocietyAccount == 'custom' then
            -- insert export to get account data, just like I did above.
        end
        account = Core.GetSharedAccount(society.name)
    end
    return account
end

Core.GetSharedAccountBalance = function(society)
    local account = Core.GetSharedAccount(society)
    if account ~= nil then 
        if Config.SocietyAccount == 'esx_addonaccount' then
            return account.money or 0
        elseif Config.SocietyAccount == 'qb-banking' then
            return account.account_balance or 0
        elseif Config.SocietyAccount == 'qb-management' then
            return account or 0
        elseif Config.SocietyAccount == 'renewed-banking' then
            if type(account) == 'boolean' and account == false then 
                return 0 
            else
                return account or 0
            end
        elseif Config.SocietyAccount == 'custom' then
            -- insert export to return account balance
        end
    end
    return 0
end

Core.AddSharedAccountMoney = function(society, m)
    if Config.SocietyAccount == 'esx_addonaccount' then
        TriggerEvent('esx_addonaccount:getSharedAccount', 'society_'..society, function(account)
            if account ~= nil then 
                account.addMoney(m)
            end
        end)
    elseif Config.SocietyAccount == 'qb-banking' or Config.SocietyAccount == 'qb-management' then
        exports[tostring(Config.SocietyAccount)]:AddMoney(society, m)
    elseif Config.SocietyAccount == 'renewed-banking' then
        exports['Renewed-Banking']:addAccountMoney(society, m)
    elseif Config.SocietyAccount == 'custom' then
        -- insert export to return account balance
    end
end

Core.RemoveSharedAccountMoney = function(society, m)
    if Config.SocietyAccount == 'esx_addonaccount' then
        TriggerEvent('esx_addonaccount:getSharedAccount', 'society_'..society, function(account)
            if account ~= nil then 
                account.removeMoney(m)
            end
        end)
    elseif Config.SocietyAccount == 'qb-banking' or Config.SocietyAccount == 'qb-management' then
        exports[tostring(Config.SocietyAccount)]:RemoveMoney(society, m)
    elseif Config.SocietyAccount == 'renewed-banking' then
        exports['Renewed-Banking']:removeAccountMoney(society, m)
    elseif Config.SocietyAccount == 'custom' then
        -- insert export to return account balance
    end
end

Core.SetSharedAccountMoney = function(society, m)
    if Config.SocietyAccount == 'esx_addonaccount' then
        TriggerEvent('esx_addonaccount:getSharedAccount', 'society_'..society, function(account)
            if account ~= nil then
                account.setMoney(m)
            end
        end)
    elseif Config.SocietyAccount == 'qb-banking' or Config.SocietyAccount == 'qb-management' or Config.SocietyAccount == 'renewed-banking' then
        local balance = Core.GetSharedAccountBalance(society)
        Core.RemoveSharedAccountMoney(society, balance)
        Wait(100)
        Core.AddSharedAccountMoney(society, m)
    elseif Config.SocietyAccount == 'custom' then
        -- insert export to return account balance
    end
end
