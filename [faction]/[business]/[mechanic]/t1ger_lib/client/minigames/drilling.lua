-- Credits to meta-hub @ https://github.com/meta-hub/fivem-drilling 

Drilling = {
    DisabledControls = {30, 31, 44, 199, 35, 24, 140},
}

Drilling.Start = function(callback)
    if not Drilling.Active then
        Drilling.Active = true
        Drilling.Init()
        Drilling.Update(callback)
    end
end

Drilling.Init = function()
    if Drilling.Scaleform then
        Lib.Scaleforms.UnloadMovie(Drilling.Scaleform)
    end

    Drilling.Scaleform = Lib.Scaleforms.LoadMovie("DRILLING")
    
    Drilling.DrillSpeed = 0.0
    Drilling.DrillPos = 0.0
    Drilling.DrillTemp = 0.0
    Drilling.HoleDepth = 0.1

    Lib.Scaleforms.PopFloat(Drilling.Scaleform, "SET_SPEED", 0.0)
    Lib.Scaleforms.PopFloat(Drilling.Scaleform, "SET_DRILL_POSITION", 0.0)
    Lib.Scaleforms.PopFloat(Drilling.Scaleform, "SET_TEMPERATURE", 0.0)
    Lib.Scaleforms.PopFloat(Drilling.Scaleform, "SET_HOLE_DEPTH", 0.0)
end

Drilling.Update = function(callback)
    while Drilling.Active do
        Drilling.Draw()
        Drilling.DisableControls()
        Drilling.HandleControls()

        -- stop/cancel drilling:
        if IsControlJustPressed(0, 202) then -- BACKSPACE / ESC
            Drilling.Active = false
            Drilling.Result = false
        end

        Wait(0)
    end
    callback(Drilling.Result)
end

Drilling.Draw = function()
    DrawScaleformMovieFullscreen(Drilling.Scaleform, 255, 255, 255, 255, 255)
end

Drilling.HandleControls = function()
    local last = { pos = Drilling.DrillPos, speed = Drilling.DrillSpeed, temp = Drilling.DrillTemp }

    -- Drill Position Forward:
    if IsControlJustPressed(0,172) then
        Drilling.DrillPos = math.min(1.0, Drilling.DrillPos + 0.005)
    elseif IsControlPressed(0,172) then
        Drilling.DrillPos = math.min(1.0, Drilling.DrillPos + (0.1 * GetFrameTime() / (math.max(0.1, Drilling.DrillTemp) * 10)))
    end

    -- Drill Position Backwards:
    if IsControlJustPressed(0,173) then
        Drilling.DrillPos = math.max(0.0, Drilling.DrillPos - 0.01)
    elseif IsControlPressed(0,173) then
        Drilling.DrillPos = math.max(0.0, Drilling.DrillPos - (0.1 * GetFrameTime()))
    end

    -- Drill Speed Increase:
    if IsControlJustPressed(0,175) then
        Drilling.DrillSpeed = math.min(1.0, Drilling.DrillSpeed + 0.05)
    elseif IsControlPressed(0,175) then
        Drilling.DrillSpeed = math.min(1.0, Drilling.DrillSpeed + (0.5 * GetFrameTime()))
    end

    -- Drill Speed Decrease:
    if IsControlJustPressed(0,174) then
        Drilling.DrillSpeed = math.max(0.0, Drilling.DrillSpeed - 0.05)
    elseif IsControlPressed(0,174) then
        Drilling.DrillSpeed = math.max(0.0, Drilling.DrillSpeed - (0.5 * GetFrameTime()))
    end

    if Drilling.DrillSpeed ~= last.speed then
        Lib.Scaleforms.PopFloat(Drilling.Scaleform, "SET_SPEED", Drilling.DrillSpeed)
    end

    if Drilling.DrillPos > Drilling.HoleDepth then
        if Drilling.DrillSpeed > 0.1  then
            Drilling.DrillTemp = math.min(1.0, Drilling.DrillTemp + ((1.0 * GetFrameTime()) * Drilling.DrillSpeed))
            Drilling.HoleDepth = Drilling.DrillPos
        else
            Drilling.DrillPos = Drilling.HoleDepth
        end
    else
        Drilling.DrillTemp = math.max(0.0, Drilling.DrillTemp - (1.0 * GetFrameTime()))
    end

    if Drilling.DrillPos ~= last.pos then
        Lib.Scaleforms.PopFloat(Drilling.Scaleform, "SET_DRILL_POSITION", Drilling.DrillPos)
    end
    
    if last.temp ~= Drilling.DrillTemp then
        Lib.Scaleforms.PopFloat(Drilling.Scaleform, "SET_TEMPERATURE", Drilling.DrillTemp)
    end

    if Drilling.DrillTemp >= 1.0 then
        Drilling.Result = false
        Drilling.Active = false
    elseif Drilling.DrillPos >= 1.0 then
        Drilling.Result = true
        Drilling.Active = false
    end
end

Drilling.DisableControls = function()
    for _,control in ipairs(Drilling.DisabledControls) do
        DisableControlAction(0, control, true)
    end
end

Drilling.EnableControls = function()
    for _,control in ipairs(Drilling.DisabledControls) do
        DisableControlAction(0, control, true)
    end
end

Drilling.Minigame = function()
    local success = false
    Drilling.Start(function(cb)
        success = cb
    end)
    return success
end

Lib.Drilling = Drilling
exports('Drilling', Drilling.Minigame)