local AddBlipForCoord, AddEventHandler, AddTextComponentString, AttachEntityToEntity, BeginTextCommandSetBlipName, Citizen, ClearPedTasks, CreateObject, DeleteEntity, DoesEntityExist = AddBlipForCoord, AddEventHandler, AddTextComponentString, AttachEntityToEntity, BeginTextCommandSetBlipName, Citizen, ClearPedTasks, CreateObject, DeleteEntity, DoesEntityExist
local EndTextCommandSetBlipName, FreezeEntityPosition, GetDisplayNameFromVehicleModel, GetEntityCoords, GetEntityModel, GetEntitySpeed, GetGameTimer, GetHashKey, GetLabelText, GetNameOfZone = EndTextCommandSetBlipName, FreezeEntityPosition, GetDisplayNameFromVehicleModel, GetEntityCoords, GetEntityModel, GetEntitySpeed, GetGameTimer, GetHashKey, GetLabelText, GetNameOfZone
local GetPedBoneIndex, GetPedInVehicleSeat, GetPlayerServerId, GetSelectedPedWeapon, GetStreetNameAtCoord, GetStreetNameFromHashKey, GetVehicleColours, GetVehicleNumberPlateText, GetVehiclePedIsUsing, HasAnimDictLoaded = GetPedBoneIndex, GetPedInVehicleSeat, GetPlayerServerId, GetSelectedPedWeapon, GetStreetNameAtCoord, GetStreetNameFromHashKey, GetVehicleColours, GetVehicleNumberPlateText, GetVehiclePedIsUsing, HasAnimDictLoaded
local HasModelLoaded, IsEntityPlayingAnim, IsPedCurrentWeaponSilenced, IsPedInAnyVehicle, IsPedInMeleeCombat, PlayerId, PlayerPedId, PlaySoundFrontend, RegisterCommand, RegisterKeyMapping = HasModelLoaded, IsEntityPlayingAnim, IsPedCurrentWeaponSilenced, IsPedInAnyVehicle, IsPedInMeleeCombat, PlayerId, PlayerPedId, PlaySoundFrontend, RegisterCommand, RegisterKeyMapping
local RegisterNetEvent, RegisterNUICallback, RemoveBlip, RequestAnimDict, RequestModel, SendNUIMessage, SetBlipAlpha, SetBlipAsShortRange, SetBlipColour, SetBlipSprite = RegisterNetEvent, RegisterNUICallback, RemoveBlip, RequestAnimDict, RequestModel, SendNUIMessage, SetBlipAlpha, SetBlipAsShortRange, SetBlipColour, SetBlipSprite
local SetEntityCollision, SetEntityVisible, SetNewWaypoint, SetNuiFocus, SetTimeout, SetVehicleNumberPlateText, TaskPlayAnim, TriggerEvent, TriggerServerEvent, math = SetEntityCollision, SetEntityVisible, SetNewWaypoint, SetNuiFocus, SetTimeout, SetVehicleNumberPlateText, TaskPlayAnim, TriggerEvent, TriggerServerEvent, math
local string, table, vec3 = string, table, vec3
math.randomseed(GetGameTimer())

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
        cityStatus = Config.CityStatuses[1],
        allCityStatuses = Config.CityStatuses,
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
    },
    blockSettings = {}
}

CLIENT.TabletEntity = nil
local tabletModel = "prop_cs_tablet_mdt"
local tabletDict = "amb@world_human_seat_wall_tablet@female@base"
local tabletAnim = "base"

local function attachObject()
    local playerPed = PlayerPedId()

	if CLIENT.TabletEntity == nil then
		RequestModel(tabletModel)
		while not HasModelLoaded(tabletModel) do
			Citizen.Wait(1)
		end
		CLIENT.TabletEntity = CreateObject(GetHashKey(tabletModel), 1.0, 1.0, 1.0, 1, 1, 0)
		AttachEntityToEntity(CLIENT.TabletEntity, playerPed, GetPedBoneIndex(playerPed, 57005), 0.12, 0.10, -0.13, 25.0, 170.0, 160.0, true, true, false, true, 1, true)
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

    ClearPedTasks(playerPed)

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
                locale = TRANSLATIONS[Config.Locale],
                languages = Config.Locales,
                tariff = Config.Tariff,
                vehicles = Config.Vehicles,
                codes = Config.Codes,
                files = false,
            }
        })

        local housing = true

        for _, value in pairs(Config.Properties) do
            if value == true then
                housing = false
                break
            end
        end

        CLIENT.blockSettings = {
            blockSettings = Config.BlockSettings.blockSettings,
            blockSettingsGrade = Config.BlockSettings.blockSettingsGrade,
            qfDispatch = Config.Dispatch.qf_dispatch,
            cdDispatch = Config.Dispatch.cd_dispatch,
            notifDispatch = Config.DispatchAlertsNotify,
            functionAccess = Config.Jobs.AccessToManagementFunctions.fromGrade,
            showHours = Config.Jobs.ShowHours,
            OneJob = Config.Jobs.OneJob,
            ShowRadio = Config.Show.Radio,
            ShowNearest = Config.Show.Nearest,
            housing = housing,
            ShowFines = Config.Jobs.ShowFines,
            BlockProfiles = Config.Jobs.BlockProfiles
        }

        SendNUIMessage({
            action = 'setBlockSettings',
            data = CLIENT.blockSettings
        })

        SendNUIMessage({
            action = 'setLicenses',
            data = Config.CitizenLicenses
        })

        SendNUIMessage({
            action = 'setNavbar',
            data = Config.Navbar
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

    SendNUIMessage({
        action = 'setImages',
        data = 'nui://qf_mdt/web/images'
    })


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

        SendNUIMessage({
            action = 'setPoliceCarsList',
            data = Config.VehiclesToGive
        })
    end)

    TriggerServerEvent('qf_mdt/houses')
    TriggerServerEvent('qf_mdt/warrants')
    TriggerServerEvent('qf_mdt/evidences')
    TriggerServerEvent('qf_mdt/getSettings')
    TriggerServerEvent('qf_mdt:getPoliceCars', false)
end

local function closeMDT()
    SetNuiFocus(false, false)
    SendNUIMessage({
        action = 'setVisible',
        data = false
    })

    CLIENT.open = false
end

RegisterNetEvent('qf_mdt/closeMdt', function ()
    closeMDT()
end)

RegisterNUICallback('closeUI', function(data, cb)
    closeMDT()
    cb('ok')
end)

RegisterNUICallback('restartUI', function(data, cb)
    CLIENT.SetPlayerData()
    cb('ok')
end)

RegisterCommand(Config.ToggleMDT.commandName, function()
    if not PlayerData.job then return end
    if not CLIENT.nuiReady then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end
    if not EDITABLE.CanOpenMDT() then return end

    CALLBACKLSPD.TriggerServerCallback('qf_mdt/checkDatabase', function (hasProfile)
        if not hasProfile or hasProfile == nil then return false end
        
        CLIENT.SetPlayerData()
        CLIENT.open = true
        
        Citizen.Wait(200)

        Citizen.CreateThread(startAnim)

        SendNUIMessage({
            action = 'setVisible',
            data = true
        })

        SetNuiFocus(true, true)
    end)
end, false)

RegisterKeyMapping(Config.ToggleMDT.commandName, Config.ToggleMDT.keymappingLabel, 'keyboard', Config.ToggleMDT.key)

RegisterNetEvent('qf_mdt/openTablet', function ()
    if not PlayerData.job then return end
    if not CLIENT.nuiReady then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end
    if not EDITABLE.CanOpenMDT() then return end

    CALLBACKLSPD.TriggerServerCallback('qf_mdt/checkDatabase', function (hasProfile)
        if not hasProfile or hasProfile == nil then return false end
        
        CLIENT.SetPlayerData()
        CLIENT.open = true
        
        Citizen.Wait(200)

        Citizen.CreateThread(startAnim)

        SendNUIMessage({
            action = 'setVisible',
            data = true
        })

        SetNuiFocus(true, true)
    end)
end)

RegisterNetEvent('qf_mdt/updateLastNotes', function(notes)
    if not notes then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end
    
    CLIENT.lastNotes = notes

    SendNUIMessage({
        action = 'setLastNotes',
        data = CLIENT.lastNotes
    })
end)

RegisterNUICallback('addNote', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end
    
    table.insert(CLIENT.notes, {title = data.title, content = data.content})
    TriggerServerEvent('qf_mdt/addNote', data.title, data.content)

    cb('ok')
end)

RegisterNUICallback('deleteNote', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/deleteNote', data.annid)
    cb('ok')
end)

RegisterNUICallback('addAnnoucement', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/addAnnoucement', data.title, data.content)
    cb('ok')
end)

RegisterNUICallback('search', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)

    if data.type == 'citizen' then
        if data.value then
            CALLBACKLSPD.TriggerServerCallback('qf_mdt/searchCitizen', function(info)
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
            local player, distance = FRAMEWORK.GetClosestPlayer(playerCoords)
            if player and player ~= -1 and distance < 5.0 then
                CALLBACKLSPD.TriggerServerCallback('qf_mdt/getCitizenIdentifier', function(info)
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
            CALLBACKLSPD.TriggerServerCallback('qf_mdt/searchVehicle', function(info)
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

            if veh and veh ~= 0 and DoesEntityExist(veh) and #(playerCoords - GetEntityCoords(veh)) < 5.0 then
                local plate = GetVehicleNumberPlateText(veh)
                CALLBACKLSPD.TriggerServerCallback('qf_mdt/searchVehicle', function(info)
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
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CALLBACKLSPD.TriggerServerCallback('qf_mdt/getData', function(callback) cb(callback) end, data)
end)

RegisterNUICallback('addVehicleNote', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/addVehicleNote', data)
    cb('ok')
end)

RegisterNUICallback('deleteVehicleNote', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/deleteVehicleNote', data)
    cb('ok')
end)

RegisterNUICallback('addCitizenNote', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/addCitizenNote', data)
    cb('ok')
end)

RegisterNUICallback('deleteCitizenNote', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/deleteCitizenNote', data)
    cb('ok')
end)

RegisterNUICallback('updateNote', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/updateNote', data)
    cb('ok')
end)

RegisterNUICallback('editNotepad', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/editNotepad', data)
    cb('ok')
end)

CLIENT.Load = function()
    CALLBACKLSPD.TriggerServerCallback('qf_mdt/getDispatchData', function(cb)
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
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/setPWC', data.pwc)
    cb('ok')
end)

RegisterNUICallback('setAPWC', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/setAPWC', data.apwc)
    cb('ok')
end)

RegisterNetEvent('qf_mdt/updatePWC', function(pwc)
    if not pwc then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CLIENT.statusData.pwc = pwc

    SendNUIMessage({
        action = 'setStatusData',
        data = CLIENT.statusData
    })
end)

RegisterNetEvent('qf_mdt/updateAPWC', function(apwc)
    if not apwc then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CLIENT.statusData.apwc = apwc

    SendNUIMessage({
        action = 'setStatusData',
        data = CLIENT.statusData
    })
end)

RegisterNetEvent('qf_mdt/cityStatus', function(cityStatus)
    if not cityStatus then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CLIENT.statusData.cityStatus = cityStatus

    SendNUIMessage({
        action = 'setStatusData',
        data = CLIENT.statusData
    })
end)

RegisterNUICallback('setStatus', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/setStatus', data.status)
    cb('ok')
end)

RegisterNetEvent('qf_mdt/updateS4', function(data)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CLIENT.s4 = data

    SendNUIMessage({
        action = 'setS4',
        data = CLIENT.s4
    })
end)

RegisterNUICallback('submitFine', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/submitFine', data)
    cb('ok')
end)

RegisterNUICallback('clearDispatch', function(data, cb)
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/clearDispatch')
    cb('ok')
end)

RegisterNetEvent('qf_mdt/updateDispatch', function(data, datajob, myjob)
    if (PlayerData.job and Config.Jobs.OneJob) and (PlayerData.job.name ~= datajob) and not myjob then return end

    CLIENT.dispatchData = data

    SendNUIMessage({
        action = 'setDispatch',
        data = CLIENT.dispatchData
    })

    local playerId = PlayerId()
    local id = GetPlayerServerId(playerId)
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
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/quitPatrol', data.index)
    cb('ok')
end)

RegisterNUICallback('changePatrolStatus', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/changePatrolStatus', data.index, data.status)
    cb('ok')
end)

RegisterNUICallback('joinPatrol', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/joinPatrol', data.index)
    cb('ok')
end)

RegisterNUICallback('createPatrol', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/createPatrol', data.unit, data.vehicle)
    cb('ok')
end)

RegisterNUICallback('editPatrol', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/editPatrol', data.index, data.unit, data.vehicle)
    cb('ok')
end)

RegisterNetEvent('qf_mdt/getVehicleModel', function(mid)
    if not mid then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/backVehicleModel', GetDisplayNameFromVehicleModel(mid))
end)

RegisterNUICallback('removeAnn', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/removeAnn', data.ret)
    cb('ok')
end)

RegisterNetEvent('qf_mdt/updatePersonalNotes', function(notes)
    if not notes then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CLIENT.notes = notes

    SendNUIMessage({
        action = 'setNotes',
        data = CLIENT.notes
    })
end)

RegisterNetEvent('qf_mdt/updateAnnoucements', function(annons)
    if not annons then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CLIENT.annoucements = annons

    SendNUIMessage({
        action = 'setAnnoucements',
        data = CLIENT.annoucements
    })
end)

if Config.Jobs.ShowHours then
    RegisterNUICallback('resetHours', function(data, cb)
        if not data then return end
        if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

        TriggerServerEvent('qf_mdt/resetHoursPlayerX', data)
        cb(true)
    end)

    RegisterNetEvent('qf_mdt/resetHoursPlayer', function()
        SendNUIMessage({
            action = 'resetPlayerHoursNow'
        })

        LocalPlayer.state:set('RankTimePolice', 0, true)
    end)
    
    RegisterNUICallback('updatePlayerTimeCurrent', function(data, cb)
        if PlayerData ~= nil then
            if PlayerData.job then
                if Config.Jobs.OnDuty[PlayerData.job.name] then
                    local tohours = data.value / 60
                    local float = math.floor(tohours * 10) / 10
                

                    if not LocalPlayer.state.RankTimePolice then
                        LocalPlayer.state:set('RankTimePolice', 0, true)
                    else
                        LocalPlayer.state:set('RankTimePolice', LocalPlayer.state.RankTimePolice + float, true)
                    end
    
                    Citizen.Wait(500)
    
                    TriggerServerEvent('qf_mdt/updateMyHours')
                    SendNUIMessage({
                        action = 'updateUserHours',
                        data = LocalPlayer.state.RankTimePolice + float
                    })
                end
            end
        end
    end)
end

RegisterNetEvent('qf_mdt/updatePoliceList', function(funcs)
    if not funcs then return end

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
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/setSv', data.zakladkaType, data.sv)
    cb('ok')
end)

RegisterNUICallback('setNapadowaNEGO', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/setNEGO', data.zakladkaType, data.nego)
    cb('ok')
end)

RegisterNUICallback('clearNapadowa', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/clearNapadowa', data.zakladkaType)
    cb('ok')
end)

RegisterNUICallback('removeUnit', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/removeUnit', data.zakladkaType, data.index)
    cb('ok')
end)

RegisterNUICallback('createUnit', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/createUnit', data.zakladkaType, data.unit, data.vehicle, data.officers, data.patrolUnit, data.status)
    cb('ok')
end)

RegisterNUICallback('editUnit', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/editUnit', data.zakladkaType, data.index, data.unit, data.vehicle, data.officers, data.patrolUnit, data.status)
    cb('ok')
end)

RegisterNUICallback('updateZadaniaAkcyjna', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/updateZadania', data.zakladkaType, data.text)
    cb('ok')
end)

RegisterNUICallback('updateNotatkiAkcyjna', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/updateNotatki', data.zakladkaType, data.text)
    cb('ok')
end)

RegisterNUICallback('updateRabunekAkcyjna', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/updatePlace', data.zakladkaType, data.text)
    cb('ok')
end)

RegisterNUICallback('updateZatrzymani', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/updateZatrzymani', data.text)
    cb('ok')
end)

RegisterNUICallback('addSWAT', function(data, cb)
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/setPrzydzial')
    cb('ok')
end)

RegisterNUICallback('removePrydzial', function(data, cb)
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/removePrzydzial')
    cb('ok')
end)

RegisterNetEvent('qf_mdt/updateNapadowa', function(zt, data)
    if not zt then return end
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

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

RegisterNetEvent('qf_mdt/updateZakladkaSV', function(zt, sv, ident)
    if not zt then return end
    if not sv then return end
    if not ident then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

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

RegisterNetEvent('qf_mdt/updateZakladkaNEGO', function(zt, nego, ident)
    if not zt then return end
    if not nego then return end
    if not ident then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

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

RegisterNetEvent('qf_mdt/updateZadania', function(zt, text)
    if not zt then return end
    if not text then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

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

RegisterNetEvent('qf_mdt/updateNotatki', function(zt, text)
    if not zt then return end
    if not text then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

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

RegisterNetEvent('qf_mdt/updatePlace', function(zt, text)
    if not zt then return end
    if not text then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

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

RegisterNetEvent('qf_mdt/updateZatrzymani', function(text)
    if not text then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CLIENT.konwojowa.statusData.swat = text

    SendNUIMessage({
        action = 'setKonwojowaZatrzymani',
        data = {
            zatrzymani = tonumber(text)
        }
    })
end)

RegisterNetEvent('qf_mdt/updatePrzydzial', function(data)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CLIENT.konwojowa.statusData.swat = data

    SendNUIMessage({
        action = 'setPrzydzial',
        data = data
    })
end)

RegisterNetEvent('qf_mdt/updateStatus', function(of, d)
    if not of then return end
    if not d then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CLIENT.officers[d].status = of

    Citizen.Wait(2000)

    SendNUIMessage({
        action = 'setPoliceList',
        data = CLIENT.officers
    })
end)

RegisterNUICallback('kickFromDuty', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/kickFromDuty', data.id)
    cb('ok')
end)

RegisterNUICallback('housesearch', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    local value = data.value
    TriggerServerEvent('qf_mdt/searchHouses', value)
    cb('ok')
end)

RegisterNetEvent('qf_mdt/housesResults', function(data)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    SendNUIMessage({
        action = 'searchHouseResults',
        data = data
    })
end)

RegisterNUICallback('setHouseData', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    if data.houseName then CALLBACKLSPD.TriggerServerCallback('qf_mdt/getCurrentHouse', function(callback) cb(callback) end, data.houseName) end
end)

RegisterNUICallback('addHouseNote', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/addHouseNote', data)
    cb('ok')
end)

RegisterNUICallback('deleteHouseNote', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/removeHouseNote', data)
    cb('ok')
end)

RegisterNUICallback('searchWarrants', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/warrantSearching', data.value)
end)

RegisterNUICallback('setWarrantData', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CALLBACKLSPD.TriggerServerCallback('qf_mdt/currentWarrant', function(callback) cb(callback) end, data)
end)

RegisterNetEvent('qf_mdt/updateWarrants', function(data)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    SendNUIMessage({
        action = 'warrantSearchResults',
        data = data
    })
end)

RegisterNUICallback('newWarrant', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/saveWarrant', data)
    cb('ok')
end)

RegisterNUICallback('updateWarrants', function(data, cb)
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    Citizen.Wait(1000)
    TriggerServerEvent('qf_mdt/warrants')
    cb('ok')
end)

RegisterNUICallback('searchEvidences', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/searchEvidences', data)
    cb('ok')
end)

RegisterNUICallback('evidenceSearchResults', function(data, cb)
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    Citizen.Wait(1000)
    TriggerServerEvent('qf_mdt/evidences')
    cb('ok')
end)

RegisterNetEvent('qf_mdt/searchEvidencesResult', function(data)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    SendNUIMessage({
        action = 'evidenceSearchResults',
        data = data
    })
end)

RegisterNUICallback('setEvidenceData', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CALLBACKLSPD.TriggerServerCallback('qf_mdt/currentEvidence', function(callback) cb(callback) end, data)
end)

RegisterNUICallback('updateEvidences', function(data, cb)
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    Citizen.Wait(1000)
    TriggerServerEvent('qf_mdt/evidences')
    cb('ok')
end)

RegisterNUICallback('newEvidence', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/saveEvidence', data)
    cb('ok')
end)

RegisterNUICallback('saveSettings', function(data, cb)
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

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
                locale = TRANSLATIONS[Config.Locale]
            }
        })

        SendNUIMessage({
            action = 'setMDTScale',
            data = data.MDTScale
        })
    end

    TriggerServerEvent('qf_mdt/saveSettings', data)
    cb('ok')
end)

RegisterNetEvent('qf_mdt/updateSettings', function(data)
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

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

RegisterNetEvent('qs-dispatch:server:CreateDiapatchCall')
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

        TriggerServerEvent('qf_mdt/addDNS', data, CLIENT.lastDispatchNotif)
    end
end)

RegisterNetEvent('cd_dispatch:AddNotification')
AddEventHandler('cd_dispatch:AddNotification', function (data)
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

        TriggerServerEvent('qf_mdt/addDNS', data, CLIENT.lastDispatchNotif)
    end
end)

RegisterNetEvent('wf-alerts:clNotify')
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

        TriggerServerEvent('qf_mdt/addDNS', data, CLIENT.lastDispatchNotif)
    end
end)

RegisterNetEvent('ps-dispatch:client:notify')
AddEventHandler('ps-dispatch:client:notify', function(data, source)
    if not Config.Dispatch.ps_dispatch then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    CLIENT.lastDispatchNotif = CLIENT.lastDispatchNotif + 1

    local DispatchData = {
        id = CLIENT.lastDispatchNotif,
        localization = {
            x = data.coords.x,
            y = data.coords.y,
            z = data.coords.z,
        },
        title = data.codeName or '',
        subtitle = data.message or '',
        code = data.code or '',
        color = 'rgb(33, 113, 252)',
        response = 10, -- max
    }

    SendNUIMessage({
        action = 'addNotif',
        data = DispatchData,
    }) 

    TriggerServerEvent('qf_mdt/addDNS', DispatchData, CLIENT.lastDispatchNotif)
end)

RegisterNetEvent('qf_mdt/addDispatchAlert', function(gps, title, subtitle, code, color, response, spriteid, blipcolourJob, blipcolourOther)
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

    if Config.Dispatch.codem_dispatch then
        local Data = {
            type = title,
            header = title,
            text = subtitle,
            code = code,
        }

        exports['codem-dispatch']:CustomDispatch(Data)
    end

    SendNUIMessage({
        action = 'addNotif',
        data = data,
    })

    if Config.DispatchAlertsNotify then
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

    TriggerServerEvent('qf_mdt/addDNS', data, CLIENT.lastDispatchNotif)
end)

RegisterNUICallback('addReactionn', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/DNaddReaction', data)
end)

RegisterNetEvent('qf_mdt/DNaddreactionC', function(badge, notif, id)
    if not badge then return end
    if not notif then return end
    if not id then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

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
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    local x, y = data.x, data.y

    SetNewWaypoint(x, y)
    FRAMEWORK.ShowNotification(_L('DISPATCH_SETTED_GPS'))

    cb('ok')
end)

RegisterNUICallback('setWantedPlayer', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/changeWanted', data.searched, data.identifier)
    cb('ok')
end)

RegisterNUICallback('setDangerousPlayer', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/changeDangerous', data.searched, data.identifier)
    cb('ok')
end)

RegisterNUICallback('setAvatarPicture', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/setAvatar', data.picture, data.identifier)
    cb('ok')
end)

RegisterNUICallback('deleteWarrant', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    SendNUIMessage({
        action = 'closeWarrant',
    })
    TriggerServerEvent('qf_mdt/removeWarrant', data)
    Citizen.Wait(500)
    TriggerServerEvent('qf_mdt/warrants')
    cb('ok')
end)

RegisterNUICallback('deleteEvidence', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    SendNUIMessage({
        action = 'closeEvidence',
    })

    TriggerServerEvent('qf_mdt/removeEvidence', data)
    Citizen.Wait(500)
    TriggerServerEvent('qf_mdt/evidences')
    cb('ok')
end)

RegisterNUICallback('removePatrol', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/removePatrol', data.unit)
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
        Citizen.Wait(Config.DefaultAlertsDelay * 1000)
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
		if Config.Colors[tostring(vehicleColour2)] and Config.Colors[tostring(vehicleColour1)] then
			vehicleColour = Config.Colors[tostring(vehicleColour2)] .. " on " .. Config.Colors[tostring(vehicleColour1)]
		elseif Config.Colors[tostring(vehicleColour1)] then
			vehicleColour = Config.Colors[tostring(vehicleColour1)]
		elseif Config.Colors[tostring(vehicleColour2)] then
			vehicleColour = Config.Colors[tostring(vehicleColour2)]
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
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)

    if IsPedCurrentWeaponSilenced(playerPed) then return end
    if BlacklistedWeapon(playerPed) then return end

    WaitTimer('Shooting', function()
        if playerPed ~= ped then return end
        if witnesses and not isPedAWitness(witnesses, ped) then return end

        for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
            if PlayerData.job.name == ignoredJob then
                return
            end
        end

        if Config.DefaultAlerts['Shooting'] == false then return end

        if IsPedInAnyVehicle(playerPed, false) then
            local vehicle = GetVehiclePedIsUsing(ped, true)
            local vehicleData = GetVehicleData(vehicle)
            TriggerServerEvent('qf_mdt/addDispatchAlertSV', playerCoords, _L('ALERT_VEHICLESHOOTING_TITLE'), _L('ALERT_VEHICLESHOOTING_DESCRIPTION', vehicleData.name, vehicleData.plate, vehicleData.color, GetStreetAndZone(playerCoords)), _L('ALERT_VEHICLESHOOTING_CODE'), _L('ALERT_VEHICLESHOOTING_COLORRGB'), '10', 432, 3, 6)
        else
            TriggerServerEvent('qf_mdt/addDispatchAlertSV', playerCoords, _L('ALERT_SHOOTING_TITLE'), _L('ALERT_SHOOTING_DESCRIPTION', GetStreetAndZone(playerCoords)), _L('ALERT_SHOOTING_CODE'), _L('ALERT_SHOOTING_COLORRGB'), '10', 432, 3, 6)
        end
    end)
end)

AddEventHandler('CEventShockingSeenMeleeAction', function(witnesses, ped)
    WaitTimer('Melee', function()
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)

        if playerPed ~= ped then return end
        if witnesses and not isPedAWitness(witnesses, ped) then return end
        if not IsPedInMeleeCombat(ped) then return end

        for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
            if PlayerData.job.name == ignoredJob then
                return
            end
        end

        if Config.DefaultAlerts['Melee'] == false then return end

        TriggerServerEvent('qf_mdt/addDispatchAlertSV', playerCoords, _L('ALERT_FIGHT_TITLE'), _L('ALERT_FIGHT_DESCRIPTION', GetStreetAndZone(playerCoords)), _L('ALERT_FIGHT_CODE'), _L('ALERT_FIGHT_COLORRGB'), '10', 280, 3, 6)
    end)
end)

AddEventHandler('CEventPedJackingMyVehicle', function(_, ped)
    WaitTimer('Autotheft', function()
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)

        if playerPed ~= ped then return end
        local vehicle = GetVehiclePedIsUsing(ped, true)
        local vehicleData = GetVehicleData(vehicle)

        for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
            if PlayerData.job.name == ignoredJob then
                return
            end
        end

        if Config.DefaultAlerts['Autotheft'] == false then return end

        TriggerServerEvent('qf_mdt/addDispatchAlertSV', playerCoords, _L('ALERT_CARJACKING_TITLE'), _L('ALERT_CARJACKING_DESCRIPTION', vehicleData.name, vehicleData.plate, vehicleData.color, GetStreetAndZone(playerCoords)), _L('ALERT_CARJACKING_CODE'), _L('ALERT_CARJACKING_COLORRGB'), '10', 326, 3, 6)
    end)
end)

AddEventHandler('CEventShockingCarAlarm', function(_, ped)
    WaitTimer('Autotheft', function()
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)

        if playerPed ~= ped then return end

        local vehicle = GetVehiclePedIsUsing(ped, true)
        local vehicleData = GetVehicleData(vehicle)

        for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
            if PlayerData.job.name == ignoredJob then
                return
            end
        end

        if Config.DefaultAlerts['Autotheft'] == false then return end

        TriggerServerEvent('qf_mdt/addDispatchAlertSV', playerCoords, _L('ALERT_VEHICLETHEFT_TITLE'), _L('ALERT_VEHICLETHEFT_DESCRIPTION', vehicleData.name, vehicleData.plate, vehicleData.color, GetStreetAndZone(playerCoords)), _L('ALERT_VEHICLETHEFT_CODE'), _L('ALERT_VEHICLETHEFT_COLORRGB'), '10', 326, 3, 6)
    end)
end)

AddEventHandler('gameEventTriggered', function(name, args)
    if name ~= 'CEventNetworkEntityDamage' then return end

    local victim = args[1]
    local isDead = args[6] == 1

    WaitTimer('PlayerDowned', function()
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)

        if not victim or victim ~= playerPed then return end
        if not isDead then return end

        for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
            if PlayerData.job.name == ignoredJob then
                return
            end
        end

        if Config.DefaultAlerts['PlayerDowned'] == false then return end

        if Config.Jobs.OnDuty[PlayerData.job.name] then
            TriggerServerEvent('qf_mdt/addDispatchAlertSV', playerCoords, _L('ALERT_OFFICERDOWN_TITLE'), _L('ALERT_OFFICERDOWN_DESCRIPTION', GetStreetAndZone(playerCoords)), _L('ALERT_OFFICERDOWN_CODE'), _L('ALERT_OFFICERDOWN_COLORRGB'), '10', 458, 3, 6)
        else
            TriggerServerEvent('qf_mdt/addDispatchAlertSV', playerCoords, _L('ALERT_INJURIEDPERSON_TITLE'), _L('ALERT_INJURIEDPERSON_DESCRIPTION', GetStreetAndZone(playerCoords)), _L('ALERT_INJURIEDPERSON_CODE'), _L('ALERT_INJURIEDPERSON_COLORRGB'), '10', 458, 3, 6)
        end
    end)
end)

for i = 1, #SpeedingEvents do
    local event = SpeedingEvents[i]
    AddEventHandler(event, function(_, ped)
        WaitTimer('Speeding', function()
            local currentTime = GetGameTimer()
            if currentTime - SpeedTrigger < 10000 then return end

            local playerPed = PlayerPedId()
            local playerCoords = GetEntityCoords(playerPed)

            if playerPed ~= ped then return end

            if GetEntitySpeed(IsPedInAnyVehicle(playerPed, false)) * 3.6 < (80 + math.random(0, 20)) then return end

            if playerPed ~= GetPedInVehicleSeat(IsPedInAnyVehicle(playerPed, false), -1) then return end

            local vehicle = GetVehiclePedIsUsing(ped, true)
            local vehicleData = GetVehicleData(vehicle)

            for _, ignoredJob in pairs(Config.Dispatch.IgnoredJobs) do
                if PlayerData.job.name == ignoredJob then
                    return
                end
            end

            if Config.DefaultAlerts['Speeding'] == false then return end

            TriggerServerEvent('qf_mdt/addDispatchAlertSV', playerCoords, _L('ALERT_VEHICLESPEEDING_TITLE'), _L('ALERT_VEHICLESPEEDING_DESCRIPTION', vehicleData.name, vehicleData.plate, vehicleData.color, GetStreetAndZone(playerCoords)), _L('ALERT_VEHICLESPEEDING_CODE'), _L('ALERT_VEHICLESPEEDING_COLORRGB'), '10', 530, 3, 6)
            SpeedTrigger = GetGameTimer()
        end)
    end)
end

RegisterNUICallback('qf_mdt/giveLicense', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/giveLicensePlayer', data)
    cb(true)
end)

RegisterNUICallback('qf_mdt/updateCityStatus', function(data, cb)
    if not data then return end
    if not Config.Jobs.OnDuty[PlayerData.job.name] then return end

    TriggerServerEvent('qf_mdt/updateCityStatus', data)
    cb(true)
end)

if Config.Navbar.customcars then
    local car_data = {}
    local waiting = false
    local waiting2 = false
    
    RegisterNetEvent('qf_mdt/providePoliceCars', function(data, a1, dd)
        for _, v in pairs(data) do
            for _, car in pairs(v.cars) do
                local resp = GetDisplayNameFromVehicleModel(car.model)

                for _, pc in pairs(Config.VehiclesToGive) do
                    if string.upper(pc.resp) == string.upper(resp) then
                        car['name'] = pc.name
                        car['picture'] = pc.picture
                    end
                end
            end
        end

        if dd then
            car_data = a1
            waiting = false
        end

        SendNUIMessage({
            action = 'setPoliceCars',
            data = data
        })
    end)

    RegisterNetEvent('qf_mdt/newcars/endedaction', function()
        waiting2 = false
    end)

    RegisterNUICallback('setPoliceCarAgain', function(data, cb)
        if waiting or waiting2 then return end
        waiting = true
        waiting2 = true
        while waiting2 do
            Citizen.Wait(500)
        end

        TriggerServerEvent('qf_mdt:getPoliceCars', data.value, true)

        while waiting do
            Citizen.Wait(500)
        end

        cb(car_data)
    end)

    RegisterNUICallback('qf_mdt/newcars/remove', function(data, cb)
        TriggerServerEvent('qf_mdt/newcars/remove', data.value)
        cb(true)
    end)

local function GeneratePlate()
        math.randomseed(GetGameTimer())
        return ("LSPD%04d"):format(math.random(0, 9999))
end

    RegisterNUICallback('qf_mdt/newcars/add', function(data, cb)
        local model = GetHashKey(data.car)
        local coords = GetEntityCoords(PlayerPedId())

        ESX.Game.SpawnVehicle(model, vec3(coords.x, coords.y, coords.z - 10.0), 67.5267, function (vehicle)
            FreezeEntityPosition(vehicle, true)
            SetEntityVisible(vehicle, false)
            SetEntityCollision(vehicle, false, false)

            local newPlate = GeneratePlate()
            local vehicleProps = ESX.Game.GetVehicleProperties(vehicle)
            vehicleProps.plate = newPlate
            SetVehicleNumberPlateText(vehicle, newPlate)
            Citizen.Wait(1000)

            local name = GetDisplayNameFromVehicleModel(model)
            local label = GetLabelText(name)

            if label ~= "NULL" then
                name = label
            end

            TriggerEvent('esx_vehicleshop:getVehicles', function(base)
                local found = false

                for _, veh in ipairs(base) do
                    if GetHashKey(veh.model) == model then
                        name = veh.name
                        found = true
                        break
                    end
                end

                if not found then
                    local leb = GetLabelText(name)
                    if leb ~= "NULL" then
                        name = leb
                    end
                end
            end)

            local d_data = {
                name = name,
                vehicle = vehicleProps,
                plate = vehicleProps.plate
            }

            TriggerServerEvent('qf_mdt/newcars/add', data.value, d_data)

            DeleteEntity(vehicle)
        end)
    end)
end

local function AddFine(id, fine, reason)
    local data = {
        export = true,
        id = id,
        fine = fine,
        jail = 0,
        reason = reason
    }

    TriggerServerEvent('qf_mdt/submitFine', data)
end

local function AddJail(id, fine, jail, reason)
    local data = {
        export = true,
        id = id,
        fine = fine,
        jail = jail,
        reason = reason
    }

    TriggerServerEvent('qf_mdt/submitFine', data)
end

exports('AddFine', AddFine)
exports('AddJail', AddJail)