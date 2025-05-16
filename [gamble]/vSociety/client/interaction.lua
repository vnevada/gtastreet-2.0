local vlib = exports.core_function
local ox   = exports.ox_inventory
local playerId = GetPlayerServerId(PlayerId())
local Casino = exports["rcore_casino"]:GetCasinoControl()

function GetPlayerBusiness()
    return LocalPlayer.state.Business.tag
end

if Config.Interaction.Enable then
    if Config.Interaction.Type == 'is_interaction' then
        if Until.Function.HasResource(Config.Interaction.Type) then
            Citizen.CreateThread(function()
                for i, v in pairs(Config.Interaction.Coords) do
                    local InteractOption = {
                        {
                            name = "SocietyView",
                            label = "Society: View",
                            icon = 'fa-solid fa-eye',
                            key = "R",
                            duration = 1000,
                            onSelect = function()
                                local Society = i
                                if GetPlayerBusiness() ~= Society then return Notify(6000, 'error', ('Bạn không trong doanh nghiệp %s'):format(Society)) end
                                
                                local permission = exports['business-core']:GetPlayerPermission(LocalPlayer.state.playerName)
                                if not permission.leader then return Notify(6000, 'error', 'Bạn không có quyền thực hiện thao tác này.') end

                                local res = lib.callback.await('vSociety:callback:GetSocietyFromTag', source, Society)
                
                                vlib:SendClientMessage(playerId, 255, 255, 255, ('~y~[~s~%s - Society~y~]'):format(Society))
                                for item, count in pairs(json.decode(res[1].asset)) do
                                    if count > 0 then
                                        vlib:SendClientMessage(playerId, 255, 255, 255, ('~s~[>]~y~ x%s %s'):format(count, Until.Function.FirstToUpper(item)))
                                    end
                                end
                            end
                        },
                        {
                            name = "SocietyWithdraw",
                            label = "Society: Withdraw",
                            icon = 'fa-solid fa-boxes-packing',
                            key = "R",
                            duration = 1000,
                            onSelect = function()
                                local Society = i
                                if GetPlayerBusiness() ~= Society then return Notify(6000, 'error', ('Bạn không trong doanh nghiệp %s'):format(Society)) end
                
                                local permission = exports['business-core']:GetPlayerPermission(LocalPlayer.state.playerName)
                                if not permission.leader then return Notify(6000, 'error', 'Bạn không có quyền thực hiện thao tác này.') end

                                local res = lib.callback.await('vSociety:callback:GetSocietyFromTag', source, Society)
                
                                local itemNames = {}
                                for item, count in pairs(json.decode(res[1].asset)) do
                                    table.insert(itemNames, { value = item, label = ('%s (Số lượng: %s)'):format(Until.Function.FirstToUpper(item), Until.Function.FormatNumber(count))})
                                end
                
                                local input = lib.inputDialog('Withdraw from Society', {
                                    { type = 'select',   label = 'Lựa chọn vật phẩm',  options = itemNames, required = true },
                                    { type = 'number',   label = 'Số lượng', required = true },
                                })
                                if not input then return end
                                local results = lib.callback.await('vSociety:callback:WithdrawFromSociety', source, input, Society)
                
                                if results then
                                    Notify(6000, results.type, results.title, results.content)
                                end
                            end
                        },
                        {
                            name = "SocietyDeposit",
                            label = "Society: Deposit",
                            icon = 'fa-solid fa-box-open',
                            key = "R",
                            duration = 1000,
                            onSelect = function()
                                local Society = i
                                if GetPlayerBusiness() ~= Society then return Notify(6000, 'error', ('Bạn không trong doanh nghiệp %s'):format(Society)) end
                                
                                local permission = exports['business-core']:GetPlayerPermission(LocalPlayer.state.playerName)
                                if not permission.leader then return Notify(6000, 'error', 'Bạn không có quyền thực hiện thao tác này.') end

                                local itemNames = {}
                                for item, data in pairs(ox:GetPlayerItems()) do
                                    table.insert(itemNames, { value = data.slot, label = ('[%s] %s (Số lượng: %s)'):format(data.slot, data.label, Until.Function.FormatNumber(data.count))})
                                end
                
                                local input = lib.inputDialog('Deposit to Society', {
                                    { type = 'select',   label = 'Lựa chọn vật phẩm',  options = itemNames, required = true },
                                    { type = 'number',   label = 'Số lượng', required = true },
                                })
                                if not input then return end
                                local results = lib.callback.await('vSociety:callback:DepositToSociety', source, input, Society)
                
                                if results then
                                    Notify(6000, results.type, results.title, results.content)
                                end
                            end
                        }
                    }
                    if i == 'TDC' then
                        table.insert(InteractOption, {
                            name = "CasinoKickGuest",
                            label = "Casino: Kick Guest",
                            icon = 'fa-solid fa-user-gear',
                            key = "R",
                            duration = 1000,
                            onSelect = function()
                                local Society = i
                                if GetPlayerBusiness() ~= Society then return Notify(6000, 'error', 'Bạn không trong doanh nghiệp TDC') end

                                local permission = exports['business-core']:GetPlayerPermission(LocalPlayer.state.playerName)
                                if not permission.leader then return Notify(6000, 'error', 'Bạn không có quyền thực hiện thao tác này.') end

                                local res = lib.callback.await('vSociety:callback:GetPlayerFromCasino', source)
                                
                                local players = {}
                                for _, data in pairs(res) do
                                    table.insert(players, { value = data.playerId, label = ('[ID: %s] %s (Chip: %s)'):format(data.playerId, data.playerName, Until.Function.FormatNumber(data.playerChips))})
                                end
                
                                local input = lib.inputDialog('Kick Player In Casino', {
                                    { type = 'select',   label = 'Người chơi',  options = players, required = true },
                                })
                                if not input then return end
                                local results = lib.callback.await('vSociety:callback:CasinoKickPlayer', source, input[1])

                                if results then
                                    Notify(6000, results.type, results.title, results.content)
                                else
                                    Notify(6000, 'error', 'Có lỗi xảy ra...')
                                end
                            end
                        })
                        table.insert(InteractOption, {
                            name = "CasinoSetVIP",
                            label = "Casino: Set VIP Member",
                            icon = 'fa-solid fa-star',
                            key = "R",
                            duration = 1000,
                            onSelect = function()
                                local Society = i
                                if GetPlayerBusiness() ~= Society then return Notify(6000, 'error', 'Bạn không trong doanh nghiệp TDC') end

                                local permission = exports['business-core']:GetPlayerPermission(LocalPlayer.state.playerName)
                                if not permission.leader then return Notify(6000, 'error', 'Bạn không có quyền thực hiện thao tác này.') end

                                local res = lib.callback.await('vSociety:callback:GetPlayerFromCasino', source)
                                
                                local players = {}
                                for _, data in pairs(res) do
                                    table.insert(players, { value = data.playerId, label = ('[ID: %s] %s (Chip: %s)'):format(data.playerId, data.playerName, Until.Function.FormatNumber(data.playerChips))})
                                end
                
                                local input = lib.inputDialog('Set VIP Member', {
                                    { type = 'select',   label = 'Người chơi',  options = players, required = true },
                                })
                                if not input then return end
                                local results = lib.callback.await('vSociety:callback:SetVIPMemberToPlayer', source, input[1])

                                if results then
                                    Notify(6000, results.type, results.title, results.content)
                                else
                                    Notify(6000, 'error', 'Có lỗi xảy ra...')
                                end
                            end
                        })
                        table.insert(InteractOption, {
                            name = "CasinoToggleActivity",
                            label = "Casino: Toggle Acitivy",
                            icon = 'fa-solid fa-star',
                            key = "R",
                            duration = 1000,
                            onSelect = function()
                                local Society = i
                                if GetPlayerBusiness() ~= Society then return Notify(6000, 'error', 'Bạn không trong doanh nghiệp TDC') end
                                                    
                                local permission = exports['business-core']:GetPlayerPermission(LocalPlayer.state.playerName)
                                if not permission.leader then return Notify(6000, 'error', 'Bạn không có quyền thực hiện thao tác này.') end

                                local input = lib.inputDialog('Toggle Activity', {
                                    { type = 'select',   label = 'Người chơi',  options = {
                                        { value = 'slots',      label = 'Slots'},
                                        { value = 'luckywheel', label = 'Lucky Wheel'},
                                        { value = 'insidetrack', label = 'Inside Track'},
                                        { value = 'drinkingbar', label = 'Drinking Bar'},
                                        { value = 'roulette', label = 'Roulette'},
                                        { value = 'blackjack', label = 'Blackjack'},
                                        { value = 'seating', label = 'Seating'},
                                        { value = 'cameras', label = 'Cameras'},
                                        { value = 'officeelevator', label = 'Office Elevator'},
                                        { value = 'officeelevatorout', label = 'Office Elevatorout'},
                                        { value = 'casinoteleporter', label = 'Casino Teleporter'},
                                        
                                    }, required = true },
                                    { type = 'checkbox', label = 'Trạng thái', checked = true },
                                })
                                if not input then return end
                                local results = lib.callback.await('vSociety:callback:ToggleAcitivy', source, input)

                                if results then
                                    Notify(6000, results.type, results.title, results.content)
                                else
                                    Notify(6000, 'error', 'Có lỗi xảy ra...')
                                end
                            end
                        })
                    end
                    local coords = vec3(v.x, v.y, v.z)
                    exports[Config.Interaction.Type]:addInteractionCoords(i, coords, {
                        hideSquare = false,
                        checkVisibility = false,
                        showInVehicle = false,
                        distance = 4.0,
                        distanceText = 2.0,
                        offset = {
                            text = {x = 0.0, y = 0.0, z = 0.3},
                            target = {x = 0.0, y = 0.0, z = 0.0}
                        },
                        options = InteractOption
                    })
                end
            end)
        end
    end
end