local Client = {}
local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())


RegisterCommand('mypet', function()
    Client.ShowPets()
end)

RegisterCommand('petfollow', function()
    local pet = LocalPlayer.state.Pet
    TaskPetFollowEntity(pet, PlayerPedId(), 1.5, true)
end)

function Client.ShowPets()
    SetNuiFocus(true, true)
    ESX.TriggerServerCallback('AdvancedPet:server:GetPetData', function(cb)
        for i = 1, #cb do
            SendNUIMessage({
                display = true,
                petId = cb[i].id,
                model = cb[i].model,
                petName = cb[i].name
            })
        end
    end)
end

RegisterNUICallback('SpawnPet', function(data)
    ESX.TriggerServerCallback('AdvancedPet:server:GetPedFromId', function(cb)
        if cb then
            local coords = GetEntityCoords(PlayerPedId())
            local model = cb[1].model
            RequestModel(GetHashKey(model))
            while not HasModelLoaded(GetHashKey(model)) do Citizen.Wait(1) end
            
            local pet = CreatePed(
                26 --[[ integer ]], 
                GetHashKey(model),
                coords.x+0.5, coords.y, coords.z-1,
                0 --[[ number ]], 
                true --[[ boolean ]], 
                false --[[ boolean ]]
            )
            Entity(pet).state:set('PetId', data.id, true)
            LocalPlayer.state:set('Pet', pet, true)
        end
    end, data.id)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
end)

RegisterNUICallback('ChangeName', function(data)
    print(data.id)

    local input = lib.inputDialog('Đổi tên thú cưng', {'Nhập tên thú cưng của bạn'})
    if not input then return end
    if string.len(tostring(input[1])) == 0 then  return v:SendErrorMessage(playerId, 'Vui lòng ~r~không bỏ trống~w~ ô nhập tên.') end

    TriggerServerEvent('AdvancedPet:server:ChangeName', data.id, input[1])
    v:SendClientMessage(playerId, 255, 255, 255, ('~b~Change Pet Name~w~: Bạn đã đổi tên Thú cưng của bạn thành ~b~%s~w~.'):format(input[1]))
    SendNUIMessage({
        clearData = true,
    })
    ESX.TriggerServerCallback('AdvancedPet:server:GetPetData', function(cb)
        for i = 1, #cb do
            SendNUIMessage({
                display = true,
                petId = cb[i].id,
                model = cb[i].model,
                petName = cb[i].name
            })
        end
    end)
end)

RegisterNUICallback('escape', function(data)
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false,
        clear = true,
    })
end)