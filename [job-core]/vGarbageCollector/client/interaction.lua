local json     = require "json"
local JobFunc  = exports['job_function']
local vlib     = exports['core_function']

local playerId = GetPlayerServerId(PlayerId()) or cache.serverId

-- Lưu anchor id theo entity để xoá/refresh
local garbageAnchorIds = {}
-- Lưu options hiện tại để gọi onSelect sau khi user click trong UI
local CurrentJobOptions = nil
local CurrentEntity     = nil

-- ===== OX_TARGET phiên bản gọn: dot + options trực tiếp =====

-- Lưu dot theo entity để gỡ khi refresh
local garbageTargets = {}   -- [entity] = { dotId = "..." }

local function RemoveGarbageInteraction(entity)
    local rec = garbageTargets[entity]
    if rec then
        if rec.dotId then
            pcall(function() exports.ox_target:RemoveIndicatorDot(rec.dotId) end)
        end
        pcall(function() exports.ox_target:removeLocalEntity(entity) end)
        garbageTargets[entity] = nil
    else
        -- vẫn gỡ localEntity nếu trước đó add mà chưa lưu (phòng hờ)
        pcall(function() exports.ox_target:removeLocalEntity(entity) end)
    end
end

-- (ĐÃ BỎ) OpenJobUI + optionPicked vì ox_target đã hiển thị options trực tiếp

-- ===== Gắn tương tác vào entity bằng ox_target =====
JobInteraction = function(entity)
    if not DoesEntityExist(entity) then return end

    -- refresh trước khi gắn lại
    RemoveGarbageInteraction(entity)

    -- Lấy danh sách option động từ logic của bạn
    local opts = GetOptionInteract(entity) or {}
    if #opts == 0 then
        vlib:Notify(playerId, 4000, 'info', 'Không có tuỳ chọn', 'Hiện không có hành động nào khả dụng.')
        return
    end

    -- Map sang options của ox_target
    local options = {}
    for idx, v in ipairs(opts) do
        options[#options+1] = {
            name     = ('garbage:%s:%s'):format(tostring(v.name or ('opt'..idx)), tostring(entity)),
            icon     = v.icon or 'fa-solid fa-truck',
            label    = v.label or 'Tuỳ chọn',
            distance = v.distance or 2.2,
            -- canInteract = v.canInteract, -- nếu bạn có
            onSelect = function()
                if type(v.onSelect) == 'function' then
                    v.onSelect()
                end
            end
        }
    end

    -- 1) addLocalEntity -> hiện list options khi eye bám vào entity
    exports.ox_target:addLocalEntity(entity, options)

    -- 2) IndicatorDot: chấm nổi phía trên entity cho dễ thấy
    local pos   = GetEntityCoords(entity)
    local dotId = ('garbage_dot_%s'):format(tostring(entity))
    exports.ox_target:RemoveIndicatorDot(dotId)
    exports.ox_target:AddIndicatorDot(dotId, vec3(pos.x, pos.y, pos.z + 0.9), {
        distance = 3.0,
        zOffset  = 0.0, -- đã cộng z lên 0.9 ở trên
    })

    garbageTargets[entity] = { dotId = dotId }
end


-- =====================================================================
-- Giữ nguyên toàn bộ logic build options như bản gốc, chỉ đổi 'source' -> playerId
-- và bỏ mọi chỗ removeLocalEntity/addInteractionLocalEntity của is_interaction.
-- =====================================================================
GetOptionInteract = function(entity)
    local results = {}

    if LocalPlayer.state.sideJob == 'Garbage Collector' then

        while not LocalPlayer.state.GarbageCollector do
            LocalPlayer.state:set('GarbageCollector', Config.Personal.StateBag.Value, true)
            Wait(0)
        end
        while not LocalPlayer.state.GarbageCollector.Party do
            LocalPlayer.state:set('GarbageCollector', {
                IsVehicle = nil,
                Party = {
                    ID = '',
                    Tag = '',
                    Members = {}
                },
                Leader = false,
            }, true)
            Wait(0)
        end

        table.insert(results, {
            name = "LeaveJob",
            label = "Nghỉ việc",
            icon = 'fa-solid fa-user-xmark',
            key = "Q",
            duration = 500,
            onSelect = function()
                LocalPlayer.state:set('GarbageCollector', Config.Personal.StateBag.Value, true)
                LocalPlayer.state:set('sideJob', 'Không có', true)
                JobFunc:SetPlayerJob(playerId, 'side', 'Không có')
                JobInteraction(entity)
            end
        })

        table.insert(results, {
            name = "ChangeClothes",
            label = "Thay quần áo",
            icon = 'fa-solid fa-shirt',
            key = "E",
            duration = 500,
            onSelect = function()
                SetPlayerClothes()
            end
        })

        if LocalPlayer.state.GarbageCollector.Party.ID ~= '' then
            if LocalPlayer.state.GarbageCollector.Leader then
                table.insert(results, {
                    name = "InviteParty",
                    label = "Thêm thành viên",
                    icon = 'fa-solid fa-user-group',
                    key = "E",
                    duration = 500,
                    onSelect = function()
                        local data = LocalPlayer.state.GarbageCollector

                        local options = {}
                        for _, v in pairs(ESX.Game.GetPlayers()) do
                            table.insert(options, { value = GetPlayerServerId(v), label = Player(GetPlayerServerId(v)).state.playerName })
                        end

                        local default = (#options > 0) and options[1].value or ''

                        local input = lib.inputDialog(('Mời vào nhóm %s'):format(data.Party.ID), {
                            { type = 'select', label = 'Người chơi', default = default, options = options, required = true },
                        })
                        if not input then return end
                        if data.Leader then
                            local response = lib.callback.await('GarbageCollector:callback:InviteParty', playerId, data.Party.ID, input[1])
                            if response and response.results then
                                vlib:Notify(playerId, 6000, response.results, response.title, response.message)
                            end
                        end

                        JobInteraction(entity)
                    end
                })

                table.insert(results, {
                    name = "ManagerParty",
                    label = "Quản lý nhóm",
                    icon = 'fa-solid fa-users-gear',
                    key = "E",
                    duration = 500,
                    onSelect = function()
                        local data = LocalPlayer.state.GarbageCollector
                        local response = lib.callback.await('GarbageCollector:callback:GetMemberFromParty', playerId, data.Party.ID)

                        local options = {}
                        for _, v in pairs(response or {}) do
                            table.insert(options, { value = v.id, label = v.pName })
                        end
                        if #options == 0 then
                            vlib:Notify(playerId, 4000, 'info', ('Nhóm %s'):format(data.Party.ID), 'Chưa có thành viên.')
                            return
                        end

                        local input = lib.inputDialog(('Nhóm %s'):format(data.Party.ID), {
                            { type = 'select', label = 'Người chơi', default = options[1].value, options = options, required = true },
                            { type = 'select', label = 'Hành động', default = 'kick', options = {
                                { value = 'kick',     label = 'Kick khỏi nhóm' },
                                { value = 'promote',  label = 'Chuyển quyền Leader' },
                                { value = 'newleader',label = 'Bổ nhiệm Leader' },
                            }, required = true },
                        })
                        if not input then return end

                        if input[2] == 'kick' then
                            if data.Leader then
                                response = lib.callback.await('GarbageCollector:callback:KickParty', playerId, data.Party.ID, input[1])
                                if response then
                                    TriggerNetEvent('GarbageCollector:server:UpdateMemberFromParty', data.Party.ID)
                                end
                            end
                        elseif input[2] == 'promote' then
                            if data.Leader then
                                response = lib.callback.await('GarbageCollector:callback:SetPlayerLeader', playerId, data.Party.ID, input[1])
                                if response then
                                    vlib:Notify(playerId, 6000, 'success', ('Chuyển quyền Leader'):format(data.Party.ID), ('Bạn đã chuyển quyền Leader của nhóm %s sang cho %s.'):format(data.Party.ID, response))
                                    data.Leader = false
                                    LocalPlayer.state:set('GarbageCollector', data, true)
                                end
                            end
                        elseif input[2] == 'newleader' then
                            if data.Leader then
                                response = lib.callback.await('GarbageCollector:callback:SetPlayerLeader', playerId, data.Party.ID, input[1])
                                if response then
                                    vlib:Notify(playerId, 6000, 'success', 'Bổ nhiệm thêm Leader', ('Bạn đã bổ nhiệm thêm Leader nhóm %s cho %s.'):format(data.Party.ID, response))
                                end
                            end
                        end

                        JobInteraction(entity)
                    end
                })

                table.insert(results, {
                    name = "DeleteParty",
                    label = "Giải tán nhóm",
                    icon = 'fa-solid fa-users-slash',
                    key = "Q",
                    duration = 500,
                    onSelect = function()
                        local data = LocalPlayer.state.GarbageCollector

                        if data.Leader then
                            local response = lib.callback.await('GarbageCollector:callback:DeleteParty', playerId, data.Party.ID)
                            if response and response > 0 then
                                vlib:Notify(playerId, 6000, 'success', ('Bạn đã giải tán nhóm %s'):format(data.Party.ID), ('Bạn đã giải tán nhóm thành công, nhóm của bạn bao gồm %s thành viên.'):format(response))
                            else
                                vlib:Notify(playerId, 6000, 'success', ('Bạn đã giải tán nhóm %s'):format(data.Party.ID), 'Bạn đã giải tán nhóm thành công, nhóm này chỉ có mình bạn.')
                            end
                        end

                        data.Leader = false
                        data.Party = nil
                        LocalPlayer.state:set('GarbageCollector', data, true)
                        JobInteraction(entity)
                    end
                })
            end

            if LocalPlayer.state.GarbageCollector.Party.ID ~= '' then
                table.insert(results, {
                    name = "QuitParty",
                    label = "Rời nhóm",
                    icon = 'fa-solid fa-user-slash',
                    key = "Q",
                    duration = 1000,
                    onSelect = function()
                        local data = LocalPlayer.state.GarbageCollector

                        if data.Leader then
                            local response = lib.callback.await('GarbageCollector:callback:SetAnotherLeader', playerId, data.Party.ID)
                            if response then
                                vlib:Notify(playerId, 6000, 'success', ('Bạn đã rời nhóm %s'):format(data.Party.ID), ('Bạn đã rời nhóm thành công và chuyển lại quyền Leader cho %s.'):format(response))
                            else
                                vlib:Notify(playerId, 6000, 'success', ('Bạn đã rời nhóm %s'):format(data.Party.ID), ('Bạn đã rời nhóm thành công, nhưng nhóm bạn không còn ai nên nhóm %s đã giải tán.'):format(data.Party.ID))
                            end
                        end

                        data.Leader = false
                        data.Party = nil
                        LocalPlayer.state:set('GarbageCollector', data, true)
                        JobInteraction(entity)
                    end
                })
            end
        else
            table.insert(results, {
                name = "CreateParty",
                label = "Tạo nhóm",
                icon = 'fa-solid fa-users',
                key = "E",
                duration = 500,
                onSelect = function()
                    local PartyTag = ('%s%s'):format(playerId, GenerateParty())

                    local Data = LocalPlayer.state.GarbageCollector
                    Data.Party = {
                        ID = PartyTag,
                        Tag = PartyTag,
                        Members = { LocalPlayer.state.playerName }
                    }
                    Data.Leader = true

                    LocalPlayer.state:set('GarbageCollector', Data, true)
                    JobInteraction(entity)
                end
            })
        end

        if LocalPlayer.state.GarbageCollector.IsVehicle then
            table.insert(results, {
                name = "ReturnVehicle",
                label = "Trả phương tiện",
                icon = 'fa-solid fa-truck',
                key = "E",
                duration = 1000,
                onSelect = function()
                    ReturnVehicle()
                    JobInteraction(entity)
                end
            })
        else
            table.insert(results, {
                name = "GetVehicle",
                label = "Lấy phương tiện",
                icon = 'fa-solid fa-truck',
                key = "E",
                duration = 1000,
                onSelect = function()
                    local data = StartJob()
                    print(data)
                    if data then
                        JobInteraction(entity)
                    end
                end
            })
        end

    else
        table.insert(results, {
            name = "GetJob",
            label = "Xin việc",
            icon = 'fa-solid fa-user-plus',
            key = "E",
            duration = 1000,
            onSelect = function()
                LocalPlayer.state:set('GarbageCollector', Config.Personal.StateBag.Value, true)
                local Data = LocalPlayer.state.GarbageCollector
                Data.Party = {
                    ID = '',
                    Tag = '',
                    Members = { }
                }
                LocalPlayer.state:set('GarbageCollector', Data, true)
                LocalPlayer.state:set('sideJob', 'Garbage Collector')
                JobFunc:SetPlayerJob(playerId, 'side', 'Garbage Collector')
                JobInteraction(entity)
            end
        })
    end

    return results
end
