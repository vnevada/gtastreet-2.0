local json = require "json"
local JobFunc   = exports['job_function']
local vlib      = exports['core_function']

local playerId  = GetPlayerServerId(PlayerId()) or cache.serverId


JobInteraction = function(entity)
    exports["is_interaction"]:removeLocalEntity(entity, Config.NPC.Interaction)

    exports["is_interaction"]:addInteractionLocalEntity(Config.NPC.Interaction, entity, {
        hideSquare = false,
        checkVisibility = true,
        showInVehicle = false,
        distance = 5.0,
        offset = {
            text = {x = 0.0, y = 0.0, z = 1.0},
            target = {x = 0.0, y = 0.0, z = 0.0}
        },
        bone = nil,
        options = GetOptionInteract(entity)
    })
end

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
                        for i, v in pairs(ESX.Game.GetPlayers()) do
                            table.insert(options, {value = GetPlayerServerId(v), label = Player(GetPlayerServerId(v)).state.playerName})
                        end

                        local default = ''
                        if json.encode(options) == '[]' then default = ''
                        else default = options[1].value
                        end

                        local input = lib.inputDialog(('Mời vào nhóm %s'):format(data.Party.ID), {
                            { type = 'select',   label = 'Người chơi',  default = default, options = options, required = true },
                        })
                        if not input then return end
                        if data.Leader then
                            local response = lib.callback.await('GarbageCollector:callback:InviteParty', source, data.Party.ID, input[1])

                            if response.results then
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
                        local response = lib.callback.await('GarbageCollector:callback:GetMemberFromParty', source, data.Party.ID)

                        local options = {}
                        for i, v in pairs(response) do
                            table.insert(options, {value = v.id, label = v.pName})
                        end

                        local input = lib.inputDialog(('Nhóm %s'):format(data.Party.ID), {
                            { type = 'select',   label = 'Người chơi',  default = options[1].value, options = options, required = true },
                            { type = 'select',   label = 'Người chơi', default = 'kick', options = {
                                { value = 'kick', label = 'Kick khỏi nhóm' },
                                { value = 'promote', label = 'Chuyển quyền Leader' },
                                { value = 'newleader', label = 'Bổ nhiệm Leader' },
                            }, required = true },

                    
                        })
                        if not input then return end

                        if input[2] == 'kick' then
                            if data.Leader then
                                response = lib.callback.await('GarbageCollector:callback:KickParty', source, data.Party.ID, input[1])
                                if response then
                                    TriggerNetEvent('GarbageCollector:server:UpdateMemberFromParty', data.Party.ID)
                                end
                            end
                        elseif input[2] == 'promote' then
                            if data.Leader then
                                response = lib.callback.await('GarbageCollector:callback:SetPlayerLeader', source, data.Party.ID, input[1])
                                if response then
                                    vlib:Notify(playerId, 6000, 'success', ('Chuyển quyền Leader'):format(data.Party.ID), ('Bạn đã chuyển quyền Leader của nhóm %s sang cho %s.'):format(data.Party.ID, response))
                                    data.Leader = false
                                    LocalPlayer.state:set('GarbageCollector', data, true)
                                end
                            end
                        elseif input[2] == 'newleader' then
                            if data.Leader then
                                response = lib.callback.await('GarbageCollector:callback:SetPlayerLeader', source, data.Party.ID, input[1])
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
                            local response = lib.callback.await('GarbageCollector:callback:DeleteParty', source, data.Party.ID)

                            if response > 0 then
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
  
            print('LocalPlayer.state.GarbageCollector.Party.ID', LocalPlayer.state.GarbageCollector.Party.ID ~= '')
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
                            local response = lib.callback.await('GarbageCollector:callback:SetAnotherLeader', source, data.Party.ID)
    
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
            if LocalPlayer.state.GarbageCollector.Party.ID ~= '' and LocalPlayer.state.GarbageCollector.Leader then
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
            end
        else
            table.insert(results, {
                name = "GetVehicle",
                label = "Lấy phương tiện",
                icon = 'fa-solid fa-truck',
                key = "E",
                duration = 1000,
                onSelect = function()
                    exports["is_interaction"]:removeLocalEntity(entity, Config.NPC.Interaction)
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

