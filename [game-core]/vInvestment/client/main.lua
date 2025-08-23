local vlib = exports.core_function

local Blips = {}

Citizen.CreateThread(function()
    -- helper tạo ID ổn định theo toạ độ
    local function makeId(prefix, v)
        local x, y, z = v.Coords.x, v.Coords.y, v.Coords.z
        return (("%s_%.2f_%.2f_%.2f"):format(prefix, x, y, z)):gsub("%-","_")
    end

    -- ====== OX_TARGET: tạo dot + zone cho từng điểm đầu tư ======
    for _, v in pairs(Config.InvestData) do
        local iCoords = vector3(v.Coords.x, v.Coords.y, v.Coords.z)
        local baseId  = makeId("invest", v)          -- ví dụ: invest_123.45_-456.78_12.34 -> invest_123.45__456.78_12.34
        local dotId   = baseId .. ":dot"
        local optName = baseId .. ":open"

        -- Dot hiển thị
        exports.ox_target:RemoveIndicatorDot(dotId)
        exports.ox_target:AddIndicatorDot(dotId, iCoords, {
            distance = 3.0,
            zOffset  = 0.6,
        })

        -- Zone để eye bám và mở menu
        exports.ox_target:addSphereZone({
            coords      = iCoords,
            radius      = 2.0,
            debug       = false,
            drawSprite  = false,
            showRadius  = false,
            zOffset     = 0.6,
            options     = {
                {
                    name     = optName,
                    icon     = "fa-solid fa-chart-line",
                    label    = v.Name and ("Đầu tư - " .. v.Name) or "Đầu tư",
                    distance = 2.5,
                    onSelect = function()
                        if Config.Permission then
                            if exports.core_function:GetPlayerAdmin() < 5 then
                                return exports.core_function:noAccess(5)
                            end
                        end
                        InvestmentMenu()
                    end
                }
            }
        })
    end

    -- ====== Blips giữ nguyên ======
    for _, v in pairs(Config.InvestData) do
        local b = AddBlipForCoord(vector3(v.Coords.x, v.Coords.y, v.Coords.z))
        SetBlipSprite(b, v.Blips.Icon)
        SetBlipDisplay(b, 4)
        SetBlipScale(b, 0.8)
        SetBlipColour(b, v.Blips.Color)
        SetBlipAsShortRange(b, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('<font face="Roboto">Đầu Tư</font>')
        EndTextCommandSetBlipName(b)
        Blips[#Blips+1] = b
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