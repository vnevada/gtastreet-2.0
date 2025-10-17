Electrician = {
    Data = {},
    Poly = nil,

    FixProblem = function(groupId, task)
        if not groupId or not task then return end

        Wait(50 + math.random(100, 300))

        local data = Electrician.Data?.problems[task]
        if not data then return end

        if data.busy then
            lib.Notify(lib.Locale("electrical_task_busy"))
            return
        end

        local id = Jobs.Data?.args?.groupId
        local carrying = Cache.Get(id, 'carrying')
        if not carrying or not carrying.state or carrying.tool ~= data.task then
            lib.Notify(nil, lib.Locale("electrical_no_tools_fix"):format(Config.Toolbox[data.task].title), 'error')
            return
        end

        local ped = PlayerPedId()
        TaskStartScenarioInPlace(ped, 'WORLD_HUMAN_CLIPBOARD', 0, true)
        FreezeEntityPosition(ped, true)
        Cache.Set(id, 'carrying', { state = false, entity = nil, tool = nil })
        TriggerServerEvent('peuren_electricianjob:Electrician:SetTaskBusy', groupId, task, true)

        local success = lib.ProgressBar(lib.Locale("electrical_task_progress"), Config.RepairProgress, {
            disableCarMovement = true,
            disableMouse = true,
            disableCombat = true
        })

        ClearPedTasks(ped)
        FreezeEntityPosition(ped, false)

        if not success then
            local flatbed = NetworkGetEntityFromNetworkId(Jobs.Data?.args?.veh)
            while not DoesEntityExist(flatbed) do Wait(100) end
            Vehicle.TakeTool(data.task, flatbed, true)
            return
        end

        local dict = "anim@amb@clubhouse@tutorial@bkr_tut_ig3@"
        local anim = "machinic_loop_mechandplayer"
        Utils.LoadAnimDict(dict)
        TaskPlayAnim(ped, dict, anim, 3.0, 1.0, -1, 49, 0, false, false, false)
        RemoveAnimDict(dict)

        success = Minigames:StartMinigame(data.task)
        if success then
            Tasks.AddProgress(groupId, 'problems', 1)
            TriggerServerEvent('peuren_electricianjob:Electrician:FinishTask', groupId, task, data.task)
        end

        ClearPedTasks(ped)

        if not success then
            RequestNamedPtfxAsset("scr_mp_house")
            while not HasNamedPtfxAssetLoaded("scr_mp_house") do Wait(10) end
            UseParticleFxAsset("scr_mp_house")
            StartParticleFxNonLoopedAtCoord("scr_mp_elec_sparking_wires", GetEntityCoords(ped), 0.0, 0.0, 0.0, 1.0, false, false, false)
            RemoveNamedPtfxAsset("scr_mp_house")
            ApplyDamageToPed(ped, 10, false)
            SetPedToRagdoll(ped, 1000, 1000, 0, true, true, false)
            Wait(1500)
        end
        
        TriggerServerEvent('peuren_electricianjob:Electrician:SetTaskBusy', groupId, task, false)

        local flatbed = NetworkGetEntityFromNetworkId(Jobs.Data?.args?.veh)
        while not DoesEntityExist(flatbed) do Wait(100) end
        Vehicle.TakeTool(data.task, flatbed, true)
    end,

    Create = function(location, isOwner)
        if not location then return end

        local job = Jobs.Data.args
        if not job then return end

        Electrician.Data = location
        Interface.HideTextUi()

        local pos = location.pos

        local blip = Utils.CreateBlip('workZone', pos)
        if not blip then return end

        SetBlipRoute(blip, true)
        Interface.OpenTextUi(lib.Locale('task_drive_to_location'))
        Electrician.Poly = lib.Poly.AddCircularZone(pos, Config.Blips.workZone.radius.radius, function(entered)
            if entered then
                SetBlipRoute(blip, false)
                Interface.OpenTextUi(lib.Locale('task_fix_problems'), {
                    min = 0,
                    max = #location.problems
                })
                return
            end
        end)

        local length = #location.problems
        if isOwner then
            Tasks.Set(job.groupId, 'problems', {
                min = 0,
                max = tonumber(length),
                serverEvent = 'peuren_electricianjob:server:FinishedCall',
                args = {
                    groupId = job.groupId,
                }
            })
        end

        for k, v in pairs(location.problems) do
            Utils.CreateBlip('workTask', v.pos, k)

            if Config.JobTaskMarkers then
                Utils.CreateMarker({
                    id = "workTask"..k,
                    pos = vector3(v.pos.x, v.pos.y, v.pos.z),
                    color = Config.MarkerColor,
                    move = true,
                    size = vector3(0.3, 0.3, 0.3),
                    sprite = 0,
                })
            end

            location.problems[k].zone = lib.Target.AddBoxZone({ name = "workTask"..k..job.groupId, coords = vector3(v.pos.x, v.pos.y, v.pos.z - 1.0), size = vector3(1, 2, 2)}, {
                {
                    name = lib.Locale("electrical_task_interact"),
                    icon = 'fas fa-screwdriver',
                    label = lib.Locale("electrical_task_interact"),
                    onSelect = function()
                        Electrician.FixProblem(job.groupId, k)
                    end
                },
            }, 3)
        end
    end,

    RemoveTask = function(task)
        if not task then return end

        local data = Electrician.Data?.problems?[task]
        if not data then return end

        Utils.RemoveBlip("workTask", task)
        Utils.RemoveMarker("workTask"..task)
        lib.Target.RemoveZone(data.zone)

        if Electrician.Data.problems[task] then
            Electrician.Data.problems[task] = nil
        end
    end,

    UpdateTaskState = function(task, state)
        if not task then return end

        if not Electrician.Data.problems[task] then
            return
        end

        Electrician.Data.problems[task].busy = state
    end,

    Clear = function(notContinue)
        if not next(Electrician.Data) then return end

        Utils.RemoveBlip("workZone")
        lib.Poly.RemoveZone(Electrician.Poly)

        if not Electrician.Data.problems then
            return
        end

        for k,_ in pairs(Electrician.Data.problems) do
            Utils.RemoveBlip("workTask", k)
            Utils.RemoveMarker("workTask"..k)
        end

        Electrician.Data = {}
        Interface.HideTextUi()

        if notContinue then return end
        Interface.OpenTextUi(lib.Locale('task_use_tablet_to_start'))
    end
}