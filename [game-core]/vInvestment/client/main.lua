local vlib = exports.core_function

local Blips = {}

Citizen.CreateThread(function()
    if Config.Interaction == 'is_interaction' then
        if Until.Function.HasResource(Config.Interaction) then
            for i, v in pairs(Config.InvestData) do
                local iCoords = vec3(v.Coords.x, v.Coords.y, v.Coords.z)
                exports[Config.Interaction]:addInteractionCoords('Investment', iCoords, {
                    hideSquare = false,
                    checkVisibility = false,
                    showInVehicle = false,
                    distance = 5.0,
                    distanceText = 1.0,
                    offset = {
                        text = {x = 0.0, y = 0.0, z = 0.3},
                        target = {x = 0.0, y = 0.0, z = 0.0}
                    },
                    options = {
                        {
                            name = "InvestMenu",
                            label = "Đầu tư",
                            icon = 'fa-solid fa-dollar',
                            key = "E",
                            duration = 1000,
                            onSelect = function()
                                if Config.Permission then
                                    if exports.core_function:GetPlayerAdmin() < 5 then return exports.core_function:noAccess(5) end
                                end
                                InvestmentMenu()
                            end
                        },
                    },
                })
            end
        else
            Until.Function.Debug('[WARNING] Không thể tìm thấy Resource is_interaction...', true)
        end
    elseif Config.Interaction == '3dtext' then
        while true do
            local Sleep = 10000
            local pCoords = GetEntityCoords(PlayerPedId())
    
            for i, v in pairs(Config.InvestData) do
                local iCoords = vec3(v.Coords.x, v.Coords.y, v.Coords.z)
                local distance = #(iCoords - pCoords)
                if distance < 30 then
                    if distance < 5 then
                        Client.Function.Draw3DText(v.Name, iCoords)
                        if IsControlPressed(0, 38) then
                            InvestmentMenu()
                        end
                        Sleep = 3
                    end 
                    Sleep = 1000
                end
            end
            Citizen.Wait(Sleep or 1000)
        end
    end
    

    for i, v in pairs(Config.InvestData) do
        Blips[i] = AddBlipForCoord(vector3(v.Coords.x, v.Coords.y, v.Coords.z))
        SetBlipSprite(Blips[i], v.Blips.Icon)
        SetBlipDisplay(Blips[i], 4)
        SetBlipScale(Blips[i], 0.8)
        SetBlipColour(Blips[i], v.Blips.Color)
        SetBlipAsShortRange(Blips[i], true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString("Investment Services")
        EndTextCommandSetBlipName(Blips[i])
    end

end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if LocalPlayer.state.Investment then
            local data = LocalPlayer.state.Investment
            local time = data.time
            
            if time.sec < 60 then
                time.sec += 1
            else
                time.sec = 0
                time.min += 1
            end

            if time.min >= 60 then
                time.min = 0
                time.hours += 1
            end
            LocalPlayer.state:set('Investment', data, true)

            if LocalPlayer.state.isAFK then
                FinishInvestment(0, 'AFK')
                Wait(5000)
            end
            if time.hours >= data.hours then
                FinishInvestment(1, 'Hoàn thành')
                Wait(5000)
            end

        end
        Citizen.Wait(Sleep)
    end
end)

function SetPlayerInvesting(data)
    local playerId = GetPlayerServerId(PlayerId())
    LocalPlayer.state:set('Investment', {
        type = data.type,
        profit = data.profit,
        hours = data.hours,

        time = {sec = 0, min = 0, hours = 0}
    }, true)

    TriggerServerEvent('vInvestment:server:SendDiscordEmbed', 'yellow', ('%s tiến hành đầu tư %s'):format(LocalPlayer.state.playerName, data.type), ('Đã chi trả $%s'):format(Until.Function.FormatNumber(data.price)))

    TriggerNetEvent('vInvestment:server:RemoveItem', 'money', data.price)
    vlib:SendClientMessage(playerId, 255, 255, 255, ('~y~[Investment]~s~ Bạn đã tiến hành đầu tư loại ~y~%s~s~ và bây giờ ~r~bạn cần Online liên tục trong %s giờ~s~ để nhận được lợi nhuận.'):format(data.type, data.hours, Until.Function.FormatNumber(data.profit)))
    vlib:SendClientMessage(playerId, 255, 255, 255, '~s~(( Hãy sử dụng lệnh ~y~/my invest~s~ để kiểm tra thông tin đầu tư của bạn ))')

    if GetResourceState('vTutorial'):find("start") ~= nil and  not exports.vTutorial:CheckPlayerTask('kd9') then
        exports.vTutorial:SetPlayerTask('kd9', true)
        TriggerEvent('vTutorial:client:StartTutorial')
    end
end


function FinishInvestment(status, reason)
    local playerId = GetPlayerServerId(PlayerId())
    local data = LocalPlayer.state.Investment
    LocalPlayer.state:set('Investment', nil, true)

    if status == 1 then

        TriggerServerEvent('vInvestment:server:SendDiscordEmbed', 'green', ('%s đã hoàn thành đầu tư %s'):format(LocalPlayer.state.playerName, data.type), ('Hoàn thành và nhận được $%s'):format(Until.Function.FormatNumber(data.profit)))

        vlib:SendClientMessage(playerId, 255, 255, 255, ('~y~[Investment]~s~ Bạn đã ~g~hoàn thành~s~ yêu cầu của đầu tư ~y~%s~s~, bạn đã nhận được ~g~$%s~w~.'):format(data.type, Until.Function.FormatNumber(data.profit)))
        TriggerNetEvent('vInvestment:server:AddItem', 'money', data.profit, 0)

    elseif status == 0 then

        TriggerServerEvent('vInvestment:server:SendDiscordEmbed','red', ('%s không hoàn thành đầu tư %s (Reason: %s)'):format(LocalPlayer.state.playerName, data.type, reason or 'không xác định'))

        vlib:SendClientMessage(playerId, 255, 255, 255, ('~y~[Investment]~s~ Bạn đã ~r~thất bại~s~ trong việc hoàn thành yêu cầu của đầu tư ~y~%s~s~. Vì nhân vật bạn đã ~r~%s~s~.'):format(data.type, reason))
        reason = ('Không hoàn thành (%s)'):format(reason)
        
    end

    TriggerNetEvent('vInvestment:server:UpdateHistory', data, reason)
end

RegisterNetEvent('vInvestment:client:CheckPlayerInvestment', function()
    local data = LocalPlayer.state.Investment
    if not data then return Notify(6000, 'error', 'Bạn chưa tham gia bất kì khoản đầu tư nào.') end
    local playerId = GetPlayerServerId(PlayerId())
    vlib:SendClientMessage(playerId, 255, 255, 255, ('~y~[Investing]~s~ Loại: ~y~%s~s~ - Lợi nhuận: ~g~$%s~s~ - Yêu cầu ~y~%s giờ~s~ - (Đã Online được ~y~%s giờ~s~, ~y~%s phút~s~, ~y~%s giây~s~)'):format(data.type, Until.Function.FormatNumber(data.profit), data.hours, data.time.hours, data.time.min, data.time.sec))
end)

-- RegisterCommand('minvest', function(source)
--     local data = LocalPlayer.state.Investment

--     print(('Type: %s - Profit: $%s - Hours: %s - Metadata: %s'):format(data.type, Until.Function.FormatNumber(data.profit), data.hours, json.encode(data.time)))
-- end)

-- RegisterCommand('setinvest', function(source)
--     local data = LocalPlayer.state.Investment
--     local time = data.time

--     time.sec = 50
--     time.min = 59

--     LocalPlayer.state:set('Investment', data, true)
-- end)