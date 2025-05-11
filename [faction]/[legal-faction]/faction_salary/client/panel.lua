local vlib = exports.core_function
local Client = {}
local Function = {}

RegisterCommand('fsalary', function(source)
    -- if vlib:GetPlayerAdmin() < 5 then return vlib:noAccess(5) end
    Client.OpenMenu('personal')
end)

function Client.OpenMenu(type)
    SetNuiFocus(true, true)

    if type == 'personal' then
        local data = lib.callback.await('FactionSalary:server:GetSalaryListFromTag', source, LocalPlayer.state.factionTag)
                
        while not data do
            data = lib.callback.await('FactionSalary:server:GetSalaryListFromTag', source, LocalPlayer.state.factionTag)
            Wait(5)
        end

        local CanTake = lib.callback.await('FactionSalary:server:CanTakeSalary', source, LocalPlayer.state.factionTag, LocalPlayer.state.playerName)
        local count = 0
        while not CanTake do
            count+=1
            if count > 10 then
                CanTake = false
                return 
            end
            CanTake = lib.callback.await('FactionSalary:server:CanTakeSalary', source, LocalPlayer.state.factionTag)
            Wait(5)
        end

        local salary = LocalPlayer.state.Salary
        local pSalary = {
            pHours = 0,
            sHours = 0,
            count  = 0,
            salary = 0
        }
        if data[1] then
            pSalary = Function.MapHoursToSalary(salary.hours, data[1].hour, data[1].salary)
        end
        SendNUIMessage({
            display     = true,
            type        = 'personal',
            permission  = exports.core_fucntion:GetPlayerAdmin() > 2 or false,

            personal    = {
                PlayerName  = LocalPlayer.state.p1layerName,
                DutyTime    = ('%s giờ %s phút (%ss)'):format(salary.hours or 0, salary.minutes or 0, salary.seconds or 0),

                TotalSalary = ('$%s'):format(pSalary.salary),
                NextPayday  = Function.MapDayLocales(data[1].nextpay),
                CanTake     = CanTake
            },
        })
    elseif type == 'list' then
        local response = lib.callback.await('FactionSalary:server:GetSalaryList')
        local first = true
        if #response > 0 then
            for i, v in pairs(response) do
                SendNUIMessage({
                    display     = true,
                    type        = 'list',
                    permission  = exports.core_fucntion:GetPlayerAdmin() > 2 or false,
                    loadnav     = first,

                    list        = {
                        name    = v.faction,
                        nextPay = Function.MapDayLocales(v.nextpay),
                        hour    = v.hour,
                        salary  = v.salary,
                    }
                })
                first = false
            end
        end

    elseif type == 'adjust' then
        SendNUIMessage({
            display     = true,
            type        = 'adjust',
            permission  = Function.GetPlayerPermission(LocalPlayer.state.playerName).leader,

            loadnav     = true,
        })
    else
        Client.OpenMenu('personal')
    end
end

RegisterNUICallback('select-menu', function(data, cb)
    Client.OpenMenu(data.type)
    cb('ok')
end)

RegisterNUICallback('update-salary', function(data, cb)
    
    local response = lib.callback.await('FactionSalary:server:UpdateSalary', source, data.salary)

    if response == 'create' then
        vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'success', 'Bạn đã tạo Salary mới', ('Tổ chức %s sẽ có mức lương trong %s giờ là $%s và sẽ nhận lương vào %s'):format(data.salary.faction, data.salary.hour, data.salary.salary, Function.MapToDay(data.salary.nextpay)))
    elseif response == 'update' then
        vlib:Notify(GetPlayerServerId(PlayerId()), 6000, 'success', 'Bạn đã cập nhật Salary', ('Tổ chức %s sẽ có mức lương trong %s giờ là $%s và sẽ nhận lương vào %s'):format(data.salary.faction, data.salary.hour, data.salary.salary, Function.MapToDay(data.salary.nextpay)))

    end
    cb('ok')
end)

local TakeSalary = false

RegisterNUICallback('take-salary', function(data, cb)
    local playerId = GetPlayerServerId(PlayerId())

    if TakeSalary then
        return vlib:Notify(playerId, 6000, 'error', 'Không thể lãnh lương', 'Bạn đang trong quá trình lãnh lương, hệ thống đang tải dữ liệu...')
    end

    SendNUIMessage({
        display = false
    })
    SetNuiFocus(false, false)

    TakeSalary = true

    local response = lib.callback.await('FactionSalary:server:GetSalaryListFromTag', source, LocalPlayer.state.factionTag)
    while not response do
        response = lib.callback.await('FactionSalary:server:GetSalaryListFromTag', source, LocalPlayer.state.factionTag)
        Wait(5)
    end

    local salary = LocalPlayer.state.Salary
    local pSalary = Function.MapHoursToSalary(salary.hours, response[1].hour, response[1].salary)

    if pSalary.salary > 0 then
        local surplus = '.'
        if pSalary.pHours > 0 then surplus = (' (dư %s giờ)'):format(pSalary.pHours) end
    
        vlib:Notify(playerId, 10000, 'success', 'Bạn đã nhận lương thành công', ('Bạn đã nhận được $%s từ %s giờ làm việc trong tuần này%s'):format(pSalary.salary, salary.hours, surplus))

        lib.callback.await('FactionSalary:server:PlayerTakeSalary', source, pSalary.salary, salary, pSalary)
        LocalPlayer.state:set('Salary', {hours = 0, minutes = 0, seconds = 0}, true)
    else
        vlib:Notify(playerId, 6000, 'error', 'Bạn không thể nhận lương', ('Tuần này bạn chỉ làm được %s giờ, tối thiểu số giờ làm việc để nhận lương của tổ chức bạn là %s giờ.'):format(salary.hours, response[1].hour))
    end

    TakeSalary = false
    cb('ok')
end)

RegisterNUICallback('exit-panel', function(data, cb)
    SendNUIMessage({
        display = false
    })
    SetNuiFocus(false, false)
end)

Function.GetPlayerPermission = function(playerName)
    local FactionData = exports.faction_panel.ExportFactionData()
    local perms = {
        leader  = true,
        members = false,
        role    = false,
        radio   = false,
        gun     = false,
    }
    for i, results in pairs(FactionData) do
        if results.tag == LocalPlayer.state.factionTag then
            permission = json.decode(results.permission)
            for i = 1, #permission do
                if permission[i].name == playerName then
                    perms.leader  = permission[i].leader
                    perms.members = permission[i].members
                    perms.role    = permission[i].role
                    perms.radio   = permission[i].radio
                end
            end
        end
    end
    return perms
end

Function.MapToDay = function(num)
    local DaysOfTheWeek = {
        [2] = "Thứ Hai",
        [3] = "Thứ Ba",
        [4] = "Thứ Tư",
        [5] = "Thứ Năm",
        [6] = "Thứ Sáu",
        [7] = "Thứ Bảy",
        [8] = "Chủ Nhật",
    }
    local results
    for i, v in pairs(DaysOfTheWeek) do
        if tonumber(num) == i then
            results = v
        end
    end
    return results or 'Chủ Nhật'
end

Function.MapDayLocales = function(string)
    local DaysOfTheWeek = {
        ["Monday"] = "Thứ Hai",
        ["Tuesday"] = "Thứ Ba",
        ["Wednesday"] = "Thứ Tư",
        ["Thursday"] = "Thứ Năm",
        ["Friday"] = "Thứ Sáu",
        ["Saturday"] = "Thứ Bảy",
        ["Sunday"] = "Chủ Nhật",
    }
    local results
    for i, v in pairs(DaysOfTheWeek) do
        if tostring(string) == i then
            results = v
        end
    end
    return results or 'Chủ Nhật'
end

Function.MapHoursToSalary = function(pHours, salaryHours, salary)
    local data = {
        pHours = pHours,
        sHours = salaryHours,
        count  = 0,
        salary = 0
    }
    while data.pHours >= data.sHours do
        data.count = data.count + 1
        data.pHours = data.pHours - data.sHours
        Wait(1)
    end
    data.salary = data.count*salary
    return data
end