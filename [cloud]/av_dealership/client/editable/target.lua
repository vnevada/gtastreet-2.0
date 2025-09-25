function registerTarget(data)
    if Config.TargetSystem and type(Config.TargetSystem) == "string" then
        if Config.TargetSystem == "ox_target" then
            exports.ox_target:addBoxZone({
                name = data['name'],
                coords = vector3(data['coords']['x'], data['coords']['y'], data['coords']['z']),
                size = vector3(data['height'], data['width'], (data['maxZ'] - data['minZ'])),
                debug = Config.ZonesDebug,
                rotation = data['heading'],
                options = data['options']})
        else
            exports[Config.TargetSystem]:AddBoxZone(data['name'], vector3(data['coords']['x'], data['coords']['y'], data['coords']['z']), data['height'], data['width'], {
                name = data['name'],
                heading = data['heading'],
                debugPoly = false,
                minZ = data['minZ'],
                maxZ = data['maxZ'],
            }, {
                options = data['options'],
                distance = data['distance'] or 3.0
            })
        end
    end
end

function removeTarget(name)
    dbug("removeTarget(name)", name)
    if Config.TargetSystem then
        if Config.TargetSystem == "ox_target" then
            exports.ox_target:removeZone(name)
        else
            exports[Config.TargetSystem]:RemoveZone(name)
        end
    end
end