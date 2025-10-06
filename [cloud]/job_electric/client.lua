local lastEntityFix = {}
local lastPlayerFix = 0

local function StartFix(entity)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local objCoords = GetEntityCoords(entity)
    local entityNetId = NetworkGetNetworkIdFromEntity(entity)
    local now = GetGameTimer() / 1000

    local heightAboveGround = coords.z - objCoords.z
    if heightAboveGround < Config.RequiredHeight then
        lib.notify({title='Job Điện', description='Phải trèo lên cao mới sửa được ⚡', type='error'})
        return
    end

    if now < lastPlayerFix + Config.PlayerCooldownSeconds then
        lib.notify({title='Job Điện', description='Bạn cần chờ trước khi sửa tiếp!', type='error'})
        return
    end

    if lastEntityFix[entityNetId] and now < lastEntityFix[entityNetId] + Config.EntityCooldownSeconds then
        lib.notify({title='Job Điện', description='Cột điện này vừa được sửa gần đây!', type='error'})
        return
    end

    local success = lib.skillCheck(Config.Skill.difficulties, Config.Skill.inputs)
    if success then
        lib.notify({title='Job Điện', description='Bạn đã sửa thành công cột điện!', type='success'})
        TriggerServerEvent('electrician_job:reward')
        lastEntityFix[entityNetId] = now
        lastPlayerFix = now
    else
        if Config.Shock.enabled then
            ApplyDamageToPed(ped, Config.Shock.damage, false)
            ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', Config.Shock.camShake)
            SetPedToRagdoll(ped, Config.Shock.ragdollMs, Config.Shock.ragdollMs, 0, false, false, false)
        end
        lib.notify({title='Job Điện', description='Bạn bị giật điện ⚡!', type='error'})
    end
end

CreateThread(function()
    exports.ox_target:addModel(Config.Models, {
        label = 'Sửa cột điện',
        icon = 'fa-solid fa-bolt',
        distance = 3.5,
        onSelect = function(data)
            StartFix(data.entity)
        end
    })
end)
