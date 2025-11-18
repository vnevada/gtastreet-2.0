Center = {
    InZone = false,
    Data = {
        ped = nil,
        poly = nil
    },

    ---Spawns job npc
    SpawnNpc = function()
        local data = Config.Center.Ped
        if not data then return end

        Utils.LoadModel(data.model)
        local ped = CreatePed(4, data.model, data.pos.x, data.pos.y, data.pos.z - 1.0, data.heading, false, true)

        Center.Data.ped = ped

        Utils.CreateBlip('center', data.pos)
        lib.Target.AddEntity(ped, {
            {
                name = lib.Locale('interact_with_job_npc'),
                icon = 'fas fa-user',
                label = lib.Locale('interact_with_job_npc'),
                jobs = Config.RequiredJob and { Config.RequiredJob } or nil,
                onSelect = function()
                    local profile = lib.Framework.Callbacks.Trigger("peuren_gruppe6:getProfile")
                    if not profile then return end

                    Interface.Open('center', {
                        page = next(Jobs.Data) and 'start-job' or 'job',
                        profile = profile,
                        current = next(Jobs.Data) and Jobs.Data or nil,
                        jobs = Config.Contracts,
                    })
                end,
            }
        }, 3)

        if data.animation then
            if data.animation.dict then
                RequestAnimDict(data.animation.dict)
                TaskPlayAnim(ped, data.animation.dict, data.animation.clip, 3.0, 1.0, -1, 49, 0, false, false, false)
                RemoveAnimDict(data.animation.dict)
            elseif data.animation.scenario then
                TaskStartScenarioInPlace(ped, data.animation.scenario, 0, true)
            end
        end

        SetEntityAsMissionEntity(ped, true, false)
        FreezeEntityPosition(ped, true)
        SetPedCanRagdoll(ped, false)
        SetBlockingOfNonTemporaryEvents(ped, true)
        SetPedFleeAttributes(ped, 0, false)
        SetPedCombatAttributes(ped, 17, true)
        SetEntityInvincible(ped, true)
        SetPedSeeingRange(ped, 0)
    end,

    CreatePoly = function()
        local data = Config.Center.Territory
        if not data then return end
        
        Center.Data.poly = lib.Poly.AddCircularZone(data.pos, data.radius, function(entered)
            Center.InZone = entered
        end)
    end,

    ---Deletes all created job npc peds and polyzone
    Clear = function()
        DeleteEntity(Center.Data.ped)
        lib.Poly.RemoveZone(Center.Data.poly)
        Center.Data.ped = nil
        Center.Data.poly = nil
    end,
}