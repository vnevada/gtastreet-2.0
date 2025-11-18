Contracts = {
    Data = {},
    Container = {},

    Create = function(data, isOwner)
        if not data then return end

        local job = Jobs.Data.args
        if not job then return end

        local contract = data.location
        Contracts.Data = contract

        local pos = vec3(contract.pos.x, contract.pos.y, contract.pos.z)
        Utils.CreateBlip(contract.type, pos)
        Interface.HideTextUi()

        lib.Print('Bag amount:', contract.bags)

        if isOwner then
            Tasks.Set(Jobs.Data.groupId, 'contract', {
                min = 0,
                max = contract.bags,
                serverEvent = 'peuren_gruppe6:server:contract:next',
                args = {
                    groupId = job.groupId,
                    data = data
                }
            })
        end

        SetTimeout(2000, function()
            Interface.OpenTextUi(lib.Locale('task_'..contract.type..'_bags'):format(0, contract.bags), {
                min = 0,
                max = contract.bags
            })
        end)

        if contract.ped then
            local model = Config.Peds[math.random(1, #Config.Peds)]
            Utils.SpawnPed(contract.type, model, contract.pos)
        end

        if contract.container and isOwner then
            for i = 1, #contract.container do
                if not contract.container[i] then goto continue end

                Contracts.Container[i] = Props.SpawnContainer(job.groupId, contract.container[i], contract.bags)
                :: continue ::
            end
        end
    end,

    Remove = function(isOwner)
        local job = Jobs.Data.args
        local contract = Contracts.Data

        Utils.RemoveBlip(contract.type)

        if contract.ped then
            Utils.RemovePed(contract.type)
        end

        if not isOwner then
            return
        end

        if contract.container then
            for i = 1, #Contracts.Container do
                CreateThread(function()
                    local containerNetId = Contracts.Container[i]
                    if not containerNetId then return end

                    local container = NetworkGetEntityFromNetworkId(containerNetId)
                    if not DoesEntityExist(container) then
                        print('Container entity does not exist for deletion')
                        return
                    end

                    Wait(Config.ContainerDeletionTimeout)
                    DeleteEntity(container)
                end)
            end
        end
        
        Contracts.Data = {}
    end,
}