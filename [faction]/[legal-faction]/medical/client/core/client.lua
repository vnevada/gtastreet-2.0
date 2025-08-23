local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

local zones = {
    ['AIRP'] = "Los Santos International Airport", ['ALAMO'] = "Alamo Sea", ['ALTA'] = "Alta", ['ARMYB'] = "Fort Zancudo", ['BANHAMC'] = "Banham Canyon Dr", ['BANNING'] = "Banning", ['BEACH'] = "Vespucci Beach", ['BHAMCA'] = "Banham Canyon", ['BRADP'] = "Braddock Pass", ['BRADT'] = "Braddock Tunnel", ['BURTON'] = "Burton", ['CALAFB'] = "Calafia Bridge", ['CANNY'] = "Raton Canyon", ['CCREAK'] = "Cassidy Creek", ['CHAMH'] = "Chamberlain Hills", ['CHIL'] = "Vinewood Hills", ['CHU'] = "Chumash", ['CMSW'] = "Chiliad Mountain State Wilderness", ['CYPRE'] = "Cypress Flats", ['DAVIS'] = "Davis", ['DELBE'] = "Del Perro Beach", ['DELPE'] = "Del Perro", ['DELSOL'] = "La Puerta", ['DESRT'] = "Grand Senora Desert", ['DOWNT'] = "Downtown", ['DTVINE'] = "Downtown Vinewood", ['EAST_V'] = "East Vinewood", ['EBURO'] = "El Burro Heights", ['ELGORL'] = "El Gordo Lighthouse", ['ELYSIAN'] = "Elysian Island", ['GALFISH'] = "Galilee", ['GOLF'] = "GWC and Golfing Society", ['GRAPES'] = "Grapeseed", ['GREATC'] = "Great Chaparral", ['HARMO'] = "Harmony", ['HAWICK'] = "Hawick", ['HORS'] = "Vinewood Racetrack", ['HUMLAB'] = "Humane Labs and Research", ['JAIL'] = "Bolingbroke Penitentiary", ['KOREAT'] = "Little Seoul", ['LACT'] = "Land Act Reservoir", ['LAGO'] = "Lago Zancudo", ['LDAM'] = "Land Act Dam", ['LEGSQU'] = "Legion Square", ['LMESA'] = "La Mesa", ['LOSPUER'] = "La Puerta", ['MIRR'] = "Mirror Park", ['MORN'] = "Morningwood", ['MOVIE'] = "Richards Majestic", ['MTCHIL'] = "Mount Chiliad", ['MTGORDO'] = "Mount Gordo", ['MTJOSE'] = "Mount Josiah", ['MURRI'] = "Murrieta Heights", ['NCHU'] = "North Chumash", ['NOOSE'] = "N.O.O.S.E", ['OCEANA'] = "Pacific Ocean", ['PALCOV'] = "Paleto Cove", ['PALETO'] = "Paleto Bay", ['PALFOR'] = "Paleto Forest", ['PALHIGH'] = "Palomino Highlands", ['PALMPOW'] = "Palmer-Taylor Power Station", ['PBLUFF'] = "Pacific Bluffs", ['PBOX'] = "Pillbox Hill", ['PROCOB'] = "Procopio Beach", ['RANCHO'] = "Rancho", ['RGLEN'] = "Richman Glen", ['RICHM'] = "Richman", ['ROCKF'] = "Rockford Hills", ['RTRAK'] = "Redwood Lights Track", ['SANAND'] = "San Andreas", ['SANCHIA'] = "San Chianski Mountain Range", ['SANDY'] = "Sandy Shores", ['SKID'] = "Mission Row", ['SLAB'] = "Stab City", ['STAD'] = "Maze Bank Arena", ['STRAW'] = "Strawberry", ['TATAMO'] = "Tataviam Mountains", ['TERMINA'] = "Terminal", ['TEXTI'] = "Textile City", ['TONGVAH'] = "Tongva Hills", ['TONGVAV'] = "Tongva Valley", ['VCANA'] = "Vespucci Canals", ['VESP'] = "Vespucci", ['VINE'] = "Vinewood", ['WINDF'] = "Ron Alternates Wind Farm", ['WVINE'] = "West Vinewood", ['ZANCUDO'] = "Zancudo River", ['ZP_ORT'] = "Port of South Los Santos", ['ZQ_UAR'] = "Davis Quartz"
}

------------------ FUNCTION ------------------
----------------------------------------------

local LSFDBlip = nil

Citizen.CreateThread(function()
    LSFDBlip = AddBlipForCoord(vector3(343.599, -1398.725, 32.509))
    SetBlipSprite(LSFDBlip, 61)
    SetBlipDisplay(LSFDBlip, 4)
    SetBlipScale(LSFDBlip, 0.8)
    SetBlipColour(LSFDBlip, 0)
    SetBlipAsShortRange(LSFDBlip, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Hospital")
    EndTextCommandSetBlipName(LSFDBlip)
end)

function RemoveItemsAfterRPDeath()
    TriggerServerEvent('esx_ambulancejob:setDeathStatus', false)
  
    CreateThread(function()
      ESX.TriggerServerCallback('esx_ambulancejob:removeItemsAfterRPDeath', function()
        DoScreenFadeOut(800)
        while not IsScreenFadedOut() do
            Wait(500)
        end
        v:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, '~r~NHÂN VẬT CỦA BẠN ĐÃ ĐƯỢC HỒI SINH LẠI VÀ BẠN ĐÃ BỊ MẤT TOÀN BỘ TRÍ NHỚ.')
        RespawnPed(PlayerPedId(), vector3(299.349213, -579.474060, 43.260841), 66.4)
        DoScreenFadeIn(800)
      end)
    end)
end

function RespawnPed(ped, coords, heading)
    SetEntityCoordsNoOffset(ped, coords.x, coords.y, coords.z, false, false, false)
    NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, heading, true, false)
    SetPlayerInvincible(ped, false)
    ClearPedBloodDamage(ped)
    
    LocalPlayer.state:set('isDead', false, true)
	LocalPlayer.state:set('isInjured', false, true)
    LocalPlayer.state:set('InjuredLeftTime', 0, true)
    LocalPlayer.state:set('DeadLeftTime', 0, true)

    TriggerEvent('esx_basicneeds:resetStatus')
    TriggerServerEvent('esx:onPlayerSpawn')
    TriggerEvent('esx:onPlayerSpawn')
    TriggerEvent('playerSpawned') -- compatibility with old scripts, will be removed soon
end

function Draw3DText(coords, r, g, b, text)
    SetTextColour(r, g, b, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end


------------------- EVENTS -------------------
----------------------------------------------

RegisterNetEvent('Medical:client:SystemMessage', function(message)
    v:SendClientMessage(playerId, 230, 163, 163, message)
end)

RegisterNetEvent('Medical:client:SendClientMessage', function(message)
    v:SendClientMessage(playerId, 230, 163, 163, message)
end)

local emsList = {}

RegisterNetEvent('Medical:client:UpdateEMSList', function(data)
    emsList = data
end)

RegisterNetEvent('Medical:client:HealingPlayer', function()
    SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId()))
    if LocalPlayer.state.invBusy then LocalPlayer.state.invBusy = false end
end)

RegisterNetEvent('Medical:client:LoadPatient', function(plate, data)
    LocalPlayer.state:set('LoadPatient', true, true)
    SetPedToRagdoll(PlayerPedId(), 0, 0, 0, 0, 0, 0)

    for i, v in pairs(ESX.Game.GetVehicles()) do
        if GetVehicleNumberPlateText(v) == plate then
            SetPedIntoVehicle(PlayerPedId(),v , data)
        end
    end
end)

RegisterNetEvent('Medical:client:DeadDeliverpt', function()
    TriggerServerEvent('esx_ambulancejob:payFine')
    TriggerServerEvent('InjurySystem:server:RemoveMoney', GetPlayerServerId(PlayerId()), 100)
    TriggerServerEvent('vBodydamages:server:RemoveData', GetPlayerServerId(PlayerId()))
    RemoveItemsAfterRPDeath()
    LocalPlayer.state:set('Hunger', 100, true)
    LocalPlayer.state:set('Thirst', 100, true)
    LocalPlayer.state:set('CanHelpUp', false, true)
    LocalPlayer.state:set('handCuff', false, true)
    SetEnableHandcuffs(PlayerPedId(), false)
end)

RegisterNetEvent('Medical:client:InjuredDeliverpt', function()
    DoScreenFadeOut(5000)
    RespawnPed(PlayerPedId(), vector3(353.016998, -580.594299, 43.281628), 247.5)
    FreezeEntityPosition(PlayerPedId(), true)
    while not IsScreenFadedOut() do
        Wait(50)
    end
    Wait(10000)
    TriggerServerEvent('InjurySystem:server:RemoveMoney', GetPlayerServerId(PlayerId()), 50)
    TriggerServerEvent('esx_ambulancejob:setDeathStatus', false)
    LocalPlayer.state:set('Hunger', 100, true)
    LocalPlayer.state:set('Thirst', 100, true)
    SetEntityHealth(ped, GetEntityMaxHealth(PlayerPedId()) - 50)
    ExecuteCommand('me đang được bác sĩ đưa lên giường và kiểm tra cơ thể.')
    Wait(3000)

    v:SendClientMessage(GetPlayerServerId(PlayerId()), 230, 163, 163, '~r~[EMS]~s~ Nhân vật bạn đã được các bác sĩ điều trị, bây giờ bạn có thể xuất viện.')
    v:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, '~s~(( Bạn đã phải trả ~r~$50~s~ tiền viện phí ))')
    Wait(1000)
    DoScreenFadeIn(5000)
    FreezeEntityPosition(PlayerPedId(), false)
    LocalPlayer.state:set('CanHelpUp', false, true)
    TriggerServerEvent('vBodydamages:server:RemoveData', GetPlayerServerId(PlayerId()))
    LocalPlayer.state:set('handCuff', false, true)
    SetEnableHandcuffs(PlayerPedId(), false)
end)

------------------ COMMANDS ------------------
----------------------------------------------

RegisterCommand('ems', function(source)
    local facName = 'Los Santos Fire Department'
    local playerCoords = GetEntityCoords(PlayerPedId())
    local zoneName    = zones[GetNameOfZone(playerCoords.x, playerCoords.y, playerCoords.z)]
    local streetName  = GetStreetNameFromHashKey(GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z))
    TriggerServerEvent('Medical:server:RequestEMS', facName, playerCoords, streetName, zoneName)
    v:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, '~g~[EMS Request]~s~ Bạn đã yêu cầu EMS. Bên phía Medic sẽ sớm xử lý yêu cầu của bạn, vui lòng chờ...')
end)

RegisterCommand('emslist', function(source)
    if LocalPlayer.state.factionCategory ~= 'medic' then return v:SendErrorMessage(playerId, 'Bạn ~r~không ở trong tổ chức~w~ liên quan đến ~r~Medical~w~.') end

    TriggerEvent('EMSList:client:OpenEMSList', emsList)
end)

RegisterCommand('loadpt', function(source, args)
    if LocalPlayer.state.factionCategory ~= 'medic' then return v:SendErrorMessage(playerId, 'Bạn ~r~không ở trong tổ chức~w~ liên quan đến ~r~Medical~w~.') end

    local targetId = ESX.Game.GetClosestPlayer(GetEntityCoords(PlayerPedId()))
    local vehicle = GetVehiclePedIsIn(PlayerPedId(), true)

    if targetId ~= -1 and vehicle then
        local target = GetPlayerServerId(targetId)
        if Player(target).state.isInjured == false and Player(target).state.isDead == false then return v:SendErrorMessage(playerId, 'Người này ~r~không bị~w~ thương nặng hoặc chưa chết.') end

        local targetPed = GetPlayerPed(targetId)
        for i = 1, 2 do
            local IsSeatFree = IsVehicleSeatFree(vehicle, i)
            if IsSeatFree then
                SetPedIntoVehicle(targetPed, vehicle, i)
                TriggerServerEvent('Medical:server:LoadPatient', target, GetVehicleNumberPlateText(vehicle), i)
            end
        end
    else
        return v:SendErrorMessage(playerId, 'Người này ~r~không tồn tại~w~ hoặc ~r~phương tiện sử dụng~w~ không phù hợp.')
    end
end)

local deliverptCoords = vector3(305.719, -1433.155, 29.851)

Citizen.CreateThread(function()
	while true do
        local Sleep = 10000
        local distance = #(deliverptCoords - GetEntityCoords(PlayerPedId()))
        if distance <= 30 then
            Sleep = 2000
            if distance <= 10 then
                Sleep = 5
                Draw3DText(deliverptCoords, 'Diem cap cuu')
            end
            DrawMarker(2, deliverptCoords, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.5, 0.5, 0.5, 230, 163, 163, 255, false, false, 2, true, false, false, false)
        end
        Citizen.Wait(Sleep)
	end
end)

RegisterCommand('deliverpt', function(source, args)
    if LocalPlayer.state.factionCategory ~= 'medic' then return v:SendErrorMessage(playerId, 'Bạn ~r~không ở trong tổ chức~w~ liên quan đến ~r~Medical~w~.') end

    if #(GetEntityCoords(PlayerPedId()) - deliverptCoords) > 5 then return v:SendErrorMessage(playerId, 'Bạn ~r~không ở gần địa điểm~w~ cấp cứu tại bệnh viện.') end

    -- local targetId = ESX.Game.GetClosestPlayer(GetEntityCoords(PlayerPedId()))
    local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
    
    if vehicle == 0 then return v:SendErrorMessage(playerId, 'Bạn ~r~không ngồi trên phương tiện~w~ nào cả.') end

    for i = 1, 6 do
        local targetId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(GetPedInVehicleSeat(vehicle, i)))

        if targetId ~= 0 then
            if Player(targetId).state.isInjured or Player(targetId).state.isDead then
                if Player(targetId).state.isDead then
                    TriggerServerEvent('Medical:server:DeadDeliverpt', targetId)
                end
                if Player(targetId).state.isInjured then
                    TriggerServerEvent('Medical:server:InjuredDeliverpt', targetId)
                end
            end
        end
    end
end)

RegisterCommand('socuu', function(source, args)
    if LocalPlayer.state.factionType ~= 'gov' then return v:SendErrorMessage(playerId, 'Bạn ~r~không ở trong tổ chức~w~ liên quan đến ~r~Government~w~.') end

    if exports.ox_inventory:GetItemCount('medkit') < 1 then return v:Notify(playerId, 6000, 'error', 'Bạn không có Medkit', 'Bạn cần có Medkit trong túi đồ để tiến hành sơ cứu.') end

    local input = lib.inputDialog('Dialog title', {
        {type = 'number', label = 'Player ID', description = 'Nhập ID của người chơi', icon = 'user'},
        {type = 'number', label = 'Chi phí', description = 'Nhập số tiền mà họ phải trả (Min: $50 - Max: $150)', icon = 'dollar', min = 50, max = 150},

    })

    if not input then return end

    for i, v in pairs(ESX.Game.GetPlayers()) do
        local id = GetPlayerServerId(v)
        if id == GetPlayerServerId(PlayerId()) then return end
        if id == input[1] then

            local Dead = Player(id).state.Dead
            if Dead and Dead.Status then return exports.core_function:Notify(playerId, 6000, 'error', 'Người này đã tử vong', '') end
            local anyCoords = GetEntityCoords(GetPlayerPed(v))
            if #(anyCoords - GetEntityCoords(PlayerPedId())) < 3 then
                ExecuteCommand(('me lấy một ít thuốc và đưa cho %s.'):format(Player(id).state.playerName))
                TriggerServerEvent('Medical:server:HealingPlayer', input)
            else
                exports.core_function:SendErrorMessage(playerId, 'Bạn ~r~không ở gần~w~ người này.')
            end
        end
    end
end)

local MedkitOnHand = false

AddEventHandler('ox_inventory:updateInventory', function(changes)
    local IsLoaded = ESX.IsPlayerLoaded()
    if IsLoaded then

        local count = exports.ox_inventory:GetItemCount('medkit')

        if count > 0 and not MedkitOnHand then
            MedkitOnHand = true
            ExecuteCommand('e medbag')
        elseif count == 0 and MedkitOnHand then
            ExecuteCommand('e c')
            MedkitOnHand = false
        end
    end
end)

function Draw2DText(string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.4, 0.4)
	SetTextColour(136, 175, 128, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)

	BeginTextCommandDisplayText("STRING")
	
    AddTextComponentSubstringPlayerName(string)
    EndTextCommandDisplayText(0.5, 0.75)
end

function Draw3DText(coords, text)
    SetTextColour(217, 103, 74, 255)
    SetTextScale(0.0, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()

end

local HospitalPoint = {
    {id = 1, coords = vector3(308.17, -595.48, 43.26)}
}

local HospitalRandom = {
    {
        {coords = vector3(364.617, -1403.313, 33.502), heading = 135.891},
        {coords = vector3(365.157, -1402.762, 33.502), heading = 135.891},
        {coords = vector3(367.707, -1404.925, 33.502), heading = 135.891},
        {coords = vector3(361.423, -1407.339, 33.502), heading = 135.891},
        {coords = vector3(370.097, -1407.054, 33.502), heading = 135.891},
        {coords = vector3(372.707, -1409.282, 33.502), heading = 135.891},
        {coords = vector3(369.180, -1413.791, 33.502), heading = 135.891},
    }    
}

local PlayerHospital = {
    id = nil,
    seconds = 45,
    price = 300,
}

SetPlayerToHospital = function(id)

    if exports.ox_inventory:GetItemCount('money') < PlayerHospital.price then
        return v:Notify(playerId, 6000, 'error', 'Không có đủ tiền', 'Bạn không có đủ tiền để tiến hành chăm sóc đặc biệt...')
    end

    local playerId = GetPlayerServerId(PlayerId())
    v:SendClientMessage(playerId, 230, 163, 163, 'Bạn đang được điều trị và chăm sóc đặc biệt trong 1 khoảng thời gian.')
    v:SendClientMessage(playerId, 230, 163, 163, ('Chi phí bạn phải trả là $%s cho bệnh viện này. Vui lòng chờ đợi...'):format(PlayerHospital.price))

    SetEntityHealth(PlayerPedId(), GetEntityMaxHealth(PlayerPedId()))
    LocalPlayer.state:set('Hunger', 50, true)
    LocalPlayer.state:set('Thirst', 50, true)

    local bedCoords, bedHeading = nil, nil

    for i = 1, #HospitalRandom[id] do
        local playerId, ped, coords = lib.getClosestPlayer(HospitalRandom[id][i].coords, 1.2, true)

        if not playerId then
            bedCoords = HospitalRandom[id][i].coords
            bedHeading = HospitalRandom[id][i].heading
            SetEntityCoords(PlayerPedId(), bedCoords.x, bedCoords.y, bedCoords.z)
            SetEntityHeading(PlayerPedId(), bedHeading)
            break
        end
    end
    
    local dict, anim = 'anim@gangops@morgue@table@', 'body_search'
    lib.requestAnimDict(dict, 500)
    TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, 8.0, -1, 0, 0, true, true, true)

    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent("Medical:server:RemoveCash", PlayerHospital.price)
    else TriggerServerEvent("Medical:server:RemoveCash", PlayerHospital.price)
    end

    PlayerHospital.id = true
    PlayerHospital.seconds = 45
    while PlayerHospital.id do
        if PlayerHospital.seconds > 0 then
            PlayerHospital.seconds -= 1
        else
            PlayerHospital.id = nil
            if GetConvar('fiveguard_enable', 'true') == 'true' then
                exports["fiveguard"]:ExecuteServerEvent("Medical:server:PlayerHospital")
            else TriggerServerEvent("Medical:server:PlayerHospital")
            end
        end
        if bedCoords then
            if #(bedCoords - GetEntityCoords(PlayerPedId())) > 3 then
                SetEntityCoords(PlayerPedId(), bedCoords.x, bedCoords.y, bedCoords.z)
                SetEntityHeading(PlayerPedId(), bedHeading)
                if not IsEntityPlayingAnim(PlayerPedId(), dict, anim, 1) then
                    TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, 8.0, -1, 0, 0, true, true, true)
                end
            end
        end
        Wait(1000)
    end
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        if PlayerHospital.id then
            Draw2DText(('~w~Thoi gian dieu tri cua ban con ~o~%s giây~w~.'):format(PlayerHospital.seconds))
            local dict, anim = 'anim@gangops@morgue@table@', 'body_search'
            if not IsEntityPlayingAnim(PlayerPedId(), dict, anim, 1) then
                TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, 8.0, -1, 0, 0, true, true, true)
            end
            Sleep = 5
        end
        Wait(Sleep)
    end
end)

-- ====== Hospital interaction via ox_target (IndicatorDot + SphereZone) ======
local HospitalTargets = {}  -- [i] = { dotId=..., zoneId=... }

local function cleanupHospitalTargets()
    for i, pair in pairs(HospitalTargets) do
        if pair then
            if pair.dotId  then pcall(function() exports.ox_target:RemoveIndicatorDot(pair.dotId) end) end
            if pair.zoneId then pcall(function() exports.ox_target:removeZone(pair.zoneId) end) end
            HospitalTargets[i] = nil
        end
    end
end

local function makeStableId(prefix, v3)
    return (("%s_%.2f_%.2f_%.2f"):format(prefix, v3.x, v3.y, v3.z)):gsub("%-","_")
end

local function createHospitalTargets()
    cleanupHospitalTargets()

    if not HospitalPoint then
        print("^1[Hospital]^7 HospitalPoint chưa được định nghĩa.")
        return
    end

    for i, data in pairs(HospitalPoint) do
        local coords = data.coords -- vector3
        local idBase = makeStableId("hospital", coords)

        -- DOT hiển thị
        pcall(function() exports.ox_target:RemoveIndicatorDot(idBase) end)
        exports.ox_target:AddIndicatorDot(idBase, coords, {
            distance = 3.0,
            zOffset  = 0.95, -- nâng dot cao hơn một chút
        })

        -- ZONE target
        local zoneId = exports.ox_target:addSphereZone({
            coords      = coords,
            radius      = 2.0,
            debug       = false,
            drawSprite  = false,
            showRadius  = false,
            zOffset     = 0.95,
            options     = {
                {
                    name     = idBase .. ":care",
                    icon     = "fa-solid fa-hospital",
                    label    = "[Hospital] Chăm sóc đặc biệt",
                    distance = 2.5,
                    onSelect = function()
                        -- Chặn khi đang chết
                        if LocalPlayer.state.isDead then return end

                        local price = (PlayerHospital and PlayerHospital.price) or 0
                        local alert = lib.alertDialog({
                            header   = 'Bạn có muốn chăm sóc đặc biệt?',
                            content  = ('Nhân vật của bạn sẽ được chăm sóc đặc biệt và điều trị.\n\n' ..
                                        'Thao tác này thay thế bác sĩ điều trị và sẽ tốn phí cao hơn.\n\n' ..
                                        'Chi phí: $%s\nMức độ phục hồi: Full Health'):format(tostring(price)),
                            centered = true,
                            cancel   = true,
                            labels   = { confirm = 'Đồng ý', cancel = 'Hủy bỏ' }
                        })
                        if alert == 'confirm' then
                            SetPlayerToHospital(data.id)
                        end
                    end
                }
            }
        })

        HospitalTargets[i] = { dotId = idBase, zoneId = zoneId }
    end
end

-- Tạo targets khi resource sẵn sàng
CreateThread(function()
    Wait(500)
    createHospitalTargets()
end)

-- Dọn khi resource stop
AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    cleanupHospitalTargets()
end)

