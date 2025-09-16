Lib.RandomNameId = 0

Lib.AddGlobalVehicle = function(args)
    if Config.TargetSystem == 'ox-target' then
        exports['ox_target']:addGlobalVehicle(args.options)
    elseif Config.TargetSystem == 'qb-target' then
        local newOptions = {}
        for k,v in pairs(args.options) do
            local NewFunction = nil
            if v.onSelect ~= nil then
                NewFunction = function(entity)
                    local data = {entity = entity, coords = GetEntityCoords(entity)}
                    v.onSelect(data)
                end
            end
            table.insert(newOptions, {num = v.num or nil, type = v.type, event = v.event or nil, icon = v.icon, label = v.label, action = NewFunction or nil, canInteract = v.canInteract})
        end
        exports['qb-target']:AddGlobalVehicle({
            options = newOptions,
            distance = args.distance,
            canInteract = args.canInteract,
        })
    elseif Config.TargetSystem == 'meta-target' then
        local newOptions = {}
        for k,v in ipairs(args.options) do
            local NewFunction = function(entity)
                local data = {entity = entity, coords = GetEntityCoords(entity)}
                if v.onSelect ~= nil then
                    v.onSelect(data)
                else
                    TriggerEvent(v.event, data)
                end
            end
            table.insert(newOptions, {label = v.label, index = k, onSelect = NewFunction})
        end
        Lib.RandomNameId = Lib.RandomNameId + 1
        local targetName = 'obj'..Lib.RandomNameId
        local canInteract = function(target, pos, ent)
            return args.canInteract(ent)
        end
        exports['meta_target']:addObject(targetName, 'Obj', 'fa-solid fa-globe', args.distance, false, newOptions, {}, GetInvokingResource(), canInteract)
    end	
end

Lib.AddGlobalObject = function(args)
    if Config.TargetSystem == 'ox-target' then
        exports['ox_target']:addGlobalObject(args.options)
    elseif Config.TargetSystem == 'qb-target' then
        local newOptions = {}
        for k,v in pairs(args.options) do
            local NewFunction = nil
            if v.onSelect ~= nil then
                NewFunction = function(entity)
                    local data = {entity = entity, coords = GetEntityCoords(entity)}
                    v.onSelect(data)
                end
            end
            table.insert(newOptions, {num = v.num or nil, type = v.type, event = v.event or nil, icon = v.icon, label = v.label, action = NewFunction or nil, canInteract = v.canInteract})
        end
        exports['qb-target']:AddGlobalObject({
            options = newOptions,
            distance = args.distance,
            canInteract = args.canInteract,
        })
    elseif Config.TargetSystem == 'meta-target' then
        local newOptions = {}
        for k,v in ipairs(args.options) do
            local NewFunction = function(entity)
                local data = {entity = entity, coords = GetEntityCoords(entity)}
                if v.onSelect ~= nil then
                    v.onSelect(data)
                else
                    TriggerEvent(v.event, data)
                end
            end
            table.insert(newOptions, {label = v.label, index = k, onSelect = NewFunction})
        end
        Lib.RandomNameId = Lib.RandomNameId + 1
        local targetName = 'obj'..Lib.RandomNameId
        local canInteract = function(target, pos, ent)
            return args.canInteract(ent)
        end
        exports['meta_target']:addObject(targetName, 'Obj', 'fa-solid fa-globe', args.distance, false, newOptions, {}, GetInvokingResource(), canInteract)
    end	
end

Lib.AddGlobalPed = function(args)
    if Config.TargetSystem == 'ox-target' then
        exports['ox_target']:addGlobalPed(args.options)
    elseif Config.TargetSystem == 'qb-target' then
        local newOptions = {}
        for k,v in pairs(args.options) do
            table.insert(newOptions, {num = v.num or nil, type = v.type, event = v.event or nil, icon = v.icon, label = v.label, action = v.onSelect or nil, canInteract = v.canInteract})
        end
        exports['qb-target']:AddGlobalPed({
            options = newOptions,
            distance = args.distance,
            canInteract = args.canInteract,
        })
    elseif Config.TargetSystem == 'meta-target' then
        local newOptions = {}
        for k,v in ipairs(args.options) do
            local NewFunction = function(target,option,entity)
                local args = {entity = entity}
                TriggerEvent(v.event, args)
            end
            table.insert(newOptions, {label = v.label, index = k, onSelect = NewFunction})
        end
        Lib.RandomNameId = Lib.RandomNameId + 1
        local targetName = 'ped'..Lib.RandomNameId
        local canInteract = function(target, pos, ent)
            return args.canInteract(ent)
        end
        exports['meta_target']:addPed(targetName, 'Ped', args.options[1].icon, args.distance, false, newOptions, {}, GetInvokingResource(), canInteract)
    end
end

Lib.AddModel = function(models, args)
    if Config.TargetSystem == 'ox-target' then
        exports['ox_target']:addModel(models, args.options)
    elseif Config.TargetSystem == 'qb-target' then
        local newOptions = {}
        for k,v in pairs(args.options) do
            local NewFunction = nil
            if v.onSelect ~= nil then
                NewFunction = function(entity)
                    local data = {entity = entity, coords = GetEntityCoords(entity)}
                    v.onSelect(data)
                end
            end
            table.insert(newOptions, {num = v.num or nil, type = v.type, event = v.event or nil, icon = v.icon, label = v.label, action = NewFunction or nil, canInteract = v.canInteract})
        end
        exports['qb-target']:AddTargetModel(models, {
            options = newOptions,
            distance = args.distance,
            canInteract = args.canInteract,
        })
    elseif Config.TargetSystem == 'meta-target' then
        local newOptions = {}
        for k,v in ipairs(args.options) do
            local NewFunction = function(entity)
                local data = {entity = entity, coords = GetEntityCoords(entity)}
                if v.onSelect ~= nil then
                    v.onSelect(data)
                else
                    TriggerEvent(v.event, data)
                end
            end
            table.insert(newOptions, {label = v.label, index = k, onSelect = NewFunction})
        end
        local canInteract = args.canInteract
        if canInteract then
            canInteract = function(target, pos, ent)
                return args.canInteract(ent)
            end
        end
        exports['meta_target']:addModels(args.options[1].name, 'Model', args.options[1].icon, models, args.distance, false, newOptions, {}, GetInvokingResource(), canInteract or nil)
    end
end

Lib.AddLocalEntity = function(entity, args)
    if Config.TargetSystem == 'ox-target' then
        exports['ox_target']:addLocalEntity(entity, args.options)
    elseif Config.TargetSystem == 'qb-target' then
        local newOptions = {}
        for k,v in pairs(args.options) do
            local NewFunction = nil
            if v.onSelect ~= nil then
                NewFunction = function(entity)
                    local data = {entity = entity, coords = GetEntityCoords(entity)}
                    v.onSelect(data)
                end
            end
            table.insert(newOptions, {num = v.num or nil, type = v.type, event = v.event or nil, icon = v.icon, label = v.label, action = NewFunction or nil, canInteract = v.canInteract})
        end
        exports['qb-target']:AddTargetEntity(entity, {
            options = newOptions,
            distance = args.distance,
            canInteract = args.canInteract,
        })
    elseif Config.TargetSystem == 'meta-target' then
        local newOptions = {}
        for k,v in ipairs(args.options) do
            local NewFunction = function(entity)
                local data = {entity = entity, coords = GetEntityCoords(entity)}
                if v.onSelect ~= nil then
                    v.onSelect(data)
                else
                    TriggerEvent(v.event, data)
                end
            end
            table.insert(newOptions, {label = v.label, index = k, onSelect = NewFunction})
        end
        local canInteract = args.canInteract
        if canInteract then
            canInteract = function(target, pos, ent)
                return args.canInteract(ent)
            end
        end
        exports['meta_target']:addLocalEnt(args.options[1].name, 'NPC', args.options[1].icon, entity, args.distance, false, newOptions, {}, GetInvokingResource(), canInteract or nil)
    end
end

Lib.RemoveModel = function(model, args, label)
    if Config.TargetSystem == 'ox-target' then
        exports.ox_target:removeModel(model, args)
    elseif Config.TargetSystem == 'qb-target' then
        exports['qb-target']:RemoveTargetModel(model, label)
    elseif Config.TargetSystem == 'meta-target' then
        exports['meta_target']:removeTarget(args)
    end
end

Lib.RemoveLocalEntity = function(entity, args, label)
    if Config.TargetSystem == 'ox-target' then
        exports.ox_target:removeLocalEntity(entity, args)
    elseif Config.TargetSystem == 'qb-target' then
        exports['qb-target']:RemoveTargetEntity(entity, label)
    elseif Config.TargetSystem == 'meta-target' then
        exports['meta_target']:removeTarget(args)
    end
end