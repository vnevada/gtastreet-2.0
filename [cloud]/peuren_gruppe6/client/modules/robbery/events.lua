RegisterNetEvent('peuren_gruppe6:client:robbery:requestConfirm', function(id, target, netId)
    if not id or not target then return end

    local vehicle = NetworkGetEntityFromNetworkId(netId)
    local cargo = Entity(vehicle).state.cargo

    lib.Menu(lib.Locale('robbery_context_header'), {
        {
            icon = 'fas fa-check',
            title = lib.Locale('robbery_confirm_yes_title'),
            description = lib.Locale('robbery_confirm_yes_description'),
            isServer = true,
            event = 'peuren_gruppe6:server:robbery:confirmResult',
            args = { id = id, target = target, netId = netId, response = true, state = { cargo = cargo } },
        },
        {
            icon = 'fas fa-x',
            title = lib.Locale('robbery_confirm_no_title'),
            description = lib.Locale('robbery_confirm_no_description'),
            isServer = true,
            event = 'peuren_gruppe6:server:robbery:confirmResult',
            args = { id = id, target = target, netId = netId, response = false, state = { cargo = cargo } },
        },
    })
end)

RegisterNetEvent('peuren_gruppe6:client:startRobbery', function(id, netId, state)
    if not id or not netId or not state then return end

    lib.Target.AddEntity(netId, {
        {
            name = 'take_money_robbery',
            label = lib.Locale("interaction_take_money"),
            icon = 'fas fa-hand-holding',
            canInteract = function()
                if not Jobs.Data then return true end
                return not Jobs.Data.groupId
            end,
            onSelect = function(entity)
                local ped = PlayerPedId()

                if Entity(entity).state.isRobbed then
                    lib.Notify(lib.Locale('robbery_already_robbed'), nil, "error")
                    return
                end

                Entity(entity).state:set('isRobbed', true, true)
                local dict = 'missexile3'
                local anim = 'ex03_dingy_search_case_base_michael'
                Utils.LoadAnimDict(dict)
                TaskPlayAnim(ped, dict, anim, 3.0, 1.0, -1, 1, 0, false, false, false)
                RemoveAnimDict(dict)

                lib.ProgressBar(lib.Locale("robbery_taking_money_progress"), Config.Robbery.robberyTime, {
                    useWhileDead = false,
                    canCancel = false,
                    disableCarMovement = true,
                    disableMovement = true,
                    disableMouse = false,
                    disableCombat = true,
                })

                ClearPedTasks(ped)

                local result = lib.Framework.Callbacks.Trigger("peuren_gruppe6:robbery:TakeMoney", id, netId, state.cargo)
                if not result then
                    Entity(entity).state:set('isRobbed', false, true)
                    return
                end

                state.cargo = {}
                Entity(entity).state:set('isRobbed', false, true)
                lib.Notify(lib.Locale('robbery_successfully_robbed'), nil, "success")
            end
        }
    }, 2)
end)