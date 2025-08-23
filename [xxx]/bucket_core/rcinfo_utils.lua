RCInfo = RCInfo or {}

function RCInfo.raycastEntity(distance)
    distance = distance or 25.0
    local ped  = PlayerPedId()
    local from = GetGameplayCamCoord()
    local rot  = GetGameplayCamRot(2)
    local pitch = math.rad(rot.x)
    local yaw   = math.rad(rot.z)
    local to = vector3(
        from.x - math.sin(yaw) * math.cos(pitch) * distance,
        from.y + math.cos(yaw) * math.cos(pitch) * distance,
        from.z + math.sin(pitch) * distance
    )
    local ray = StartShapeTestRay(from.x, from.y, from.z, to.x, to.y, to.z, -1, ped, 7)
    local _, hit, _, _, entity = GetShapeTestResult(ray)
    if hit == 1 and entity ~= 0 then return entity end
    return nil
end

function RCInfo.drawText(x, y, text, color, scale)
    local r,g,b,a = 255,255,255,255
    if color then r,g,b,a = table.unpack(color) end
    local sx, sy = 0.34, 0.34
    if scale then sx, sy = scale[1], scale[2] end

    SetTextFont(4)
    SetTextScale(sx, sy)
    SetTextColour(r, g, b, a)
    SetTextCentre(false)
    SetTextOutline()
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(x, y)
end

function RCInfo.drawGreenBar(text, opts)
    opts = opts or {}
    local w = opts.w or 0.34
    local h = opts.h or 0.032
    local y = opts.y or 0.08       
    local margin = opts.margin or 0.015
    local x = 1.0 - w - margin

    DrawRect(x + w/2, y + h/2, w, h, 60, 160, 60, 190)
    RCInfo.drawText(x + 0.006, y + 0.005, text, opts.text_color or {255,255,255,255}, opts.text_scale or {0.34,0.34})
end
