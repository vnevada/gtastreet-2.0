Dealers = {
    Data = {},

    ---Load dealers for client
    LoadDealers = function()
        local result = lib.Framework.Callbacks.Trigger('peuren_chopshop:GetDealerCooldowns')

        for k, _ in pairs(Config.Dealers) do
            if not result[k] then 
                Dealers.SpawnDealer(k)
            end
        end
    end,

    ---Spawn dealer
    ---@param dealer string
    SpawnDealer = function(dealer)
        local options = Config.Dealers[dealer].Dealer
        local ped = nil

        Utils.LoadModel(options.model)        
        ped = CreatePed(4, options.model, options.pos.x, options.pos.y, options.pos.z, options.heading, false, true)

        Dealers.Data[dealer] = ped

        -- ====== Submenu dùng tom_interaction ======

        local dealerMenuHandler 

        local function TI_DealerMenu(dealer)
            -- 1) Kiểm tra quyền truy cập như menu cũ
            local result = lib.Framework.Callbacks.Trigger('peuren_chopshop:CanAccessDealer', dealer)
            if not result then 
                lib.Notify(lib.Locale("notify_cant_interact_dealer"), nil, "error")
                return
            end

            -- 2) Danh sách action tương ứng từng option
            local actions = {
                function()
                    TriggerEvent('peuren_chopshop:GetNewJob', { dealer = dealer })
                end,
                function()
                    TriggerEvent('peuren_chopshop:DealersRepMenu', { dealer = dealer })
                end,
                function()
                    TriggerEvent('peuren_chopshop:PawnShopMenu', { dealer = dealer })
                end
            }

            -- 3) Mảng options cho NUI của tom_interaction
            local optionsUI = {
                { label = lib.Locale('dealer_menu_job_title'), description = lib.Locale('dealer_menu_job_desciption') },
                { label = lib.Locale('dealer_menu_rep_title'), description = lib.Locale('dealer_menu_rep_desciption') },
            }
            if Config.PawnShop[dealer] then
                table.insert(optionsUI, {
                    label = lib.Locale('dealer_menu_pawn_title'),
                    description = lib.Locale('dealer_menu_apwn_desciption')
                })
            end

            -- 4) Xoá handler cũ (nếu còn)
            if dealerMenuHandler then
                RemoveEventHandler(dealerMenuHandler)
                dealerMenuHandler = nil
            end

            -- 5) Đăng ký handler mới
            dealerMenuHandler = AddEventHandler('tom_interaction:optionPicked', function(index)
                print('[TI_DealerMenu] Option picked:', index)
                if dealerMenuHandler then
                    RemoveEventHandler(dealerMenuHandler)
                    dealerMenuHandler = nil
                end
                local cb = actions[tonumber(index)]
                if cb then cb() end
            end)

            -- 6) Mở menu qua export của tom_interaction
            if exports.tom_interaction and exports.tom_interaction.OpenMenuOptions then
                exports.tom_interaction:OpenMenuOptions(optionsUI)
            else
                TriggerEvent('tom_interaction:OpenMenuOptions', optionsUI)
            end
        end

        _G.TI_DealerMenu = TI_DealerMenu

        lib.Target.AddEntity(ped, {
            {
                name  = lib.Locale('dealer_interaction'),
                label = lib.Locale('dealer_interaction'),
                icon  = 'fas fa-user-secret',
                onSelect = function() TI_DealerMenu(dealer) end
            }
        }, 2.0)

        if options.animation then
            if options.animation.dict then
                Utils.LoadAnimDict(options.animation.dict)
                TaskPlayAnim(ped, options.animation.dict, options.animation.clip, 3.0, 1.0, -1, 49, 0, false, false, false)
                RemoveAnimDict(options.animation.dict)
            elseif options.animation.scenario then
                TaskStartScenarioInPlace(ped, options.animation.scenario, 0, true)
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

    ---Deletes all created dealer peds
    ClearAllDealers = function()
        for k,v in pairs(Dealers.Data) do 
            lib.Target.RemoveEntityZone(v, lib.Locale('dealer_interaction'))
            DeletePed(v)
            Dealers.Data[k] = nil
        end
    end,

    ---Enable cooldown for a dealer
    ---@param dealer string
    CoolDownDealer = function(dealer)
        ClearPedTasks(Dealers.Data[dealer])
        FreezeEntityPosition(Dealers.Data[dealer], false)
        TaskWanderStandard(Dealers.Data[dealer], 10.0, 10)
        lib.Target.RemoveEntityZone(Dealers.Data[dealer], lib.Locale('dealer_interaction'))
        Dealers.Data[dealer] = nil
    end
}
