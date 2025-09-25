local canUseContract = {}

local v = exports.core_function

CreateThread(function()
    if Config.ContractItem and Config.MetadataInventory then
        if Config.Framework == "qb" then
            Core.Functions.CreateUseableItem(Config.ContractItem, function(source, item)
                local src = source
                local identifier = getIdentifier(src)
                local metadata, _ = getMetadata(item,item)
                if metadata and metadata.dealership then
                    if hasPermission(src, identifier,metadata.dealership) then
                        TriggerClientEvent("av_dealership:useContract",src,metadata.dealership)
                    else
                        TriggerClientEvent("av_dealership:notification",src,Lang['title'],Lang['no_permission'],"error")
                    end
                end
            end)
            return
        end
        if Config.Framework == "qbox" then
           exports.qbx_core:CreateUseableItem(Config.ContractItem, function(source, item)
                local src = source
                local identifier = getIdentifier(src)
                local metadata, _ = getMetadata(item,item)
                if metadata and metadata.dealership then
                    if hasPermission(src, identifier,metadata.dealership) then
                        TriggerClientEvent("av_dealership:useContract",src,metadata.dealership)
                    else
                        TriggerClientEvent("av_dealership:notification",src,Lang['title'],Lang['no_permission'],"error")
                    end
                end
           end)
        end
        if Config.Framework == "esx" then
            Core.RegisterUsableItem(Config.ContractItem, function(source,item,info)
                local src = source
                local identifier = getIdentifier(src)
                local metadata, _ = getMetadata(item,info)
                if metadata and metadata.dealership then
                    if hasPermission(src, identifier,metadata.dealership) then
                        TriggerClientEvent("av_dealership:useContract",src,metadata.dealership)
                    else
                        TriggerClientEvent("av_dealership:notification",src,Lang['title'],Lang['no_permission'],"error")
                    end
                end
            end)
            return
        else
            -- Do your own register item
        end
    else
        if Config.BuyVehicleCommand then
            RegisterCommand(Config.BuyVehicleCommand, function(source,_)
                local src = source
                local identifier = getIdentifier(src)
                local dealership = canUseContract[identifier]
                if dealership then
                    if hasPermission(src, identifier,dealership) then
                        TriggerClientEvent("av_dealership:useContract",src,dealership)
                    else
                        TriggerClientEvent("av_dealership:notification",src,Lang['title'],Lang['no_permission'],"error")
                    end
                else
                    TriggerClientEvent("av_dealership:notification",source, Lang['title'], Lang['no_access_command'], "error")
                end
            end, false)
        end
    end
end)

RegisterServerEvent("av_dealership:giveContract", function(dealer)
    local src = source
    if Config.MetadataInventory then
        if dealership_data[dealer] then
            addItem(src,Config.ContractItem,1,{dealership = dealer})
            TriggerClientEvent("av_dealership:notification",src,Lang['title'],Lang['contract_printed'],"success")
        end
    else
        local identifier = getIdentifier(src)
        if identifier then
            canUseContract[identifier] = dealer
            TriggerClientEvent("av_dealership:notification",src,Lang['title'],Lang['contract_printed'],"success")
        end
    end
end)

RegisterServerEvent("av_dealership:buyPreowned", function(input, plates, dealer, netId)
    local src = source
    local myDealer = dealership_data[dealer]
    if myDealer then
        local myFunds = getFunds(dealer)
        if tonumber(myFunds) >= tonumber(input) then
            local vehOwned = MySQL.single.await('SELECT * FROM '..Database.VehiclesTable..' WHERE '..Database.PlatesColumn..' = ?', {
                plates
            })
            if vehOwned then
                if vehOwned['vinscratch'] then
                    if tonumber(vehOwned['vinscratch']) == 1 then
                        TriggerClientEvent("av_dealership:notification", src, Lang['title'], Lang['is_vinscratch'], "error")
                        return
                    end
                end
                local rented_error = isRented(plates)
                local financed_error = isFinanced(plates)
                dbug("isRented?, isFinanced?", rented_error and "yes" or "no", financed_error and "yes" or "no")
                if rented_error or financed_error then
                    TriggerClientEvent("av_dealership:notification", src, Lang['title'], rented_error and Lang['rented_error'] or financed_error and Lang['financed_error'], "error")
                    return
                end
                local owner = vehOwned[Database.OwnerColumn]
                if owner then
                    local Player = getSourceByIdentifier(owner)
                    if Player then
                        local ownerPed = GetPlayerPed(Player)
                        local myPed = GetPlayerPed(src)
                        local dist = #(GetEntityCoords(ownerPed) - GetEntityCoords(myPed))
                        if dist <= 10 then
                            local acceptOffer = lib.callback.await('av_dealership:acceptOffer', tonumber(Player), input)
                            if acceptOffer then
                                if tonumber(myFunds) >= tonumber(input) then
                                    removeFunds(dealer,tonumber(input), Lang['vehicle_bought'], src)
                                    addMoney(Player,Config.BankAccount, tonumber(input))
                                    local received = string.format(Lang['vehicle_sold'], input)
                                    changeVehicleOwner(owner, dealer, dealer, plates)

                                    ESX.TriggerServerCallback("av_dealership:changeVehicleOwner", function(cb)
                                        if cb.success then
                                            print("[DEBUG] Mua thành công ", cb.message)

                                            if data.model ~= "bmx" then
                                                TriggerServerEvent("VehicleControl:server:SetPlayerKeys", src, plates)
                                            end
                                            
                                            v:SendClientMessage(playerId, 255, 255, 255, ("~y~[Vehicle Buy]~w~ Bạn đã mua phương tiện ~y~%s~w~ với giá ~g~$%s~w~, hãy ~y~/v list~w~ để lấy phương tiện."):format(model,format_int(data.price)))
                                        
                                            print("[DEBUG] Đã hoàn tất callback BuyVehicle")
                                        else
                                            print("[DEBUG] ❌ Server callback không trả về plate, mua thất bại?")
                                        end
                                    end, owner, dealer, plates, data)

                                    TriggerClientEvent("av_dealership:notification",tonumber(src), Lang['title'], Lang['purchased_vehicle_dealer'], "success")
                                    TriggerClientEvent("av_dealership:notification",tonumber(Player), Lang['title'], received, "success")
                                    local veh = NetworkGetEntityFromNetworkId(netId)
                                    if veh and DoesEntityExist(veh) then
                                        while DoesEntityExist(veh) do
                                            DeleteEntity(veh)
                                            Wait(500)
                                        end
                                    end
                                    save("dealerships")
                                    local employeeIdentifier = getIdentifier(src)
                                    local model = vehOwned[Database.ModelColumn]
                                    local label = vehicle_data[model] or 'N/A'
                                    sendLog(dealer, 'preowned', {
                                        name = getName(src),
                                        identifier = employeeIdentifier,
                                        vehicle = label,
                                        price = Lang['money_symbol']..formatNumberEnUS(input),
                                        color = "16777215",
                                        header = Lang['vehicle_bought'],
                                        plates = plates
                                    }, src)
                                    addTransaction(dealer, "buys", 1)
                                else
                                    TriggerClientEvent("av_dealership:notification", src, Lang['title'], Lang['cant_buy_this'], "error")
                                end
                            else
                                TriggerClientEvent("av_dealership:notification", src, Lang['title'], Lang['offer_declined'], "error")
                            end
                        else
                            TriggerClientEvent("av_dealership:notification", src, Lang['title'], Lang['owner_not_found'], "error")
                        end
                    else
                        TriggerClientEvent("av_dealership:notification", src, Lang['title'], Lang['owner_not_found'], "error")
                    end
                else
                    print("[ERROR] Tried to buy a vehicle but there's no owner identifier, maybe wrong column name for identifier? "..Database.OwnerColumn)
                end
            else
                TriggerClientEvent("av_dealership:notification", src, Lang['title'], Lang['cant_buy_this'], "error")
            end
        else
            local msg = string.format(Lang['no_funds'], myFunds)
            TriggerClientEvent("av_dealership:notification", src, Lang['title'], msg, "error")
        end
    end
end)