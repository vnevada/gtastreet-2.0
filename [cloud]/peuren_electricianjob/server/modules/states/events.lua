
RegisterNetEvent('peuren_electricianjob:server:CreateStates', function(groupId, type, data)
    lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:client:CreateStates', { id = groupId, type = type, data = data })
end)

RegisterNetEvent('peuren_electricianjob:server:UpdateState', function(groupId, netId, data)
    lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:client:UpdateState', { id = groupId, netId = netId, data = data })
end)

RegisterNetEvent('peuren_electricianjob:server:RemoveState', function(groupId, netId)
    lib.Groups.SendEvent(source, groupId, 'peuren_electricianjob:client:RemoveState', { id = groupId, netId = netId })
end)