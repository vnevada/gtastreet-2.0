local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

ResetTutorial = function()
    LocalPlayer.state:set('Tutorial', 1, true)
    lib.callback.await('vTutorial:callback:ResetTutorial', source)
end

local TutorialBlip
CreateBlip = function(Coords)
    if TutorialBlip then
        RemoveBlip(TutorialBlip)
    end
    TutorialBlip = AddBlipForCoord(Coords)
    SetBlipSprite(TutorialBlip, 1)
    SetBlipDisplay(TutorialBlip, 4)
    SetBlipScale(TutorialBlip, 1.2)
    SetBlipColour(TutorialBlip, 1)
    SetBlipAsShortRange(TutorialBlip, true)
    SetBlipRoute(TutorialBlip, true)
    SetBlipRouteColour(TutorialBlip, 1)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Tutorial Point")
    EndTextCommandSetBlipName(TutorialBlip)
end

ClearBlip = function()
    if TutorialBlip then
        RemoveBlip(TutorialBlip)
    end
end

StartTutorial = function(UpdateTutorial)
    print(UpdateTutorial)
    if UpdateTutorial then
        lib.callback.await('vTutorial:callback:UpdatePlayerTutorial', source)
    end

    local results = lib.callback.await('vTutorial:callback:GetPlayerTutorial', source)

    local count = 0
    while not results do
        if count > 5 then
            return false 
        end
        count += 1
        results = lib.callback.await('vTutorial:callback:GetPlayerTutorial', source)
        Wait(300)
    end

    if results.tutorial == 1 then
        LocalPlayer.state:set('Tutorial', 1, true)

        Notify(20000, 'hint', 'Tutorial #1', 'Hãy tiến hành thuê 1 chiếc xe bãi đậu của khu phức hợp...')
        vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Tutorial #1]~s~ Hãy tiến hành đến ~y~bãi đậu xe khu phức hợp~s~ để thuê 1 chiếc xe bất kỳ.')

        local Coords = vector3(-490.045, -619.438, 31.174)
        CreateBlip(Coords)

        while true do
            local Sleep = 5000
            local pCoords = GetEntityCoords(PlayerPedId())
            local dist = #(pCoords - Coords)
            if dist < 100 then
                if dist < 10 then
                    RemoveBlip(TutorialBlip)
                    Notify(20000, 'info', 'Hướng dẫn tiếp theo', 'Hãy chọn bất kỳ một phương tiện và thuê chúng.')
                    vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Tutorial #1]~s~ Hãy chọn phương tiện, đến gần và bấm ~y~[Enter]~s~ để tiến hành thuê và sử dụng chúng.')
                    break
                end
                DrawMarker(1, Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 10.0, 10.0, 60.0, 222, 0, 0, 150, false, false, 2, true, false, false, false)
            
                Sleep = 5
            end
            Citizen.Wait(Sleep)
        end
    elseif results.tutorial == 2 then
        LocalPlayer.state:set('Tutorial', 2, true)

        Notify(20000, 'hint', 'Tutorial #2', 'Hãy di chuyển theo điểm đánh dấu trên bản đồ để đến Los Santos Hall và đăng ký ID Card.')
        vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Tutorial #2]~s~ Lấy phương tiện ra và di chuyển đến ~y~nơi đăng ký ID Card~s~.')

        local Coords = vector3(-544.013, -206.102, 37.978)
        CreateBlip(Coords)

        while true do
            local Sleep = 5000
            local pCoords = GetEntityCoords(PlayerPedId())
            local dist = #(pCoords - Coords)
            if dist < 20 then
                if dist < 3 then
                    RemoveBlip(TutorialBlip)
                    break
                end
                DrawMarker(1, Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 3.0, 3.0, 3.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                Sleep = 5
            end
            Citizen.Wait(Sleep)
        end
    elseif results.tutorial == 3 then
        LocalPlayer.state:set('Tutorial', 3, true)

        Notify(20000, 'hint', 'Tutorial #3', 'Hãy di chuyển theo điểm đánh dấu trên bản đồ để đến Driving School để thi bằng lái.')
        vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Tutorial #3]~s~ Hãy di chuyển đến ~y~Driving School~s~ để tiến hành thi bằng lái.')

        local Coords = vector3(-267.864, -689.523, 33.471)
        CreateBlip(Coords)

        while true do
            local Sleep = 5000
            local pCoords = GetEntityCoords(PlayerPedId())
            local dist = #(pCoords - Coords)
            if dist < 20 then
                if dist < 3 then
                    RemoveBlip(TutorialBlip)
                    break
                end
                DrawMarker(1, Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 3.0, 3.0, 3.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                Sleep = 5
            end
            Citizen.Wait(Sleep)
        end
    elseif results.tutorial == 4 then
        LocalPlayer.state:set('Tutorial', 4, true)

        Notify(20000, 'hint', 'Tutorial #4', 'Hãy di chuyển theo điểm đánh dấu trên bản đồ để đến địa điểm công việc Go Postal.')
        vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Tutorial #4]~s~ Hãy di chuyển đến địa điểm ~y~Go Postal~s~.')

        local Coords = vector3(-233.406, -861.249, 30.271)
        CreateBlip(Coords)

        while true do
            local Sleep = 5000
            local pCoords = GetEntityCoords(PlayerPedId())
            local dist = #(pCoords - Coords)
            if dist < 20 then
                if dist < 5 then
                    local alert = lib.alertDialog({
                        header = 'Giới thiêu về Go Postal',
                        content = 'Đây là công việc đi giao bưu kiện theo khu vực bất kỳ trong thành phố.  \n Công việc sẽ được chia làm 2 công đoạn: \n\n 1. Lấy bưu kiện. \n 2. Giao bưu kiện. \n\n Công việc này hiện tại chỉ có thể làm 1 mình (Single).',
                        centered = true,
                        cancel = false,
                        labels = {
                            confirm = 'Okay!',
                            cancel  = ''
                        }
                    })
                    if alert then
                        RemoveBlip(TutorialBlip)
                        StartTutorial(true)
                    end
                    break
                end
                DrawMarker(1, Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 5.0, 5.0, 5.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                Sleep = 5
            end
            Citizen.Wait(Sleep)
        end
    elseif results.tutorial == 5 then
        LocalPlayer.state:set('Tutorial', 5, true)

        Notify(20000, 'hint', 'Tutorial #5', 'Hãy di chuyển theo điểm đánh dấu trên bản đồ để đến địa điểm công việc Garbage Collector.')
        vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Tutorial #5]~s~ Hãy di chuyển đến địa điểm ~y~Garbage Collector~s~.')

        local Coords = vector3(-301.271, -1523.620, 27.768)
        CreateBlip(Coords)

        while true do
            local Sleep = 5000
            local pCoords = GetEntityCoords(PlayerPedId())
            local dist = #(pCoords - Coords)
            if dist < 20 then
                if dist < 5 then
                    local alert = lib.alertDialog({
                        header = 'Giới thiêu về Garbage Collector',
                        content = 'Đây là công việc dọn rác trong thành phố.  \n Công việc sẽ được chia làm 3 công đoạn: \n\n 1. Gom rác. \n 2. Phân loại rác. \n 3. Xử lý rác và nhận thưởng. \n\n Công việc này có thể làm nhóm và tối đa là 4 người (Group).',
                        centered = true,
                        cancel = false,
                        labels = {
                            confirm = 'Okay!',
                            cancel  = ''
                        }
                    })
                    if alert then
                        RemoveBlip(TutorialBlip)
                        StartTutorial(true)
                    end
                    break
                end
                DrawMarker(1, Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 5.0, 5.0, 5.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                Sleep = 5
            end
            Citizen.Wait(Sleep)
        end
    elseif results.tutorial == 6 then
        LocalPlayer.state:set('Tutorial', 6, true)

        Notify(20000, 'hint', 'Tutorial #6', 'Hãy di chuyển theo điểm đánh dấu trên bản đồ để đến địa điểm công việc Trucker.')
        vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Tutorial #6]~s~ Hãy di chuyển đến địa điểm ~y~Trucker~s~.')

        local Coords = vector3(763.127, -2991.047, 5.822)
        CreateBlip(Coords)

        while true do
            local Sleep = 5000
            local pCoords = GetEntityCoords(PlayerPedId())
            local dist = #(pCoords - Coords)
            if dist < 20 then
                if dist < 5 then
                    local alert = lib.alertDialog({
                        header = 'Giới thiêu về Trucker',
                        content = 'Đây là công việc vận chuyển hàng hóa, cũng là công việc chính trong thành phố.  \n Công việc sẽ được chia làm 3 công đoạn: \n\n 1. Lựa chọn điểm thu bán và điểm thu mua. \n 2. Đến điểm bán để lấy hằng. \n 3. Giao đến điểm thu mua và nhận tiền. \n\n Hiện tại công việc này chỉ có thể làm 1 mình (Single).',
                        centered = true,
                        cancel = false,
                        labels = {
                            confirm = 'Okay!',
                            cancel  = ''
                        }
                    })
                    if alert then
                        RemoveBlip(TutorialBlip)
                        StartTutorial(true)
                    end
                    break
                end
                DrawMarker(1, Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 5.0, 5.0, 5.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                Sleep = 5
            end
            Citizen.Wait(Sleep)
        end

    elseif results.tutorial == 7 then
        LocalPlayer.state:set('Tutorial', 7, true)

        Notify(20000, 'hint', 'Tutorial #8', 'Hãy di chuyển theo điểm đánh dấu trên bản đồ để đến cửa hàng tiện lợi và mua bất kỳ một món đồ.')
        vlib:SendClientMessage(playerId, 255, 255, 255, '~y~[Tutorial #8]~s~ Hãy di chuyển đến ~y~24/7~s~ và ~y~mua bất kỳ một món đồ~s~.')

        local Coords = vector3(29.072, -1350.008, 29.314)
        CreateBlip(Coords)

        while true do
            local Sleep = 5000
            local pCoords = GetEntityCoords(PlayerPedId())
            local dist = #(pCoords - Coords)
            if dist < 20 then
                if dist < 5 then
                    RemoveBlip(TutorialBlip)
                    break
                end
                DrawMarker(1, Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 3.0, 3.0, 3.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
                Sleep = 5
            end
            Citizen.Wait(Sleep)
        end
    elseif results.tutorial == 8 then
        LocalPlayer.state:set('Tutorial', nil, true)
        lib.callback.await('vTutorial:callback:SetPlayerTutorial', source, 0)
        v:SendClientMessage(playerId, 255, 255, 255, '~y~[Complete Tutorial]~s~ Hãy ~g~bắt đầu~s~ phát triển cốt truyện của nhân vật bạn từ bây giờ. Good luck!')
        Notify(15000, 'success', 'Complete Tutorial', 'Chúc mừng bạn! Bạn đã hoàn thành bài hướng dẫn cơ bản tại GTA:Street.')
    end
end