CLIENT = {
    nuiReady = false,
    open = false,
    notes = {},
    lastNotes = {},
    annoucements = {},
    officers = {},
    statusData = {
        pwc = "",
        apwc = "",
        cityStatus = Config.CityStatuses[1]
    },
    s4 = {},
    dispatchData = {},
    lastDispatchNotif = 0,
    napadowa1 = {
        statusData = {
            sv = "",
            svIdentifier = "",
            nego = "",
            negoIdentifier = "",
            notatki = "",
            zadania = "",
            miejsce = "",
        },
        unity = {},
    },
    napadowa2 = {
        statusData = {
            sv = "",
            svIdentifier = "",
            nego = "",
            negoIdentifier = "",
            notatki = "",
            zadania = "",
            miejsce = "",
        },
        unity = {},
    },
    napadowa3 = {
        statusData = {
            sv = "",
            svIdentifier = "",
            nego = "",
            negoIdentifier = "",
            notatki = "",
            zadania = "",
            miejsce = "",
        },
        unity = {},
    },

    konwojowa = {
        statusData = {
            sv = "",
            svIdentifier = "",
            trasa = "",
            zatrzymani = 0,
            swat = {},
        },
        unity = {},
    }
}

CLIENT.TabletEntity = nil
local tabletModel = "prop_cs_tablet_mdt"
local tabletDict = "amb@world_human_seat_wall_tablet@female@base"
local tabletAnim = "base"

local function attachObject()
	if CLIENT.TabletEntity == nil then
		-- Citizen.Wait(380)
		RequestModel(tabletModel)
		while not HasModelLoaded(tabletModel) do
			Citizen.Wait(1)
		end
		CLIENT.TabletEntity = CreateObject(GetHashKey(tabletModel), 1.0, 1.0, 1.0, 1, 1, 0)
		AttachEntityToEntity(CLIENT.TabletEntity, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 57005), 0.12, 0.10, -0.13, 25.0, 170.0, 160.0, true, true, false, true, 1, true)
	end
end

local function startAnim()
    local playerPed = PlayerPedId()

    RequestAnimDict(tabletDict)
    while not HasAnimDictLoaded(tabletDict) do
        Citizen.Wait(0)
    end

    attachObject()

    TaskPlayAnim(playerPed, tabletDict, tabletAnim, 3.0, -3.0, -1, 50, 0, false, false, false)

    while CLIENT.open do
        Citizen.Wait(1)
        if not IsEntityPlayingAnim(playerPed, tabletDict, tabletAnim, 3) then
            TaskPlayAnim(playerPed, tabletDict, tabletAnim, 8.0, -8.0, -1, 50, 0, false, false, false)
        end
    end

    ClearPedTasks(PlayerPedId())

    if CLIENT.TabletEntity then
        DeleteEntity(CLIENT.TabletEntity)
        CLIENT.TabletEntity = nil
    end
end

RegisterNUICallback('uiLoaded', function(data, cb)
    SetTimeout(2000, function ()
        SendNUIMessage({
            action = 'init',
            data = {
                locale = TRANSLATIONS[Config.Language],
                languages = Config.Languages,
                tariff = Config.Tariff,
                vehicles = Config.Vehicles,
                codes = Config.Codes,
                files = Config.OneFile,
            }
        })

        SendNUIMessage({
            action = 'setBlockSettings',
            data = {
                blockSettings = Config.BlockSettings.blockSettings,
                blockSettingsGrade = Config.BlockSettings.blockSettingsGrade,
                qfDispatch = Config.Dispatch.qf_dispatch,
                cdDispatch = Config.Dispatch.cd_dispatch,
                notifDispatch = Config.Dispatch.notif_dispatch,
                functionAccess = Config.Jobs.AccessToManagementFunctions.fromGrade,
                showHours = Config.Jobs.ShowHours,
                OneJob = Config.Jobs.OneJob,
                ShowRadio = Config.ShowRadio,
                ShowNearest = Config.ShowNearest,
            }
        })

        SendNUIMessage({
            action = 'setLicenses',
            data = Config.CitizenLicenses
        })
        
        CLIENT.nuiReady = true
        cb(true)
    end)
end)

CLIENT.SetPlayerData = function()
    while not CLIENT.nuiReady do
        Citizen.Wait(200)
    end

    local data = FRAMEWORK.GetMdtPlayerData()

    SetTimeout(1500, function ()
        SendNUIMessage({
            action = 'setPlayerData',
            data = data[1]
        })

        CLIENT.notes = data[2]
        SendNUIMessage({
            action = 'setNotes',
            data = CLIENT.notes
        })

        CLIENT.annoucements = data[3]
        SendNUIMessage({
            action = 'setAnnoucements',
            data = CLIENT.annoucements
        })
    end)

    TriggerServerEvent('qf-mdt:houses')
    TriggerServerEvent('qf-mdt:warrants')
    TriggerServerEvent('qf_mdt:evidences')
    TriggerServerEvent('qf_mdt:getSettings')
end

local function closeMDT()
    SetNuiFocus(false, false)
    SendNUIMessage({
        action = 'setVisible',
        data = false
    })

    CLIENT.open = false
end

RegisterNetEvent('qf_mdt:closeMdt', function ()
    Citizen.CreateThread(function()
        closeMDT()
    end)
end)

RegisterNUICallback('closeUI', function(data, cb)
    Citizen.CreateThread(function()
        closeMDT()
    end)
    cb('ok')
end)

RegisterNUICallback('restartUI', function(data, cb)
    CLIENT.SetPlayerData()
    cb('ok')
end)

RegisterCommand(Config.ToggleMDT.commandName, function()
    local playerId = GetPlayerServerId(PlayerId())
    if LocalPlayer.state.factionCategory ~= 'police' then return exports.core_function:SendErrorMessage(playerId, 'Bạn ~r~không ở trong~w~ tổ chức ~r~Police~w~.') end

    if not CLIENT.nuiReady then
        return
    end

    local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)

    local dist = #(vector3(442.033966, -978.844116, 30.689314) - GetEntityCoords(PlayerPedId()))

    if vehicleId ~= 0 or dist < 3 then
        if EDITABLE.CanOpenMDT() then
            CLIENT.SetPlayerData()
            CLIENT.open = true
            CreateThread(startAnim)
            SendNUIMessage({
                action = 'setVisible',
                data = true
            })
            SetNuiFocus(true, true)
        end
    else
        exports.core_function:SendErrorMessage(playerId, 'Bạn chỉ có thể sử dụng bằng ~r~máy tính ở trụ sở~w~ hoặc ~r~trên phương tiện~w~.')
    end
end, false)

RegisterKeyMapping(Config.ToggleMDT.commandName, Config.ToggleMDT.keymappingLabel, 'keyboard', Config.ToggleMDT.key)

RegisterNetEvent('qf_mdt:openTablet', function ()
    local playerId = GetPlayerServerId(PlayerId())
    if LocalPlayer.state.factionCategory ~= 'police' then return exports.core_function:SendErrorMessage(playerId, 'Bạn ~r~không ở trong~w~ tổ chức ~r~Police~w~.') end

    if not CLIENT.nuiReady then
        return
    end

    local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)

    local dist = #(vector3(442.033966, -978.844116, 30.689314) - GetEntityCoords(PlayerPedId()))

    if vehicleId ~= 0 or dist < 3 then
        if EDITABLE.CanOpenMDT() then
            CLIENT.SetPlayerData()
            CLIENT.open = true
            CreateThread(startAnim)
            SendNUIMessage({
                action = 'setVisible',
                data = true
            })
            SetNuiFocus(true, true)
        end
    else
        exports.core_function:SendErrorMessage(playerId, 'Bạn chỉ có thể sử dụng bằng ~r~máy tính ở trụ sở~w~ hoặc ~r~trên phương tiện~w~.')
    end
end)

RegisterNetEvent('qf_mdt:updateLastNotes', function(notes)
    if LocalPlayer.state.factionCategory == 'police' then
        CLIENT.lastNotes = notes

        SendNUIMessage({
            action = 'setLastNotes',
            data = CLIENT.lastNotes
        })
    end
end)

RegisterNUICallback('addNote', function(data, cb)
    if LocalPlayer.state.factionCategory == 'police' then
        table.insert(CLIENT.notes, {title = data.title, content = data.content})
        TriggerServerEvent('qf_mdt:addNote', data.title, data.content)
    end

    cb('ok')
end)

RegisterNUICallback('deleteNote', function(data, cb)
    if LocalPlayer.state.factionCategory == 'police' then
        TriggerServerEvent('qf_mdt:deleteNote', data.annid)
    end

    cb('ok')
end)

RegisterNUICallback('addAnnoucement', function(data, cb)
    if LocalPlayer.state.factionCategory == 'police' then
        TriggerServerEvent('qf_mdt:addAnnoucement', data.title, data.content)
    end

    cb('ok')
end)

RegisterNUICallback('search', function(data, cb)
    if data.type == 'citizen' then
        if data.value then
            CALLBACK.TriggerServerCallback('qf_mdt:searchCitizen', function(info)
                Citizen.CreateThread(function()
                    SendNUIMessage({
                        action = 'searchResults',
                        data = {
                            info = info,
                            type = 'citizen'
                        }
                    })
                end)
            end, data.value)
        else
            local player, distance = FRAMEWORK.GetClosestPlayer(GetEntityCoords(PlayerPedId()))
            if player and player ~= -1 and distance < 5.0 then
                CALLBACK.TriggerServerCallback('qf_mdt:getCitizenIdentifier', function(info)
                    Citizen.CreateThread(function()
                        SendNUIMessage({
                            action = 'searchResults',
                            data = {
                                info = info,
                                type = 'citizen'
                            }
                        })
                    end)
                end, GetPlayerServerId(player))
            else
                FRAMEWORK.ShowNotification(_L('NO_NEARBY_PERSON'))
            end
        end
    elseif data.type == 'vehicle' then
        if data.value then
            CALLBACK.TriggerServerCallback('qf_mdt:searchVehicle', function(info)
                Citizen.CreateThread(function()
                    SendNUIMessage({
                        action = 'searchResults',
                        data = {
                            info = info,
                            type = 'vehicle'
                        }
                    })
                end)
            end, data.value)
        else
            local veh = FRAMEWORK.GetVehicleInDirection()
            if veh and veh ~= 0 and DoesEntityExist(veh) and #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(veh)) < 5.0 then
                local plate = GetVehicleNumberPlateText(veh)
                CALLBACK.TriggerServerCallback('qf_mdt:searchVehicle', function(info)
                    Citizen.CreateThread(function()
                        SendNUIMessage({
                            action = 'searchResults',
                            data = {
                                info = info,
                                type = 'vehicle'
                            }
                        })
                    end)
                end, plate)
            else
                FRAMEWORK.ShowNotification(_L('NO_NEARBY_VEHICLE'))
            end
        end
    end
    cb('ok')
end)

RegisterNUICallback('setData', function(data, cb)
    CALLBACK.TriggerServerCallback('qf_mdt:getData', function(callback)
        cb(callback)
    end, data)
end)

RegisterNUICallback('addVehicleNote', function(data, cb)
    TriggerServerEvent('qf_mdt:addVehicleNote', data)
    cb('ok')
end)

RegisterNUICallback('deleteVehicleNote', function(data, cb)
    TriggerServerEvent('qf_mdt:deleteVehicleNote', data)
    cb('ok')
end)

RegisterNUICallback('addCitizenNote', function(data, cb)
    TriggerServerEvent('qf_mdt:addCitizenNote', data)
    cb('ok')
end)

RegisterNUICallback('deleteCitizenNote', function(data, cb)
    TriggerServerEvent('qf_mdt:deleteCitizenNote', data)
    cb('ok')
end)

CLIENT.Load = function()
    CALLBACK.TriggerServerCallback('qf_mdt:getDispatchData', function(cb)
        CLIENT.statusData = cb.statusData
        CLIENT.s4 = cb.s4
        CLIENT.dispatchData = cb.dispatchData

        SendNUIMessage({
            action = 'setStatusData',
            data = CLIENT.statusData
        })
        SendNUIMessage({
            action = 'setS4',
            data = CLIENT.s4
        })
        SendNUIMessage({
            action = 'setDispatch',
            data = CLIENT.dispatchData
        })
    end)
end

RegisterNUICallback('setPWC', function(data, cb)
    TriggerServerEvent('qf_mdt:setPWC', data.pwc)
    cb('ok')
end)

RegisterNUICallback('setAPWC', function(data, cb)
    TriggerServerEvent('qf_mdt:setAPWC', data.apwc)
    cb('ok')
end)

RegisterNetEvent('qf_mdt:updatePWC', function(pwc)
    CLIENT.statusData.pwc = pwc

    SendNUIMessage({
        action = 'setStatusData',
        data = CLIENT.statusData
    })
end)

RegisterNetEvent('qf_mdt:updateAPWC', function(apwc)
    CLIENT.statusData.apwc = apwc

    SendNUIMessage({
        action = 'setStatusData',
        data = CLIENT.statusData
    })
end)

RegisterNetEvent('qf_mdt:cityStatus', function(cityStatus)
    CLIENT.statusData.cityStatus = cityStatus

    SendNUIMessage({
        action = 'setStatusData',
        data = CLIENT.statusData
    })
end)

RegisterNUICallback('setStatus', function(data, cb)
    TriggerServerEvent('qf_mdt:setStatus', data.status)
    cb('ok')
end)

RegisterNetEvent('qf_mdt:updateS4', function(data)
    CLIENT.s4 = data

    SendNUIMessage({
        action = 'setS4',
        data = CLIENT.s4
    })
end)

RegisterNUICallback('submitFine', function(data, cb)
    TriggerServerEvent('qf_mdt:submitFine', data)
    cb('ok')
end)

RegisterNUICallback('clearDispatch', function(data, cb)
    TriggerServerEvent('qf_mdt:clearDispatch')
    cb('ok')
end)

RegisterNetEvent('qf_mdt:updateDispatch', function(data, datajob, myjob)
    if LocalPlayer.state.factionCategory ~= 'police' then
        return
    end

    CLIENT.dispatchData = data

    SendNUIMessage({
        action = 'setDispatch',
        data = CLIENT.dispatchData
    })

    local id = GetPlayerServerId(PlayerId())
    local currentPatrol = nil

    for i=1, #CLIENT.dispatchData, 1 do
        for p=1, #CLIENT.dispatchData[i].officers, 1 do
            if CLIENT.dispatchData[i].officers[p].id == id then
                currentPatrol = i - 1
                break
            end
        end
    end

    SendNUIMessage({
        action = 'setCurrentPatrol',
        data = currentPatrol
    })
end)

RegisterNUICallback('leavePatrol', function(data, cb)
    TriggerServerEvent('qf_mdt:quitPatrol', data.index)
    cb('ok')
end)

RegisterNUICallback('changePatrolStatus', function(data, cb)
    TriggerServerEvent('qf_mdt:changePatrolStatus', data.index, data.status)
    cb('ok')
end)

RegisterNUICallback('joinPatrol', function(data, cb)
    TriggerServerEvent('qf_mdt:joinPatrol', data.index)
    cb('ok')
end)

RegisterNUICallback('createPatrol', function(data, cb)
    TriggerServerEvent('qf_mdt:createPatrol', data.unit, data.vehicle)
    cb('ok')
end)

RegisterNUICallback('editPatrol', function(data, cb)
    TriggerServerEvent('qf_mdt:editPatrol', data.index, data.unit, data.vehicle)
    cb('ok')
end)

RegisterNetEvent('qf_mdt:getVehicleModel', function(mid)
    TriggerServerEvent('qf_mdt:backVehicleModel', GetDisplayNameFromVehicleModel(mid))
end)

RegisterNUICallback('removeAnn', function(data, cb)
    TriggerServerEvent('qf_mdt:removeAnn', data.ret)
    cb('ok')
end)

RegisterNetEvent('qf_mdt:updatePersonalNotes', function(notes)
    if LocalPlayer.state.factionCategory == 'police' then
        CLIENT.notes = notes

        SendNUIMessage({
            action = 'setNotes',
            data = CLIENT.notes
        })
    end
end)

RegisterNetEvent('qf_mdt:updateAnnoucements', function(annons)
    if LocalPlayer.state.factionCategory == 'police' then
        CLIENT.annoucements = annons
    
        SendNUIMessage({
            action = 'setAnnoucements',
            data = CLIENT.annoucements
        })
    end
end)

if Config.Jobs.ShowHours then
    RegisterNetEvent('qf_mdt:resetHoursPlayer', function()
        SendNUIMessage({
            action = 'resetPlayerHoursNow'
        })
    end)
    
    RegisterNUICallback('updatePlayerTimeCurrent', function(data, cb)
        if PlayerData ~= nil then
            if PlayerData.job then
                if LocalPlayer.state.factionCategory == 'police' then
                    local tohours = data.value / 60
                    local float = math.floor(tohours * 10) / 10
                
                    LocalPlayer.state:set('RankTimePolice', LocalPlayer.state.RankTimePolice + float, true)
    
                    Citizen.Wait(500)
    
                    TriggerServerEvent('qf_mdt:updateMyHours')
                    SendNUIMessage({
                        action = 'updateUserHours',
                        data = LocalPlayer.state.RankTimePolice + float
                    })
                end
            end
        end
    end)
end

RegisterNetEvent('qf_mdt:updatePoliceList', function(funcs)
    CLIENT.officers = {}

    for k, v in pairs(funcs) do
        table.insert(CLIENT.officers, v)
    end

    SendNUIMessage({
        action = 'setPoliceList',
        data = CLIENT.officers
    })
end)

RegisterNUICallback('setNapadowaSV', function(data, cb)
    TriggerServerEvent('qf_mdt:setSv', data.zakladkaType, data.sv)
    cb('ok')
end)

RegisterNUICallback('setNapadowaNEGO', function(data, cb)
    TriggerServerEvent('qf_mdt:setNEGO', data.zakladkaType, data.nego)
    cb('ok')
end)

RegisterNUICallback('clearNapadowa', function(data, cb)
    TriggerServerEvent('qf_mdt:clearNapadowa', data.zakladkaType)
    cb('ok')
end)

RegisterNUICallback('removeUnit', function(data, cb)
    TriggerServerEvent('qf_mdt:removeUnit', data.zakladkaType, data.index)
    cb('ok')
end)

RegisterNUICallback('createUnit', function(data, cb)
    TriggerServerEvent('qf_mdt:createUnit', data.zakladkaType, data.unit, data.vehicle, data.officers, data.patrolUnit, data.status)
    cb('ok')
end)

RegisterNUICallback('editUnit', function(data, cb)
    TriggerServerEvent('qf_mdt:editUnit', data.zakladkaType, data.index, data.unit, data.vehicle, data.officers, data.patrolUnit, data.status)
    cb('ok')
end)

RegisterNUICallback('updateZadaniaAkcyjna', function(data, cb)
    TriggerServerEvent('qf_mdt:updateZadania', data.zakladkaType, data.text)
    cb('ok')
end)

RegisterNUICallback('updateNotatkiAkcyjna', function(data, cb)
    TriggerServerEvent('qf_mdt:updateNotatki', data.zakladkaType, data.text)
    cb('ok')
end)

RegisterNUICallback('updateRabunekAkcyjna', function(data, cb)
    TriggerServerEvent('qf_mdt:updatePlace', data.zakladkaType, data.text)
    cb('ok')
end)

RegisterNUICallback('updateZatrzymani', function(data, cb)
    TriggerServerEvent('qf_mdt:updateZatrzymani', data.text)
    cb('ok')
end)

RegisterNUICallback('addSWAT', function(data, cb)
    TriggerServerEvent('qf_mdt:setPrzydzial')
    cb('ok')
end)

RegisterNUICallback('removePrydzial', function(data, cb)
    TriggerServerEvent('qf_mdt:removePrzydzial')
    cb('ok')
end)

RegisterNetEvent('qf_mdt:updateNapadowa', function(zt, data)
    if zt == 'napadowa1' then
        CLIENT.napadowa1.unity = data
        SendNUIMessage({
            action = 'setNapadowa1',
            data = data
        })
    elseif zt == 'napadowa2' then
        CLIENT.napadowa2.unity = data
        SendNUIMessage({
            action = 'setNapadowa2',
            data = data
        })
    elseif zt == 'napadowa3' then
        CLIENT.napadowa3.unity = data
        SendNUIMessage({
            action = 'setNapadowa3',
            data = data
        })
    elseif zt == 'konwojowa' then
        CLIENT.konwojowa.unity = data
        SendNUIMessage({
            action = 'setKonwojowa',
            data = data
        })
    end
end)

RegisterNetEvent('qf_mdt:updateZakladkaSV', function(zt, sv, ident)
    if zt == 'napadowa1' then
        CLIENT.napadowa1.statusData.sv = sv
        CLIENT.napadowa1.statusData.svIdentifier = ident
        SendNUIMessage({
            action = 'setNapadowa1SV',
            data = {
                sv = CLIENT.napadowa1.statusData.sv
            }
        })
    elseif zt == 'napadowa2' then
        CLIENT.napadowa2.statusData.sv = sv
        CLIENT.napadowa2.statusData.svIdentifier = ident
        SendNUIMessage({
            action = 'setNapadowa2SV',
            data = {
                sv = CLIENT.napadowa2.statusData.sv
            }
        })
    elseif zt == 'napadowa3' then
        CLIENT.napadowa3.statusData.sv = sv
        CLIENT.napadowa3.statusData.svIdentifier = ident
        SendNUIMessage({
            action = 'setNapadowa3SV',
            data = {
                sv = CLIENT.napadowa3.statusData.sv
            }
        })
    elseif zt == 'konwojowa' then
        CLIENT.konwojowa.statusData.sv = sv
        CLIENT.konwojowa.statusData.svIdentifier = ident
        SendNUIMessage({
            action = 'setKonwojowaSV',
            data = {
                sv = CLIENT.konwojowa.statusData.sv
            }
        })
    end
end)

RegisterNetEvent('qf_mdt:updateZakladkaNEGO', function(zt, nego, ident)
    if zt == 'napadowa1' then
        CLIENT.napadowa1.statusData.nego = nego
        CLIENT.napadowa1.statusData.negoIdentifier = ident
        SendNUIMessage({
            action = 'setNapadowa1NEGO',
            data = {
                nego = CLIENT.napadowa1.statusData.nego
            }
        })
    elseif zt == 'napadowa2' then
        CLIENT.napadowa2.statusData.nego = nego
        CLIENT.napadowa2.statusData.negoIdentifier = ident
        SendNUIMessage({
            action = 'setNapadowa2NEGO',
            data = {
                nego = CLIENT.napadowa2.statusData.nego
            }
        })
    elseif zt == 'napadowa3' then
        CLIENT.napadowa3.statusData.nego = nego
        CLIENT.napadowa3.statusData.negoIdentifier = ident
        SendNUIMessage({
            action = 'setNapadowa3NEGO',
            data = {
                nego = CLIENT.napadowa3.statusData.nego
            }
        })
    end
end)

RegisterNetEvent('qf_mdt:updateZadania', function(zt, text)
    if zt == 'napadowa1' then
        CLIENT.napadowa1.statusData.zadania = text
        SendNUIMessage({
            action = 'setNapadowa1Zadania',
            data = {
                zadania = CLIENT.napadowa1.statusData.zadania
            }
        })
    elseif zt == 'napadowa2' then
        CLIENT.napadowa2.statusData.zadania = text
        SendNUIMessage({
            action = 'setNapadowa2Zadania',
            data = {
                zadania = CLIENT.napadowa2.statusData.zadania
            }
        })
    elseif zt == 'napadowa3' then
        CLIENT.napadowa3.statusData.zadania = text
        SendNUIMessage({
            action = 'setNapadowa3Zadania',
            data = {
                zadania = CLIENT.napadowa3.statusData.zadania
            }
        })
    end
end)

RegisterNetEvent('qf_mdt:updateNotatki', function(zt, text)
    if zt == 'napadowa1' then
        CLIENT.napadowa1.statusData.notatki = text
        SendNUIMessage({
            action = 'setNapadowa1Notatki',
            data = {
                notatki = CLIENT.napadowa1.statusData.notatki
            }
        })
    elseif zt == 'napadowa2' then
        CLIENT.napadowa2.statusData.notatki = text
        SendNUIMessage({
            action = 'setNapadowa2Notatki',
            data = {
                notatki = CLIENT.napadowa2.statusData.notatki
            }
        })
    elseif zt == 'napadowa3' then
        CLIENT.napadowa3.statusData.notatki = text
        SendNUIMessage({
            action = 'setNapadowa3Notatki',
            data = {
                notatki = CLIENT.napadowa3.statusData.notatki
            }
        })
    end
end)

RegisterNetEvent('qf_mdt:updatePlace', function(zt, text)
    if zt == 'napadowa1' then
        CLIENT.napadowa1.statusData.miejsce = text
        SendNUIMessage({
            action = 'setNapadowa1Miejsce',
            data = {
                miejsce = CLIENT.napadowa1.statusData.miejsce
            }
        })
    elseif zt == 'napadowa2' then
        CLIENT.napadowa2.statusData.miejsce = text
        SendNUIMessage({
            action = 'setNapadowa2Miejsce',
            data = {
                miejsce = CLIENT.napadowa2.statusData.miejsce
            }
        })
    elseif zt == 'napadowa3' then
        CLIENT.napadowa3.statusData.miejsce = text
        SendNUIMessage({
            action = 'setNapadowa3Miejsce',
            data = {
                miejsce = CLIENT.napadowa3.statusData.miejsce
            }
        })
    elseif zt == 'konwojowa' then
        CLIENT.konwojowa.statusData.miejsce = text
        SendNUIMessage({
            action = 'setKonwojowaTrasa',
            data = {
                trasa = CLIENT.konwojowa.statusData.miejsce
            }
        })
    end
end)

RegisterNetEvent('qf_mdt:updateZatrzymani', function(text)
    CLIENT.konwojowa.statusData.swat = text
    SendNUIMessage({
        action = 'setKonwojowaZatrzymani',
        data = {
            zatrzymani = tonumber(text)
        }
    })
end)

RegisterNetEvent('qf_mdt:updatePrzydzial', function(data)
    CLIENT.konwojowa.statusData.swat = data
    SendNUIMessage({
        action = 'setPrzydzial',
        data = data
    })
end)

RegisterNetEvent('qf_mdt:updateStatus', function(of, d)
    CLIENT.officers[d].status = of
    Wait(2000)
    SendNUIMessage({
        action = 'setPoliceList',
        data = CLIENT.officers
    })
end)

RegisterNUICallback('kickFromDuty', function(data, cb)
    TriggerServerEvent('qf_mdt:kickFromDuty', data.id)
    cb('ok')
end)

RegisterNUICallback('housesearch', function(data, cb)
    local value = data.value
    TriggerServerEvent('qf-mdt:searchHouses', value)
    cb('ok')
end)

RegisterNetEvent('qf-mdt:housesResults', function(data)
    SendNUIMessage({
        action = 'searchHouseResults',
        data = data
    })
end)

RegisterNUICallback('setHouseData', function(data, cb)
    if data.houseName then
        CALLBACK.TriggerServerCallback('qf_mdt:getCurrentHouse', function(callback)
            cb(callback)
        end, data.houseName)
    end
end)

RegisterNUICallback('addHouseNote', function(data, cb)
    TriggerServerEvent('qf-mdt:addHouseNote', data)
    cb('ok')
end)

RegisterNUICallback('deleteHouseNote', function(data, cb)
    TriggerServerEvent('qf-mdt:removeHouseNote', data)
    cb('ok')
end)

RegisterNUICallback('searchWarrants', function(data, cb)
    TriggerServerEvent('qf-mdt:warrantSearching', data.value)
    cb('ok')
end)

RegisterNUICallback('setWarrantData', function(data, cb)
    if data then
        CALLBACK.TriggerServerCallback('qf_mdt:currentWarrant', function(callback)
            cb(callback)
        end, data)
    end
end)

RegisterNetEvent('qf-mdt:updateWarrants', function(data)
    SendNUIMessage({
        action = 'warrantSearchResults',
        data = data
    })
end)

RegisterNUICallback('newWarrant', function(data, cb)
    TriggerServerEvent('qf-mdt:saveWarrant', data)
    cb('ok')
end)

RegisterNUICallback('updateWarrants', function(data, cb)
    Wait(1000)
    TriggerServerEvent('qf-mdt:warrants')
    cb('ok')
end)

RegisterNUICallback('searchEvidences', function(data, cb)
    TriggerServerEvent('qf_mdt:searchEvidences', value)
    cb('ok')
end)

RegisterNetEvent('qf_mdt:searchEvidencesResult', function(data)
    SendNUIMessage({
        action = 'evidenceSearchResults',
        data = data
    })
end)

RegisterNUICallback('setEvidenceData', function(data, cb)
    if data then
        CALLBACK.TriggerServerCallback('qf_mdt:currentEvidence', function(callback)
            cb(callback)
        end, data)
    end
end)

RegisterNUICallback('updateEvidences', function(data, cb)
    Wait(1000)
    TriggerServerEvent('qf_mdt:evidences')
    cb('ok')
end)

RegisterNUICallback('newEvidence', function(data, cb)
    TriggerServerEvent('qf-mdt:saveEvidence', data)
    cb('ok')
end)

RegisterNUICallback('saveSettings', function(data, cb)
    if data.type == 'save' then
        if data.choosedLanguage then
            SendNUIMessage({
                action = 'changeLanguage1',
                data = {
                    locale = TRANSLATIONS[data.choosedLanguage]
                }
            })

            SendNUIMessage({
                action = 'setMDTScale',
                data = data.MDTScale
            })
        end
    else
        SendNUIMessage({
            action = 'changeLanguage1',
            data = {
                locale = TRANSLATIONS[Config.Language]
            }
        })

        SendNUIMessage({
            action = 'setMDTScale',
            data = data.MDTScale
        })
    end

    TriggerServerEvent('qf-mdt:saveSettings', data)
    cb('ok')
end)

RegisterNetEvent('qf_mdt:updateSettings', function(data)
    if not data then
        SendNUIMessage({
            action = 'changeLanguage',
            data = {
                locale = TRANSLATIONS['en']
            }
        })
    else
        SendNUIMessage({
            action = 'changeLanguage',
            data = {
                locale = TRANSLATIONS[data.language]
            }
        })
    end

    SendNUIMessage({
        action = 'updateSettings',
        data = data
    })
end)

AddEventHandler('qs-dispatch:server:CreateDiapatchCall', function (data)
    if Config.Dispatch.qs_dispatch then
        CLIENT.lastDispatchNotif = CLIENT.lastDispatchNotif + 1

        local data = {
            id = CLIENT.lastDispatchNotif,
            localization = {
                x = data.callLocation.x,
                y = data.callLocation.y,
                z = data.callLocation.z,
            },
            title = data.blip.text,
            subtitle = data.message,
            code = data.callCode.code,
            color = 'rgb(33, 113, 252)',
            response = 10, -- max
        }

        SendNUIMessage({
            action = 'addNotif',
            data = data,
        }) 

        TriggerServerEvent('qf_mdt:addDNS', data, CLIENT.lastDispatchNotif)
    end
end)

RegisterNetEvent('cd_dispatch:AddNotification', function (data)
    if Config.Dispatch.cd_dispatch then
        CLIENT.lastDispatchNotif = CLIENT.lastDispatchNotif + 1

        local data = {
            id = CLIENT.lastDispatchNotif,
            localization = {
                x = data.coords.x,
                y = data.coords.y,
                z = data.coords.z,
            },
            title = data.title,
            subtitle = data.message,
            code = '',
            color = 'rgb(33, 113, 252)',
            response = 10, -- max
        }

        SendNUIMessage({
            action = 'addNotif',
            data = data,
        }) 

        TriggerServerEvent('qf_mdt:addDNS', data, CLIENT.lastDispatchNotif)
    end
end)

AddEventHandler('wf-alerts:clNotify', function(pData)
    if Config.Dispatch.linden_dispatch then
        CLIENT.lastDispatchNotif = CLIENT.lastDispatchNotif + 1

        local data = {
            id = CLIENT.lastDispatchNotif,
            localization = {
                x = pData.coords.x,
                y = pData.coords.y,
                z = pData.coords.z,
            },
            title = pData.displayCode,
            subtitle = pData.dispatchMessage,
            code = '',
            color = 'rgb(33, 113, 252)',
            response = 10, -- max
        }

        SendNUIMessage({
            action = 'addNotif',
            data = data,
        }) 

        TriggerServerEvent('qf_mdt:addDNS', data, CLIENT.lastDispatchNotif)
    end
end)

RegisterNetEvent('qf_mdt:addDispatchAlert', function(gps, title, subtitle, code, color, response, spriteid, blipcolourJob, blipcolourOther)
    CLIENT.lastDispatchNotif = CLIENT.lastDispatchNotif + 1

    if spriteid == nil then spriteid = 458 end
    if blipcolourJob == nil then blipcolourJob = 3 end
    if blipcolourOther == nil then blipcolourOther = 76 end

    local data = {
        id = CLIENT.lastDispatchNotif,
        localization = {
            x = gps.x,
            y = gps.y,
            z = gps.z,
        },
        title = title,
        subtitle = subtitle,
        code = code,
        color = color,
        response = response,
    }

    SendNUIMessage({
        action = 'addNotif',
        data = data,
    })

    if Config.NotifDispatchAlerts then
        SendNUIMessage({
            action = 'addScreenNotif',
            data = data,
        })
    end

    local blip = AddBlipForCoord(gps.x, gps.y, gps.z)
    SetBlipSprite(blip, spriteid)
    SetBlipColour(blip, (Config.Jobs.OnDuty[PlayerData.job.name] and blipcolourJob or blipcolourOther))
    SetBlipAlpha(blip, 250)
    SetBlipAsShortRange(blip, 0)

    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString('# '..title)
    EndTextCommandSetBlipName(blip)

    Citizen.CreateThread(function()
        local alpha = 250
        while true do
            Citizen.Wait(180 * 4)
            SetBlipAlpha(blip, alpha)

            alpha = alpha - 1
            if alpha == 0 then
                RemoveBlip(blip)
                break
            end
        end
    end)

    if Config.Sounds.Custom.use then
        TriggerEvent(Config.Sounds.Custom.triggerName, Config.Sounds.Custom.fileName, Config.Sounds.Custom.volume)
    elseif Config.Sounds.Default.use then
        PlaySoundFrontend(-1, "Mission_Pass_Notify", "DLC_HEISTS_GENERAL_FRONTEND_SOUNDS", 0)
    end

    TriggerServerEvent('qf_mdt:addDNS', data, CLIENT.lastDispatchNotif)
end)

RegisterNUICallback('addReactionn', function(data, cb)
    TriggerServerEvent('qf_mdt:DNaddReaction', data)
end)

RegisterNetEvent('qf_mdt:DNaddreactionC', function(badge, notif, id)
    SendNUIMessage({
        action = 'addDNReaction',
        data = {
            badge = tostring(badge),
            alert = notif,
            response = id
        }
    })
end)

RegisterNUICallback('setLocalization', function(data, cb)
    local x, y = data.x, data.y
    SetNewWaypoint(x, y)
    FRAMEWORK.ShowNotification(_L('DISPATCH_SETTED_GPS'))

    cb('ok')
end)

RegisterNUICallback('setSearchedPlayer', function(data, cb)
    TriggerServerEvent('qf_mdt:changeSearchedPlayer', data.searched, data.identifier)
    cb('ok')
end)

RegisterNUICallback('setAvatarPicture', function(data, cb)
    TriggerServerEvent('qf_mdt:setAvatarPicture', data.picutre, data.identifier)
    cb('ok')
end)

RegisterNUICallback('deleteWarrant', function(data, cb)
    SendNUIMessage({
        action = 'closeWarrant',
    })
    TriggerServerEvent('qf_mdt:removeWarrant', data)
    Wait(500)
    TriggerServerEvent('qf-mdt:warrants')
    cb('ok')
end)

RegisterNUICallback('deleteEvidence', function(data, cb)
    SendNUIMessage({
        action = 'closeEvidence',
    })
    TriggerServerEvent('qf_mdt:removeEvidence', data)
    Wait(500)
    TriggerServerEvent('qf_mdt:evidences')
    cb('ok')
end)

RegisterNUICallback('removePatrol', function(data, cb)
    TriggerServerEvent('qf_mdt:removePatrol', data.unit)
    cb('ok')
end)

local timer = {}
local SpeedingEvents = {
    'CEventShockingCarChase',
    'CEventShockingDrivingOnPavement',
    'CEventShockingBicycleOnPavement',
    'CEventShockingMadDriverBicycle',
    'CEventShockingMadDriverExtreme',
    'CEventShockingEngineRevved',
    'CEventShockingInDangerousVehicle'
}

local SpeedTrigger = 0

local function WaitTimer(name, action, ...)
    if not Config.DefaultAlerts[name] then return end

    if not timer[name] then
        timer[name] = true
        action(...)
        Wait(Config.DefaultAlertsDelay * 1000)
        timer[name] = false
    end
end

local function isPedAWitness(witnesses, ped)
    for k, v in pairs(witnesses) do
        if v == ped then
            return true
        end
    end
    return false
end

local function GetVehicleData(vehicle)
    local data = {}

    local vehicleColour = "Unknown"
    local vehicleColour1, vehicleColour2 = GetVehicleColours(vehicle)

	if vehicleColour1 then
		if Config.Colours[tostring(vehicleColour2)] and Config.Colours[tostring(vehicleColour1)] then
			vehicleColour = Config.Colours[tostring(vehicleColour2)] .. " on " .. Config.Colours[tostring(vehicleColour1)]
		elseif Config.Colours[tostring(vehicleColour1)] then
			vehicleColour = Config.Colours[tostring(vehicleColour1)]
		elseif Config.Colours[tostring(vehicleColour2)] then
			vehicleColour = Config.Colours[tostring(vehicleColour2)]
		else
			vehicleColour = "Unknown"
		end
	end

    data.name = GetLabelText(GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)))
    data.plate = GetVehicleNumberPlateText(vehicle)
    data.color = vehicleColour

    return data
end

local function GetStreetAndZone(coords)
    local zone = GetLabelText(GetNameOfZone(coords.x, coords.y, coords.z))
    local street = GetStreetNameFromHashKey(GetStreetNameAtCoord(coords.x, coords.y, coords.z))

    return street .. ", " .. zone
end

local function BlacklistedWeapon(playerPed)
	for i = 1, #Config.WeaponBlacklist do
		local weaponHash = GetHashKey(Config.WeaponBlacklist[i])
		if GetSelectedPedWeapon(playerPed) == weaponHash then
			return true
		end
	end
    
	return false
end

AddEventHandler('CEventGunShot', function(witnesses, ped)
    if IsPedCurrentWeaponSilenced(PlayerPedId()) then return end
    if BlacklistedWeapon(PlayerPedId()) then return end

    WaitTimer('Shooting', function()
        if PlayerPedId() ~= ped then return end
        if witnesses and not isPedAWitness(witnesses, ped) then return end

        for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
            if PlayerData.job.name == ignoredJob then
                return
            end
        end

        if Config.DefaultAlerts['Shooting'] == false then return end

        if IsPedInAnyVehicle(PlayerPedId(), false) then
            local vehicle = GetVehiclePedIsUsing(ped, true)
            local vehicleData = GetVehicleData(vehicle)
            TriggerServerEvent('qf_mdt:addDispatchAlertSV', GetEntityCoords(PlayerPedId()), _L('ALERT_VEHICLESHOOTING_TITLE'), _L('ALERT_VEHICLESHOOTING_DESCRIPTION', vehicleData.name, vehicleData.plate, vehicleData.color, GetStreetAndZone(GetEntityCoords(PlayerPedId()))), _L('ALERT_VEHICLESHOOTING_CODE'), _L('ALERT_VEHICLESHOOTING_COLORRGB'), '10', 432, 3, 6)
        else
            TriggerServerEvent('qf_mdt:addDispatchAlertSV', GetEntityCoords(PlayerPedId()), _L('ALERT_SHOOTING_TITLE'), _L('ALERT_SHOOTING_DESCRIPTION', GetStreetAndZone(GetEntityCoords(PlayerPedId()))), _L('ALERT_SHOOTING_CODE'), _L('ALERT_SHOOTING_COLORRGB'), '10', 432, 3, 6)
        end
    end)
end)

AddEventHandler('CEventShockingSeenMeleeAction', function(witnesses, ped)
    WaitTimer('Melee', function()
        if PlayerPedId() ~= ped then return end
        if witnesses and not isPedAWitness(witnesses, ped) then return end
        if not IsPedInMeleeCombat(ped) then return end

        for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
            if PlayerData.job.name == ignoredJob then
                return
            end
        end

        if Config.DefaultAlerts['Melee'] == false then return end

        TriggerServerEvent('qf_mdt:addDispatchAlertSV', GetEntityCoords(PlayerPedId()), _L('ALERT_FIGHT_TITLE'), _L('ALERT_FIGHT_DESCRIPTION', GetStreetAndZone(GetEntityCoords(PlayerPedId()))), _L('ALERT_FIGHT_CODE'), _L('ALERT_FIGHT_COLORRGB'), '10', 280, 3, 6)
    end)
end)

AddEventHandler('CEventPedJackingMyVehicle', function(_, ped)
    WaitTimer('Autotheft', function()
        if PlayerPedId() ~= ped then return end
        local vehicle = GetVehiclePedIsUsing(ped, true)
        local vehicleData = GetVehicleData(vehicle)

        for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
            if PlayerData.job.name == ignoredJob then
                return
            end
        end

        if Config.DefaultAlerts['Autotheft'] == false then return end

        TriggerServerEvent('qf_mdt:addDispatchAlertSV', GetEntityCoords(PlayerPedId()), _L('ALERT_CARJACKING_TITLE'), _L('ALERT_CARJACKING_DESCRIPTION', vehicleData.name, vehicleData.plate, vehicleData.color, GetStreetAndZone(GetEntityCoords(PlayerPedId()))), _L('ALERT_CARJACKING_CODE'), _L('ALERT_CARJACKING_COLORRGB'), '10', 326, 3, 6)
    end)
end)

AddEventHandler('CEventShockingCarAlarm', function(_, ped)
    WaitTimer('Autotheft', function()
        if PlayerPedId() ~= ped then return end
        local vehicle = GetVehiclePedIsUsing(ped, true)
        local vehicleData = GetVehicleData(vehicle)

        for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
            if PlayerData.job.name == ignoredJob then
                return
            end
        end

        if Config.DefaultAlerts['Autotheft'] == false then return end

        TriggerServerEvent('qf_mdt:addDispatchAlertSV', GetEntityCoords(PlayerPedId()), _L('ALERT_VEHICLETHEFT_TITLE'), _L('ALERT_VEHICLETHEFT_DESCRIPTION', vehicleData.name, vehicleData.plate, vehicleData.color, GetStreetAndZone(GetEntityCoords(PlayerPedId()))), _L('ALERT_VEHICLETHEFT_CODE'), _L('ALERT_VEHICLETHEFT_COLORRGB'), '10', 326, 3, 6)
    end)
end)

AddEventHandler('gameEventTriggered', function(name, args)
    if name ~= 'CEventNetworkEntityDamage' then return end
    local victim = args[1]
    local isDead = args[6] == 1
    WaitTimer('PlayerDowned', function()
        if not victim or victim ~= PlayerPedId() then return end
        if not isDead then return end

        for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
            if PlayerData.job.name == ignoredJob then
                return
            end
        end

        if Config.DefaultAlerts['PlayerDowned'] == false then return end

        if Config.Jobs.OnDuty[PlayerData.job.name] then
            TriggerServerEvent('qf_mdt:addDispatchAlertSV', GetEntityCoords(PlayerPedId()), _L('ALERT_OFFICERDOWN_TITLE'), _L('ALERT_OFFICERDOWN_DESCRIPTION', GetStreetAndZone(GetEntityCoords(PlayerPedId()))), _L('ALERT_OFFICERDOWN_CODE'), _L('ALERT_OFFICERDOWN_COLORRGB'), '10', 458, 3, 6)
        else
            TriggerServerEvent('qf_mdt:addDispatchAlertSV', GetEntityCoords(PlayerPedId()), _L('ALERT_INJURIEDPERSON_TITLE'), _L('ALERT_INJURIEDPERSON_DESCRIPTION', GetStreetAndZone(GetEntityCoords(PlayerPedId()))), _L('ALERT_INJURIEDPERSON_CODE'), _L('ALERT_INJURIEDPERSON_COLORRGB'), '10', 458, 3, 6)
        end
    end)
end)

for i = 1, #SpeedingEvents do
    local event = SpeedingEvents[i]
    AddEventHandler(event, function(_, ped)
        WaitTimer('Speeding', function()
            local currentTime = GetGameTimer()
            if currentTime - SpeedTrigger < 10000 then
                return
            end
            if PlayerPedId() ~= ped then return end

            if GetEntitySpeed(IsPedInAnyVehicle(PlayerPedId(), false)) * 3.6 < (80 + math.random(0, 20)) then return end

            if PlayerPedId() ~= GetPedInVehicleSeat(IsPedInAnyVehicle(PlayerPedId(), false), -1) then return end

            local vehicle = GetVehiclePedIsUsing(ped, true)
            local vehicleData = GetVehicleData(vehicle)

            for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
                if PlayerData.job.name == ignoredJob then
                    return
                end
            end

            if Config.DefaultAlerts['Speeding'] == false then return end

            TriggerServerEvent('qf_mdt:addDispatchAlertSV', GetEntityCoords(PlayerPedId()), _L('ALERT_VEHICLESPEEDING_TITLE'), _L('ALERT_VEHICLESPEEDING_DESCRIPTION', vehicleData.name, vehicleData.plate, vehicleData.color, GetStreetAndZone(GetEntityCoords(PlayerPedId()))), _L('ALERT_VEHICLESPEEDING_CODE'), _L('ALERT_VEHICLESPEEDING_COLORRGB'), '10', 530, 3, 6)
            SpeedTrigger = GetGameTimer()
        end)
    end)
end