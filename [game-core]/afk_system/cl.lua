local TimerCheckAFK = 600

local currentPosition = nil
local lastPosition = nil
local currentHeading   = nil
local lastHeading  = nil

local timer = TimerCheckAFK
local msec = 1000
local timeCount = 0

local playerTestAFK = false
local result = 0

function SetStateBag(boolen)
    LocalPlayer.state:set('isAFK', boolen, true)
    LocalPlayer.state:set('isAFK_Sec', 0, true)
    LocalPlayer.state:set('isAFK_Min', 0, true)
    if boolen then
        SetEntityCollision(PlayerPedId(), false)
        FreezeEntityPosition(PlayerPedId(), true)
        SetEntityInvincible(PlayerPedId(), true)
    else
        SetEntityCollision(PlayerPedId(), true)
        FreezeEntityPosition(PlayerPedId(), false)
        SetEntityInvincible(PlayerPedId(), false)
    end
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000   
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            local playerId = GetPlayerServerId(PlayerId())
            local playerPed = PlayerPedId()
            if playerPed then
                Sleep = 1000
                currentPosition = GetEntityCoords(playerPed, true)
                currentHeading = GetEntityHeading(playerPed)
                if currentPosition == lastPosition or currentHeading == lastHeading then
                    if not LocalPlayer.state.isAFK and not LocalPlayer.state.AdminRank and LocalPlayer.state.AdminRank ~= 5 then
                        if LocalPlayer.state.onClothingStore ~= 1 and LocalPlayer.state.onBarbershop ~= 1 and LocalPlayer.state.onAppearance ~= 1 then
                            if timer > 1 and not playerTestAFK then
                                timer = timer - 1
                            else
                                if not playerTestAFK then
                                    playerTestAFK = true
                                    SetPlayerAFK(playerId)
                                    timeCount = 20
                                else
                                    if timeCount > 0 then
                                        timeCount = timeCount - 1
                                    elseif playerTestAFK and timeCount == 0 then
                                        playerTestAFK = false
                                        result = 0
                                        SetStateBag(true)
                                    end
                                end
                            end
                        else
                            timer = TimerCheckAFK
                        end
                    end
                else
                    if timer < TimerCheckAFK then timer = TimerCheckAFK end
                    if LocalPlayer.state.isAFK or playerTestAFK then
                        turnOffAFK()
                    end
                end
                lastPosition = currentPosition
                lastHeading  = currentHeading
            end
        end
        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000   
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            if LocalPlayer.state.isAFK then
                Sleep = 1000
                local seconds = LocalPlayer.state.isAFK_Sec
                local minutes = LocalPlayer.state.isAFK_Min
                FreezeEntityPosition(PlayerPedId(), true)
                if seconds < 60 then
                    LocalPlayer.state:set('isAFK_Sec', seconds + 1, true)
                else 
                    LocalPlayer.state:set('isAFK_Min', minutes + 1, true)
                    LocalPlayer.state:set('isAFK_Sec', 0, true)
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function draw3dText(coords, text)
    SetTextColour(255, 255, 255, 255)
    SetTextScale(0.0, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(coords.x, coords.y, coords.z+0.2, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

function Draw2DText(content, font, x, y, align)
    SetTextJustification(align)
    SetTextFont(font)
    SetTextScale(0.4, 0.4)
    SetTextColour(255, 255, 255, 255)
    SetTextEntry("STRING")
    SetTextDropShadow(0, 0, 0, 0,255)
    SetTextDropShadow()
    SetTextEdge(4, 0, 0, 0, 255)
    SetTextOutline()
    AddTextComponentString(content)
    DrawText(x, y)
end


Citizen.CreateThread(function()
    while true do
        local Sleep = 10000   
        local IsLoaded = ESX.IsPlayerLoaded()
        if IsLoaded then
            Sleep = 1000
            if LocalPlayer.state.isAFK then
                Draw2DText('~w~Ban dang trong ~r~trang thai AFK~w~~n~Su dung ~y~/stopafk~w~ de tro lai IC.', 4, 0.448, 0.8, 1)
                Sleep = 5
            end

            for i, v in pairs(ESX.Game.GetPlayers()) do
                local serverId = GetPlayerServerId(v)
                if Player(serverId).state.isAFK then
                    if #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(GetPlayerPed(v))) < 10 then
                        coords = GetOffsetFromEntityInWorldCoords(GetPlayerPed(v), 0.0, 0.0, 1.05)
                        draw3dText(coords, '[TABBED]')
                        Sleep = 5
                    end
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

function SetPlayerAFK(source)
    local random_1 = math.random(1, 50)
    local random_2 = math.random(1, 50)
    result = random_1 + random_2
    exports['core_function']:SendClientMessage(source, 255, 255, 255, '~d~AFK System~s~: Phát hiện nhân vật bạn không hoạt động trong 1 thời gian ngắn.')
    exports['core_function']:SendClientMessage(source, 255, 255, 255, ('~d~AFK System~s~: ~d~%s~s~ + ~d~%s~s~ = ? - ~d~/noafk [đáp án]~s~ để chắc rằng bạn không AFK.'):format(random_1, random_2))
end

function turnOffAFK()
    timer = TimerCheckAFK
    timeCount = 20
    playerAFK = false
    playerTestAFK = false
    result = 0
    SetStateBag(false)
end

RegisterCommand('stopafk', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    if not LocalPlayer.state.isAFK then
        return exports['core_function']:SendClientMessage(playerId, 255, 255, 255, '~r~Warning~w~: Bạn ~r~không trong tình trạng~w~ AFK.')
    end
    turnOffAFK()
    exports['core_function']:SendClientMessage(playerId, 255, 255, 255, '~d~AFK System~s~: Alright, hệ thống xác nhận nhân vật bạn vẫn ~g~đang hoạt động~s~.')
end)

RegisterCommand('noafk', function(source, args)
    local playerId = GetPlayerServerId(PlayerId())
    if not playerTestAFK then
        return exports['core_function']:SendClientMessage(playerId, 255, 255, 255, '~r~Warning~w~: Bạn ~r~không trong tình trạng~w~ kiểm tra hoạt động.')
    end
    local pass = tonumber(args[1])

    if result == pass then
        timer = TimerCheckAFK
        exports['core_function']:SendClientMessage(playerId, 255, 255, 255, '~d~AFK System~s~: Alright, hệ thống xác nhận nhân vật bạn vẫn ~g~đang hoạt động~s~.')
        turnOffAFK()
    else
        exports['core_function']:SendClientMessage(playerId, 255, 255, 255, ('~d~AFK System~s~: Kết quả bạn nhập ~d~không chính xác~s~, trong ~d~%s giây nữa~s~ nhân vật bạn sẽ rơi vào trạng thái AFK.'):format(timeCount))
    end
end)

RegisterCommand('afk', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    if LocalPlayer.state.isAFK then
        return exports['core_function']:SendClientMessage(playerId, 255, 255, 255, '~r~Warning~w~: Nhân vật bạn đang ở trạng thái AFK.')
    end
    SetStateBag(true)
end)

RegisterCommand('isafk', function(source)
    local playerId = GetPlayerServerId(PlayerId())
    local playerCoords = GetEntityCoords(PlayerPedId())
    for _, i in ipairs(ESX.Game.GetPlayers()) do
        local serverId = GetPlayerServerId(i)
        if Player(serverId).state.isAFK then
            local targetCoords = GetEntityCoords(GetPlayerPed(i))
            local dist = #(playerCoords - targetCoords)

            if dist < 1.5 then
                if Player(serverId).state.isAFK_Min == 0 or Player(serverId).state.isAFK_Min == nil then
                    exports['core_function']:SendClientMessage(playerId, 255, 255, 255, ('~d~Player AFK~s~: Người chơi ~d~%s~s~ đã AFK được ~d~%s giay~s~.'):format(Player(serverId).state.playerName, Player(serverId).state.isAFK_Sec))
                else
                    exports['core_function']:SendClientMessage(playerId, 255, 255, 255, ('~d~Player AFK~s~: Người chơi ~d~%s~s~ đã AFK được ~d~%s phut %s giay~s~.'):format(Player(serverId).state.playerName, Player(serverId).state.isAFK_Min, Player(serverId).state.isAFK_Sec))
                end
            end
        end
    end
end)