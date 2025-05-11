wFramework = nil
wTsc = nil

if Config.Framework.Framework == "esx" then
    if Config.Framework.NewCore then
        wFramework = exports[Config.Framework.ResourceName]:getSharedObject()
    else
        while wFramework == nil do
            TriggerEvent(Config.Framework.SharedEvent, function(obj) wFramework = obj end)
            Wait(10)
        end
    end
    wTsc = wFramework.TriggerServerCallback
elseif Config.Framework.Framework == "qbcore" then
    wFramework = exports[Config.Framework.ResourceName]:GetCoreObject()
    wTsc = wFramework.Functions.TriggerCallback
end

local PlayerData, targetZones, DroppedBloods, DroppedCases, ProcessingAnalyses, analyses, archive = {}, {}, {}, {}, {}, {}, {}
local name, job, jobTable, grade, p = nil, nil, nil, nil, nil
local menuState, nuiready, nuiWait = false, false, 10 * 1000
local weaponInfos, oldShootCoords, oldDamagedCoords = {
    name = nil,
    serie = nil,
}, {}, {}

local oxInventory = GetResourceState('ox_inventory') == 'started' and true or false

-----------------------------------------------------------------------------------------
-- EVENT'S --
-----------------------------------------------------------------------------------------

RegisterNetEvent('wais:evidence:pLoaded', function()
    checkPlayerData_Evidence()
end)

RegisterNetEvent('wais:setName', function(n)
    name = n
end)

RegisterNetEvent('wais:setJob:evidence', function(j)
    if j == nil and job ~= nil then
        exitTheJob()
    elseif j ~= nil then
        job = j
        grade =  j == nil and nil or Config.Framework.Framework == "esx" and PlayerData.job.grade_label or PlayerData.job.grade.name
        joinTheJob()
    end
end)

RegisterNetEvent("QBCore:Player:SetPlayerData", function(val)
    PlayerData = val
end)

RegisterNetEvent('esx:addInventoryItem', function(item, count, showNotification)
    Wait(500)
    PlayerData = wFramework.GetPlayerData()
end)

RegisterNetEvent('esx:removeInventoryItem', function(item, count, showNotification)
    Wait(500)
    PlayerData = wFramework.GetPlayerData()
end)

RegisterNetEvent('esx:setJob', function(job)
	Wait(500)
    TriggerServerEvent('wais:check:job:evidence')
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function(job)
	Wait(500)
    TriggerServerEvent('wais:check:job:evidence')
end)

RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
    playerUnload()
end)

RegisterNetEvent('esx:onPlayerLogout', function()
    playerUnload()
end)

AddEventHandler('gameEventTriggered', function(e, data)
    if e == "CEventNetworkEntityDamage" then
        local victim, attacker, victimDied, weapon = data[1], data[2], (data[6] == 1 and true or false), data[7]
        if not IsEntityAPed(victim) then return end
        if attacker == -1 then return end

        local victimIndex = NetworkGetPlayerIndexFromPed(victim)
        if not victimDied and victimIndex == PlayerId() then
            local randomId = getRandomId()
            local v_name = name
            local v_coords = GetEntityCoords(victim)
            local v_bone = Config.Bones[0]
            
            local street1, street2 = GetStreetNameAtCoord(v_coords.x, v_coords.y, v_coords.z)
            local adress = ('%s, %s'):format(GetStreetNameFromHashKey(street1), GetStreetNameFromHashKey(street2))
            local groundFound, groundZ = GetGroundZFor_3dCoord(v_coords.x, v_coords.y, v_coords.z, 0)
            local FoundLastDamagedBone, LastDamagedBone = GetPedLastDamageBone(victim)

            if FoundLastDamagedBone then
                bonehash = Config.Bones[LastDamagedBone] ~= nil and Config.Bones[LastDamagedBone] or Config.Bones[0]
            end

            if groundFound then
                v_coords = vec3(v_coords.x, v_coords.y, groundZ)
            end

            if not checkSpamDamage(v_coords, randomId) then
                TriggerServerEvent('wais:playerDamaged', randomId, v_name, v_coords, v_bone, adress)
            end
        end
    end
end)

RegisterNetEvent('wais:add:blood', function(id, coords, bloodtype)
    DroppedBloods[id] = {
        ["coords"] = coords,
        ["decal"] = nil,
        ["target_boxid"] = nil
    }
    SetParticleFxBulletImpactScale(2.0)
    N_0x5f6df3d92271e8a1(true)
    DroppedBloods[id]["decal"] = AddDecal(tonumber(bloodtype), coords.x, coords.y, coords.z, 0.0, 0.0, -1.0 , 0.0, 1.0, 0.0, 1.2, 1.2, 0.25, 0.05, 0.05, 1.0, 87878.0, true, false, false)

    if job ~= nil and jobTable.target then
        createEvidenceBoxZones(id, coords, jobTable.evidence_distance)
    end
end)

RegisterNetEvent('wais:add:case', function(id, coords, model)
    local model = joaat(model)
    DroppedCases[id] = {
        ["case"] = nil,
        ["coords"] = coords,
        ["target_boxid"] = nil
    }

    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(1)
    end

    DroppedCases[id]["case"] = CreateObject(model, coords.x, coords.y, coords.z, false, false, false)
    PlaceObjectOnGroundProperly(DroppedCases[id]["case"])
    FreezeEntityPosition(DroppedCases[id]["case"], true)
    SetEntityHeading(DroppedCases[id]["case"], getRandomHeading())
    DroppedCases[id]["coords"] = GetEntityCoords(DroppedCases[id]["case"])
end)

RegisterNetEvent('wais:remove:blood', function(bloodId)
    if DroppedBloods[bloodId] ~= nil then
        deleteEvidenceBoxZones(bloodId)
        RemoveDecal(DroppedBloods[bloodId]["decal"])
        DroppedBloods[bloodId] = nil
    end
end)

RegisterNetEvent('wais:remove:analyse', function(id)
    if analyses[id] ~= nil then
        analyses[id] = nil
    end

    updateNUIanalyses()
end)

RegisterNetEvent('wais:set:archives', function(data)
    archive = data
    updateNUIarchive()
end)

RegisterNetEvent('wais:add:archiveItem', function(id, data)
    archive[id] = data
    SendNUIMessage({
        type = "ADD_ARCHIVE_ITEM",
        id = id,
        data = data
    })
end)

RegisterNetEvent('wais:update:archiveItem', function(id, data)
    archive[id] = data

    SendNUIMessage({
        type = "ADD_ARCHIVE_ITEM",
        id = id,
        data = data
    })
end)

RegisterNetEvent('wais:delete:archiveItem', function(id, data)
    archive[id] = nil

    SendNUIMessage({
        type = "DELETE_ARCHIVE_ITEM",
        id = id
    })
end)

RegisterNetEvent('wais:change:evidence:id:cl', function(oldid, newid)
    Config.SendNotifications("id_changed")
    analyses[newid] = analyses[oldid]
    analyses[newid].meta.evidence_id = newid
    analyses[oldid] = nil
    updateNUIanalyses()
end)

RegisterNetEvent('qb-weapons:client:SetCurrentWeapon', function(data)
    checkWeapons(data)
end)

RegisterNetEvent('weapons:client:SetCurrentWeapon', function(data)
    checkWeapons(data)
end)

AddEventHandler('ox_inventory:currentWeapon', function(weapon)
    if not weapon then 
        setDefaultWeapon()
    else
        weaponInfos = {
            name = weapon.name,
            serie = weapon.metadata.serial
        }
    end
end)

RegisterNetEvent('wais:remove:case', function(id)
    if DroppedCases[id] ~= nil then
        DeleteEntity(DroppedCases[id]["case"])
        DroppedCases[id] = nil
    end
end)

RegisterNetEvent('wais:notif', function(table, formatVal)
    Config.SendNotifications(table, formatVal)
end)

RegisterNetEvent('wais:set:analyses:esx', function(data)
    analyses = data
    updateNUIanalyses()
end)

RegisterNetEvent('wais:add:analyse:esx', function(id, data)
    analyses[id] = data
    updateNUIanalyses()    
end)

RegisterNetEvent('wais:remove:analyse:esx', function(id)
    analyses[id] = nil
    updateNUIanalyses()
end)

RegisterNetEvent('wais:change:analyse:busy', function(id)
    analyses[id].busy = true
    updateNUIanalyses()
end)

RegisterNetEvent('wais:change:analyseid:esx', function(oldid, newid)
    analyses[newid] = analyses[oldid]
    analyses[newid].evidence_id = newid
    analyses[oldid] = nil
    updateNUIanalyses()
end)

AddEventHandler('onClientResourceStart', function(resName)
    if (GetCurrentResourceName() == resName) then
        while true do
            if wFramework ~= nil then
                checkPlayerData_Evidence()
                break
            end
            Wait(1)
        end
    end
end)

-----------------------------------------------------------------------------------------
-- NUI CALLBACK'S --
-----------------------------------------------------------------------------------------

RegisterNUICallback('ready', function(_, cb)
    nuiready = true
    SendNUIMessage({
        type = "SET_USE_METADATA",
        bool = Config.Framework.Framework == "qbcore" and true or (Config.Qs_inventory or Config.Ox_inventory) and true or false
    })
    cb(true)
end)

RegisterNUICallback('closeUI', function(_, cb)
    cb(uiState(false))
end)

RegisterNUICallback('startAnalyzing', function(data, cb)
    local evidenceID = tonumber(data.id)
    if ProcessingAnalyses[evidenceID] == nil then
        ProcessingAnalyses[evidenceID] = {
            id = data.id,
            time = Config.AnalyseProccessingTime,
            value = 0,
            itemSlot = Config.Framework.Framework == "qbcore" and analyses[evidenceID].slot or (Config.Qs_inventory or Config.Ox_inventory or Config.Qb_inventory) and analyses[evidenceID].slot or 0,
            type = Config.Framework.Framework == "qbcore" and analyses[evidenceID].meta.type or (Config.Qs_inventory or Config.Ox_inventory or Config.Qb_inventory) and analyses[evidenceID].meta.type or analyses[evidenceID].type,
            newTime = data.time
        }
        
        if Config.Framework.Framework == "esx" then
            if Config.Qs_inventory or Config.Ox_inventory then
                analyses[evidenceID].meta.proccessing = true
            else
                TriggerServerEvent('wais:make:busy', data.id, job)
                analyses[evidenceID].proccessing = true
            end
        end

        if Config.Framework.Framework == "qbcore" then
            analyses[evidenceID].meta.proccessing = true
        end
        
        updateNUIanalyses()
        Config.SendNotifications("analyzing_started")
    end
    cb(true)
end)

RegisterNUICallback('changeEvidenceID', function(data, cb)
    local oldId = tonumber(data.id)
    local newId = tonumber(data.newID)
    TriggerServerEvent('wais:change:evidence:id', oldId, newId, jobTable.items.bag, job)
    cb(true)
end)

RegisterNUICallback('updateArchive', function(data, cb)
    local id = data.id
    TriggerServerEvent('wais:archive:UpdateItem', id, data.notes, job)
    cb(true)
end)

RegisterNUICallback('deleteArchive', function(data, cb)
    local id = data.id
    TriggerServerEvent('wais:archive:DeleteItem', id, job)
    cb(true)
end)

-----------------------------------------------------------------------------------------
-- FUNCTION'S --
-----------------------------------------------------------------------------------------

function checkWeapons(data)
    if data ~= nil then
        weaponInfos = {
            name = data.name,
            serie = data.info.serie
        }
    else
        setDefaultWeapon()
    end
end

function checkPlayerData_Evidence()
    PlayerData = Config.Framework.Framework == "esx" and wFramework.GetPlayerData() or wFramework.Functions.GetPlayerData()

    while PlayerData.job == nil do
        PlayerData = Config.Framework.Framework == "esx" and wFramework.GetPlayerData() or wFramework.Functions.GetPlayerData()
        Wait(500)
    end

    while not nuiready do
        nuiWait = nuiWait - 1000
        if nuiWait <= 0 then
            print("NUI is not ready")
            return
        end
        Wait(1000)
    end

    p = PlayerId()
    nuiWait = 10 * 1000
    TriggerServerEvent('wais:get:name')
    TriggerServerEvent('wais:check:job:evidence')
    SetCurrentPedWeapon(PlayerPedId(), joaat("WEAPON_UNARMED"), true)
end

function joinTheJob()
    sendPlayerInfos()
    jobTable = Config.Jobs[job]
    if jobTable.target then
        createBoxZones(jobTable.menu, jobTable.menu_distance, Config.Language.menu_access)
    end
end

function playerUnload()
    PlayerData = {}
    exitTheJob()
end

function exitTheJob()
    deleteBoxZones()
    deleteAllEvidenceBoxZones()

    archive = {}
    analyses = {}
    ProcessingAnalyses = {}

    jobTable = nil
    job = nil
    grade = nil

    if menuState then
        uiState(false)
    end

    SendNUIMessage({
        type = "EXIT_THE_JOB"
    })
end

function sendPlayerInfos()
    SendNUIMessage({
        type = "PLAYER_INFORMATIONS",
        name = LocalPlayer.state.playerName,
        grade = LocalPlayer.state.factionRank
    })
end

function uiState(boolean)
    if boolean then
        getAnalyses()
    else
        if Config.Framework.Framework == "qbcore" then
            analyses = {}
        end
    end

    menuState = boolean
    SetNuiFocus(boolean, boolean)
    SendNUIMessage({
        type = "SHOW_UI",
        state = boolean
    })
    return true
end

function collectBlood(bloodid)
    if jobTable.items.need_bag then
        if checkItemExists(jobTable.items.empty_bag) then
            collectAnim()
            TriggerServerEvent('wais:collect:blood', bloodid, true, job)
        else
            Config.SendNotifications("need_item")
        end
    else
        collectAnim()
        TriggerServerEvent('wais:collect:blood', bloodid, false, job)
    end
end

function clearBlood(bloodid)
    TriggerServerEvent('wais:clear:blood', bloodid)
    Config.SendNotifications("blood_cleared")
end

function createBoxZones(coords, distance, text)
    if GetResourceState('ox_target') == 'started' then
        local boxId = exports.ox_target:addBoxZone({
            coords = coords,
            size = vec3(distance, distance, distance),
            debug = false,
            drawSprite = false,
            options = {
                {
                    name = 'wais-evidence-menu',
                    icon = 'fa-solid fa-table-cells',
                    label = text,
                    onSelect = function()
                        uiState(true)
                    end
                }
            }
        })
        targetZones[#targetZones + 1] = boxId
    elseif GetResourceState('qb-target') == 'started' then
        local boxName = exports['qb-target']:AddBoxZone('wais-evidence-menu', coords, 0.75, 0.75, {
            name = "wais-evidence-menu",
            debugPoly = false,
            minZ = coords.z - 1.0,
            maxZ = coords.z + 1.0,
        }, {
            options = {
                {
                    type = "client",
                    icon = 'fa-solid fa-table-cells',
                    label = text,
                    action = function()
                        uiState(true)
                    end,
                },
            },
            distance = distance
        })
        targetZones[#targetZones + 1] = boxName
    end
end

function deleteBoxZones()
    for i = 1, #targetZones do
        if GetResourceState('ox_target') == 'started' then
            exports.ox_target:removeZone(targetZones[i])
        elseif GetResourceState('qb-target') == 'started' then
            exports['qb-target']:RemoveZone(targetZones[i])
        end
    end
    
    targetZones = {}
end

function createEvidenceBoxZones(bloodid, coords, distance)
    local boxId = exports["is_interaction"]:addInteractionCoords(bloodid, coords, {
        hideSquare = false,
        checkVisibility = true,
        showInVehicle = false,
        distance = distance,
        distanceText = 1.5,
        offset = {
            text = {x = 0.0, y = 0.0, z = 0.0},
            target = {x = 0.0, y = 0.0, z = 0.0}
        },
        options = {
            {
                name = ('wais-evidence-box-%s'):format(bloodid),
                label = "Lấy vết máu",
                icon = 'fa-solid fa-hands-holding',
                key = "E",
                duration = 2000,
                onSelect = function()
                    collectBlood(bloodid)
                end
            },
            {
                name = ('wais-evidence-box-%s-clear'):format(bloodid),
                label = "Xóa vết máu",
                icon = 'fa-solid fa-trash-alt',
                key = "E",
                duration = 2000,
                onSelect = function()
                    clearBlood(bloodid)
                end
            },
        }
    })
    DroppedBloods[bloodid]["target_boxid"] = boxId
end

function deleteEvidenceBoxZones(bloodid)
    if GetResourceState('ox_target') == 'started' then
        exports.ox_target:removeZone(DroppedBloods[bloodid]["target_boxid"])
    elseif GetResourceState('qb-target') == 'started' then
        exports['qb-target']:RemoveZone(DroppedBloods[bloodid]["target_boxid"])
    end

    exports["is_interaction"]:removeCoords(DroppedBloods[bloodid]['coords'], bloodid)
    DroppedBloods[bloodid]["target_boxid"] = nil
end

function deleteAllEvidenceBoxZones()
    for k,v in pairs(DroppedBloods) do
        if GetResourceState('ox_target') == 'started' then
            exports.ox_target:removeZone(v["target_boxid"])
        elseif GetResourceState('qb-target') == 'started' then
            exports['qb-target']:RemoveZone(v["target_boxid"])
        end
        exports["is_interaction"]:removeCoords(v['coords'], k)
        print(k)
    end
    DroppedBloods = {}
end

function getRandomId()
    math.randomseed(GetGameTimer())
    local randomId = math.random(100000, 999999)
   
    if DroppedBloods[randomId] ~= nil or DroppedCases[randomId] ~= nil then
        return getRandomId()
    end

    return randomId
end

function updateNUIanalyses()
    SendNUIMessage({
        type = "SET_ANALYSES",
        analyses = analyses
    })
end

function updateNUIarchive()
    SendNUIMessage({
        type = "UPDATE_ARCHIVE",
        archive = archive
    })
end

function getAnalyses()
    local p = promise:new()
    if Config.Framework.Framework == "qbcore" then
        local inventory = Config.Qs_inventory and exports['qs-inventory']:getUserInventory() or Config.Ox_inventory and exports["ox_inventory"]:GetPlayerItems() or PlayerData.items
        local itemName = jobTable.items.bag

        for k, v in pairs(inventory) do
            if v.name == itemName then
                local meta = (Config.Qs_inventory and true or Config.Qb_inventory) and v.info or v.metadata
                if next(meta) ~= nil then
                    if meta.evidence_id ~= nil then
                        meta.proccessing = ProcessingAnalyses[meta.evidence_id] ~= nil and true or false
                        meta.proccessingValue = ProcessingAnalyses[meta.evidence_id] ~= nil and ProcessingAnalyses[meta.evidence_id].value or 0
                        analyses[meta.evidence_id] = {
                            meta = meta,
                            slot = k
                        }
                    else
                        Config.SendNotifications("wrong_meta", nil)
                    end
                else
                    Config.SendNotifications("wrong_meta", nil)
                end
            end
        end

        updateNUIanalyses()
        p:resolve(true)
    elseif Config.Framework.Framework == "esx" then
        if Config.Qs_inventory or Config.Ox_inventory then
            local inventory = Config.Qs_inventory and exports['qs-inventory']:getUserInventory() or exports["ox_inventory"]:GetPlayerItems()
            local itemName = jobTable.items.bag

            for k, v in pairs(inventory) do
                if v.name == itemName then
                    local meta = Config.Qs_inventory and v.info or v.metadata
                    if next(meta) ~= nil then
                        if meta.evidence_id ~= nil then
                            meta.proccessing = ProcessingAnalyses[meta.evidence_id] ~= nil and true or false
                            meta.proccessingValue = ProcessingAnalyses[meta.evidence_id] ~= nil and ProcessingAnalyses[meta.evidence_id].value or 0
                            analyses[meta.evidence_id] = {
                                meta = meta,
                                slot = k
                            }
                        else
                            Config.SendNotifications("wrong_meta", nil)
                        end
                    else
                        Config.SendNotifications("wrong_meta", nil)
                    end
                end
            end
        end
        
        updateNUIanalyses()
        p:resolve(true)
    end

    return Citizen.Await(p)
end

function checkItemExists(item)
    local inventory = Config.Framework.Framework == "esx" and (Config.Qs_inventory and exports['qs-inventory']:getUserInventory() or Config.Ox_inventory and exports["ox_inventory"]:GetPlayerItems() or false) or PlayerData.items or (Config.Qs_inventory and exports['qs-inventory']:getUserInventory() or Config.Ox_inventory and exports["ox_inventory"]:GetPlayerItems() or PlayerData.items)
    local itemFound = false
    
    for k, v in pairs(inventory) do
        if v.name == item then
            itemFound = true
            break
        end
    end

    return itemFound
end

function setDefaultWeapon()
    weaponInfos = {
        name = nil,
        serie = nil
    }
end

function getRandomHeading()
    math.randomseed(GetGameTimer())
    return math.random(0, 360)
end

function checkSpam(coords, id)
    local returnVal
    if next(oldShootCoords) == nil then
        returnVal = false
    else
        returnVal = false
        for k ,v in pairs(oldShootCoords) do
            local distance = #(coords - v)
            if distance <= 1.5 then
                returnVal = true
                break
            end
        end
    end

    oldShootCoords[id] = coords
    SetTimeout(5 * 1000, function()
        if oldShootCoords[id] ~= nil then
            oldShootCoords[id] = nil
        end
    end)
    return returnVal
end

function checkSpamDamage(coords, id)
    local returnVal
    if next(oldDamagedCoords) == nil then
        returnVal = false
    else
        returnVal = false
        for k ,v in pairs(oldDamagedCoords) do
            local distance = #(coords - v)
            if distance <= 2.5 then
                returnVal = true
                break
            end
        end
    end

    oldDamagedCoords[id] = coords
    SetTimeout(5 * 1000, function()
        if oldDamagedCoords[id] ~= nil then
            oldDamagedCoords[id] = nil
        end
    end)
    return returnVal
end

function collectCase(id)
    collectAnim()
    TriggerServerEvent('wais:collect:case', id, false, job)
end

function clearCase(id, giveItem)
    TriggerServerEvent('wais:clear:case', id, giveItem)
    Config.SendNotifications("case_cleared")
end

function collectAnim()
    local ped = PlayerPedId()
    local dict = 'custom@pickfromground'
    SetCurrentPedWeapon(ped, joaat("WEAPON_UNARMED"), true)
    Wait(1000)

    ClearPedTasks(ped)
    ClearPedTasksImmediately(ped)

    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        Wait(1)
    end

    TaskPlayAnim(ped, dict, 'pickfromground', 5.0, 5.0, 5000, 1, 0.0, false, false, false)
end

function DrawText3D(x,y,z, text)
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextEntry("STRING")
    SetTextCentre(true)
    AddTextComponentString(text)
    SetDrawOrigin(x,y,z, 0)
    DrawText(0.0, 0.0)

    -- local factor = (string.len(text)) / 370
    -- DrawRect(0.0, 0.0+0.0125, 0.017+ factor, 0.03, 0, 0, 0, 75)
    ClearDrawOrigin()
end

-----------------------------------------------------------------------------------------
-- COMMAND'S --
-----------------------------------------------------------------------------------------

-----------------------------------------------------------------------------------------
-- THREAD'S --
-----------------------------------------------------------------------------------------

CreateThread(function()
    while true do
        local sleep = 1000
        if not jobTable then jobTable = Config.Jobs[LocalPlayer.state.factionCategory] end
        if jobTable ~= nil then
            local playerPed = PlayerPedId()
            local coords = GetEntityCoords(playerPed)
            local distance = #(coords - jobTable.menu)

            if distance <= jobTable.menu_distance and not menuState and not jobTable.target then
                sleep = 5
                DrawText3D(jobTable.menu.x, jobTable.menu.y, jobTable.menu.z, Config.Language.menu_access)
                if IsControlJustReleased(0, 38) then
                    uiState(true)
                end
            end
        end
        Wait(sleep)
    end
end)

CreateThread(function()
    while true do
        local sleep = 1000
        if job ~= nil and not jobTable.target then
            for k,v in pairs(DroppedBloods) do
                local coords = GetEntityCoords(PlayerPedId())
                local distance = #(coords - v.coords)
    
                if distance <= jobTable.evidence_distance then
                    sleep = 5
                    local text = distance <= 1.0 and ('%s - %s'):format(Config.Language.collectBlood, Config.Language.clearBlood) or Config.Language.collectBlood
                    DrawText3D(v.coords.x, v.coords.y, v.coords.z, text)
                    if IsControlJustReleased(0, 38) then
                        collectBlood(k)
                    elseif IsControlJustReleased(0, 74) and distance <= 1.0 then
                        clearBlood(k)
                    end
                end
            end
        end
        Wait(sleep)
    end
end)

CreateThread(function()
    while true do
        local sleep = 1000

        if Config.Ox_inventory then
            local weapon = exports.ox_inventory:getCurrentWeapon()
            if weapon then
                if next(weapon) ~= nil then
                    weaponInfos = {
                        name = weapon.name,
                        serie = weapon.metadata.serial
                    }
                else
                    setDefaultWeapon()
                end
            end
        end

        if job ~= nil then
            if next(ProcessingAnalyses) ~= nil then
                for k,v in pairs(ProcessingAnalyses) do
                    if v.time > 0 then
                        v.time = v.time - 1000
                        v.value = math.floor(100 * (1 - (v.time / Config.AnalyseProccessingTime)))
                    else
                        Config.SendNotifications("analyzing_finished", k)
                        TriggerServerEvent('wais:archive:add:evidence', tostring(k), analyses[k], ProcessingAnalyses[k].newTime, job, name)
                        ProcessingAnalyses[k] = nil
                        updateNUIanalyses()
                    end
                end

                SendNUIMessage({
                    type = "UPDATE_PROCESSING",
                    processing = ProcessingAnalyses
                })
            end
        end

        Wait(sleep)
    end
end)

CreateThread(function()
    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)

        if LocalPlayer.state.factionCategory == 'police' then
            if Config.Framework.Framework == "esx" then
                sleep = 2
                for k, v in pairs(DroppedCases) do
                    local distance = #(coords - v.coords)
                    if distance <= 2.5 then

                        if exports.ox_inventory:GetItemCount('empty_evidence_bag') > 0 then
                            local text = distance <= 1.25 and ('%s - %s'):format(Config.Language.collectShell, Config.Language.clearShell) or Config.Language.collectShell
                            DrawText3D(v.coords.x, v.coords.y, v.coords.z + 0.25, text)
                            -- DrawMarker(23, v.coords.x, v.coords.y, v.coords.z, 0, 0, 0, 0, 0, 0, 0.25, 0.25, 0.25, 0, 143, 255, 200, false, false, 2, false, false, false, false)

                            if IsControlJustReleased(0, 38) then
                                collectCase(k)
                            elseif IsControlJustReleased(0, 74) and distance <= 1.25 then
                                clearCase(k, true)
                            end
                        else
                            local text = distance <= 1.25 and ('%s'):format(Config.Language.clearShell) or Config.Language.collectShell
                            DrawText3D(v.coords.x, v.coords.y, v.coords.z + 0.25, text)
                            -- DrawMarker(23, v.coords.x, v.coords.y, v.coords.z, 0, 0, 0, 0, 0, 0, 0.25, 0.25, 0.25, 0, 143, 255, 200, false, false, 2, false, false, false, false)
                            if IsControlJustReleased(0, 74) and distance <= 1.25 then
                                clearCase(k, true)
                            end
                        end
                    end
                end
            end
        else
            if Config.PeopleTakeBulletCase and next(DroppedCases) ~= nil then
                sleep = 5
                for k, v in pairs(DroppedCases) do
                    local distance = #(coords - v.coords)
                    if distance <= Config.TakeBulletCaseDistance then
                        DrawText3D(v.coords.x, v.coords.y, v.coords.z + 0.25, Config.Language.clearShell)
                        DrawMarker(23, v.coords.x, v.coords.y, v.coords.z, 0, 0, 0, 0, 0, 0, 0.25, 0.25, 0.25, 0, 143, 255, 200, false, false, 2, false, false, false, false)
    
                        if IsControlJustReleased(0, 38) then
                            clearCase(k, true)
                        end
                    end
                end
            end
        end
        if Config.Framework.Framework == "esx" then
            local weapon = nil
            if not oxInventory and not Config.Qs_inventory then
                weapon = GetSelectedPedWeapon(ped)
            else
                if weaponInfos.name ~= nil then
                    weapon = joaat(weaponInfos.name)
                end
            end
            if (weapon ~= nil) and Config.BlackListedWeapons["weapons"][weapon] == nil and not Config.BlackListedWeapons["group"][GetWeapontypeGroup(weapon)] then
                sleep = 5
                if IsPedShooting(ped) then
                    local id = getRandomId()
                    local _, z = GetGroundZFor_3dCoord(coords.x, coords.y, coords.z, 0)
                    local wLabel = Config.Weapons[weapon] ~= nil and Config.Weapons[weapon].label or weapon
                    local street1, street2 = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
                    local adress = ('%s'):format(GetStreetNameFromHashKey(street1), GetStreetNameFromHashKey(street2))
                    local caseModel = Config.CaseModels[GetWeapontypeGroup(weapon)] ~= nil and Config.CaseModels[GetWeapontypeGroup(weapon)] or "w_pi_singleshoth4_shell"
                    coords = vec3(coords.x, coords.y, z)
                    if not checkSpam(coords, id) then
                        TriggerServerEvent('wais:playerShooting', id, (Config.ShowSuspectName and name or Config.Language.unknown), coords, adress, wLabel, (weaponInfos.serie ~= nil and weaponInfos.serie or "None"), caseModel)
                    end
                end
            end
        end

        Wait(sleep)
    end
end)

-----------------------------------------------------------------------------------------
-- EXPORT'S --
-----------------------------------------------------------------------------------------