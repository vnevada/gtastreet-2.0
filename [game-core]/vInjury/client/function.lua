local self = GetSelf()


function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end

function Draw2DText(x, y, string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.3, 0.3)
	SetTextColour(136, 175, 128, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)

	BeginTextCommandDisplayText("STRING")
	
    AddTextComponentSubstringPlayerName('<font face="Roboto">' .. string .. '</font>')
    EndTextCommandDisplayText(x, y)
end

function Draw3DText(coords, string)
    SetTextColour(255, 255, 255, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName('<font face="Roboto">' .. string .. '</font>')
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

function InventoryBusy(boolen)
    if boolen then
        if not LocalPlayer.state.invBusy then LocalPlayer.state.invBusy = true end
    else
        LocalPlayer.state.invBusy = false
    end
end

local Ragdoll = false
function SetPlayerRagdoll(milisec)
    SetPedCanRagdoll(PlayerPedId(), true)
    Ragdoll = true
    SetPedToRagdoll(PlayerPedId(), milisec, milisec, 0, 0, 0, 0)
    Wait(milisec)
    Ragdoll = false
    SetPedCanRagdoll(PlayerPedId(), false)
end

function GetPlayerRagdoll()
    return Ragdoll
end

function SetPlayerStatus(status, boolen, deathCoords)
    if deathCoords then
        LocalPlayer.state:set('DeadthCoords', {X = deathCoords.x, Y = deathCoords.y, Z = deathCoords.z})
    end

    if status == 1 then
        Wait(1000)
        local name, timestamp, response = lib.callback.await('Injury:callback:GetPlayerDamages', source)
        local Count = 0
        while not response do
            name, timestamp, response = lib.callback.await('Injury:callback:GetPlayerDamages', source)
            Count += 1
            if Count > 5 then
                response = true
            end
            Wait(500)
        end
        if response then
            local damages = response
            for i, data in pairs(damages) do
                if string.match(data.caused, 'Ammo') then
                    status = 2
                end
                
            end
        end
    end

    InventoryBusy()
    if status == 1 then -- Helpup Status
        local State = LocalPlayer.state.Helpup
        if State then
            if State.Status then return end
        end
        if not IsPedInAnyVehicle(PlayerPedId(), false) then
            ClearPedTasksImmediately(PlayerPedId())
        end
        SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId())-50)
        LocalPlayer.state:set('Helpup', { Status = boolen, LeftTime = Config.Cooldown.Injury}, true)
        if boolen then
            vlib:SendClientMessage(self.id, 255, 255, 255, '~r~(( NHÂN VẬT CỦA BẠN ĐÃ BỊ THƯƠNG NHẸ, HÃY NHỜ AI ĐÓ ~w~/helpup~r~ ))')
            vlib:SendClientMessage(self.id, 255, 255, 255, '~r~(( HÃY ~w~/EMS~r~ ĐỂ GỌI CẤP CỨU ĐẾN HOẶC SỬ DỤNG ~w~/SKIPEMS~r~ NẾU KHÔNG CÓ BÁC SĨ ))')
        end
    end

    if status == 2 then -- Injury Status
        local State = LocalPlayer.state.Injury
        if State then
            if State.Status then return end
        end
        if not IsPedInAnyVehicle(PlayerPedId(), false) then
            ClearPedTasksImmediately(PlayerPedId())
        end
        SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId())-50)
        LocalPlayer.state:set('Helpup', nil, true)
        LocalPlayer.state:set('Injured', { Status = boolen, LeftTime = Config.Cooldown.Injury}, true)
        if boolen then
            vlib:SendClientMessage(self.id, 255, 255, 255, '~r~(( NHÂN VẬT CỦA BẠN ĐÃ BỊ THƯƠNG RẤT NẶNG, CẦN ĐƯỢC CẤP CỨU NGAY BÂY GIỜ ))')
            vlib:SendClientMessage(self.id, 255, 255, 255, '~r~(( HÃY ~w~/EMS~r~ ĐỂ GỌI CẤP CỨU ĐẾN HOẶC SỬ DỤNG ~w~/SKIPEMS~r~ NẾU KHÔNG CÓ BÁC SĨ ))')
            TriggerScreenblurFadeIn(500)
        else
            TriggerScreenblurFadeOut(500)
        end
    end

    if status == 3 then -- Dead Status
        local State = LocalPlayer.state.Injury
        if State then
            if State.Status then return end
        end
        if not IsPedInAnyVehicle(PlayerPedId(), false) then
            ClearPedTasksImmediately(PlayerPedId())
        end
        local diedInVehicle = IsPedInAnyVehicle(PlayerPedId(), false)
        SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId()))
        LocalPlayer.state:set('Dead', { Status = boolen, LeftTime = Config.Cooldown.Dead, DiedInVeh = diedInVehicle}, true)
        TriggerEvent('ars_ambulancejob:ForceDeathStatus', { Status = boolen, LeftTime = Config.Cooldown.Dead, DiedInVeh = diedInVehicle})

        if status then
            LocalPlayer.state:set('Helpup', nil, true)
            LocalPlayer.state:set('Injured', nil, true)

            vlib:SendClientMessage(self.id, 255, 255, 255, '~r~(( NHÂN VẬT CỦA BẠN ĐÃ CHẾT HOÀN TOÀN, BÂY GIỜ NHÂN VẬT BẠN ĐÃ MẤT ĐI SỰ SỐNG ))')
            vlib:SendClientMessage(self.id, 255, 255, 255, ('~r~(( HÃY SỬ DỤNG ~w~/respawnme~r~ SAU ~w~%s~r~ GIÂY ĐỂ HỒI SINH LẠI NHÂN VẬT VÀ MẤT TOÀN ĐỒ VẬT PHẨM ))'):format(Config.Cooldown.Dead))
            SetTimecycleModifier('glasses_red')
            TriggerScreenblurFadeIn(500)
        else
            SetTimecycleModifier()
            TriggerScreenblurFadeOut(500)
        end
    end
    if boolen then
        if status ~= 3 then
            SetPlayerRagdoll(3000)
        end
        TriggerEvent('Injury:client:ShowInformation')
    end
end

function EffectUpdate()
    if LocalPlayer.state.invOpen then 
        LocalPlayer.state.invBusy = true
        exports.ox_inventory:closeInventory()
    end
    DisablePlayerFiring(PlayerId(), true)

    local Coords = LocalPlayer.state.DeadthCoords

    Coords = vec3(Coords.X, Coords.Y, Coords.Z) or GetEntityCoords(PlayerPedId())
    local DeadState = LocalPlayer.state.Dead
    if DeadState and not DeadState.DiedInVeh and #(Coords - GetEntityCoords(PlayerPedId())) > 10.0 then
        if exports.carry_player:IsPlayerCarried() then
            local coords = GetEntityCoords(PlayerPedId())
            local found, ground = GetGroundZFor_3dCoord(coords.x, coords.y, coords.z, false)
            if found then
                LocalPlayer.state:set('DeadthCoords', {X = coords.x, Y = coords.y, Z = ground})
            else
                LocalPlayer.state:set('DeadthCoords', {X = coords.x, Y = coords.y, Z = coords.z})
            end
        else
            if GetVehiclePedIsIn(PlayerPedId(), false) == 0 then
                SetEntityCoords(PlayerPedId(), Coords.x, Coords.y, Coords.z-1.0)
            end
        end
    end

    local dict, anim = 'missarmenian2', 'corpse_search_exit_ped'
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Citizen.Wait(1) end
    if not IsEntityPlayingAnim(PlayerPedId(), dict, anim, 1) and not LocalPlayer.state.AttachEntity and not Ragdoll and GetVehiclePedIsIn(PlayerPedId(), false) == 0 then
        if not IsPedInAnyVehicle(PlayerPedId(), false) then
            ClearPedTasksImmediately(PlayerPedId())
        end
        TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, 8.0, -1, 0, 1, false, false, false)
    end

    DeadState   = LocalPlayer.state.Dead
    if DeadState and DeadState.Status then
        if not IsScreenblurFadeRunning() then
            TriggerScreenblurFadeIn(500)
        end
    end
end

function RemoveItem()
    TriggerServerEvent('esx_ambulancejob:setDeathStatus', false)
    
    CreateThread(function()
        ESX.TriggerServerCallback('esx_ambulancejob:removeItemsAfterRPDeath', function()
            -- ESX.SetPlayerData('loadout', {})
            DoScreenFadeOut(800)
            while not IsScreenFadedOut() do
                Wait(500)
            end
            vlib:SendClientMessage(self.id, 255, 255, 255, '~r~NHÂN VẬT CỦA BẠN ĐÃ ĐƯỢC HỒI SINH LẠI VÀ BẠN ĐÃ BỊ MẤT TOÀN BỘ TRÍ NHỚ.')
            RespawnPlayer(PlayerPedId(), vector3(299.349213, -579.474060, 43.260841), 66.4)
            DoScreenFadeIn(800)
        end)
    end)
end

function RespawnPlayer(ped, coords, heading)
    SetEntityCoordsNoOffset(ped, coords.x, coords.y, coords.z, false, false, false)
    NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, heading, true, false)
    SetPlayerInvincible(ped, false)
    ClearPedBloodDamage(ped)
    
    LocalPlayer.state:set('Dead', nil, true)
	LocalPlayer.state:set('Injured', nil, true)
    LocalPlayer.state:set('Helpup', nil, true)

    TriggerEvent('esx_basicneeds:resetStatus')
    TriggerServerEvent('esx:onPlayerSpawn')
    TriggerEvent('esx:onPlayerSpawn')
    TriggerEvent('playerSpawned')
end