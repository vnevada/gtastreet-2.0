local PlayerData = {
    InZone = nil
}

local GangZone = {}

Citizen.CreateThread(function()
    local ZoneData = lib.callback.await('DrugSell:callback:GetZoneData')
    if ZoneData[1] then
        for _, data in pairs(ZoneData) do
            local PolyCoords = json.decode(data.coords)
            local properties = json.decode(data.properties)
            GangZone[data.zone] = PolyZone:Create(PolyCoords, {
                name        = "DrugSell_"..data.zone,
                minZ        = properties.MinZ,
                maxZ        = properties.MaxZ,
                debugGrid   = Config.PolyZone.debugGrid,
                debugPoly   = Config.PolyZone.debugPoly,
                gridDivisions = Config.PolyZone.gridDivisions,
            })
            print(data.zone)
            GangZone[data.zone]:onPointInOut(function()
                return GetEntityCoords(PlayerPedId())
            end, function(isPointInside, point)
                if isPointInside then PlayerData.InZone = data.zone
                else PlayerData.InZone = nil
                end
            end)
        end
    end
end)

function RefreshZone()
    local ZoneData = lib.callback.await('DrugSell:callback:GetZoneData')
    if ZoneData[1] then

        for _, data in pairs(ZoneData) do
            if GangZone[data.zone] then
                GangZone[data.zone]:destroy()
            end
        end

        for _, data in pairs(ZoneData) do
            local PolyCoords = json.decode(data.coords)
            local properties = json.decode(data.properties)
            GangZone[data.zone] = PolyZone:Create(PolyCoords, {
                name        = "DrugSell_"..data.zone,
                minZ        = properties.MinZ,
                maxZ        = properties.MaxZ,
                debugGrid   = Config.PolyZone.debugGrid,
                debugPoly   = Config.PolyZone.debugPoly,
                gridDivisions = Config.PolyZone.gridDivisions,
            })

            GangZone[data.zone]:onPointInOut(function()
                return GetEntityCoords(PlayerPedId())
            end, function(isPointInside, point)
                if isPointInside then PlayerData.InZone = data.zone
                else PlayerData.InZone = nil
                end
            end)
        end
    end

end

function IsPlayerInZone()
    return PlayerData.InZone
end

function ZoneIsHood()
    local response = lib.callback.await('DrugSell:callback:CheckZoneIsHood', source, PlayerData.InZone)
    return response or 0
end

local vlib = exports.core_function

local ZoneControl = {
    Status = false,
    LastCoords = nil,
    Coords = {},
    Coords3 = {}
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

RegisterCommand('dsedit', function(source, args)
    if vlib:GetPlayerAdmin() < 5 then return vlib:noAccess(5) end

    local option = tostring(args[1]):lower()
    if json.encode(args) == '[]' then 
        vlib:ArgsNull('/dsedit [lựa chọn]', 'Lệnh dùng để thao tác các chức năng của Drug Sell dành cho Admin.')
        return vlib:SendClientMessage(GetPlayerServerId(PlayerId()), 255, 255, 255, '~s~Các lựa chọn: create, edit, remove, resetall, reset.')
    end

    if option == 'create' then
        
        ZoneControl.Status = true

        while true do
            local Sleep = 5

            Client.Function.Draw2DText(0.02, 0.7, '~y~[E]~c~ - Tao them diem | ~y~[Backspace]~c~ - Xoa diem vua tao')
            Client.Function.Draw2DText(0.02, 0.725, '~y~[Enter]~c~ - Luu toan bo | ~y~[ECS]~c~ - Thoat')

            for i, v in pairs(ZoneControl.Coords3) do
                DrawMarker(2, v, 0.0, 0.0, 0.0, 0, 0.0, 0.0, 1.0, 1.0, 1.0, 222, 0, 0, 255, false, false, 2, true, false, false, false)
            end

            if IsControlPressed(1, Keys['E']) then
                local pCoords = GetEntityCoords(PlayerPedId())
                local pos = #ZoneControl.Coords+1 or 1
                table.insert(ZoneControl.Coords, pos, vector2(pCoords.x, pCoords.y))
                table.insert(ZoneControl.Coords3, pos, pCoords)
                ZoneControl.LastCoords = vector2(pCoords.x, pCoords.y)
                Notify(6000, 'success', 'Đã tạo thành công 1 điểm', ('X: %s - Y: %s - Z: %s. \n\n Số điểm hiện tại là: %s điểm'):format(pCoords.x, pCoords.y, pCoords.z, #ZoneControl.Coords))
                Sleep = 2000
            end
            if IsControlPressed(1, Keys['BACKSPACE']) then
                local count = 0
                if json.encode(ZoneControl.Coords) ~= '[]' then
                    for i, v in pairs(ZoneControl.Coords) do
                        if ZoneControl.LastCoords == v then
                            table.remove(ZoneControl.Coords, i)
                            table.remove(ZoneControl.Coords3, i)
                            count += 1
                            ZoneControl.LastCoords = ZoneControl.Coords[i-1]
                        end
                    end
                    Notify(6000, 'success', ('Đã xóa %s điểm ở vị trí vừa tạo.'):format(count), ('Tổng số điểm hiện tại còn: %s.'):format(#ZoneControl.Coords))
                else
                    Notify(6000, 'error', 'Chưa có bất kỳ địa điểm nào được tạo.')
                end
                Sleep = 2000
            end

            if IsControlPressed(1, Keys['ENTER']) then

                if json.encode(ZoneControl.Coords) ~= '[]' then
                    CreateZone()
                else
                    Notify(6000, 'error', 'Chưa có bất kỳ địa điểm nào được tạo.')
                end
                break
            end

            if IsControlPressed(1, Keys['ESC']) then
                ZoneControl = {
                    Status = false,
                    LastCoords = nil,
                    Coords = {}
                }
                break
            end
            Citizen.Wait(Sleep)
        end

    elseif option == 'edit' then

        local results = {}
        TerritoryList = lib.callback.await('DrugSell:callback:GetZoneData', source)

        for i, v in pairs(TerritoryList) do
            print(v.zone)
            table.insert(results, #results+1, {label = v.zone, value = v.zone})
        end

        local input = lib.inputDialog('Lựa chọn khu vực', {
            {type = 'select',   label = 'Khu vực có sẵn', options = results},
        })
        if not input then return end

        local target = input[1]

        Territory = lib.callback.await('DrugSell:callback:GetZoneDataFromZone', source, target)

        local hoodTerritory = false
        print(json.encode(Territory))
        if Territory.hood == 1 then
            hoodTerritory = true
        end

        input = lib.inputDialog('Điều chỉnh khu vực', {
            { type = 'input',    label = 'Thay đổi tên mới', description = 'Ví dụ: jgm, rollin, 186, 2k, 140, blackdragon...', placeholder = ('%s'):format(target), min = 2, max = 16 },
            { type = 'checkbox', label = 'Hood Territory',   checked = hoodTerritory },
            { type = 'checkbox', label = 'Reset Count',      checked = false },

        })

        TriggerNetEvent('DrugSell:server:EditZone', target, input)



    elseif option == 'remove' then
    elseif option == 'resetall' then
    elseif option == 'reset' then
    end
end)

CreateZone = function()
    local input = lib.inputDialog('Create Drug Sell Zone', {
        {type = 'input', label = 'Nhập tên khu vực', description = 'Ví dụ: jgm, rollin, 186, 2k, 140, blackdragon...', required = true, min = 2, max = 16},
        {type = 'number', label = 'Min Z', description = 'Gợi ý: -36', icon = 'hashtag'},
        {type = 'number', label = 'Max Z', description = 'Gợi ý: 50', icon = 'hashtag'},
    })

    if not input then return end

    local res = lib.callback.await('DrugSell:callback:CheckZoneName', source, input[1])
    if res then
        TriggerNetEvent('DrugSell:server:CreateNewZone', input, ZoneControl)

        ZoneControl = {
            Status = false,
            LastCoords = nil,
            Coords = {},
            Coords3 = {}
        }
    else
        Notify(6000, 'error', ('Đã có một zone khác được đặt tên là %s.'):format(input[1]))
        CreateZone() 
    end
end