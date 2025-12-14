local generatedPoints = {}
local Actor = {}
local nextActorId = 1

---@param data table
function Actor.Create(data)
    if not data.model or not data.coords then
        return print('^1[vCore] Actor Error: Missing model or coords^0')
    end

    -- Logic to handle vec4 vs vec3
    local coords = data.coords
    local heading = data.heading or 0.0

    if type(coords) == 'vector4' then
        heading = data.heading or coords.w
        coords = vector3(coords.x, coords.y, coords.z)
    end

    local point = lib.points.new({
        coords = coords,
        distance = data.renderDistance or 30,
        pedModel = data.model,
        pedHeading = heading,
        targetOptions = data.options,
        scenario = data.scenario,
        anim = data.anim,
        currentPed = nil,
        isSpawning = false
    })

    function point:onEnter()
        self.isSpawning = true
        
        -- DEBUG PRINT ADDED HERE
        print(string.format('^3[vCore Debug] Spawning Actor: %s | Loc: %s | Head: %.2f^0', self.pedModel, self.coords, self.pedHeading))

        lib.requestModel(self.pedModel)
        
        if not self.isSpawning then return end 

        local ped = CreatePed(4, self.pedModel, self.coords.x, self.coords.y, self.coords.z, self.pedHeading, false, false)
        
        FreezeEntityPosition(ped, true)
        SetEntityInvincible(ped, true)
        SetBlockingOfNonTemporaryEvents(ped, true)
        SetModelAsNoLongerNeeded(self.pedModel)

        if self.scenario then
            TaskStartScenarioInPlace(ped, self.scenario, 0, true)
        elseif self.anim then
            lib.requestAnimDict(self.anim.dict)
            if DoesEntityExist(ped) then
                TaskPlayAnim(ped, self.anim.dict, self.anim.clip, 8.0, 0, -1, 1, 0, false, false, false)
            end
        end

        if self.targetOptions and DoesEntityExist(ped) then
            exports.ox_target:addLocalEntity(ped, self.targetOptions)
        end

        self.currentPed = ped
    end

    function point:onExit()
        self.isSpawning = false
        
        if DoesEntityExist(self.currentPed) then
            DeleteEntity(self.currentPed)
            self.currentPed = nil
        end
    end
    
    local actorId = nextActorId
    nextActorId = nextActorId + 1
    
    generatedPoints[actorId] = point

    return actorId
end

function Actor.Delete(actorId)
    local point = generatedPoints[actorId]
    if point then
        point:onExit() 
        point:remove()
        generatedPoints[actorId] = nil
    end
end


AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    
    for id, point in pairs(generatedPoints) do
        if point then 
            point:onExit()
            point:remove()
        end
    end
end)


if vCore and vCore.RegisterModule then
    vCore.RegisterModule('Actor', Actor)
else
    CreateThread(function()
        while not vCore or not vCore.RegisterModule do Wait(100) end
        vCore.RegisterModule('Actor', Actor)
    end)
end

exports('CreateActor', Actor.Create)
exports('DeleteActor', Actor.Delete)


