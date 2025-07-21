local v = exports.core_function
local playerId = GetPlayerServerId(PlayerId())
local instructorPed = nil
local canDrive = false
local escorting = false

local DrivingTest = {
    coords = vector3(-271.042358, -692.814331, 34.276428),
    price  = 500,
    checkpoint = {
--        ID     |  MPH Limit  |   Freeze Mili. sec  |  Coords - X Y Z 
        {id = 1,    mph = 55,      freeze = 2000,       coords = vector3(-324.262573, -679.827820, 32.896160)},
        {id = 2,    mph = 55,      freeze = 0,          coords = vector3(-358.380798, -655.275208, 31.835340)},
        {id = 3,    mph = 55,      freeze = 2000,       coords = vector3(-430.305023, -655.024353, 30.854126)},
        {id = 4,    mph = 55,      freeze = 2000,       coords = vector3(-528.167236, -655.423218, 33.284836)},
        {id = 5,    mph = 55,      freeze = 2000,       coords = vector3(-503.320038, -817.230774, 30.487755)},
        {id = 6,    mph = 55,      freeze = 2000,       coords = vector3(-539.811035, -946.109985, 23.780706)},
        {id = 7,    mph = 55,      freeze = 2000,       coords = vector3(-618.447449, -954.600464, 21.493567)},
        {id = 8,    mph = 55,      freeze = 2000,       coords = vector3(-757.129944, -1098.868530, 10.669524)},
        {id = 9,    mph = 55,      freeze = 2000,       coords = vector3(-810.723389, -1024.867920, 13.198366)},
        {id = 10,   mph = 55,      freeze = 0,          coords = vector3(-956.479370, -837.359680, 15.597564)},
        {id = 12,   mph = 55,      freeze = 2000,       coords = vector3(-1062.397217, -774.891785, 19.338661)},
        {id = 13,   mph = 55,      freeze = 0,          coords = vector3(-1115.599243, -704.803467, 20.757015)},
        {id = 14,   mph = 80,      freeze = 0,          coords = vector3(-1001.182739, -608.399231, 18.237595)},
        {id = 15,   mph = 80,      freeze = 0,          coords = vector3(-634.882446, -542.921692, 25.251375)},
        {id = 16,   mph = 80,      freeze = 0,          coords = vector3(-415.714203, -853.695496, 38.813587)},
        {id = 17,   mph = 80,      freeze = 0,          coords = vector3(-421.362915, -978.640381, 37.074623)},
        {id = 18,   mph = 80,      freeze = 0,          coords = vector3(-131.285721, -1247.372559, 37.092545)},
        {id = 19,   mph = 55,      freeze = 0,          coords = vector3(37.529015, -1260.070068, 29.323915)},
        {id = 20,   mph = 55,      freeze = 2000,       coords = vector3(67.291924, -1181.747070, 29.341549)},
        {id = 21,   mph = 55,      freeze = 2000,       coords = vector3(65.662582, -1151.438354, 29.330957)},
        {id = 22,   mph = 55,      freeze = 2000,       coords = vector3(-8.202804, -952.639160, 29.413813)},
        {id = 23,   mph = 55,      freeze = 2000,       coords = vector3(-159.358856, -896.256409, 29.350971)},
        {id = 24,   mph = 55,      freeze = 0,          coords = vector3(-270.229156, -852.355469, 31.634111)},
        {id = 25,   mph = 55,      freeze = 0,          coords = vector3(-350.755371, -835.565430, 31.522324)},
        {id = 26,   mph = 55,      freeze = 0,          coords = vector3(-347.795929, -721.437927, 33.968346)},
        {id = 27,   mph = 55,      freeze = 0,          coords = vector3(-328.875977, -700.819275, 32.920895)},



    },
    message = {
        { id = 1, content = '~y~Tony:~s~ Quan sát kĩ hai bên đường rồi sau đó rẽ trái.', soundUrl = "https://files.catbox.moe/jovim1.mp3" },
        {id = 2,  content = '~y~Tony:~s~ Tiếp tục đi thẳng trên đường này và dừng ở ngã tư phía trước.', soundUrl = "https://audio.jukehost.co.uk/z2gkaDfqzsUzsT9YXUVIIm2GZNCjH3To"},
        {id = 3,  content = '~y~Tony:~s~ Bạn cần quan sát cẩn thận hai bên đường không có phương tiện hoặc chướng ngại vật nào ở ngã tư.', soundUrl = "https://audio.jukehost.co.uk/r1pFRWrvCt9O5pfcL03wHIzOg1mXc2Hj"},
        {id = 4,  content = '~y~Tony:~s~ Hãy dừng lại ở ngã tư và nhìn hai bên đường rồi rẽ trái.', soundUrl = "https://audio.jukehost.co.uk/NTw92K30aiY0VtnAeNmVsYHB7ePTdFcF"},
        {id = 5,  content = '~y~Tony:~s~ Hãy dừng lại ở ngã tư này, quan sát hai bên đường rồi đi thẳng.', soundUrl = "https://audio.jukehost.co.uk/HMhK0CryjasuUmlujJE3PBQoI93viCI7"},
        {id = 6,  content = '~y~Tony:~s~ Bây giờ bạn hãy rẽ phải về hướng Weazel News.', soundUrl = "https://audio.jukehost.co.uk/wUCldF0M63sPPdZAkpDwbtdOPKq0VrW7"},
        {id = 7,  content = '~y~Tony:~s~ Quan sát kĩ hai bên đường rồi từ từ rẽ trái.', soundUrl = "https://audio.jukehost.co.uk/zjF8M1ZTwTic8bxJa2stxwHwmNbTpBpA"},
        {id = 8,  content = '~y~Tony:~s~ Hãy đảm bảo rằng không có phương tiện hoặc chướng ngại vật nào ở phía trước của bạn rồi rẽ phải.', soundUrl = "https://audio.jukehost.co.uk/szjV55BJh2BxIw0y6VXD6aUIWubcwMNz"},
        {id = 9,  content = '~y~Tony:~s~ Dừng lại ở ngã tư và quan sát hai bên đường, sau đó đi thẳng.', soundUrl = "https://audio.jukehost.co.uk/RPD7s8goUiig8898vpqxsc7oHSCqksv1"},
        {id = 10, content = '~y~Tony:~s~ Tiếp tục đi thẳng và quan sát làn đường dành cho người đi bộ, hãy chạy dưới 20 MPH khi bạn đi qua làn đường này', soundUrl = "https://audio.jukehost.co.uk/pz0oq234BdDt1VcdAbUJdZBJUl4B0s5m"},
        {id = 11, content = '~y~Tony:~s~ Dừng lại tại ngã tư và quan sát hai bên đường, sau đó tiếp tục đi thẳng.', soundUrl = "https://audio.jukehost.co.uk/k8CqSPKhXAHMGqHiIwY36oxDaRp7RlbU"},
        {id = 12, content = '~y~Tony:~s~ Bắt đầu rẽ phải xuống đường cao tốc.', soundUrl = "https://audio.jukehost.co.uk/h4Tnc6zkJCFKtkMo6ELgEQJGSoABYkrI"},
        {id = 13, content = '~y~Tony:~s~ Khi di chuyển trên đường cao tốc, tốc độ tối đa không được vượt quá 80 MPH.', soundUrl = "https://audio.jukehost.co.uk/9qTubod6QFUpxWPi9tG9mid5OUBGcP3E"},
        {id = 14, content = '~y~Tony:~s~ Bây giờ, hãy di chuyển vào đường cao tốc bên phải của bạn.', soundUrl = "https://audio.jukehost.co.uk/T8DzWYLWN3oEne9o9huEtOWgLd85c1tZ"},
        {id = 15, content = nil},
        {id = 16, content = '~y~Tony:~s~ Hãy quan sát hai bên thật kĩ, sau đó rẽ lên cây cầu bên phải.', soundUrl = "https://audio.jukehost.co.uk/Py4d3fgvHRDxHSsbJuZQSXxdZqHm6HnN"},
        {id = 17, content = '~y~Tony:~s~ Bây giờ hãy chạy ra khỏi cao tốc và quan sát phương tiện khác khi chuyển làn.', soundUrl = "https://audio.jukehost.co.uk/kB5geJeLkqgKwJ9xQBHmXNJsUvN6DF9M"},
        {id = 18, content = '~y~Tony:~s~ Rẽ trái tại ngã tư này, tốc độ tối đa bây giờ là 55 MPH.', soundUrl = "https://audio.jukehost.co.uk/r8KdZTkpnk28HGAqBktQtXtkoWGgXX1e"},
        {id = 19, content = nil},
        {id = 20, content = nil},
        {id = 21, content = nil},
        {id = 22, content = nil},
        {id = 23, content = '~y~Tony:~s~ Chạy chậm khi đến ngã tư, sau đó chạy đến Garage phía trước.', soundUrl = "https://audio.jukehost.co.uk/IuMDB36MiGLBe1hV71R5aEZbCH9iwzND"},
        {id = 24, content = '~y~Tony:~s~ Rẽ phải vào trong Garage.', soundUrl = "https://audio.jukehost.co.uk/IaMUEDrzznmHLfBk0Ik6lh3HsolFgoMu"},
        {id = 25, content = '~y~Tony:~s~ Hãy chạy chậm lại, sau đó đổ vào bãi đậu xe phía trước.', soundUrl = "https://audio.jukehost.co.uk/TQnHmKsf5iXxGgOu3QScU2xEzLgJOKTC"},
        {id = 26, content = '~y~Tony:~s~ Ok, như vậy đã hoàn thành bài thi hãy chờ kết quả', soundUrl = "https://audio.jukehost.co.uk/DxqG0Ny6rtLZ2H3JGB1UvQOhm6EexVZh"},
        {id = 27, content = nil},
    }
}

local data = {
    vehicle = nil,
    point = 0,
    checkpoint = nil,
    score = 100,
}

local Keys = {
	["ESC"] = 322, ["F1"] = 288, ["F2"] = 289, ["F3"] = 170, ["F5"] = 166, ["F6"] = 167, ["F7"] = 168, ["F8"] = 169, ["F9"] = 56, ["F10"] = 57,
	["~"] = 243, ["1"] = 157, ["2"] = 158, ["3"] = 160, ["4"] = 164, ["5"] = 165, ["6"] = 159, ["7"] = 161, ["8"] = 162, ["9"] = 163, ["-"] = 84, ["="] = 83, ["BACKSPACE"] = 177,
	["TAB"] = 37, ["Q"] = 44, ["W"] = 32, ["E"] = 38, ["R"] = 45, ["T"] = 245, ["Y"] = 246, ["U"] = 303, ["P"] = 199, ["["] = 39, ["]"] = 40, ["ENTER"] = 18,
	["CAPS"] = 137, ["A"] = 34, ["S"] = 8, ["D"] = 9, ["F"] = 23, ["G"] = 47, ["H"] = 74, ["K"] = 311, ["L"] = 182,
	["LEFTSHIFT"] = 21, ["Z"] = 20, ["X"] = 73, ["C"] = 26, ["V"] = 0, ["B"] = 29, ["N"] = 249, ["M"] = 244, [","] = 82, ["."] = 81,
	["LEFTCTRL"] = 36, ["LEFTALT"] = 19, ["SPACE"] = 22, ["RIGHTCTRL"] = 70,
	["HOME"] = 213, ["PAGEUP"] = 10, ["PAGEDOWN"] = 11, ["DELETE"] = 178,
	["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
	["NENTER"] = 201, ["N4"] = 108, ["N5"] = 60, ["N6"] = 107, ["N+"] = 96, ["N-"] = 97, ["N7"] = 117, ["N8"] = 61, ["N9"] = 118
}

local notice = {
    seatbelt = true
}

local Client = {}

local Checkpoint = {
    Blips = nil,
    Coords = nil,
}

-- RegisterCommand('pos', function(source)
--     local location = GetEntityCoords(PlayerPedId()) .. GetEntityHeading(PlayerPedId())
--     TriggerServerEvent('DrivingTest:server:debug', location)
-- end)

function ClearVariable()
    -- Xoá checkpoint nếu còn tồn tại
    if data.checkpoint then
        DeleteCheckpoint(data.checkpoint)
        data.checkpoint = nil
    end

    -- Xoá blip nếu có
    if Checkpoint.Blips then
        RemoveBlip(Checkpoint.Blips)
        Checkpoint.Blips = nil
    end

    -- Reset dữ liệu
    data = {
        vehicle = nil,
        point = 0,
        checkpoint = nil,
        score = 100
    }

    notice = {
        seatbelt = true
    }

    Checkpoint = {
        Blips = nil,
        Coords = nil,
    }
end


function SetPlayerBlips(title, icon, colour, coords)
    if Checkpoint.Blips then
        RemoveBlip(Checkpoint.Blips)
    end
    Checkpoint.Coords = coords 
    Checkpoint.Blips = AddBlipForCoord(Checkpoint.Coords)
    SetBlipSprite(Checkpoint.Blips, icon)
    SetBlipDisplay(Checkpoint.Blips, 4)
    SetBlipScale(Checkpoint.Blips, 1.0)
    SetBlipColour(Checkpoint.Blips, colour)
    SetBlipAsShortRange(Checkpoint.Blips, true)
    SetBlipRoute(Checkpoint.Blips, true)
    SetBlipRouteColour(Checkpoint.Blips, colour)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(title)
    EndTextCommandSetBlipName(Checkpoint.Blips)
end

RegisterNetEvent("DrivingTest:client:PlayVoice", function(url)
    local xSound = exports.xsound
    local soundId = "drivingtest_voice"

    if xSound:soundExists(soundId) then
        xSound:Destroy(soundId)
    end

    xSound:PlayUrl(soundId, url, 0.3)
    xSound:Distance(soundId, 10.0)
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if Checkpoint.Blips ~= nil then
            local playerCoords = GetEntityCoords(PlayerPedId())
            local dist = #(Checkpoint.Coords - playerCoords)
            if dist < 10 then
                RemoveBlip(Checkpoint.Blips)
                Sleep = 0
            end
        end
        Wait(Sleep)
    end
end)

function draw3dText(coords, text)
    SetTextColour(255,255,255,255)
    SetTextScale(0.4, 0.3)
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

-- Create Blips --
Citizen.CreateThread(function()
    DrivingTestBlips = AddBlipForCoord(DrivingTest.coords)
    SetBlipSprite(DrivingTestBlips, 498)
    SetBlipDisplay(DrivingTestBlips, 4)
    SetBlipScale(DrivingTestBlips, 1.0)
    SetBlipColour(DrivingTestBlips, 0)
    SetBlipAsShortRange(DrivingTestBlips, true)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Driving School")
    EndTextCommandSetBlipName(DrivingTestBlips)
end)

-- Draw Marker & Draw3DText
Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        local playerCoords = GetEntityCoords(PlayerPedId())
        local dist = #(DrivingTest.coords - playerCoords)
        if dist < 10 then
            DrawMarker(1, DrivingTest.coords - vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 235, 207, 52, 255, false, false, 2, true, false, false, false)
            draw3dText(DrivingTest.coords, ('Bam~y~ E~w~ de dang ky thi bang lai~n~Loai: ~y~Driving License~n~~w~Phi dang ky: ~g~$%s'):format(DrivingTest.price))
            Sleep = 0
        end
        Wait(Sleep)
    end
end)

-- Keybind E
Citizen.CreateThread(function()
    while true do
        local Sleep = 100
        local playerCoords = GetEntityCoords(PlayerPedId())
        local dist = #(DrivingTest.coords - playerCoords)
        if dist < 10 then
            if dist < 2 then
                if IsControlPressed(0, Keys['E']) then
                    Client.DrivingTest()
                    Sleep = 2000
                end
            end
        end
        Wait(Sleep)
    end
end)

-- RegisterCommand('dtest', function()
--     Client.DrivingTest()
-- end)

function Client.DrivingTest()
    local playerCoords = GetEntityCoords(PlayerPedId())

    if exports.ox_inventory:GetItemCount('money') < DrivingTest.price then return v:SendErrorMessage(playerId,( 'Bạn ~r~không có đủ $%s~w~ để đăng ký thi bằng lái.'):format(DrivingTest.price)) end
    -- if exports.ox_inventory:GetItemCount('idcard') < 1 then return v:SendErrorMessage(playerId, 'Bạn ~r~cần có Identity Card~w~ mới có thể đăng ký thi bằng lái.') end
    if #(DrivingTest.coords - playerCoords) > 2 then return v:SendErrorMessage(playerId, 'Bạn ~r~cần phải ở địa điểm thi bằng lái~w~ để thực hiện lệnh này.') end
   
    if data.vehicle then return v:SendErrorMessage(playerId, 'Bạn ~r~đang trong quy trình~w~ thi bằng lái, hãy hoàn thành bài thi trước.') end

    Client.StartDrivingTest()
end

local vehicleSpawn = {
    {heading = 87.93, coords = vector3(-313.924103, -694.185486, 33.061443)},
    {heading = 87.59, coords = vector3(-313.907227, -697.912292, 33.031868)},
    {heading = 91.87, coords = vector3(-313.950439, -701.586609, 33.000546)},
    {heading = 87.29, coords = vector3(-318.240875, -705.673401, 32.951302)},
    {heading = 87.62, coords = vector3(-318.039886, -709.318787, 32.917065)},
}

function Client.StartDrivingTest()
    local playerId = GetPlayerServerId(PlayerId())
    ClearVariable()
    TriggerServerEvent('DrivingTest:server:ClearVehicle', playerId)

    Wait(100)

    local vehicleSpawned = false
    for i = 1, #vehicleSpawn do
        if ESX.Game.IsSpawnPointClear(vehicleSpawn[i].coords , 2.8) then
            vehicleSpawned = true
            ESX.Game.SpawnVehicle('blista', vehicleSpawn[i].coords, vehicleSpawn[i].heading, function(vehicle)

                ESX.Game.SetVehicleProperties(vehicle, {plate = 'DRVT' .. playerId})
                SetPlayerBlips('Driving Test - Checkpoint', 8, 7, vehicleSpawn[i].coords)
                Entity(vehicle).state:set('fuel', 100, true)
                data.vehicle = vehicle
                TriggerServerEvent('DrivingTest:server:FineMoney', playerId, DrivingTest.price)
                v:SendClientMessage(playerId, 255, 255, 255, '~y~Tony:~s~ Bạn ~g~đã đăng ký~w~ thi bằng lái, hãy đến ~p~điểm đánh dấu~w~ để lấy phương tiện thi.')

                SetVehicleDoorsLocked(vehicle, 1)
                Entity(vehicle).state:set('Locked', false, true)
                Entity(vehicle).state:set('PlayerVehicle', true, true)
                TriggerServerEvent('VehicleControl:server:SetPlayerKeys', playerId, 'DRVT' .. playerId)
                -- Spawn NPC hướng dẫn viên
                local model = GetHashKey("a_m_y_busicas_01")
                RequestModel(model)
                while not HasModelLoaded(model) do Wait(0) end

                local spawnPos = GetEntityCoords(PlayerPedId()) + vector3(1.5, 0.0, 0.0) -- đứng kế bên người chơi
                instructorPed = CreatePed(4, model, spawnPos.x, spawnPos.y, spawnPos.z, 0.0, false, true)
                SetEntityInvincible(instructorPed, true)
                SetBlockingOfNonTemporaryEvents(instructorPed, true)

                -- Gửi message + voice khi NPC xuất hiện
                v:SendClientMessage(playerId, 255, 255, 255, "~y~Tony:~s~ Hello bạn, tôi tên là Tony, người chấm thi bằng lái ở đây. Xe đậu sẵn ngoài kia rồi, đi theo tôi.")
                TriggerServerEvent("DrivingTest:server:PlayVoice", "https://audio.jukehost.co.uk/E8uj2XuzctGcl5lMAOCeB6deblfttmF7")

                -- NPC đi đến chỗ xe
                TaskGoToCoordAnyMeans(instructorPed, vehicleSpawn[i].coords.x, vehicleSpawn[i].coords.y, vehicleSpawn[i].coords.z, 1.0, 0, true, 1, 0.0)

                -- Người chơi bị ép đi theo NPC
                escorting = true
                FreezeEntityPosition(PlayerPedId(), false)
                TaskFollowToOffsetOfEntity(PlayerPedId(), instructorPed, 0.0, -1.0, 0.0, 1.0, -1, 3.0, true)

                -- Theo dõi khi NPC đến xe
                CreateThread(function()
                    while escorting do
                        local npcCoords = GetEntityCoords(instructorPed)
                        if #(npcCoords - GetEntityCoords(vehicle)) < 3.0 then
                            escorting = false

                            ClearPedTasks(instructorPed)
                            TaskEnterVehicle(instructorPed, vehicle, -1, 0, 1.0, 1, 0)

                            ClearPedTasks(PlayerPedId()) -- khôi phục player
                            Wait(3000)

                            v:SendClientMessage(playerId, 255, 255, 255, "~y~Tony:~s~ Tôi đã vào xe, bạn có thể lên xe và bắt đầu bài thi.")
                            TriggerServerEvent("DrivingTest:server:PlayVoice", "https://audio.jukehost.co.uk/5jNMpyF07OpUOenohoiRuqaSmzWIt7v3")
                            canDrive = true
                        end
                        Wait(500)
                    end
                end)
            end)
            break
        end
    end
    if not vehicleSpawned then
        return v:SendErrorMessage(playerId, 'Hiện tại nơi đậu phương tiện thi ~r~đã có các phương tiện khác đậu~w~, hãy thử lại sau vài giây...')
    end 
end

-- DrawMarker > Vehicle Testing - If player onfoot.
Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if data.vehicle then
            if GetVehiclePedIsIn(PlayerPedId(), false) == 0 then
                local playerCoords = GetEntityCoords(PlayerPedId())
                local vehicleCoords = GetEntityCoords(data.vehicle)
                local dist = #(vehicleCoords - playerCoords)
                if dist < 50 then
                    DrawMarker(0, vehicleCoords + vector(0.0,0.0,1.5), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 0.5, 0.5, 0.5, 105, 156, 81, 255, true, false, 2, true, false, false, false)
                    Sleep = 0
                end
            end
        end
        Wait(Sleep)
    end
end)

function Client.SetPlayerDrivingPoint()
    local point = DrivingTest.checkpoint

    local icon = 0
    if data.point == #DrivingTest.checkpoint-1 then
        icon = 4
    end
    if data.point < #DrivingTest.checkpoint then
        data.point = data.point + 1
        
        if data.point == #DrivingTest.checkpoint then
            data.checkpoint = CreateCheckpoint(icon,
                point[data.point].coords.x, point[data.point].coords.y, point[data.point].coords.z-1.0,
                0.0, 0.0, 0.0,
                5.0, 102, 128, 82, 180, 0)
        else
            data.checkpoint = CreateCheckpoint(icon,
                point[data.point].coords.x, point[data.point].coords.y, point[data.point].coords.z-1.0,
                point[data.point+1].coords.x, point[data.point+1].coords.y, point[data.point+1].coords.z-1.0,
                5.0, 102, 128, 82, 180, 0)
        end
        SetPlayerBlips(('Driving Test #%s'):format(data.point), 8, 7, point[data.point].coords) 
    else
        Client.SetPlayerCompleted()
    end
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 1
        if data.vehicle then
            if IsPedInVehicle(PlayerPedId(), data.vehicle, false) then
                if not canDrive then
                    TaskLeaveVehicle(PlayerPedId(), data.vehicle, 0)
                    v:SendClientMessage(playerId, 255, 0, 0, "~r~Hãy chờ hướng dẫn viên vào xe trước đã.")
                end
                if data.checkpoint then
                    local point = DrivingTest.checkpoint
                    local playerCoords = GetEntityCoords(PlayerPedId())
                    local pointCoords  = point[data.point].coords             
                    local dist = #(pointCoords - playerCoords)
                    
                    if dist < 2.5 then
                        if point[data.point].freeze > 0 then
                            FreezeEntityPosition(data.vehicle, true)
                            SetEntityInvincible(data.vehicle, true)

                            -- ⏱️ Phát nội dung ngay khi dừng
                            local message = DrivingTest.message[data.point]
                            if message and message.content then
                                v:SendClientMessage(playerId, 255, 255, 255, message.content)
                            end
                            if message and message.soundUrl then
                                TriggerServerEvent("DrivingTest:server:PlayVoice", message.soundUrl)
                            end

                            Wait(point[data.point].freeze)
                            FreezeEntityPosition(data.vehicle, false)
                            SetEntityInvincible(data.vehicle, false)
                        else
                            -- Nếu không freeze, vẫn phát voice/text
                            local message = DrivingTest.message[data.point]
                            if message and message.content then
                                v:SendClientMessage(playerId, 255, 255, 255, message.content)
                            end
                            if message and message.soundUrl then
                                TriggerServerEvent("DrivingTest:server:PlayVoice", message.soundUrl)
                            end
                        end

                        DeleteCheckpoint(data.checkpoint)
                        Client.SetPlayerDrivingPoint()
                    end
                else
                    if data.point == 0 and notice.seatbelt then
                        notice.seatbelt = false

                        v:SendClientMessage(playerId, 255, 255, 255, "~y~Tony:~s~ Trước khi mình bắt đầu, bạn nhớ cài dây an toàn trong lúc chạy, nhớ bật xi-nhan đúng hướng, dừng đúng vạch và đừng có vượt đèn đỏ.")
                        TriggerServerEvent("DrivingTest:server:PlayVoice", "https://audio.jukehost.co.uk/FCwF6N6zcX1ta7OH5UepdwFUeOj6oej6")

                        Wait(11000)

                        v:SendClientMessage(playerId, 255, 255, 255, "~y~Tony:~s~ Mọi thứ ổn rồi đó Bây giờ bạn bắt đầu bài thi, cứ thoải mái, tôi sẽ theo dõi từ đây.")
                        TriggerServerEvent("DrivingTest:server:PlayVoice", "https://audio.jukehost.co.uk/K67YKGPZkf2W0ZSgLInR8APG0PhXEy2B")

                        Wait(7000)

                        v:SendClientMessage(playerId, 255, 255, 255, '~y~Tony:~s~ Trước khi bắt đầu bài thi, tôi muốn bạn phải nắm rõ một số thứ.')
                        v:SendClientMessage(playerId, 255, 255, 255, '~y~1.~s~ Tốc độ được phép chạy tối đa trong thành phố là ~y~55 MPH~s~.')
                        v:SendClientMessage(playerId, 255, 255, 255, '~y~2.~s~ Đối với đường cao tốc, tốc độ tối đa là ~y~80 MPH~s~.')
                        v:SendClientMessage(playerId, 255, 255, 255, '~y~3.~s~ Ngoài thành phố, tốc độ tối đa sẽ là ~y~60 MPH~s~.')
                        -- v:SendClientMessage(playerId, 255, 255, 255, '~s~---------------------------------------------------------------------------')
                        -- v:SendClientMessage(playerId, 255, 255, 255, '~y~Tony:~s~ Hãy thắt dây an toàn để tiếp tục.')
                        -- v:SendClientMessage(playerId, 255, 255, 255, '~s~(( Gợi ý - Bấm ~w~phím B~s~ hoặc sử dụng lệnh ~w~/seatbelt~s~, ~w~/sb~s~ ))')
                    end

                    if exports.vehicleSeatbelt:GetPlayerSeatbelt() then
                        if data.point == 0 then
                            -- v:SendClientMessage(playerId, 255, 255, 255, '~y~Tony:~s~ Hãy khởi động xe và đi theo tuyến đường từ hệ thống.')
                            -- v:SendClientMessage(playerId, 255, 255, 255, '~s~(( Sử dụng ~w~/engine~s~ hoặc ~w~phím Mũi tên lên~s~ để khởi động xe ))')
                        end
                        Client.SetPlayerDrivingPoint() 
                    end
                end
            end
        end
        Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 100
        if data.vehicle then
            if IsPedInVehicle(PlayerPedId(), data.vehicle, false) then
                local vehicleId = GetVehiclePedIsIn(PlayerPedId(), false)
                MPH = GetEntitySpeed(vehicleId)
                if ShouldUseMetricMeasurements() then MPH = MPH*3.6
                else MPH = MPH*2.23694 end

                local point = DrivingTest.checkpoint
                for i = 1, #point do
                    if point[i].id == data.point then
                        local vehicleSpeed = ("%.1d"):format(math.ceil(MPH))
                        local maxSpeed = point[i].mph
                        if tonumber(vehicleSpeed) > tonumber(maxSpeed) then
                            if data.score >= 5 then
                                data.score = data.score - 5
                                if data.score < 75 then
                                    Client.FailAndReturnVehicle()
                                    return
                                end
                                PlaySoundFrontend(-1, 'Beep_Red', 'DLC_HEIST_HACKING_SNAKE_SOUNDS')
                                Wait(300)
                                PlaySoundFrontend(-1, 'Beep_Red', 'DLC_HEIST_HACKING_SNAKE_SOUNDS')
                                Wait(300)
                                PlaySoundFrontend(-1, 'Beep_Red', 'DLC_HEIST_HACKING_SNAKE_SOUNDS')
                                Sleep = 1000
                            end
                        end
                    end
                end
            end
        end
        Wait(Sleep)
    end
end)

function Client.SetPlayerCompleted()
    local playerId = GetPlayerServerId(PlayerId())
    v:SendClientMessage(playerId, 255, 255, 255, '~y~Tony:~s~ Tốt lắm, như vậy đã hoàn thành bài thi. Hãy chờ kết quả trong vài giây...')
    isPassed = false
    vehicleDamaged = false
    for i, v in pairs(ESX.Game.GetVehicles()) do
        if string.find(GetVehicleNumberPlateText(v), ('DRVT%s'):format(playerId)) then
            if GetVehicleBodyHealth(v) == 1000.0 then
                isPassed = true
            else
                vehicleDamaged = true
            end
            break
        end
    end

    if data.score < 75 then
        isPassed = false
    end

    Wait(10000)

    if isPassed then
        TriggerServerEvent('DrivingTest:GiveGiayChungNhan', LocalPlayer.state.playerName)
        v:SendClientMessage(playerId, 255, 255, 255, ('~y~Tony:~s~ Congrats! Bạn đã ~g~Pass~s~ phần thi bằng lái với mức điểm ~g~%s~s~.'):format(data.score))
        
        if GetResourceState('vTutorial'):find("start") ~= nil and not exports.vTutorial:CheckPlayerTask('kd4') then
            exports.vTutorial:SetPlayerTask('kd4', true)
            TriggerEvent('vTutorial:client:StartTutorial')
        end
    else
        if vehicleDamaged then
            v:SendClientMessage(playerId, 255, 255, 255, ('~y~Tony:~s~ Oh no! Bạn đã ~r~Fail~s~ trong phần thi bằng lái lần này, vì phương tiện bị hư hại.'):format(data.score))
        else
            v:SendClientMessage(playerId, 255, 255, 255, ('~y~Tony:~s~ Oh no! Bạn đã ~r~Fail~s~ trong phần thi bằng lái lần này, số điểm của bạn là ~r~%s~s~.'):format(data.score))
        end
    end
    if DoesEntityExist(instructorPed) then
        DeleteEntity(instructorPed)
    end
    ClearVariable()
    TriggerEvent('VehicleControl:client:RemoveKey', 'DRVT' .. playerId)
    TriggerServerEvent('DrivingTest:server:ClearVehicle', playerId)

end

CreateThread(function()
    while true do
        local Sleep = 5000
        if escorting then
            DisableControlAction(0, 30, true)  -- Di chuyển trái/phải
            DisableControlAction(0, 31, true)  -- Tiến/lùi
            DisableControlAction(0, 21, true)  -- Chạy nhanh (Shift)
            DisableControlAction(0, 22, true)  -- Nhảy (Space)
            DisableControlAction(0, 24, true)  -- Tấn công (chuột trái)
            DisableControlAction(0, 25, true)  -- Ngắm (chuột phải)
            DisableControlAction(0, 75, true)  -- Thoát khỏi xe (F)
            DisableControlAction(0, 44, true)  -- Cover
            DisableControlAction(0, 23, true)  -- Vào xe
            DisableControlAction(0, 289, true) -- F2
            DisableControlAction(0, 170, true) -- F3
            DisableControlAction(0, 167, true) -- F6
            Sleep = 1
        end
        Wait(Sleep)
    end
end)

function Client.FailAndReturnVehicle()
    local playerPed = PlayerPedId()
    local vehicle = data.vehicle
    if not vehicle or not DoesEntityExist(instructorPed) then return end

    -- 🚫 Tắt máy và dừng xe ngay lập tức
    SetVehicleEngineOn(vehicle, false, true, true)
    SetVehicleUndriveable(vehicle, true)
    FreezeEntityPosition(vehicle, true)

    -- 🧑‍🏫 Bảo đảm NPC ra khỏi xe (nếu đang trong)
    ClearPedTasksImmediately(instructorPed)
    TaskLeaveVehicle(instructorPed, vehicle, 256)
    Wait(500)

    -- 👤 Đưa người chơi vào ghế phụ
    TaskWarpPedIntoVehicle(playerPed, vehicle, 0)
    Wait(200)

    -- 🔄 Mở lại máy cho NPC
    SetVehicleEngineOn(vehicle, true, true, false)
    SetVehicleUndriveable(vehicle, false)
    FreezeEntityPosition(vehicle, false)

    -- 🧑‍🏫 Cho NPC vào ghế lái
    TaskEnterVehicle(instructorPed, vehicle, -1, -1, 1.0, 1, 0)
    Wait(1500)

    v:SendClientMessage(playerId, 255, 255, 255, "~y~Tony:~s~ Bạn đã vi phạm quá nhiều lỗi trong lúc thi. Bạn có thể thử lại sau. Bây giờ tôi sẽ lái xe về lại điểm thi.")
    TriggerServerEvent("DrivingTest:server:PlayVoice", "https://audio.jukehost.co.uk/4dBl7YWKlURdhUYejvvBFEQc37YrzFor")

    -- 🚗 NPC lái về điểm bắt đầu an toàn hơn
    TaskVehicleDriveToCoordLongrange(instructorPed, vehicle, vector3(-313.924, -694.185, 33.061), 12.0, 447, 3.0)

    -- ❌ Chặn điều khiển người chơi
    CreateThread(function()
        local returning = true
        while returning do
            -- Vẫn cho xoay camera bằng chuột (Look Left/Right: 1, Look Up/Down: 2)
            for i = 0, 359 do
                if i ~= 1 and i ~= 2 then
                    DisableControlAction(0, i, true)
                end
            end

            local npcPos = GetEntityCoords(instructorPed)
            if #(npcPos - vector3(-313.924, -694.185, 33.061)) < 5.0 then
                returning = false
            end
            Wait(0)
        end

                -- 🧍‍♂️ Đẩy người chơi ra khỏi xe trước
        TaskLeaveVehicle(PlayerPedId(), vehicle, 0)
        Wait(1500)

        -- 🧑‍🏫 NPC rời khỏi xe
        ClearPedTasks(instructorPed)
        TaskLeaveVehicle(instructorPed, vehicle, 0)
        Wait(1500)

        -- 🧹 Xoá xe và NPC
        DeleteEntity(vehicle)
        DeleteEntity(instructorPed)

        v:SendClientMessage(playerId, 255, 0, 0, "~r~Bạn đã mắc quá nhiều lỗi. Bài thi kết thúc và phương tiện đã được trả về.")
        ClearVariable()
    end)
end

-- Ngăn điều khiển nếu chưa thắt dây an toàn
CreateThread(function()
    local lastWarning = 0
    while true do
        local Sleep = 10000
        if data.vehicle and IsPedInVehicle(PlayerPedId(), data.vehicle, false) and not exports.vehicleSeatbelt:GetPlayerSeatbelt() then
            -- Chặn điều khiển xe
            DisableControlAction(0, 32, true) -- W
            DisableControlAction(0, 33, true) -- S
            DisableControlAction(0, 34, true) -- A
            DisableControlAction(0, 35, true) -- D
            DisableControlAction(0, 71, true) -- Xe đi tới
            DisableControlAction(0, 72, true) -- Xe lùi lại
            DisableControlAction(0, 59, true) -- Điều khiển xe trái
            DisableControlAction(0, 60, true) -- Điều khiển xe phải

            -- Gửi cảnh báo mỗi 3 giây để tránh spam
            if GetGameTimer() - lastWarning > 10000 then
                v:SendClientMessage(playerId, 255, 0, 0, "~r~Hãy thắt dây an toàn (phím B hoặc /seatbelt) để điều khiển xe.")
                lastWarning = GetGameTimer()
            end
            Sleep = 2
        end
        Wait(Sleep)
    end
end)


-- Citizen.CreateThread(function()
--     for i, v in pairs(ESX.Game.GetVehicles()) do
--         if string.find(GetVehicleNumberPlateText(v), ('DRVT%s'):format(playerId)) then
--             print(GetVehicleBodyHealth(v) == 1000.0)
--         end
--     end
-- end)