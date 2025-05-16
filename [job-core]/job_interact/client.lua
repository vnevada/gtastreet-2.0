local v = exports.core_function

local core = {
    {name = 'Trucker'},
    {name = 'Go Postal'},
    {name = 'Garbage Collector'},
    {name = 'Mechanic'},
    {name = 'Pizza Delivery'}
}


function JobInteract(index, name, apply, leave, rent, unrent, description, content)
    local jobValid = false
    for i = 1, #core do
        if core[i].name == name then
            jobValid = true
            SetNuiFocus(true, true)
            SendNUIMessage({
                display = true,
                name    = name,
                index   = index,
                description = description,
                content = content,
                apply = apply,
                leave = leave,
                rent = rent,
                unrent = unrent,
            })
            break
        end
    end

    if not jobValid then
        print(string.format('ECode #1: Job Name không hợp lệ, (results: %s)', name))
    end
end

function HideJobInteract()
    SetNuiFocus(false, false)
    SendNUIMessage({
        display = false
    })
end

RegisterNetEvent('JobInteract:client:Confirm')
AddEventHandler('JobInteract:client:Confirm', function(jobName)
end)

RegisterNUICallback('job_interact:confirm', function(data, cb)
    TriggerEvent('JobInteract:client:Confirm', data.name)
    HideJobInteract()
    cb('ok')
end)

RegisterNetEvent('JobInteract:client:Leave')
AddEventHandler('JobInteract:client:Leave', function(jobName)
end)

RegisterNUICallback('job_interact:leave', function(data, cb)
    TriggerEvent('JobInteract:client:Leave', data.name)
    HideJobInteract()
    cb('ok')
end)

RegisterNetEvent('JobInteract:client:Rent')
AddEventHandler('JobInteract:client:Rent', function(jobName)
end)

RegisterNUICallback('job_interact:rent', function(data, cb)
    TriggerEvent('JobInteract:client:Rent', data.name)
    HideJobInteract()
    cb('ok')
end)

RegisterNetEvent('JobInteract:client:UnRent')
AddEventHandler('JobInteract:client:UnRent', function(jobName)
end)

RegisterNUICallback('job_interact:unrent', function(data, cb)
    TriggerEvent('JobInteract:client:UnRent', data.name)
    HideJobInteract()
    cb('ok')
end)

RegisterNUICallback('job-interact:cancel', function(data, cb)
    HideJobInteract()
    cb('ok')
end)