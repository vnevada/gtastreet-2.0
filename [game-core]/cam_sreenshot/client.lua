local Client = {}
local CamScreenshot
local CamControl = false
local Cam = {
    status = false,
    x = 0.0,
    y = 0.0,
    z = 0.0,
    rx = 0.0,
    ry = 0.0,
    rz = 0.0,
    tol = 0.1,
    tolRot = 1.0,
}

local ArchiveCam = {
    x = 0.0,
    y = 0.0,
    z = 0.0,
}

RegisterCommand('camscreenshot', function(source)
    if not Cam.status then
        Client.StartCamScreenshot()
    else
        Client.ClearCamScreenshot()
    end
end)

RegisterCommand('cs', function(source)
    if not Cam.status then
        Client.StartCamScreenshot()
    else
        Client.ClearCamScreenshot()
    end
end)

function Client.StartCamScreenshot()
    Cam.status = true
    local playerCoords = GetEntityCoords(PlayerPedId())

    FreezeEntityPosition(PlayerPedId(), true)


    CamScreenshot = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
    Cam.x = playerCoords.x
    Cam.y = playerCoords.y
    Cam.z = playerCoords.z

    RenderScriptCams(true, false, 2000, true, true)


    SetCamCoord(CamScreenshot, Cam.x, Cam.y, Cam.z)
    SetCamRot(CamScreenshot, Cam.rx, Cam.ry, Cam.rz, 0)

    local inDirection = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 3.0, 0.0)
    PointCamAtCoord(CamScreenshot, inDirection.x, inDirection.y, inDirection.z)
    Wait(100)
    local camRot = GetCamRot(CamScreenshot)
    Cam.rx = camRot.x
    Cam.ry = camRot.y
    Cam.rz = camRot.z
    StopCamPointing(CamScreenshot)

    SendNUIMessage({
        display = true,
		type = 'camScreenshot',
	})
    CamControl = true
end

function Client.ClearCamScreenshot()
    Cam.status = false
    SetCamActive(CamScreenshot, false)
	RenderScriptCams(false,  false,  0,  true,  true)
    FreezeEntityPosition(PlayerPedId(), false)
    SendNUIMessage({
        display = false,
		clear = true,
	})
    CamControl = false
end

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

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000
        if Cam.status then
            local PlayerCoords = GetEntityCoords(PlayerPedId())
            local CamCoords = GetCamCoord(CamScreenshot)
            if #(PlayerCoords - CamCoords) < 8 then
                if #(PlayerCoords - CamCoords) < 7 then
                    camCoords = GetCamCoord(CamScreenshot)
                    ArchiveCam.x = camCoords.x
                    ArchiveCam.y = camCoords.y
                    ArchiveCam.z = camCoords.z 
                end

                if IsDisabledControlPressed(0, Keys['LEFTALT']) then
                    if CamControl then
                        CamControl = false
                        SendNUIMessage({
                            display = false,
                            clear = true,
                        })
                    else
                        SendNUIMessage({
                            display = true,
                            type = 'camScreenshot',
                        })
                        CamControl = true
                    end
                end
                

                local update = false

                DisableControlAction(0, Keys['W'], true)
                DisableControlAction(0, Keys['S'], true)
                DisableControlAction(0, Keys['D'], true)
                DisableControlAction(0, Keys['A'], true)
                DisableControlAction(0, Keys['E'], true)
                DisableControlAction(0, Keys['Q'], true)
                DisableControlAction(0,32,true) -- move (w)
                DisableControlAction(0,34,true) -- move (a)
                DisableControlAction(0,33,true) -- move (s)
                DisableControlAction(0,35,true) -- move (d)

                DisableControlAction(0, Keys['TOP'], true)
                DisableControlAction(0, Keys['DOWN'], true)
                DisableControlAction(0, Keys['RIGHT'], true)
                DisableControlAction(0, Keys['LEFT'], true)
                DisableControlAction(0, Keys['PAGEUP'], true)
                DisableControlAction(0, Keys['PAGEDOWN'], true)



                if IsDisabledControlPressed(0, Keys['TOP']) then
                    Cam.rx = Cam.rx + Cam.tolRot;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['DOWN']) then
                    Cam.rx = Cam.rx - Cam.tolRot;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['RIGHT']) then
                    Cam.ry = Cam.ry + Cam.tolRot;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['LEFT']) then
                    Cam.ry = Cam.ry + Cam.tolRot;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['PAGEUP']) then
                    Cam.z = Cam.z + Cam.tol;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['PAGEDOWN']) then
                    Cam.z = Cam.z - Cam.tol;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['W']) then
                    Cam.x = Cam.x + Cam.tol;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['S']) then
                    Cam.x = Cam.x - Cam.tol;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['D']) then
                    Cam.y = Cam.y + Cam.tol;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['A']) then
                    Cam.y = Cam.y - Cam.tol;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['E']) then
                    Cam.rz = Cam.rz + Cam.tolRot;
                    update = true;
                end

                if IsDisabledControlPressed(0, Keys['Q']) then
                    Cam.rz = Cam.rz - Cam.tolRot;
                    update = true;
                end

                if update then
                    SetCamCoord(CamScreenshot, Cam.x, Cam.y, Cam.z)
                    SetCamRot(CamScreenshot, Cam.rx, Cam.ry, Cam.rz, 0)

                end

                Sleep = 0
            else
                Cam.x = ArchiveCam.x
                Cam.y = ArchiveCam.y
                Cam.z = ArchiveCam.z
                SetCamCoord(CamScreenshot, ArchiveCam.x, ArchiveCam.y, ArchiveCam.z)
            end
        end
        Wait(Sleep)
    end
end)