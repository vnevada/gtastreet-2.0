function AddBoxZone(ZoneHash, Coords, Options, Distance)
    if Config.TargetSystem == 'qb-target' then
        exports["qb-target"]:AddBoxZone(ZoneHash, vector3(Coords.x, Coords.y, Coords.z), 2.0, 1.0, {name = ZoneHash, useZ = false}, 
        {
            options = Options,
            distance = Distance
        })
    else
        exports.ox_target:addBoxZone({
            coords = Coords,
            size = vector3(2.0, 2.0, 2.0),
            drawSprite = false,
            options = Options
        })
    end
end

function AddModelTarget(Model, Options, Distance)
    if next(Options) ~= nil then
        if Config.TargetSystem == 'qb-target' then
            exports['qb-target']:AddTargetModel(Model, { -- This defines the models, can be a string or a table
                options = Options,
                distance = Distance, -- This is the distance for you to be at for the target to turn blue, this is in GTA units and has to be a float value
            })
        else
            exports.ox_target:addModel(Model, Options)
        end
    end
end

function RemoveTargetModel(model, label)
    if Config.TargetSystem == 'qb-target' then
        exports['qb-target']:RemoveTargetModel(model)
    else
        exports.ox_target:removeModel(model, label)
    end
end

function RemoveBoxZone(name)
    if Config.TargetSystem == 'qb-target' then
        exports['qb-target']:RemoveZone(name)
    else
        exports.ox_target:removeZone(name)
    end
end

function AddCircleZone(name, coords, distance, options, debugPoly) -- bakıcam
    if Config.TargetSystem == 'qb-target' then
        exports['qb-target']:AddCircleZone(name, coords, distance, {
            name = name,
            debugPoly = debugPoly,
            useZ = true
        }, {
            options = options,
            distance = distance
        })
    end
end

function AddPolyZone(name, points, options, distance)
    exports['qb-target']:AddPolyZone(name, points, {
        name = name,
        debugPoly = false,
        minZ = 105,
        maxZ = 108,
        }, {
            options = options,
            distance = distance
    })
end