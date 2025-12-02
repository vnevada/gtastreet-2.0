HouseEditorOpenedX = false
editedHandle = nil
local endRotation = nil 

local function toggleNuiFrame(bool)
    HouseEditorOpenedX = bool
    SetNuiFocus(bool, bool)
    SetNuiFocusKeepInput(bool)
end

function OpenHouseFurnitureEditor(handle, isNew, itemCode)
    if not itemCode then itemCode = 1000 end
    editedHandle = handle
    SetNuiFocusKeepInput(false)
    SendNUIMessage({
        action = 'setHouseEntity',
        data = {
            handle = handle,
            new = isNew,
            hash = itemCode,
            position = GetEntityCoords(handle),
            rotation = GetEntityRotation(handle)
        }
    })

    toggleNuiFrame(true)

    if not isNew then
        OpenHouseEditorInfo(nil, false, true)
    else
        OpenHouseEditorInfo(nil, false, false)
    end
    
    while HouseEditorOpenedX do

        SendNUIMessage({
            action = 'setCameraPosition',
            data = {
                position = GetFinalRenderedCamCoord(),
                rotation = GetFinalRenderedCamRot()
            }
        })
        
        Wait(0)
    end

    return {
        handle = handle,
        position = GetEntityCoords(handle),
        rotation = GetEntityRotation(handle)
    }
end

CreateThread(function()
	while true do
		Wait(0)
		if HouseEditorOpenedX then
            DisableControlAction(0, 24, true) -- Attack
			DisableControlAction(0, 29, true)
            DisableControlAction(0, 257, true) -- Attack 2
            DisableControlAction(0, 25, true) -- Aim
            DisableControlAction(0, 263, true) -- Melee Attack 1

            DisableControlAction(0, 45, true) -- Reload
            DisableControlAction(0, 21, true) -- left shift
            DisableControlAction(0, 22, true) -- Jump
            DisableControlAction(0, 44, true) -- Cover
            DisableControlAction(0, 37, true) -- Select Weapon
            DisableControlAction(0, 288,  true) -- Disable phone
            DisableControlAction(0, 245,  true) -- Disable chat
            DisableControlAction(0, 289, true) -- Inventory
            DisableControlAction(0, 170, true) -- Animations
            DisableControlAction(0, 167, true) -- Job
            DisableControlAction(0, 244, true) -- Ragdoll
            DisableControlAction(0, 303, true) -- Car lock
            DisableControlAction(0, 29, true) -- B ile işaret
            DisableControlAction(0, 81, true) -- B ile işaret
            DisableControlAction(0, 26, true) -- Disable looking behind
            DisableControlAction(0, 73, true) -- Disable clearing animation
            DisableControlAction(2, 199, true) -- Disable pause screen
            DisableControlAction(2, 36, true) -- Disable going stealth
            DisableControlAction(0, 47, true)  -- Disable weapon
            DisableControlAction(0, 264, true) -- Disable melee
            DisableControlAction(0, 257, true) -- Disable melee
            DisableControlAction(0, 140, true) -- Disable melee
            DisableControlAction(0, 141, true) -- Disable melee
            DisableControlAction(0, 142, true) -- Disable melee
        end
	end
end)

RegisterNUICallback('moveEntity', function(data, cb)
    local entity = data.handle
    local position = data.position
    local rotation = data.rotation

    SetEntityCoords(entity, position.x, position.y, position.z)
    SetEntityRotation(entity, rotation.x, rotation.y, rotation.z)

    endRotation = {x = rotation.x, y = rotation.y, z = rotation.z}

    cb('ok')
end)

RegisterNUICallback('placeOnGround', function(data, cb)
    PlaceObjectOnGroundProperly(data.handle)
    cb('ok')
end)

RegisterNUICallback('finishEdit', function(data, cb)
    toggleNuiFrame(false)
    SendNUIMessage({
        action = 'setHouseEntity',
        data = {
            handle = nil,
        }
    })
    
    SendNUIMessage({type = 's'})

    if data.handle then
        if data.itemcode == 1000 then
            TriggerServerEvent('0R:House:RegisterNewFurniture', FurnitureData.hcode, FurnitureData.model, GetEntityCoords(data.handle), GetEntityHeading(data.handle), GetEntityRotation(data.handle))
        else
            TriggerServerEvent('0R:House:UpdateFurnitureItem', data.itemcode, EditedHouseCode, GetEntityCoords(data.handle), GetEntityHeading(data.handle), GetEntityRotation(data.handle))
        end
    end
    SetEntityVisible(PlayerPedId(), true)
    cb('ok')
end)

RegisterNUICallback('swapMode', function(data, cb)
    OpenHouseEditorInfo(nil, false, false, Lng[data.mode])
    cb('ok')
end)

function ObjectLoader(objectName, boolean, itemcode)
    local playerPed = PlayerPedId()
    local offset = GetOffsetFromEntityInWorldCoords(playerPed, 0, 1.0, 1.5) 
    SendNUIMessage({type = 'showRoot'})
    local model = joaat(objectName)
    RequestModel(model) 
    while not HasModelLoaded(model) do
        Wait(1)
    end
    local object = CreateObject(model, offset.x, offset.y, offset.z, true, true, false)
    SetEntityCollision(object, true, true)
    FreezeEntityPosition(object, false)
    Wait(500)
    local foundGround, groundZ = GetGroundZFor_3dCoord(offset.x, offset.y, offset.z, true)
    if foundGround then
        SetEntityCoords(object, offset.x, offset.y, groundZ, false, false, false, true)
    end
    FreezeEntityPosition(object, true)
    local objectPositionData = OpenHouseFurnitureEditor(object, boolean, itemcode)
end
