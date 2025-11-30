local vCore
CreateThread(function()
    while GetResourceState('vCore') ~= 'started' do
        Wait(100)
    end

    repeat
        vCore = exports['vCore']:getCore()
        Wait(100)
    until vCore ~= nil

    print('[v] vCore loaded successfully!')
end)

Jobs = {
    ---Gets available packages to deliver
    ---@param job string
    ---@param type string
    GetAvailablePackages = function(job, type)
        local stock = Stock.Get(Config.Jobs[job].stock)
        if not stock then return end

        local sData = Config.Center.Stock[Config.Jobs[job].stock]
        local packages = math.random(Config.Jobs[job].packages.min, Config.Jobs[job].packages.max)
    
        if type == "pickup" then
            if stock.amount + packages <= sData.limit then
                return packages
            else
                return 'stock-limit'
            end
        elseif type == "deliver" then
            if stock.amount >= packages then
                return packages
            else
                return 'stock-empty'
            end
        end
    end,

    FindClosestLocation = function(data)
        local locations = {}

        table.sort(data, function(a, b)
            local sumDistA, sumDistB = 0, 0
            for _, v in pairs(data) do
                sumDistA += #(a.pos - v.pos)
                sumDistB += #(b.pos - v.pos)
            end
            return sumDistA < sumDistB
        end)

        for i = 1, #data do
            locations[#locations + 1] = data[i]
        end
        
        return locations
    end,

    GenerateJobStops = function(job, type, cargo)
        if not job or not cargo then return end

        local data = Config.Jobs[job]
        if not data then return end

        local cData = {}

        local locations = type == 'pickup' and Config.PickupLocations or Config.DeliveryLocations

        for _,v in pairs(locations) do 
            if v.job == job then 
                cData[#cData + 1] = v
            end
        end

        local locs = 0

        if data.stops then
            locs = cargo
        else 
            locs = math.random(data.stops.min, data.stops.max)
        end
        
        if #cData - locs < 0 then
            locs = #cData
        end
        
        local location = math.floor(cargo / locs)
        local leftPackages = cargo % locs
        local locations = {}
        local stops = {}

        if data.cargo.package.clothing then 
            locations = Jobs.FindClosestLocation(cData)
            
            local amount = locs
            amount -= cargo
            if amount > 0 then locs += amount end
        else 
            locations = cData
        end

        for i = 1, locs do
            local packages = location

            if leftPackages > 0 then
                packages += 1
                leftPackages -= 1
            end

            local locId = math.random(1, #locations)

            stops[i] = {
                id = i,
                location = locations[locId],
                amount = packages,
                completed = false,
            }

            table.remove(locations, locId)
        end

        return stops
    end,

    NextLocation = function(data, pos)
        local location = nil
        local shortestDistance = math.huge
    
        for _, v in pairs(data) do
            if not v.completed then 
                local dist = #(v.location.pos - pos)
        
                if dist < shortestDistance then
                    shortestDistance = dist
                    location = v
                end
            end
        end
    
        return location
    end,

    GiveRewards = function(id, source)
        if not id or not source then return end

        local job = lib.Groups.Get(source, id)
        if not job then return false end

        local rewards = Config.Jobs[job.args.job].rewards
        local stops = 0

        for _,v in pairs(job.args.stops) do
            if v.completed then stops += 1 end
        end

        if stops == 0 and Config.RemovePenaltyXP then
            Ranks.RemoveRankXP(source, Config.RemovePenaltyXP)
        end

        if rewards.groupMultiplier then
            job.args.earnings *= job.pCount
            rewards.rankXp *= job.pCount
        end

        local playerNames = {}
        for _, v in pairs(job.players) do
            local name = GetPlayerName(v.source) or ('Player %s'):format(v.source)
            table.insert(playerNames, ('`%s`'):format(name))
        end
        
        local playerNamesStr = table.concat(playerNames, "\n")

        for _,v in pairs(job.players) do
            local payout = math.ceil(job.args.earnings / job.pCount)
            local rankXp = math.ceil(rewards.rankXp * stops / job.pCount)

            lib.Framework.Money.Give(v.source, payout, rewards.account)

            if rewards.rankXp and stops > 0 then
                Ranks.AddRankXP(v.source, rankXp)
            end

            lib.Logs.Send('paid_job', 'Paid', ('Delivery job worker got paid $%s and gained %s XP!'):format(payout, rankXp), v.source, nil, true)
            Wait(100)
        end

        vCore.Discord.Log({
            webhook = 'https://discord.com/api/webhooks/1438820980406353970/876rjRofhvwfwT7m15JVXUeucJVz8kWOa0LiWa2qGVSmY_DsduuGp5V8iR_4pNYv64B4',
            name = "Cloudy",
            color = "yellow",
            title = "Delivery Job Payout",
            content = ("A group of **%s people** has completed the job.\n\n**Players:**\n%s\n\nTotal payout per player: **$%s** | Total XP per player: **%s XP**")
                :format(job.pCount, playerNamesStr, vCore.Util.format_number(math.ceil(job.args.earnings / job.pCount)), math.ceil(rewards.rankXp * stops / job.pCount)),
        })

        return true
    end,
}