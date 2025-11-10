Calls = {
    Data = {},
    LaptopActive = false,

    Init = function()
        for id, loc in pairs(Config.Locations) do
            Calls.Data[id] = {
                pos = loc.pos,
                id = id,
                pay = 0,
                down = false,
                taken = false,
                problems = {},
            }
        end

        local calls = lib.Framework.Callbacks.Trigger("peuren_electricianjob:getOutageCalls")
        if not calls then return end

        for id, call in pairs(calls) do
            if Calls.Data[id] then
                Calls.Data[id].taken = call.taken
                Calls.Data[id].down = call.down
                Calls.Data[id].problems = call.problems or {}
                Calls.Data[id].pay = call.pay
            end
        end
    end,

    Update = function(calls)
        for id, call in pairs(calls) do
            if Calls.Data[id] then
                Calls.Data[id].taken = call.taken
                Calls.Data[id].down = call.down
                Calls.Data[id].problems = call.problems or {}
                Calls.Data[id].pay = call.pay
            end
        end

        return true
    end,

    GetUIData = function()
        local pPed = PlayerPedId()
        local pCoords = GetEntityCoords(pPed)

        for id, call in pairs(Calls.Data) do
            local poly = Utils.DeepCopy(Config.Locations[id].grid)
            call.poly = {}

            for k,v in pairs(poly) do
                call.poly[k] = { v.x, v.y }
            end

            local name, _ = GetStreetNameAtCoord(call.pos.x, call.pos.y, call.pos.z)
            local label = GetStreetNameFromHashKey(name)

            call.street = label:gsub("%-", " ")
        end

        return {
            playerPos = { pCoords.x, pCoords.y },
            locations = Calls.Data
        }
    end,

    OpenTablet = function()
        local data = Jobs.Data.args

        if Config.LaptopScript ~= 'default' then
            return
        end

        if not data then
            lib.Notify(lib.Locale("you_do_not_have_job"), nil, 'error')
            return
        end

        local isOwner = lib.Framework.Callbacks.Trigger("peuren_electricianjob:isGroupOwner", data.groupId)
        if not isOwner then
            lib.Notify(lib.Locale("not_group_owner_tablet"), nil, 'error')
            return
        end

        Interface.Open('tablet', {
            page = 'tablet'
        })

        Utils.TabletAnimation()
        Config.LaptopOpened()

        Calls.LaptopActive = true
    end,
}