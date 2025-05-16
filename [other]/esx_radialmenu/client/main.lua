local inRadialMenu = false
local IsDown = false

RegisterCommand('_rad', function()
    if not IsPauseMenuActive() and not inRadialMenu then
        openRadial(true)
        SetCursorLocation(0.5, 0.5)
    end
end)

RegisterKeyMapping('_rad', 'Quick - Radial Menu', 'keyboard', 'f5')

local VehicleQuick = false
local ofcDownAdded = false

function VehicleQuicks()
    local action = {
        id = 'vehicle_action',
        title = 'Phương tiện',
        icon = 'car',
        items = {
            {
                id = 'vehicledoors',
                title = 'Cửa xe',
                icon = 'car-side',
                items = {
                    {
                        id = 'door0',
                        title = 'Ghế lái',
                        icon = 'car-side',
                        type = 'client',
                        event = 'qb-radialmenu:client:openDoor',
                        shouldClose = false
                    }, {
                        id = 'door4',
                        title = 'Mui xe',
                        icon = 'car',
                        type = 'client',
                        event = 'qb-radialmenu:client:openDoor',
                        shouldClose = false
                    }, {
                        id = 'door1',
                        title = 'Ghế phụ',
                        icon = 'car-side',
                        type = 'client',
                        event = 'qb-radialmenu:client:openDoor',
                        shouldClose = false
                    }, {
                        id = 'door3',
                        title = 'Ghế phụ 3',
                        icon = 'car-side',
                        type = 'client',
                        event = 'qb-radialmenu:client:openDoor',
                        shouldClose = false
                    }, {
                        id = 'door5',
                        title = 'Cốp xe',
                        icon = 'car',
                        type = 'client',
                        event = 'qb-radialmenu:client:openDoor',
                        shouldClose = false
                    }, {
                        id = 'door2',
                        title = 'Ghế phụ 2',
                        icon = 'car-side',
                        type = 'client',
                        event = 'qb-radialmenu:client:openDoor',
                        shouldClose = false
                    }
                }
            },
            {
                id = 'vehicleseats',
                title = 'Đổi ghế',
                icon = 'chair',
                items = {
                    {
                        id = 'door0',
                        title = 'Driver',
                        icon = 'chair',
                        type = 'client',
                        event = 'qb-radialmenu:client:ChangeSeat',
                        shouldClose = false
                    }
                }
            },
            {
                id = 'eject',
                title = 'Đuổi ra xe',
                icon = 'car-burst',
                type = 'cmd',
                event = 'duoiraxe',
                shouldClose = true
            },
            {
                id = 'vehiclewindow',
                title = 'Kính xe',
                icon = 'car',
                items = {
                    {
                        id = 'window1',
                        title = 'Ghế phụ',
                        icon = 'chair',
                        type = 'cmd',
                        event = 'window 1',
                        shouldClose = false
                    },
                    {
                        id = 'window3',
                        title = 'Ghế phụ 3',
                        icon = 'chair',
                        type = 'cmd',
                        event = 'window 3',
                        shouldClose = false
                    },
                    {
                        id = 'window2',
                        title = 'Ghế phụ 2',
                        icon = 'chair',
                        type = 'cmd',
                        event = 'window 2',
                        shouldClose = false
                    },
                    {
                        id = 'window0',
                        title = 'Ghế lái',
                        icon = 'chair',
                        type = 'cmd',
                        event = 'window 0',
                        shouldClose = false
                    },
                }
            },
            {
                id = 'vehicleextras',
                title = 'Vehicle Extras',
                icon = 'plus',
                items = {
                    {
                        id = 'extra1',
                        title = 'E1',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra2',
                        title = 'E2',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra3',
                        title = 'E3',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra4',
                        title = 'E4',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra5',
                        title = 'E5',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra6',
                        title = 'E6',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra7',
                        title = 'E7',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra8',
                        title = 'E8',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra9',
                        title = 'E9',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra10',
                        title = 'E10',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra11',
                        title = 'E11',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra12',
                        title = 'E12',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extra13',
                        title = 'E13',
                        icon = 'box-open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtra',
                        shouldClose = false
                    }, {
                        id = 'extraon',
                        title = 'On',
                        icon = 'close',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtraOn',
                        shouldClose = false
                    }, {
                        id = 'extraoff',
                        title = 'Off',
                        icon = 'open',
                        type = 'client',
                        event = 'qb-radialmenu:client:setExtraOff',
                        shouldClose = false
                    }
                }
            },
        }
    }
    return action
end

function MedicalQuick()
    local action = {
        id = 'medical_action',
        title = 'Faction',
        icon = 'users',
        items = {
            {
                id = 'emslist',
                title = 'EMS List',
                icon = 'list',
                type = 'cmd',
                event = 'emslist',
                shouldClose = true
            },
            {
                id = 'socuu',
                title = 'Sơ cứu',
                icon = 'hand',
                type = 'cmd',
                event = 'socuu',
                shouldClose = true
            },
            {
                id = 'loadpt',
                title = 'Đưa lên xe',
                icon = 'hand',
                type = 'cmd',
                event = 'loadpt',
                shouldClose = true
            },
            {
                id = 'deliverpt',
                title = 'Đưa vào viện',
                icon = 'hand',
                type = 'cmd',
                event = 'deliverpt',
                shouldClose = true
            },
        }
    }
    local stretcher = {
        id = 'stretcher_action',
        title = 'Stretcher',
        icon = 'stretcher',
        items = {
            {
                id = 'stretcher_pickup',
                title = 'Đẩy cán',
                icon = 'hand',
                type = 'cmd',
                event = 'stretcher p',
                shouldClose = true
            },
            {
                id = 'stretcher_stop',
                title = 'Ngừng đẩy cán',
                icon = 'hand',
                type = 'cmd',
                event = 'stretcher p',
                shouldClose = true
            },
            {
                id = 'stretcher_create',
                title = 'Lấy cán',
                icon = 'list',
                type = 'cmd',
                event = 'stretcher c',
                shouldClose = true
            },
            {
                id = 'stretcher_remove',
                title = 'Cất cán',
                icon = 'trash',
                type = 'cmd',
                event = 'stretcher r',
                shouldClose = true
            },
        }
    }
    return action, stretcher
end

function PoliceQuick()

    local action = {
        id = 'police_action',
        title = 'Faction',
        icon = 'users',
        items = {
            {
                id = 'lockdoor',
                title = 'Lockdoor',
                icon = 'lock',
                type = 'cmd',
                event = 'doorpd',
                shouldClose = true
            },
            {
                id = 'ticket',
                title = 'Ticket',
                icon = 'ticket',
                type = 'cmd',
                event = 'ticket',
                shouldClose = true
            },
            {
                id = 'megaphone',
                title = 'Megaphone',
                icon = 'bullhorn',
                type = 'cmd',
                event = 'megaphone',
                shouldClose = true
            },
            {
                id = 'tackle',
                title = 'Tackle',
                icon = 'hand',
                type = 'cmd',
                event = 'tackle',
                shouldClose = true
            },
            {
                id = 'checktrunk',
                title = 'Check Trunk',
                icon = 'check',
                type = 'cmd',
                event = 'checktrunk',
                shouldClose = true
            },
            {
                id = 'taketrunk',
                title = 'Thu hàng hóa',
                icon = 'check',
                type = 'cmd',
                event = 'taketrunk',
                shouldClose = true
            },
        }
    }

    local backup = {
        id = 'police_backup',
        title = 'Backup',
        icon = 'exclamation',
        items = {
            {
                id = 'backupshotfire',
                title = 'Backup Shotfire',
                icon = 'exclamation',
                type = 'cmd',
                event = 'backup shotifre',
                shouldClose = true
            },
            {
                id = 'requestbackup1',
                title = 'Backup - Code 1',
                icon = 'exclamation',
                type = 'cmd',
                event = 'backup',
                shouldClose = true
            },
            {
                id = 'requestbackup2',
                title = 'Backup - Code 2',
                icon = 'exclamation',
                type = 'cmd',
                event = 'backup code2',
                shouldClose = true
            },
            {
                id = 'requestbackup3',
                title = 'Backup - Code 3',
                icon = 'exclamation',
                type = 'cmd',
                event = 'backup code3',
                shouldClose = true
            },
            {
                id = 'backuplist',
                title = 'Backup List',
                icon = 'list',
                type = 'cmd',
                event = 'backups',
                shouldClose = true
            },
            {
                id = 'leavebackup',
                title = 'Leave Backup',
                icon = 'exit',
                type = 'cmd',
                event = 'leavebackup',
                shouldClose = true
            },
        }
    }
    return action, backup
end

function setupSubItems()
    if GetVehiclePedIsIn(PlayerPedId(),false) ~= 0 then
        if not VehicleQuick then
            local action = VehicleQuicks()
            table.insert(Config.MenuItems, 3, action)
            VehicleQuick = true
        end
    else
        if VehicleQuick then
            for k,v in pairs(Config.MenuItems) do
                if v.id == 'vehicle_action' then
                    table.remove(Config.MenuItems, k)
                    VehicleQuick = false
                    break
                end
            end
        end
    end

    if LocalPlayer.state.factionCategory == 'police' then
        if not ofcDownAdded then
            local action, backup = PoliceQuick()
            table.insert(Config.MenuItems, action)
            table.insert(Config.MenuItems, backup)
            ofcDownAdded = true
        end
        -- print('ofc down')
    else
        if ofcDownAdded then
            for k,v in pairs(Config.MenuItems) do
                if v.id == 'police_action' or v.id == 'police_backup' then
                    table.remove(Config.MenuItems, k)
                    ofcDownAdded = false
                    break
                end
            end
        end
    end

    if LocalPlayer.state.factionCategory == 'medic' then
        if not ofcDownAdded then

            action, stretcher = MedicalQuick()
            table.insert(Config.MenuItems, stretcher)
            table.insert(Config.MenuItems, action)
            ofcDownAdded = true
        end
    else
        if ofcDownAdded then
            for k,v in pairs(Config.MenuItems) do
                if v.id == 'medic_action' or v.id == 'stretcher_action' then
                    table.remove(Config.MenuItems, k)
                    ofcDownAdded = false
                    break
                end
            end
        end
    end


    local Vehicle = GetVehiclePedIsIn(PlayerPedId())

    if Vehicle ~= nil or Vehicle ~= 0 then
        local AmountOfSeats = GetVehicleModelNumberOfSeats(GetEntityModel(Vehicle))

        if AmountOfSeats == 2 then
            Config.MenuItems[3].items[2].items = {
                [1] = {
                    id    = -1,
                    title = 'Ghê lái',
                    icon = 'caret-up',
                    type = 'client',
                    event = 'qb-radialmenu:client:ChangeSeat',
                    shouldClose = false,
                },
                [2] = {
                    id    = 0,
                    title = 'Ghế phụ',
                    icon = 'caret-up',
                    type = 'client',
                    event = 'qb-radialmenu:client:ChangeSeat',
                    shouldClose = false,
                },
            }
        elseif AmountOfSeats == 3 then
            Config.MenuItems[3].items[2].items = {
                [4] = {
                    id    = -1,
                    title = 'Ghế lái',
                    icon = 'caret-up',
                    type = 'client',
                    event = 'qb-radialmenu:client:ChangeSeat',
                    shouldClose = false,
                },
                [1] = {
                    id    = 0,
                    title = 'Ghế phụ',
                    icon = 'caret-up',
                    type = 'client',
                    event = 'qb-radialmenu:client:ChangeSeat',
                    shouldClose = false,
                },
                [3] = {
                    id    = 1,
                    title = 'Ghế khác',
                    icon = 'caret-down',
                    type = 'client',
                    event = 'qb-radialmenu:client:ChangeSeat',
                    shouldClose = false,
                },
            }
        elseif AmountOfSeats == 4 then
            Config.MenuItems[3].items[2].items = {
                [4] = {
                    id    = -1,
                    title = 'Ghế lái',
                    icon = 'caret-up',
                    type = 'client',
                    event = 'qb-radialmenu:client:ChangeSeat',
                    shouldClose = false,
                },
                [1] = {
                    id    = 0,
                    title = 'Ghế phụ',
                    icon = 'caret-up',
                    type = 'client',
                    event = 'qb-radialmenu:client:ChangeSeat',
                    shouldClose = false,
                },
                [3] = {
                    id    = 1,
                    title = 'Ghế phụ 2',
                    icon = 'caret-down',
                    type = 'client',
                    event = 'qb-radialmenu:client:ChangeSeat',
                    shouldClose = false,
                },
                [2] = {
                    id    = 2,
                    title = 'Ghế phụ 3',
                    icon = 'caret-down',
                    type = 'client',
                    event = 'qb-radialmenu:client:ChangeSeat',
                    shouldClose = false,
                },
            }
        end
    end
end

function openRadial(bool)    
    setupSubItems()

    SetNuiFocus(bool, bool)
    SendNUIMessage({
        action = "ui",
        radial = bool,
        items = Config.MenuItems
    })
    inRadialMenu = bool
end

function closeRadial(bool)    
    SetNuiFocus(false, false)
    inRadialMenu = bool
end

RegisterNUICallback('closeRadial', function()
    closeRadial(false)
end)

RegisterNUICallback('selectItem', function(data)
    local itemData = data.itemData

    if itemData.type == 'client' then
        TriggerEvent(itemData.event, itemData)
    elseif itemData.type == 'server' then
        TriggerServerEvent(itemData.event, itemData)
    elseif itemData.type == 'cmd' then
        ExecuteCommand(itemData.event)
    end
end)

RegisterNetEvent('qb-radialmenu:client:openDoor')
AddEventHandler('qb-radialmenu:client:openDoor', function(data)
    local string = data.id
    local replace = string:gsub("door", "")
    local door = tonumber(replace)
    local ped = PlayerPedId()
    local closestVehicle = nil

    if IsPedInAnyVehicle(ped, false) then
        closestVehicle = GetVehiclePedIsIn(ped)
    else
        closestVehicle = ESX.Game.GetClosestVehicle()
    end

    if closestVehicle ~= 0 then
        if closestVehicle ~= GetVehiclePedIsIn(ped) then
            local plate = GetVehicleNumberPlateText(closestVehicle)
            if GetVehicleDoorAngleRatio(closestVehicle, door) > 0.0 then
                if not IsVehicleSeatFree(closestVehicle, -1) then
                    TriggerServerEvent('qb-radialmenu:trunk:server:Door', false, plate, door)
                else
                    SetVehicleDoorShut(closestVehicle, door, false)
                end
            else
                if not IsVehicleSeatFree(closestVehicle, -1) then
                    TriggerServerEvent('qb-radialmenu:trunk:server:Door', true, plate, door)
                else
                    SetVehicleDoorOpen(closestVehicle, door, false, false)
                end
            end
        else
            if GetVehicleDoorAngleRatio(closestVehicle, door) > 0.0 then
                SetVehicleDoorShut(closestVehicle, door, false)
            else
                SetVehicleDoorOpen(closestVehicle, door, false, false)
            end
        end
    end
end)

RegisterNetEvent('qb-radialmenu:client:setExtra')
AddEventHandler('qb-radialmenu:client:setExtra', function(data)
    local string = data.id
    local replace = string:gsub("extra", "")
    local extra = tonumber(replace)
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped)
    local enginehealth = GetVehicleEngineHealth(veh)
    local bodydamage = GetVehicleBodyHealth(veh)

    if bodydamage ~= 1000 and enginehealth ~= 1000 then
        return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể thực hiện hành động', 'Bạn không thể thực hiện hành động này khi phương tiện đang bị hư hại.')
    end

    if veh ~= nil then
        local plate = GetVehicleNumberPlateText(veh)
    
        if GetPedInVehicleSeat(veh, -1) == PlayerPedId() then
            if DoesExtraExist(veh, extra) then 
                if IsVehicleExtraTurnedOn(veh, extra) then
                    enginehealth = GetVehicleEngineHealth(veh)
                    bodydamage = GetVehicleBodyHealth(veh)
                    SetVehicleExtra(veh, extra, 1)
                    SetVehicleEngineHealth(veh, enginehealth)
                    SetVehicleBodyHealth(veh, bodydamage)
                    --QBCore.Functions.Notify('Extra ' .. extra .. ' Deactivated', 'error', 2500)
                    exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Extra ' .. extra .. ' Deactivated')
                else
                    enginehealth = GetVehicleEngineHealth(veh)
                    bodydamage = GetVehicleBodyHealth(veh)
                    SetVehicleExtra(veh, extra, 0)
                    SetVehicleEngineHealth(veh, enginehealth)
                    SetVehicleBodyHealth(veh, bodydamage)
                    --QBCore.Functions.Notify('Extra ' .. extra .. ' Activated', 'success', 2500)
                    exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'success', 'Extra ' .. extra .. ' Activated')
                end    
            else
                --QBCore.Functions.Notify('Extra ' .. extra .. ' Its not pressent on this vehicle ', 'error', 2500)
                exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Extra ' .. extra .. ' is not possible for this vehicle')
            end
        else
            --QBCore.Functions.Notify('Your not a driver of a vehicle !', 'error', 2500)
            exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Your not the driver of a vehicle !')
        end
    end
end)

RegisterNetEvent('qb-radialmenu:client:setExtraOn')
AddEventHandler('qb-radialmenu:client:setExtraOn', function()
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped)
    local enginehealth = GetVehicleEngineHealth(veh)
    local bodydamage = GetVehicleBodyHealth(veh)

    if bodydamage ~= 1000 and enginehealth ~= 1000 then
        return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể thực hiện hành động', 'Bạn không thể thực hiện hành động này khi phương tiện đang bị hư hại.')
    end

    if veh ~= nil then    
        if GetPedInVehicleSeat(veh, -1) == PlayerPedId() then
            for i = 1, 13 do
                enginehealth = GetVehicleEngineHealth(veh)
                bodydamage = GetVehicleBodyHealth(veh)
                SetVehicleExtra(veh, i, 0)
                SetVehicleEngineHealth(veh, enginehealth)
                SetVehicleBodyHealth(veh, bodydamage)
            end
        end
    end
end)

RegisterNetEvent('qb-radialmenu:client:setExtraOff')
AddEventHandler('qb-radialmenu:client:setExtraOff', function()
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped)
    local enginehealth = GetVehicleEngineHealth(veh)
    local bodydamage = GetVehicleBodyHealth(veh)

    if bodydamage ~= 1000 and enginehealth ~= 1000 then
        return exports.core_function:Notify(GetPlayerServerId(PlayerId()), 6000, 'error', 'Không thể thực hiện hành động', 'Bạn không thể thực hiện hành động này khi phương tiện đang bị hư hại.')
    end

    if veh ~= nil then    
        if GetPedInVehicleSeat(veh, -1) == PlayerPedId() then
            for i = 1, 13 do
                enginehealth = GetVehicleEngineHealth(veh)
                bodydamage = GetVehicleBodyHealth(veh)
                SetVehicleExtra(veh, i, 1)
                SetVehicleEngineHealth(veh, enginehealth)
                SetVehicleBodyHealth(veh, bodydamage)
            end
        end
    end
end)

RegisterNetEvent('qb-radialmenu:trunk:client:Door')
AddEventHandler('qb-radialmenu:trunk:client:Door', function(plate, door, open)
    local veh = GetVehiclePedIsIn(PlayerPedId())

    if veh ~= 0 then
        local pl = GetVehicleNumberPlateText(veh)

        if pl == plate then
            if open then
                SetVehicleDoorOpen(veh, door, false, false)
            else
                SetVehicleDoorShut(veh, door, false)
            end
        end
    end
end)

local Seats = {
    ["-1"] = "Driver's Seat",
    ["0"] = "Passenger's Seat",
    ["1"] = "Rear Left Seat",
    ["2"] = "Rear Right Seat",
}

RegisterNetEvent('qb-radialmenu:client:ChangeSeat')
AddEventHandler('qb-radialmenu:client:ChangeSeat', function(data)
    local Veh = GetVehiclePedIsIn(PlayerPedId())
    local IsSeatFree = IsVehicleSeatFree(Veh, data.id)
    local speed = GetEntitySpeed(Veh)
        local kmh = (speed * 3.6);  

        if IsSeatFree then
            if kmh <= 100.0 then
                SetPedIntoVehicle(PlayerPedId(), Veh, data.id)
            end
        else
    end
end)

function DrawText3Ds(x, y, z, text)
	SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextEntry("STRING")
    SetTextCentre(true)
    AddTextComponentString(text)
    SetDrawOrigin(x,y,z, 0)
    DrawText(0.0, 0.0)
    local factor = (string.len(text)) / 370
    DrawRect(0.0, 0.0+0.0125, 0.017+ factor, 0.03, 0, 0, 0, 75)
    ClearDrawOrigin()
end
