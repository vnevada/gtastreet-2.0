local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = {}
TortureScenes = L0_1
L0_1 = {}
TorturePlayers = L0_1
L0_1 = {}
L1_1 = {}
L2_1 = 1846382434
L1_1[L2_1] = true
L2_1 = 242383520
L1_1[L2_1] = true
L2_1 = 921993182
L1_1[L2_1] = true
L2_1 = 1959553115
L1_1[L2_1] = true
L2_1 = -61966571
L1_1[L2_1] = true
L2_1 = -835068288
L1_1[L2_1] = true
L2_1 = 1701933528
L1_1[L2_1] = true
L2_1 = 50437630
L1_1[L2_1] = true
L2_1 = -1589103511
L1_1[L2_1] = true
L2_1 = 1716133836
L1_1[L2_1] = true
function L2_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = math
  L0_2 = L0_2.random
  L1_2 = 1000000
  L2_2 = 9999999
  L0_2 = L0_2(L1_2, L2_2)
  while true do
    L1_2 = TortureScenes
    L1_2 = L1_2[L0_2]
    if not L1_2 then
      break
    end
    L1_2 = math
    L1_2 = L1_2.random
    L2_2 = 1000000
    L3_2 = 9999999
    L1_2 = L1_2(L2_2, L3_2)
    L0_2 = L1_2
  end
  return L0_2
end
GenerateSceneId = L2_1
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2
  L2_2 = GetPlayerName
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = GetPlayerPing
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end
IsPlayerOnline = L2_1
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2
  if nil ~= L1_2 then
    L2_2 = TortureScenes
    L2_2 = L2_2[L1_2]
    if L2_2 then
      L2_2 = TorturePlayers
      L3_2 = TortureScenes
      L3_2 = L3_2[L1_2]
      L3_2 = L3_2.Torturer
      L2_2[L3_2] = nil
      L2_2 = TorturePlayers
      L3_2 = TortureScenes
      L3_2 = L3_2[L1_2]
      L3_2 = L3_2.Victim
      L2_2[L3_2] = nil
      L2_2 = TriggerClientEvent
      L3_2 = "dz-torture:client:EndTorture"
      L4_2 = TortureScenes
      L4_2 = L4_2[L1_2]
      L4_2 = L4_2.Torturer
      L2_2(L3_2, L4_2)
      L2_2 = TriggerClientEvent
      L3_2 = "dz-torture:client:EndTorture"
      L4_2 = TortureScenes
      L4_2 = L4_2[L1_2]
      L4_2 = L4_2.Victim
      L2_2(L3_2, L4_2)
      L2_2 = TortureScenes
      L2_2[L1_2] = nil
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end
EndTorture = L2_1
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = tonumber
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    return
  end
  L2_2 = pairs
  L3_2 = L0_1
  L3_2 = L3_2[L1_2]
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = NetworkGetEntityFromNetworkId
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L9_2 = DoesEntityExist
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = DeleteEntity
      L10_2 = L8_2
      L9_2(L10_2)
    end
  end
  L2_2 = L0_1
  L2_2[L1_2] = nil
end
ClearPlayerEntities = L2_1
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2
  L4_2 = pairs
  L5_2 = L0_1
  L5_2 = L5_2[L2_2]
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = pairs
    L11_2 = L3_2
    L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
    for L14_2, L15_2 in L10_2, L11_2, L12_2, L13_2 do
      if L8_2 == L14_2 then
        L16_2 = NetworkGetEntityFromNetworkId
        L17_2 = L9_2
        L16_2 = L16_2(L17_2)
        L17_2 = DoesEntityExist
        L18_2 = L16_2
        L17_2 = L17_2(L18_2)
        if L17_2 then
          L17_2 = DeleteEntity
          L18_2 = L16_2
          L17_2(L18_2)
        end
        L17_2 = L0_1
        L17_2 = L17_2[L2_2]
        L17_2[L8_2] = L15_2
      end
    end
  end
end
ReplacePlayerEntities = L2_1
L2_1 = RegisterNetEvent
L3_1 = "dz-torture:server:TorturePlayer"
function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = tonumber
  L4_2 = source
  L3_2 = L3_2(L4_2)
  L4_2 = tonumber
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2
  L6_2 = A2_2
  if L3_2 == L4_2 then
    L7_2 = TriggerClientEvent
    L8_2 = "dz-torture:client:Notify"
    L9_2 = L3_2
    L10_2 = Config
    L10_2 = L10_2.Transition
    L10_2 = L10_2.notif_cant_tort_yourself
    L11_2 = 2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    return
  end
  L7_2 = TorturePlayers
  L7_2 = L7_2[L3_2]
  if L7_2 then
    L7_2 = TriggerClientEvent
    L8_2 = "dz-torture:client:Notify"
    L9_2 = L3_2
    L10_2 = Config
    L10_2 = L10_2.Transition
    L10_2 = L10_2.notif_you_already_in_tort
    L11_2 = 2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    return
  end
  L7_2 = L0_1
  L7_2 = L7_2[L3_2]
  if not L7_2 then
    L7_2 = TriggerClientEvent
    L8_2 = "dz-torture:client:Notify"
    L9_2 = L3_2
    L10_2 = Config
    L10_2 = L10_2.Transition
    L10_2 = L10_2.notif_tort_objs_not_exist
    L11_2 = 2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    return
  end
  L7_2 = TorturePlayers
  L7_2 = L7_2[L4_2]
  if L7_2 then
    L7_2 = TriggerClientEvent
    L8_2 = "dz-torture:client:Notify"
    L9_2 = L3_2
    L10_2 = Config
    L10_2 = L10_2.Transition
    L10_2 = L10_2.notif_other_already_in_tort
    L11_2 = 2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    return
  end
  L7_2 = IsPlayerOnline
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = GenerateSceneId
    L7_2 = L7_2()
    L8_2 = TortureScenes
    L9_2 = {}
    L9_2.Torturer = L3_2
    L9_2.Victim = L4_2
    L9_2.SceneCoords = L5_2
    L9_2.SceneRotation = L6_2
    L10_2 = L0_1
    L10_2 = L10_2[L3_2]
    L9_2.SceneObjects = L10_2
    L8_2[L7_2] = L9_2
    L8_2 = TorturePlayers
    L8_2[L3_2] = L7_2
    L8_2 = TorturePlayers
    L8_2[L4_2] = L7_2
    L8_2 = TriggerClientEvent
    L9_2 = "dz-torture:client:StartTorture"
    L10_2 = L3_2
    L11_2 = L4_2
    L12_2 = L5_2
    L13_2 = L6_2
    L14_2 = 1
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L8_2 = TriggerClientEvent
    L9_2 = "dz-torture:client:StartTorture"
    L10_2 = L4_2
    L11_2 = L3_2
    L12_2 = L5_2
    L13_2 = L6_2
    L14_2 = 2
    L15_2 = L0_1
    L15_2 = L15_2[L3_2]
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  end
end
L2_1(L3_1, L4_1)
L2_1 = RegisterNetEvent
L3_1 = "dz-torture:server:TortureScene"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = tostring
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = TorturePlayers
  L3_2 = L3_2[L1_2]
  if nil ~= L3_2 then
    L4_2 = TortureScenes
    L4_2 = L4_2[L3_2]
    if L4_2 then
      L4_2 = TortureScenes
      L4_2 = L4_2[L3_2]
      L4_2 = L4_2.Torturer
      Torturer = L4_2
      L4_2 = TortureScenes
      L4_2 = L4_2[L3_2]
      L4_2 = L4_2.Victim
      Victim = L4_2
      L4_2 = IsPlayerOnline
      L5_2 = Torturer
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = IsPlayerOnline
        L5_2 = Victim
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L4_2 = TriggerClientEvent
          L5_2 = "dz-torture:client:TortureScene"
          L6_2 = Torturer
          L7_2 = L2_2
          L4_2(L5_2, L6_2, L7_2)
          L4_2 = TriggerClientEvent
          L5_2 = "dz-torture:client:TortureScene"
          L6_2 = Victim
          L7_2 = L2_2
          L4_2(L5_2, L6_2, L7_2)
      end
      else
        L4_2 = EndTorture
        L5_2 = L3_2
        L4_2(L5_2)
      end
    end
  end
end
L2_1(L3_1, L4_1)
L2_1 = RegisterNetEvent
L3_1 = "dz-torture:server:EndTorture"
function L4_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = EndTorture
  L2_2 = TorturePlayers
  L2_2 = L2_2[L0_2]
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = TorturePlayers
    L1_2[L0_2] = nil
    L1_2 = TriggerClientEvent
    L2_2 = "dz-torture:client:EndTorture"
    L3_2 = L0_2
    L1_2(L2_2, L3_2)
  end
end
L2_1(L3_1, L4_1)
L2_1 = RegisterNetEvent
L3_1 = "dz-torture:server:PlayerObjectsNetId"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2
  L3_2 = L0_1
  L3_2 = L3_2[L1_2]
  if L3_2 then
    L3_2 = ReplacePlayerEntities
    L4_2 = L1_2
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = L0_1
  L3_2[L1_2] = L2_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterNetEvent
L3_1 = "dz-torture:server:ClearObjects"
function L4_1()
  local L0_2, L1_2, L2_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = ClearPlayerEntities
  L2_2 = L0_2
  L1_2(L2_2)
end
L2_1(L3_1, L4_1)
L2_1 = AddEventHandler
L3_1 = "playerDropped"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Wait
  L3_2 = 2000
  L2_2(L3_2)
  L2_2 = ClearPlayerEntities
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = EndTorture
  L3_2 = TorturePlayers
  L3_2 = L3_2[L1_2]
  L2_2(L3_2)
end
L2_1(L3_1, L4_1)