function Draw3DText(coords, text)
    SetTextColour(95, 123, 153, 255)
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

function Client.Functions.__Thread_Furniture()
    CreateThread(function()
        SetNuiFocus(false, false)
        local rotationInput = false
        local radarChanged = false
        while Client.Player.inDecorationMode do
            DisableAllControlActions(0)
            -- General <-
            EnableControlAction(0, 245, true) -- T
            EnableControlAction(0, 246, true) -- Y
            EnableControlAction(0, 249, true) -- N
            -- Decoration Cam <-
            EnableControlAction(0, 38, true)  -- E
            EnableControlAction(0, 44, true)  -- Q
            EnableControlAction(0, 32, true)  -- W
            EnableControlAction(0, 33, true)  -- S
            -- Object <-
            EnableControlAction(0, 174, true) -- Left Arrow
            EnableControlAction(0, 175, true) -- Right Arrow
            EnableControlAction(0, 27, true)  -- Up Arrow
            EnableControlAction(0, 173, true) -- Down Arrow
            EnableControlAction(0, 19, true)  -- Left Alt
            EnableControlAction(0, 191, true) -- Enter
            --<
            if IsDisabledControlJustPressed(0, 217) then
                SetNuiFocus(true, true)
            end
            if not IsRadarHidden() then
                radarChanged = true
                DisplayRadar(false)
            end
            local previewObject = Client.Player.previewObject
            local cam = Client.Player.decorationCam
            CheckCamRotationInput(cam)
            CheckCamMovementInput(cam)
            if previewObject and DoesEntityExist(previewObject) then
                if IsDisabledControlJustPressed(0, 211) then
                    rotationInput = not rotationInput
                    Client.Functions.SendNotify(
                        _t("game.changed_rotationInput", rotationInput and "Rotate" or "Move"),
                        "success")
                end
                if IsDisabledControlJustPressed(0, 194) or IsDisabledControlJustPressed(0, 214) then
                    Client.Functions.ClearPreviewObject()
                end
                if IsControlJustReleased(0, 191) then -- Enter
                    Client.Functions.PlaceLastSelectedFurniture()
                end
                SetEntityDrawOutline(previewObject, true)
                SetEntityDrawOutlineColor(70, 134, 123, 75)
                SetEntityDrawOutlineShader(1)
                if rotationInput then
                    CheckObjectRotationInput(previewObject)
                else
                    CheckObjectMovementInput(previewObject)
                end
            end
            Wait(1)
        end
        if radarChanged then
            DisplayRadar(true)
        end
    end)
end

function Client.Functions.__Thread_Elevator()
    CreateThread(function()
        local floorElevatorIdNear = nil
        local doors = Config.Elevator.coords.doors
        local door_model = Config.Elevator.door_model

        local function isNearAnyElevatorDoor(playerCoords)
            for floor, door in pairs(doors) do
                if #(playerCoords - door.left) < 1.5 or #(playerCoords - door.right) < 1.5 then
                    return true, floor
                end
            end
            return false, nil
        end

        local function SetDoorFreeze(door, freeze)
            if door then
                FreezeEntityPosition(door, freeze)
            end
        end

        local function SetDoorCoords(door, coords)
            if door then
                SetEntityCoords(door, coords.x, coords.y, coords.z, false, false, false, true)
            end
        end

        local function CheckElevatorDoor(floorElevatorId, free)
            local door = doors[floorElevatorId]
            if door then
                local doorLeft = GetClosestObjectOfType(door.left.x, door.left.y, door.left.z, 1.0, door_model, false,
                    false, false)
                local doorRight = GetClosestObjectOfType(door.right.x, door.right.y, door.right.z, 1.0, door_model, false,
                    false, false)

                SetDoorFreeze(doorLeft, free)
                SetDoorFreeze(doorRight, free)
                if free then
                    SetDoorCoords(doorLeft, door.left)
                    SetDoorCoords(doorRight, door.right)
                end
            end
        end

        local isElevatorNearby = false

        while Client.Player.inApartment and not Client.Player.inRoom do
            local sleep = 500
            local playerCoords = GetEntityCoords(cache.ped)
            local nearAnyElevatorDoor, floorElevatorIdNear = isNearAnyElevatorDoor(playerCoords)

            if nearAnyElevatorDoor then
                isElevatorNearby = true
                local elevator = nil

                if NetworkDoesEntityExistWithNetworkId(Client.ApartmentElevator.netId) then
                    if DoesEntityExist(NetToEnt(Client.ApartmentElevator.netId)) then
                        elevator = true
                    end
                end

                local free = not elevator or Client.ApartmentElevator.onMove or
                    Client.ApartmentElevator.floor ~= floorElevatorIdNear

                CheckElevatorDoor(floorElevatorIdNear, free)
            else
                if isElevatorNearby then
                    isElevatorNearby = false
                    CheckElevatorDoor(floorElevatorIdNear, false)
                end
            end

            Wait(sleep)
        end

        Client.Functions.DeleteElevatorTargets()
    end)
end

function Client.Functions.__Thread_Cameras()
    CreateThread(function()
        local cameras = Config.InteriorHotelCorridor.coords.cameras
        local floor = 0
        local camId = 1
        local camCoords = cameras[camId]
        local camRot = vec3(0.0, 0.0, cameras[camId].w)
        local currentCam = CreateCamWithParams("DEFAULT_SCRIPTED_CAMERA", vec3(camCoords), 0, 0, 0, Config.CCTV.FOV)

        local function InstructionButtonMessage(text)
            BeginTextCommandScaleformString("STRING")
            AddTextComponentScaleform(text)
            EndTextCommandScaleformString()
        end

        local function CreateInstuctionScaleform(scaleform)
            local scaleform = RequestScaleformMovie(scaleform)
            while not HasScaleformMovieLoaded(scaleform) do
                Wait(1)
            end
            PushScaleformMovieFunction(scaleform, "CLEAR_ALL")
            PopScaleformMovieFunctionVoid()

            PushScaleformMovieFunction(scaleform, "SET_CLEAR_SPACE")
            PushScaleformMovieFunctionParameterInt(200)
            PopScaleformMovieFunctionVoid()

            PushScaleformMovieFunction(scaleform, "SET_DATA_SLOT")
            PushScaleformMovieFunctionParameterInt(3)
            InstructionButtonMessage("Floor: " .. floor .. " - " .. "Camera: " .. camId)
            PopScaleformMovieFunctionVoid()

            PushScaleformMovieFunction(scaleform, "SET_DATA_SLOT")
            PushScaleformMovieFunctionParameterInt(2)
            ScaleformMovieMethodAddParamPlayerNameString(GetControlInstructionalButton(1, Config.CCTV.Controls.ZoomOut,
                true))
            ScaleformMovieMethodAddParamPlayerNameString(GetControlInstructionalButton(1, Config.CCTV.Controls.ZoomIn,
                true))
            InstructionButtonMessage(_t("game.cctv_zoom"))
            PopScaleformMovieFunctionVoid()

            PushScaleformMovieFunction(scaleform, "SET_DATA_SLOT")
            PushScaleformMovieFunctionParameterInt(1)
            ScaleformMovieMethodAddParamPlayerNameString(GetControlInstructionalButton(1, Config.CCTV.Controls.Right,
                true))
            ScaleformMovieMethodAddParamPlayerNameString(GetControlInstructionalButton(1, Config.CCTV.Controls.Left, true))
            InstructionButtonMessage(_t("game.cctv_next_camera"))
            PopScaleformMovieFunctionVoid()

            PushScaleformMovieFunction(scaleform, "SET_DATA_SLOT")
            PushScaleformMovieFunctionParameterInt(0)
            ScaleformMovieMethodAddParamPlayerNameString(GetControlInstructionalButton(1, Config.CCTV.Controls.Exit, true))
            InstructionButtonMessage(_t("game.cctv_exit"))
            PopScaleformMovieFunctionVoid()

            PushScaleformMovieFunction(scaleform, "DRAW_INSTRUCTIONAL_BUTTONS")
            PopScaleformMovieFunctionVoid()

            PushScaleformMovieFunction(scaleform, "SET_BACKGROUND_COLOUR")
            PushScaleformMovieFunctionParameterInt(0)
            PushScaleformMovieFunctionParameterInt(0)
            PushScaleformMovieFunctionParameterInt(0)
            PushScaleformMovieFunctionParameterInt(80)
            PopScaleformMovieFunctionVoid()

            return scaleform
        end

        local function ChangeCamera(id)
            if id == 1 then
                floor = 0
            elseif id <= 3 then
                floor = 1
            elseif id <= 5 then
                floor = 2
            elseif id <= 7 then
                floor = 3
            end
            camCoords = cameras[id]
            camRot = vec3(0.0, 0.0, cameras[camId].w)
            ClearFocus()
            SetCamCoord(currentCam, vec3(camCoords))
            SetCamRot(currentCam, vec3(camRot), 2)
            SetFocusArea(vec3(camCoords), 0.0, 0.0, 0.0)
            PointCamAtCoord(currentCam, vec3(camCoords))
            RenderScriptCams(true, false, 1, true, false)
        end

        SetNuiFocus(false, false)
        local PlayerPed = PlayerPedId()
        ClearFocus()
        SetCamRot(currentCam, vec3(camRot), 2)
        SetCamActive(currentCam, true)
        SetFocusArea(vec3(camCoords), 0.0, 0.0, 0.0)
        PointCamAtCoord(currentCam, vec3(camCoords))
        RenderScriptCams(true, false, 1, true, false)
        SetTimecycleModifier("scanline_cam_cheap")
        SetTimecycleModifierStrength(2.0)
        DisableAllControlActions(0)
        Wait(1000)
        DoScreenFadeIn(500)
        RequestAmbientAudioBank("Phone_Soundset_Franklin", 0, 0)
        RequestAmbientAudioBank("HintCamSounds", 0, 0)
        while Client.Player.inCameraMode do
            Wait(5)
            DisableAllControlActions(0)
            EnableControlAction(0, 245, true)
            EnableControlAction(0, 246, true)
            EnableControlAction(0, 249, true)
            HideHudComponentThisFrame(7)
            HideHudComponentThisFrame(8)
            HideHudComponentThisFrame(9)
            HideHudComponentThisFrame(6)
            HideHudComponentThisFrame(19)
            HideHudAndRadarThisFrame()

            CheckCamRotationInput(currentCam)

            local instructions = CreateInstuctionScaleform("instructional_buttons")
            DrawScaleformMovieFullscreen(instructions, 255, 255, 255, 255, 0)

            if IsDisabledControlJustPressed(0, Config.CCTV.Controls.Left) and camId > 1 then
                camId = camId - 1
                ChangeCamera(camId)
            end

            if IsDisabledControlJustPressed(0, Config.CCTV.Controls.Right) and camId < #cameras then
                camId = camId + 1
                ChangeCamera(camId)
            end

            if IsDisabledControlPressed(0, Config.CCTV.Controls.ZoomOut) and GetCamFov(currentCam) < Config.CCTV.MinZoom then
                SetCamFov(currentCam, GetCamFov(currentCam) + 1.0)
            end

            if IsDisabledControlPressed(0, Config.CCTV.Controls.ZoomIn) and GetCamFov(currentCam) > Config.CCTV.MaxZoom then
                SetCamFov(currentCam, GetCamFov(currentCam) - 1.0)
            end

            if IsDisabledControlJustPressed(0, Config.CCTV.Controls.Exit) then
                DoScreenFadeOut(500)
                while not IsScreenFadedOut() do Wait(100) end
                ClearFocus()
                ClearTimecycleModifier()
                ClearExtraTimecycleModifier()
                RenderScriptCams(false, false, 0, true, false)
                DestroyCam(currentCam, false)
                SetFocusEntity(PlayerPed)
                Client.Functions.CloseCameraMode()
                Wait(1000)
                DoScreenFadeIn(500)
                break
            end
        end
    end)
end

function Client.Functions.Thread_ApartmentsArea()
    CreateThread(function()
        while not Client.Functions.IsPlayerLoaded() do
            Wait(250)
        end
        for _, apartment in pairs(Config.Apartments) do
            if apartment.blip.active then
                local coords = apartment.blip.coords or apartment.coords.enter
                Client.Functions.AddBlipForCoord(coords, apartment.blip)
            end
        end

        local function showUI(message, coords)
            if Config.TextUIType == "drawtext" then
                Utils.Functions.DrawText3D(coords, message)
            elseif not isDrawTextUIOpen then
                Utils.Functions.DrawTextUI(message)
            end
        end

        local isWithinRange = false
        local isDrawTextUIOpen = false
        while Client.Functions.IsPlayerLoaded() do
            local sleep = 1000
            local playerCoords = GetEntityCoords(PlayerPedId())
            isWithinRange = false

            for key, apartment in pairs(Config.Apartments) do
                local dist = #(playerCoords - vec3(apartment.coords.enter))
                if dist <= 5.0 then
                    sleep = 1
                    isWithinRange = true
                    Client.Player.inApartment = key

                    DrawMarker(0,
                        vec3(apartment.coords.enter)-vec3(0.0,0.0,0.5),
                        0.0, 0.0, 0.0,
                        0.0, 0.0, 0.0,
                        0.5, 0.5, 0.5,
                        255, 255, 255, 200,
                        false, false, false, true, false, false, false
                    )
                    
                    if dist <= 1.5 then
                        -- local message = "[E] " .. _t("game.enterApartment") .. " - [H] " .. _t("game.openUI")
                        Draw3DText(vec3(apartment.coords.enter), '<font face="Roboto">~g~[E]~w~ - Vào trong~n~ ~g~[H]~w~ Thuê chung cư</font>')
                        if not isDrawTextUIOpen then
                            -- showUI(message, apartment.coords)
                            isDrawTextUIOpen = true
                        end

                        if IsControlJustPressed(0, 38) then
                            Client.Functions.GetIntoApartmentCorridor(key)
                        elseif IsControlJustPressed(0, 74) then
                            Client.Functions.OpenTablet(key)
                        end
                    end
                end
            end

            if not isWithinRange and isDrawTextUIOpen then
                Utils.Functions.HideTextUI()
                isDrawTextUIOpen = false
            end

            Wait(sleep)
        end
    end)
end

function Client.Functions.Thread_IntoCorridor()
    Wait(1000)
    Client.Functions.GetSoldRooms(Client.Player.inApartment)
    Client.Functions.CheckElevator()
    if Config.InteriorHotelCorridor.interactionType == "target" then
        Client.Functions.CreateCorridorDoorTargets()
    else
        CreateThread(function()
            local isDrawTextUIOpen = false
            local roomIdNear = nil
            local xPlayerIdentity = Client.Functions.GetPlayerIdentifier()
            local function showUI(message)
                if Config.TextUIType == "drawtext" then
                    Utils.Functions.DrawText3D(GetEntityCoords(PlayerPedId()), message)
                elseif not isDrawTextUIOpen then
                    isDrawTextUIOpen = true
                    Utils.Functions.DrawTextUI(message)
                end
            end

            local function checkRoomStatus(roomId)
                for _, value in pairs(Client.Player.rooms) do
                    if value.room_id == roomId and value.apartment_id == Client.Player.inApartment then
                        return true
                    end
                end
                for _, value in pairs(Client.SoldRooms) do
                    if value.room_id == roomId and value.apartment_id == Client.Player.inApartment then
                        if value.owner == xPlayerIdentity then
                            return true
                        end
                        for _, permission in pairs(value.permissions) do
                            if permission.user == xPlayerIdentity then
                                return true
                            end
                        end
                    end
                end
                return false
            end

            local function isNearAnyRoomDoor(playerCoords)
                for _, value in pairs(Config.Rooms) do
                    if #(playerCoords - vec3(value.coords.door)) < 1.0 then
                        roomIdNear = value.room_id
                        return true, vec3(value.coords.door)
                    end
                end
                return false
            end

            while Client.Player.inApartment and not Client.Player.inRoom do
                local sleep = 500
                local playerCoords = GetEntityCoords(PlayerPedId())
                local status, coords = isNearAnyRoomDoor(playerCoords)
                if status then
                    if checkRoomStatus(roomIdNear) then
                        sleep = 1
                        Draw3DText(coords, ('<font face="Roboto">~g~[E]~w~ Vào căn hộ (#%s)</font>'):format(roomIdNear))
                        if IsControlJustPressed(0, 38) then
                            Client.Functions.GetIntoApartmentRoom(Client.Player.inApartment, roomIdNear)
                            break
                        end
                    else
                        if Config.UnauthorizedEntryIntoRooms.active then
                            sleep = 1
                            Draw3DText(coords, ('<font face="Roboto">~g~[H]~w~ Force Door (%s)</font>'):format(roomIdNear))
                            if IsControlJustPressed(0, 74) then -- force [H]
                                Client.Functions.UnauthorizedEntry(Client.Player.inApartment, roomIdNear)
                                Wait(1500)
                            end
                        end
                    end
                elseif #(playerCoords - vec3(Config.InteriorHotelCorridor.coords.mainDoor)) < 1.25 then
                    sleep = 1
                    DrawMarker(0,
                        vec3(Config.InteriorHotelCorridor.coords.mainDoor)-vec3(0.0,0.0,0.5),
                        0.0, 0.0, 0.0,
                        0.0, 0.0, 0.0,
                        0.5, 0.5, 0.5,
                        255, 255, 255, 200,
                        false, false, false, true, false, false, false
                    )
                    Draw3DText(vec3(Config.InteriorHotelCorridor.coords.mainDoor), '<font face="Roboto">~r~[E]~w~ Rời căn hộ</font>')
                    if IsControlJustPressed(0, 38) then
                        Client.Functions.LeaveApartmentCorridor(Client.Player.inApartment)
                        break
                    end
                elseif isDrawTextUIOpen then
                    isDrawTextUIOpen = false
                    Utils.Functions.HideTextUI()
                end
                Wait(sleep)
            end

            if isDrawTextUIOpen then
                Utils.Functions.HideTextUI()
            end
        end)
    end
    CreateThread(function()
        local xPlayerIdentity = Client.Functions.GetPlayerIdentifier()
        while Client.Player.inApartment and not Client.Player.inRoom do
            local sleep = 500
            local playerCoords = GetEntityCoords(PlayerPedId())
            for _, value in pairs(Client.SoldRooms) do
                local coords = Config.Rooms[value.room_id].coords.door
                local roomHeight = coords.z
                local playerHeight = playerCoords.z
                local heightDifference = math.abs(roomHeight - playerHeight)
                local dist = #(playerCoords - vec3(coords))
                if heightDifference <= 1.0 and dist < 10.0 and dist > 1.0 then
                    if value.apartment_id == Client.Player.inApartment then
                        if value.owner == xPlayerIdentity then
                            sleep = 1
                            Utils.Functions.DrawMarker(coords, 2)
                        else
                            for _, permission in pairs(value.permissions or {}) do
                                if permission.user == xPlayerIdentity then
                                    sleep = 1
                                    Utils.Functions.DrawMarker(coords, 2)
                                end
                            end
                        end
                    end
                end
            end
            Wait(sleep)
        end
    end)
end

function Client.Functions.Thread_IntoRoom()
    Client.Functions.CreateRoomModifyTargets()
    CreateThread(function()
        local isDrawTextUIOpen = false
        local roomCoords = Config.InteriorHotelRoom.coords

        while Client.Player.inRoom do
            local sleep = 500
            SetRainLevel(0.0)
            local playerCoords = GetEntityCoords(PlayerPedId())
            if #(playerCoords - roomCoords.door) <= 0.5 then
                sleep = 1
                Draw3DText(roomCoords.door, '<font face="Roboto">~r~[E]~w~ Rời căn hộ</font>')
                DrawMarker(0,
                    roomCoords.door-vec3(0.0,0.0,0.5),
                    0.0, 0.0, 0.0,
                    0.0, 0.0, 0.0,
                    0.5, 0.5, 0.5,
                    255, 255, 255, 200,
                    false, false, false, true, false, false, false
                )
                if IsControlJustPressed(0, 38) then
                    Client.Functions.LeaveApartmentRoom(Client.Player.inApartment, Client.Player.inRoom.room_id)
                    break
                end
            elseif roomCoords.stash and #(playerCoords - roomCoords.stash) <= 1.0 then
                if Client.Player.inRoom.guest or Config.UnauthorizedEntryIntoRooms.canUseStash then
                    sleep = 1
                    Draw3DText(roomCoords.stash, '<font face="Roboto">~y~[E]~w~ Tủ đồ</font>')
                    if IsControlJustPressed(0, 38) then
                        Client.Functions.OpenStash()
                    end
                end
            elseif roomCoords.cloth and #(playerCoords - roomCoords.cloth) <= 1.5 then
                if Client.Player.inRoom.guest then
                    sleep = 1
                    Draw3DText(roomCoords.cloth, '<font face="Roboto">~y~[E]~w~ Tủ quần áo</font>')
                    if IsControlJustPressed(0, 38) then
                        -- Client.Functions.OpenWardrobe()
                        exports.advanced_outfit:ShowPlayerOutfit(GetPlayerServerId(PlayerId()), 'current')
                    end
                end
            elseif isDrawTextUIOpen then
                isDrawTextUIOpen = false
                Utils.Functions.HideTextUI()
            end
            Wait(sleep)
        end
        if isDrawTextUIOpen then
            Utils.Functions.HideTextUI()
        end
        Client.Functions.DeleteRoomModifyTargets()
    end)
end
