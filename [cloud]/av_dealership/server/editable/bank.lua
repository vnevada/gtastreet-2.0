-- In this file you can find all the functions used to retrieve, add or remove the dealership funds
-- I don't give any support on how to make it compatible with X bank/society script
-- I don't give any support on how to make it compatible with X bank/society script
-- I don't give any support on how to make it compatible with X bank/society script

function dealershipCreated(name,label,funds)
 -- This function will be triggered when a new dealership is created
    dbug("dealershipCreated", name, label, funds)
end

function dealershipDeleted(name)
    -- Triggered when a dealership gets deleted
end

function getFunds(name)
    dbug('getFunds(dealer)', name)
    local funds = 0
    local myDealer = dealership_data[name]
    if myDealer and myDealer['funds'] then
        funds = myDealer['funds']
    end
    dbug("Dealer Funds: "..funds)
    return funds
end

function addFunds(name, amount, description,playerId)
    dbug('addFunds(name, amount, description?,playerId?)', name, amount, description,playerId)
    local myDealer = dealership_data[name]
    if myDealer then
        myDealer['funds'] = myDealer['funds'] or 0
        myDealer['funds'] += amount
        bankLog(name, amount, description, "deposit", playerId)
    else
        warn("Dealership not found.", name)
    end
end

function removeFunds(name,amount,description,playerId)
    dbug('removeFunds(dealer, amount, description?, playerId?)', name,amount,description,playerId)
    local myDealer = dealership_data[name]
    if myDealer then
        myDealer['funds'] = myDealer['funds'] or 0
        myDealer['funds'] -= amount
        if myDealer['funds'] < 0 then myDealer['funds'] = 0 end
        bankLog(name, amount, description, "withdraw", playerId)
    else
        warn("Dealership not found.", name)
    end
end

function setFunds(name, amount)
    dbug('setFunds(dealer, amount)', name, amount)
    local myDealer = dealership_data[name]
    if myDealer then
        myDealer['funds'] = amount and tonumber(amount) or 0
    else
        warn("Dealership not found.", name)
    end
end