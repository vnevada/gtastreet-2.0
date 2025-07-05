local vlib = exports.core_function
local playerId = GetPlayerServerId(PlayerId())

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

local Tasks = {
    ['kd1'] = {
        Coords = vector3(-490.045, -619.438, 31.174),
        MessageHint = {
            '~y~[Tutorial]~s~ Hãy đến vị trí được đánh dấu để thuê phương tiện.',
            '~y~[Tutorial]~s~ Bạn hãy ngồi lên 1 phương tiện đang được cho thuê, để tiến hành thuê phương tiện.'
        }
    },
    ['kd2'] = {
        Coords = vector3(-490.045, -619.438, 31.174),
        MessageHint = {
            '~y~[Tutorial]~s~ Hãy đến 1 cửa hàng tiện lợi hoặc siêu thị để mua vật phẩm.',
            '~y~[Tutorial]~s~ Hãy đi vào trong cửa hàng để tiến hành mua 1 vật phẩm bất kỳ.'
        }
    },
    ['kd3'] = {
        Coords = vector3(-490.045, -619.438, 31.174),
        MessageHint = {
            '~y~[Tutorial]~s~ Đến Mission Row Police Station để tiến hành đăng ký ID Card.',
            '~y~[Tutorial]~s~ Bạn hãy vào bên trong Police Station để làm đơn đăng ký.'
        }
    },
    ['kd4'] = {
        Coords = vector3(-490.045, -619.438, 31.174),
        MessageHint = {
            '~y~[Tutorial]~s~ Hãy di chuyển đến Driving School để đăng ký thi bằng lái.',
            '~y~[Tutorial]~s~ Hãy đi đến Driving Test Point để tiến hành đăng ký thi bằng lái.'
        }
    },
    ['kd5'] = {
        Coords = vector3(-490.045, -619.438, 31.174),
        MessageHint = {
            '~y~[Tutorial]~s~ Hãy di chuyển đến Car Dealership để mua phương tiện cho riêng bạn.',
            '~y~[Tutorial]~s~ Hãy vào bên trong để mua phương tiện bất kỳ, không cần mua phương tiện giá quá đắt.'
        }
    },
    ['kd6'] = {
        MessageHint = {
            '~y~[Tutorial]~s~ Hãy đậu phương tiện của bạn thông qua câu lệnh ~y~/v list~s~.',
        }
    },
    ['kd7'] = {
        Coords = vector3(-490.045, -619.438, 31.174),
        MessageHint = {
            '~y~[Tutorial]~s~ Hãy đến bệnh viện để tiến hành đăng ký bảo hiêm cá nhân.',
            '~y~[Tutorial]~s~ Bạn hãy vào bên trong sảnh bệnh viện để tiến hành đăng ký bảo hiểm.'
        }
    },
    ['kd8']  = {
        Coords = vector3(-490.045, -619.438, 31.174),
        MessageHint = {
            '~y~[Tutorial]~s~ Hãy đến nơi tập Gym để tiến hành thực hiện 1 bài tập cơ bản.',
        }
    },
    ['kd9'] = {
        Coords = vector3(-490.045, -619.438, 31.174),
        MessageHint = {
            '~y~[Tutorial]~s~ Hãy đến khu dành cho nhà đầu tư để tiến hành đầu tư 1 lần cho biết nhé.',
        }
    },
    ['kd10'] = {
        Coords = vector3(-490.045, -619.438, 31.174),
        MessageHint = {
            '~y~[Tutorial]~s~ Hãy di chuyển đến chung cư bất kỳ để tiến hành thuê 1 căn chung cư cho riêng bạn.',
            '~y~[Tutorial]~s~ Bạn hãy tương tác thuê chung cư ở bên ngoài điểm ra vào chung cư.'
        }
    }

}

StartTutorial = function()
    local CurrentTask = nil
    for i, v in pairs(Tasks) do
        if not CheckPlayerTask(v) then
            CurrentTask = v
        end
    end
    if not CurrentTask then return end

    if not CheckPlayerTask(CurrentTask) then -- KD1 // Thuê 1 phương tiện bất kỳ
        if Tasks[CurrentTask].Coords then
            local Coords = Tasks[CurrentTask].Coords -- Vị trí Blip sẽ hiển thị
            CreateBlip(Coords)

            if Tasks.MessageHint[1] then
                vlib:SendClientMessage(playerId, 255, 255, 255, Tasks.MessageHint[1])
            end

            while true do
                local Sleep = 5000
                local pCoords = GetEntityCoords(PlayerPedId())
                local dist = #(pCoords - Coords)
                if dist < 100 then
                    if dist < 10 then
                        RemoveBlip(TutorialBlip)
                        if Tasks.MessageHint[2] then
                            vlib:SendClientMessage(playerId, 255, 255, 255, Tasks.MessageHint[2])
                        end
                        break
                    end
                    DrawMarker(1, Coords-vector(0.0,0.0,1.0), 0.0, 0.0, 0.0, 0, 0.0, 0.0, 10.0, 10.0, 60.0, 222, 0, 0, 150, false, false, 2, true, false, false, false)
                    Sleep = 5
                end
                Citizen.Wait(Sleep)
            end
        else
            if Tasks.MessageHint[1] then
                vlib:SendClientMessage(playerId, 255, 255, 255, Tasks.MessageHint[1])
            end
        end
        return
    end
end