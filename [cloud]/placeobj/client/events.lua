-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local Chairs = {
	[536071214] = 0.5
}



-----------------------------------------------------------------------------------------------------------------------------------------
-- DEFAULT CALLBACKS (example: Seat)
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterPlaceObjCallback("Seat", function(Object)
    local Ped = cache.ped
    local Number = Object.id
    local Model = GetEntityModel(InitObjects[Number])
    local Heading = GetEntityHeading(InitObjects[Number])
    local Coords = GetEntityCoords(InitObjects[Number])

    -- Adjust Z offset if chair model is in our list
    local zOffset = Chairs[Model] or 0.0

    SetEntityCoords(Ped, Coords.x, Coords.y, Coords.z + zOffset, 1, 0, 0, 0)
    SetEntityHeading(Ped, Heading - 180.0)

    local PedCoords = GetEntityCoords(Ped)
    local PedHeading = GetEntityHeading(Ped)

    TaskStartScenarioAtPosition(
        Ped,
        "PROP_HUMAN_SEAT_CHAIR_MP_PLAYER",
        PedCoords.x, PedCoords.y, PedCoords.z - 1,
        PedHeading,
        0, 0, false
    )
end)

