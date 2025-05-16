local RIP = {
    {name = 'James Wang',   date = '10/4/2024', coords = vector3(-1776.501099, -242.452377, 50.920662)},
    {name = 'Dias Charles', date = '14/4/2024', coords = vector3(-1699.183960, -221.724442, 57.602669)},
    {name = 'Madison Trieu', date = '17/4/2024', coords = vector3(-1778.333984, -241.023148, 50.711597)},
    {name = 'Anthony Tran', date = '25/4/2024', coords = vector3(-1774.830811, -243.579422, 50.832272)},
    {name = 'Xiao Coughlin', date = '07/09/2024', coords = vector3(-1636.332, -173.605, 56.400)},
    {name = 'Soda Phong', date = '07/09/2024', coords = vector3(-1637.700, -174.565, 56.407)},
    {name = 'Maine Martinez', date = '29/10/2024', coords = vector3(-1781.948, -237.750, 50.612)},
    {name = 'Gray Chang', date = '29/10/2024', coords = vector3(-1780.868, -238.898, 50.648)},
}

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
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

Citizen.CreateThread(function()
    while true do
        local Sleep = 10000
        for i, v in pairs(RIP) do
            local playerCoords  = GetEntityCoords(PlayerPedId())
            local dist          = #(v.coords - playerCoords)
            if dist < 50 then
                Sleep = 3
                if dist < 15 then
                    Draw3DText(v.coords-vector(0.0,0.0,0.3), ('~r~Rest in Peace~n~%s~n~%s'):format(v.name, v.date))
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)
