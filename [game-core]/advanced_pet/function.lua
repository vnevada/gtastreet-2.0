
function MakeEntityLookatEntity(entity, target) -- Entity, Entity
    local p1 = GetEntityCoords(entity, true)
    local p2 = GetEntityCoords(target, true)

    local dx = p2.x - p1.x
    local dy = p2.y - p1.y

    local heading = GetHeadingFromVector_2d(dx, dy)
    SetEntityHeading(entity, heading)
end

function TaskPetFollowEntity(entity, target, distanceToStopAt, skip)
    ClearPedTasks(entity)
    if skip == false then
        TaskGoToCoordAnyMeans(entity, GetEntityCoords(target), 10.0, 0, 0, 0, 0)
        Wait(5000)
    end
    TaskFollowToOffsetOfEntity(entity, target, 2.5, 2.5, 2.5, 5.0, 10.0, distanceToStopAt, 1)
    return true
end