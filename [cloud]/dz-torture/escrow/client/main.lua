local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
Scenes = L0_1
L0_1 = {}
Objects = L0_1
L0_1 = {}
ParticleFxs = L0_1
TortureKitSpawned = false
TortureStarted = false
CurrentStage = nil
SceneCam = 0
L0_1 = vector3
L1_1 = 0.0
L2_1 = 0.0
L3_1 = 0.0
L0_1 = L0_1(L1_1, L2_1, L3_1)
SceneCoords = L0_1
L0_1 = vector3
L1_1 = 0.0
L2_1 = 0.0
L3_1 = 0.0
L0_1 = L0_1(L1_1, L2_1, L3_1)
SceneRotation = L0_1
TrollyCam = 0
L0_1 = vector3
L1_1 = 0.0
L2_1 = 0.0
L3_1 = 0.0
L0_1 = L0_1(L1_1, L2_1, L3_1)
LastKnownLocation = L0_1
OtherTorturePed = 0
OtherTorturePlayer = 0
CurrentTorturePosition = 0
AlreadyInScene = false
DisableControls = false
TortureSceneSelector = false
L0_1 = {}
ObjectsNetIds = L0_1
L0_1 = {}
L0_1.Trolley = "p_cs_trolley_01_s"
L0_1.Jerrycan = "w_am_jerrycan"
L0_1.Wrench = "prop_cs_wrench"
L0_1.Syringe = "prop_syringe_01"
L0_1.Battery = "prop_torture_01"
L0_1.Pliers = "p_pliers_01_s"
L0_1.Clip1 = "p_ld_crocclips01_s"
L0_1.Clip2 = "p_ld_crocclips02_s"
L0_1.Chair = "prop_torture_ch_01"
Models = L0_1
L0_1 = RegisterNetEvent
L1_1 = "dz-torture:client:RequestTorturePed"
function L2_1()
  local L0_2, L1_2, L2_2
  L0_2 = TriggerServerEvent
  L1_2 = "dz-torture:server:TorturePedRequested"
  L2_2 = GetCurrentPed
  L2_2 = L2_2()
  L0_2(L1_2, L2_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "dz-torture:client:StartTorture"
function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = tonumber
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  OtherTorturePlayer = L5_2
  L5_2 = tonumber
  L6_2 = A3_2
  L5_2 = L5_2(L6_2)
  CurrentTorturePosition = L5_2
  ObjectsNetIds = A4_2
  SceneCoords = A1_2
  SceneRotation = A2_2
  L5_2 = CurrentTorturePosition
  if 1 == L5_2 then
    L5_2 = GetGameTimer
    L5_2 = L5_2()
    L5_2 = L5_2 + 5000
    while true do
      L6_2 = NetworkIsPlayerActive
      L7_2 = GetPlayerFromServerId
      L8_2 = OtherTorturePlayer
      L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2)
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      if L6_2 then
        break
      end
      L6_2 = GetGameTimer
      L6_2 = L6_2()
      if not (L5_2 > L6_2) then
        break
      end
      L6_2 = Wait
      L7_2 = 0
      L6_2(L7_2)
    end
    L6_2 = NetworkIsPlayerActive
    L7_2 = GetPlayerFromServerId
    L8_2 = OtherTorturePlayer
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    if L6_2 then
      L6_2 = GetPlayerFromServerId
      L7_2 = OtherTorturePlayer
      L6_2 = L6_2(L7_2)
      L7_2 = GetGameTimer
      L7_2 = L7_2()
      L7_2 = L7_2 + 5000
      while true do
        L8_2 = DoesEntityExist
        L9_2 = GetPlayerPed
        L10_2 = L6_2
        L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L9_2(L10_2)
        L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        if L8_2 then
          break
        end
        L8_2 = GetGameTimer
        L8_2 = L8_2()
        if not (L7_2 > L8_2) then
          break
        end
        L8_2 = Wait
        L9_2 = 0
        L8_2(L9_2)
      end
      L8_2 = DoesEntityExist
      L9_2 = GetPlayerPed
      L10_2 = L6_2
      L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L9_2(L10_2)
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      if L8_2 then
        L8_2 = GetPlayerPed
        L9_2 = L6_2
        L8_2 = L8_2(L9_2)
        OtherTorturePed = L8_2
        TortureStarted = true
        L8_2 = TriggerEvent
        L9_2 = "dz-torture:client:TortureActionTriggered"
        L10_2 = CurrentTorturePosition
        L11_2 = "torture-started"
        L8_2(L9_2, L10_2, L11_2)
        L8_2 = SetEntityAsMissionEntity
        L9_2 = Objects
        L9_2 = L9_2.Chair
        L10_2 = true
        L11_2 = true
        L8_2(L9_2, L10_2, L11_2)
        L8_2 = DeleteEntity
        L9_2 = Objects
        L9_2 = L9_2.Chair
        L8_2(L9_2)
        L8_2 = Config
        L8_2 = L8_2.Debug
        if L8_2 then
          L8_2 = print
          L9_2 = "Successful loading victim player & ped"
          L8_2(L9_2)
        end
      else
        L8_2 = TriggerServerEvent
        L9_2 = "dz-torture:server:EndTorture"
        L8_2(L9_2)
        L8_2 = Config
        L8_2 = L8_2.Debug
        if L8_2 then
          L8_2 = print
          L9_2 = "Error loading victim ped"
          L10_2 = OtherTorturePlayer
          L11_2 = L6_2
          L8_2(L9_2, L10_2, L11_2)
        end
      end
    else
      L6_2 = TriggerServerEvent
      L7_2 = "dz-torture:server:EndTorture"
      L6_2(L7_2)
      L6_2 = Config
      L6_2 = L6_2.Debug
      if L6_2 then
        L6_2 = print
        L7_2 = "Error loading victim player"
        L8_2 = OtherTorturePlayer
        L9_2 = GetPlayerFromServerId
        L10_2 = OtherTorturePlayer
        L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L9_2(L10_2)
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      end
    end
  else
    L5_2 = CurrentTorturePosition
    if 2 == L5_2 then
      TortureStarted = true
      L5_2 = TriggerEvent
      L6_2 = "dz-torture:client:TortureActionTriggered"
      L7_2 = CurrentTorturePosition
      L8_2 = "torture-started"
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = {}
      L6_2 = RequestAndWaitModel
      L7_2 = GetHashKey
      L8_2 = "prop_torture_ch_01"
      L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      L6_2 = Objects
      L7_2 = CreateObject
      L8_2 = GetHashKey
      L9_2 = "prop_torture_ch_01"
      L8_2 = L8_2(L9_2)
      L9_2 = SceneCoords
      L10_2 = vector3
      L11_2 = 0.0
      L12_2 = 0.0
      L13_2 = 2.0
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L9_2 = L9_2 - L10_2
      L10_2 = 1
      L11_2 = 1
      L12_2 = 0
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      L6_2.Chair = L7_2
      while true do
        L6_2 = DoesEntityExist
        L7_2 = Objects
        L7_2 = L7_2.Chair
        L6_2 = L6_2(L7_2)
        if L6_2 then
          break
        end
        L6_2 = Wait
        L7_2 = 0
        L6_2(L7_2)
      end
      while true do
        L6_2 = NetworkDoesNetworkIdExist
        L7_2 = NetworkGetNetworkIdFromEntity
        L8_2 = Objects
        L8_2 = L8_2.Chair
        L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2)
        L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        if L6_2 then
          break
        end
        L6_2 = Wait
        L7_2 = 0
        L6_2(L7_2)
        L6_2 = NetworkRegisterEntityAsNetworked
        L7_2 = Objects
        L7_2 = L7_2.Chair
        L6_2(L7_2)
      end
      L6_2 = NetworkGetNetworkIdFromEntity
      L7_2 = Objects
      L7_2 = L7_2.Chair
      L6_2 = L6_2(L7_2)
      L5_2.Chair = L6_2
      L6_2 = Scenes
      L7_2 = NetworkCreateSynchronisedScene
      L8_2 = SceneCoords
      L9_2 = SceneRotation
      L10_2 = 2
      L11_2 = 0
      L12_2 = 1
      L13_2 = 1.0
      L14_2 = 0.0
      L15_2 = 1.0
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      L6_2.MainScene3 = L7_2
      L6_2 = NetworkAddPedToSynchronisedScene
      L7_2 = PlayerPedId
      L7_2 = L7_2()
      L8_2 = Scenes
      L8_2 = L8_2.MainScene3
      L9_2 = "missfbi3_weapon_select"
      L10_2 = "weapon_select_electrocute_victim"
      L11_2 = 1000.0
      L12_2 = -1000.0
      L13_2 = 1033
      L14_2 = 0
      L15_2 = 1000.0
      L16_2 = 0
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      L6_2 = NetworkAddEntityToSynchronisedScene
      L7_2 = Objects
      L7_2 = L7_2.Chair
      L8_2 = Scenes
      L8_2 = L8_2.MainScene3
      L9_2 = "missfbi3_weapon_select"
      L10_2 = "weapon_select_electrocute_chair"
      L11_2 = 1000.0
      L12_2 = -1000.0
      L13_2 = 0
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      L6_2 = NetworkStartSynchronisedScene
      L7_2 = Scenes
      L7_2 = L7_2.MainScene3
      L6_2(L7_2)
      L6_2 = FreezeEntityPosition
      L7_2 = Objects
      L7_2 = L7_2.Chair
      L8_2 = true
      L6_2(L7_2, L8_2)
      L6_2 = GetEntityCoords
      L7_2 = PlayerPedId
      L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2()
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      LastKnownLocation = L6_2
      L6_2 = TriggerServerEvent
      L7_2 = "dz-torture:server:PlayerObjectsNetId"
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  CurrentStage = nil
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "dz-torture:client:EndTorture"
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = CurrentTorturePosition
  if 1 == L0_2 then
    TortureStarted = false
    L0_2 = TriggerEvent
    L1_2 = "dz-torture:client:TortureActionTriggered"
    L2_2 = CurrentTorturePosition
    L3_2 = "torture-ended"
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = {}
    L1_2 = RequestAndWaitModel
    L2_2 = GetHashKey
    L3_2 = "prop_torture_ch_01"
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2(L3_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L1_2 = Objects
    L2_2 = CreateObject
    L3_2 = GetHashKey
    L4_2 = "prop_torture_ch_01"
    L3_2 = L3_2(L4_2)
    L4_2 = SceneCoords
    L5_2 = vector3
    L6_2 = 0.0
    L7_2 = 0.0
    L8_2 = 2.0
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L4_2 - L5_2
    L5_2 = 1
    L6_2 = 1
    L7_2 = 0
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    L1_2.Chair = L2_2
    while true do
      L1_2 = DoesEntityExist
      L2_2 = Objects
      L2_2 = L2_2.Chair
      L1_2 = L1_2(L2_2)
      if L1_2 then
        break
      end
      L1_2 = Wait
      L2_2 = 0
      L1_2(L2_2)
    end
    while true do
      L1_2 = NetworkDoesNetworkIdExist
      L2_2 = NetworkGetNetworkIdFromEntity
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2(L3_2)
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
      if L1_2 then
        break
      end
      L1_2 = Wait
      L2_2 = 0
      L1_2(L2_2)
      L1_2 = NetworkRegisterEntityAsNetworked
      L2_2 = Objects
      L2_2 = L2_2.Chair
      L1_2(L2_2)
    end
    L1_2 = NetworkGetNetworkIdFromEntity
    L2_2 = Objects
    L2_2 = L2_2.Chair
    L1_2 = L1_2(L2_2)
    L0_2.Chair = L1_2
    L1_2 = Scenes
    L2_2 = NetworkCreateSynchronisedScene
    L3_2 = SceneCoords
    L4_2 = SceneRotation
    L5_2 = 2
    L6_2 = 1
    L7_2 = 0
    L8_2 = 1.0
    L9_2 = 0.0
    L10_2 = 1.0
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L1_2.MainScene3 = L2_2
    L1_2 = NetworkAddEntityToSynchronisedScene
    L2_2 = Objects
    L2_2 = L2_2.Chair
    L3_2 = Scenes
    L3_2 = L3_2.MainScene3
    L4_2 = "missfbi3_weapon_select"
    L5_2 = "weapon_select_electrocute_chair"
    L6_2 = 1000.0
    L7_2 = -1000.0
    L8_2 = 0
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    L1_2 = NetworkStartSynchronisedScene
    L2_2 = Scenes
    L2_2 = L2_2.MainScene3
    L1_2(L2_2)
    L1_2 = FreezeEntityPosition
    L2_2 = Objects
    L2_2 = L2_2.Chair
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = ClearPedTasks
    L2_2 = PlayerPedId
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2()
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L1_2 = TriggerServerEvent
    L2_2 = "dz-torture:server:PlayerObjectsNetId"
    L3_2 = L0_2
    L1_2(L2_2, L3_2)
    L1_2 = SetNuiFocus
    L2_2 = false
    L3_2 = false
    L1_2(L2_2, L3_2)
    L1_2 = SendNUIMessage
    L2_2 = {}
    L2_2.action = "hideselecttorturesubscene"
    L1_2(L2_2)
    L1_2 = AlreadyInScene
    if L1_2 then
      L1_2 = DoesEntityExist
      L2_2 = Objects
      L2_2 = L2_2.Trolley
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = TortureScenes
        L1_2 = L1_2["default-exit"]
        L1_2()
      end
    end
  else
    L0_2 = CurrentTorturePosition
    if 2 == L0_2 then
      TortureStarted = false
      L0_2 = TriggerEvent
      L1_2 = "dz-torture:client:TortureActionTriggered"
      L2_2 = CurrentTorturePosition
      L3_2 = "torture-ended"
      L0_2(L1_2, L2_2, L3_2)
      L0_2 = PlayerPedId
      L0_2 = L0_2()
      L1_2 = DoesEntityExist
      L2_2 = Objects
      L2_2 = L2_2.Chair
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = SetEntityCoords
        L2_2 = L0_2
        L3_2 = GetOffsetFromEntityInWorldCoords
        L4_2 = Objects
        L4_2 = L4_2.Chair
        L5_2 = 0.0
        L6_2 = -0.7
        L7_2 = -0.4
        L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
        L1_2 = SetEntityAsMissionEntity
        L2_2 = Objects
        L2_2 = L2_2.Chair
        L3_2 = true
        L4_2 = true
        L1_2(L2_2, L3_2, L4_2)
        L1_2 = DeleteEntity
        L2_2 = Objects
        L2_2 = L2_2.Chair
        L1_2(L2_2)
      end
      L1_2 = Objects
      L1_2.Chair = nil
      L1_2 = AlreadyInScene
      if L1_2 then
        L1_2 = TortureScenes
        L1_2 = L1_2["default-exit"]
        L1_2()
      end
      L1_2 = ClearPedTasks
      L2_2 = L0_2
      L1_2(L2_2)
    end
  end
  CurrentStage = nil
  CurrentTorturePosition = 0
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "dz-torture:client:TortureScene"
function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = tostring
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = TortureScenes
  L2_2 = L2_2[A0_2]
  if L2_2 then
    L2_2 = TortureScenes
    L2_2 = L2_2[A0_2]
    L2_2()
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "dz-torture:client:OpenNearPlayersList"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "hidebuttons"
  L1_2(L2_2)
  L1_2 = SetNuiFocus
  L2_2 = true
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = TriggerScreenblurFadeIn
  L2_2 = 400
  L1_2(L2_2)
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "selectplayerslist"
  L2_2.players = A0_2
  L1_2(L2_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "TorturePlayer"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = tonumber
  L3_2 = A0_2.id
  L2_2 = L2_2(L3_2)
  L3_2 = TriggerServerEvent
  L4_2 = "dz-torture:server:TorturePlayer"
  L5_2 = L2_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = SetNuiFocus
  L4_2 = false
  L5_2 = false
  L3_2(L4_2, L5_2)
  L3_2 = TriggerScreenblurFadeOut
  L4_2 = 400
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "TortureScene"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = tostring
  L3_2 = A0_2.scene
  L2_2 = L2_2(L3_2)
  L3_2 = TriggerServerEvent
  L4_2 = "dz-torture:server:TortureScene"
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = SetNuiFocus
  L4_2 = false
  L5_2 = false
  L3_2(L4_2, L5_2)
  L3_2 = TriggerScreenblurFadeOut
  L4_2 = 400
  L3_2(L4_2)
  TortureSceneSelector = false
  L3_2 = ClearFocus
  L3_2()
  L3_2 = RenderScriptCams
  L4_2 = false
  L5_2 = true
  L6_2 = 1000
  L7_2 = true
  L8_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = DestroyCam
  L4_2 = TrollyCam
  L5_2 = false
  L3_2(L4_2, L5_2)
  TrollyCam = 0
  L3_2 = 0
  while true do
    L4_2 = 255
    if not (L3_2 < L4_2) then
      break
    end
    L4_2 = GetFrameTime
    L4_2 = L4_2()
    L4_2 = L4_2 * 500
    L3_2 = L3_2 + L4_2
    L4_2 = 255
    if L3_2 > L4_2 then
      L3_2 = 255
    end
    L4_2 = SetEntityAlpha
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = L3_2
    L6_2 = L6_2(L7_2)
    L7_2 = false
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = Wait
    L5_2 = 0
    L4_2(L5_2)
  end
  L4_2 = ResetEntityAlpha
  L5_2 = PlayerPedId
  L5_2, L6_2, L7_2, L8_2 = L5_2()
  L4_2(L5_2, L6_2, L7_2, L8_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "TortureSubScene"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = tostring
  L3_2 = A0_2.scene
  L2_2 = L2_2(L3_2)
  L3_2 = TriggerServerEvent
  L4_2 = "dz-torture:server:TortureScene"
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = SetNuiFocus
  L4_2 = false
  L5_2 = false
  L3_2(L4_2, L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "CloseMenu"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = AlreadyInScene
  if L2_2 then
    return
  end
  L2_2 = SetNuiFocus
  L3_2 = false
  L4_2 = false
  L2_2(L3_2, L4_2)
  L2_2 = TriggerScreenblurFadeOut
  L3_2 = 400
  L2_2(L3_2)
  CurrentStage = nil
  L2_2 = TortureSceneSelector
  if L2_2 then
    TortureSceneSelector = false
    L2_2 = ClearFocus
    L2_2()
    L2_2 = RenderScriptCams
    L3_2 = false
    L4_2 = true
    L5_2 = 1000
    L6_2 = true
    L7_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    L2_2 = DestroyCam
    L3_2 = TrollyCam
    L4_2 = false
    L2_2(L3_2, L4_2)
    TrollyCam = 0
    L2_2 = 0
    while true do
      L3_2 = 255
      if not (L2_2 < L3_2) then
        break
      end
      L3_2 = GetFrameTime
      L3_2 = L3_2()
      L3_2 = L3_2 * 500
      L2_2 = L2_2 + L3_2
      L3_2 = 255
      if L2_2 > L3_2 then
        L2_2 = 255
      end
      L3_2 = SetEntityAlpha
      L4_2 = PlayerPedId
      L4_2 = L4_2()
      L5_2 = math
      L5_2 = L5_2.floor
      L6_2 = L2_2
      L5_2 = L5_2(L6_2)
      L6_2 = false
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = Wait
      L4_2 = 0
      L3_2(L4_2)
    end
    L3_2 = ResetEntityAlpha
    L4_2 = PlayerPedId
    L4_2, L5_2, L6_2, L7_2 = L4_2()
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "Initiate"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2
  L3_2 = {}
  L4_2 = Config
  L4_2 = L4_2.Transition
  L3_2.translation = L4_2
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = AddEventHandler
L1_1 = "gameEventTriggered"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = TortureStarted
  if not L2_2 or "CEventNetworkEntityDamage" ~= A0_2 then
    return
  end
  L2_2 = A1_2[1]
  L3_2 = A1_2[2]
  L4_2 = A1_2[4]
  L5_2 = A1_2[7]
  if L4_2 then
    L6_2 = IsEntityAPed
    L7_2 = L2_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = IsPedAPlayer
      L7_2 = L2_2
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = IsEntityDead
        L7_2 = L2_2
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L6_2 = PlayerPedId
          L6_2 = L6_2()
          if L2_2 == L6_2 then
            L6_2 = TriggerServerEvent
            L7_2 = "dz-torture:server:EndTorture"
            L6_2(L7_2)
            L6_2 = Config
            L6_2 = L6_2.Debug
            if L6_2 then
              L6_2 = print
              L7_2 = "Torture player died"
              L6_2(L7_2)
            end
          end
        end
      end
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = CreateThread
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  while true do
    L0_2 = TortureKitSpawned
    if L0_2 then
      L0_2 = DoesEntityExist
      L1_2 = Objects
      L1_2 = L1_2.Trolley
      L0_2 = L0_2(L1_2)
      if L0_2 then
        L0_2 = AlreadyInScene
        if not L0_2 then
          L0_2 = PlayerPedId
          L0_2 = L0_2()
          L1_2 = GetEntityCoords
          L2_2 = L0_2
          L1_2 = L1_2(L2_2)
          L2_2 = GetOffsetFromEntityInWorldCoords
          L3_2 = Objects
          L3_2 = L3_2.Trolley
          L4_2 = 0.0
          L5_2 = -1.0
          L6_2 = 0.0
          L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
          L2_2 = L1_2 - L2_2
          L2_2 = #L2_2
          L3_2 = 1.5
          if L2_2 < L3_2 then
            L2_2 = CurrentStage
            if nil == L2_2 then
              L2_2 = TortureStarted
              if L2_2 then
                L2_2 = SendNUIMessage
                L3_2 = {}
                L3_2.action = "selecttorturebuttons"
                L2_2(L3_2)
                CurrentStage = "selecttorture"
              else
                L2_2 = SendNUIMessage
                L3_2 = {}
                L3_2.action = "selectplayerbuttons"
                L2_2(L3_2)
                CurrentStage = "selectplayer"
              end
            end
          else
            L2_2 = CurrentStage
            if nil ~= L2_2 then
              L2_2 = SendNUIMessage
              L3_2 = {}
              L3_2.action = "hidebuttons"
              L2_2(L3_2)
              CurrentStage = nil
            end
          end
      end
    end
    else
      L0_2 = CurrentStage
      if nil ~= L0_2 then
        L0_2 = SendNUIMessage
        L1_2 = {}
        L1_2.action = "hidebuttons"
        L0_2(L1_2)
        CurrentStage = nil
      end
    end
    L0_2 = Wait
    L1_2 = 500
    L0_2(L1_2)
  end
end
L0_1(L1_1)
L0_1 = CreateThread
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  while true do
    L0_2 = TortureKitSpawned
    if L0_2 then
      L0_2 = CurrentStage
      if nil ~= L0_2 then
        L0_2 = CurrentStage
        if "selectplayer" == L0_2 then
          L0_2 = DisableControlAction
          L1_2 = 0
          L2_2 = 23
          L3_2 = true
          L0_2(L1_2, L2_2, L3_2)
          L0_2 = DisableControlAction
          L1_2 = 1
          L2_2 = 23
          L3_2 = true
          L0_2(L1_2, L2_2, L3_2)
          L0_2 = DisableControlAction
          L1_2 = 2
          L2_2 = 23
          L3_2 = true
          L0_2(L1_2, L2_2, L3_2)
          L0_2 = DisableControlAction
          L1_2 = 0
          L2_2 = 47
          L3_2 = true
          L0_2(L1_2, L2_2, L3_2)
          L0_2 = DisableControlAction
          L1_2 = 1
          L2_2 = 47
          L3_2 = true
          L0_2(L1_2, L2_2, L3_2)
          L0_2 = DisableControlAction
          L1_2 = 2
          L2_2 = 47
          L3_2 = true
          L0_2(L1_2, L2_2, L3_2)
          L0_2 = IsDisabledControlJustReleased
          L1_2 = 0
          L2_2 = 23
          L0_2 = L0_2(L1_2, L2_2)
          if not L0_2 then
            L0_2 = IsDisabledControlJustReleased
            L1_2 = 1
            L2_2 = 23
            L0_2 = L0_2(L1_2, L2_2)
            if not L0_2 then
              L0_2 = IsDisabledControlJustReleased
              L1_2 = 2
              L2_2 = 23
              L0_2 = L0_2(L1_2, L2_2)
              if not L0_2 then
                goto lbl_63
              end
            end
          end
          L0_2 = ClosestPlayersList
          L0_2()
          L0_2 = Wait
          L1_2 = 1000
          L0_2(L1_2)
          ::lbl_63::
          L0_2 = IsDisabledControlJustReleased
          L1_2 = 0
          L2_2 = 47
          L0_2 = L0_2(L1_2, L2_2)
          if not L0_2 then
            L0_2 = IsDisabledControlJustReleased
            L1_2 = 1
            L2_2 = 47
            L0_2 = L0_2(L1_2, L2_2)
            if not L0_2 then
              L0_2 = IsDisabledControlJustReleased
              L1_2 = 2
              L2_2 = 47
              L0_2 = L0_2(L1_2, L2_2)
              if not L0_2 then
                goto lbl_98
              end
            end
          end
          L0_2 = StopSynchronisedScenes
          L0_2()
          L0_2 = TriggerServerEvent
          L1_2 = "dz-torture:server:ClearObjects"
          L0_2(L1_2)
          L0_2 = SendNUIMessage
          L1_2 = {}
          L1_2.action = "hidebuttons"
          L0_2(L1_2)
          CurrentStage = nil
          TortureKitSpawned = false
          L0_2 = AddTortureKitItem
          if L0_2 then
            L0_2 = AddTortureKitItem
            L0_2()
          end
        end
        ::lbl_98::
        L0_2 = CurrentStage
        if "selecttorture" ~= L0_2 then
          goto lbl_391
        end
        L0_2 = DisableControlAction
        L1_2 = 0
        L2_2 = 23
        L3_2 = true
        L0_2(L1_2, L2_2, L3_2)
        L0_2 = DisableControlAction
        L1_2 = 1
        L2_2 = 23
        L3_2 = true
        L0_2(L1_2, L2_2, L3_2)
        L0_2 = DisableControlAction
        L1_2 = 2
        L2_2 = 23
        L3_2 = true
        L0_2(L1_2, L2_2, L3_2)
        L0_2 = DisableControlAction
        L1_2 = 0
        L2_2 = 47
        L3_2 = true
        L0_2(L1_2, L2_2, L3_2)
        L0_2 = DisableControlAction
        L1_2 = 1
        L2_2 = 47
        L3_2 = true
        L0_2(L1_2, L2_2, L3_2)
        L0_2 = DisableControlAction
        L1_2 = 2
        L2_2 = 47
        L3_2 = true
        L0_2(L1_2, L2_2, L3_2)
        L0_2 = IsDisabledControlJustReleased
        L1_2 = 0
        L2_2 = 23
        L0_2 = L0_2(L1_2, L2_2)
        if not L0_2 then
          L0_2 = IsDisabledControlJustReleased
          L1_2 = 1
          L2_2 = 23
          L0_2 = L0_2(L1_2, L2_2)
          if not L0_2 then
            L0_2 = IsDisabledControlJustReleased
            L1_2 = 2
            L2_2 = 23
            L0_2 = L0_2(L1_2, L2_2)
            if not L0_2 then
              goto lbl_353
            end
          end
        end
        L0_2 = DoesEntityExist
        L1_2 = Objects
        L1_2 = L1_2.Trolley
        L0_2 = L0_2(L1_2)
        if L0_2 then
          L0_2 = SendNUIMessage
          L1_2 = {}
          L1_2.action = "hidebuttons"
          L0_2(L1_2)
          L0_2 = GetOffsetFromEntityInWorldCoords
          L1_2 = Objects
          L1_2 = L1_2.Trolley
          L2_2 = 0.0
          L3_2 = -0.8
          L4_2 = 1.6
          L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2)
          L1_2 = vector3
          L2_2 = -57.0
          L3_2 = 0.0
          L4_2 = GetEntityHeading
          L5_2 = Objects
          L5_2 = L5_2.Trolley
          L4_2 = L4_2(L5_2)  -- Solo una variable para el resultado
          L1_2 = L1_2(L2_2, L3_2, L4_2)
          L2_2 = CreateCamWithParams
          L3_2 = "DEFAULT_SCRIPTED_CAMERA"
          L4_2 = L0_2
          L5_2 = L1_2
          L6_2 = GetGameplayCamFov
          L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2 = L6_2()
          L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
          TrollyCam = L2_2
          L2_2 = SetCamCoord
          L3_2 = TrollyCam
          L4_2 = L0_2
          L2_2(L3_2, L4_2)
          L2_2 = SetCamRot
          L3_2 = TrollyCam
          L4_2 = L1_2
          L2_2(L3_2, L4_2)
          L2_2 = SetCamActive
          L3_2 = TrollyCam
          L4_2 = true
          L2_2(L3_2, L4_2)
          L2_2 = RenderScriptCams
          L3_2 = true
          L4_2 = true
          L5_2 = 1000
          L6_2 = true
          L7_2 = false
          L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
          L2_2 = CreateThread
          function L3_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3
            L0_3 = 255
            while L0_3 > 0 do
              L1_3 = GetFrameTime
              L1_3 = L1_3()
              L1_3 = L1_3 * 500
              L0_3 = L0_3 - L1_3
              if L0_3 < 0 then
                L0_3 = 0
              end
              L1_3 = SetEntityAlpha
              L2_3 = PlayerPedId
              L2_3 = L2_3()
              L3_3 = math
              L3_3 = L3_3.floor
              L4_3 = L0_3
              L3_3 = L3_3(L4_3)
              L4_3 = false
              L1_3(L2_3, L3_3, L4_3)
              L1_3 = Wait
              L2_3 = 0
              L1_3(L2_3)
            end
          end
          L2_2(L3_2)
          L2_2 = Wait
          L3_2 = 1000
          L2_2(L3_2)
          L2_2 = GetEntityCoords
          L3_2 = Objects
          L3_2 = L3_2.Wrench
          L2_2 = L2_2(L3_2)
          L3_2 = GetEntityCoords
          L4_2 = Objects
          L4_2 = L4_2.Pliers
          L3_2 = L3_2(L4_2)
          L4_2 = GetEntityCoords
          L5_2 = Objects
          L5_2 = L5_2.Jerrycan
          L4_2 = L4_2(L5_2)
          L5_2 = vector3
          L6_2 = 0.0
          L7_2 = 0.0
          L8_2 = 0.3
          L5_2 = L5_2(L6_2, L7_2, L8_2)
          L4_2 = L4_2 - L5_2
          L5_2 = GetEntityCoords
          L6_2 = Objects
          L6_2 = L6_2.Clip1
          L5_2 = L5_2(L6_2)
          L6_2 = GetEntityCoords
          L7_2 = Objects
          L7_2 = L7_2.Clip2
          L6_2 = L6_2(L7_2)
          L5_2 = L5_2 - L6_2
          L5_2 = L5_2 / 2
          L6_2 = GetEntityCoords
          L7_2 = Objects
          L7_2 = L7_2.Clip1
          L6_2 = L6_2(L7_2)
          L5_2 = L5_2 + L6_2
          L6_2 = GetEntityCoords
          L7_2 = Objects
          L7_2 = L7_2.Syringe
          L6_2 = L6_2(L7_2)
          L7_2 = GetHudScreenPositionFromWorldPosition
          L8_2 = L2_2.x
          L9_2 = L2_2.y
          L10_2 = L2_2.z
          L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2)
          L10_2 = GetHudScreenPositionFromWorldPosition
          L11_2 = L6_2.x
          L12_2 = L6_2.y
          L13_2 = L6_2.z
          L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2, L13_2)
          L13_2 = GetHudScreenPositionFromWorldPosition
          L14_2 = L4_2.x
          L15_2 = L4_2.y
          L16_2 = L4_2.z
          L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2, L16_2)
          L16_2 = GetHudScreenPositionFromWorldPosition
          L17_2 = L3_2.x
          L18_2 = L3_2.y
          L19_2 = L3_2.z
          L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2, L19_2)
          L19_2 = GetHudScreenPositionFromWorldPosition
          L20_2 = L5_2.x
          L21_2 = L5_2.y
          L22_2 = L5_2.z
          L19_2, L20_2, L21_2 = L19_2(L20_2, L21_2, L22_2)
          L22_2 = {}
          L23_2 = {}
          L24_2 = L8_2 * 100
          L23_2.x = L24_2
          L24_2 = L9_2 * 100
          L23_2.y = L24_2
          L24_2 = Config
          L24_2 = L24_2.Transition
          L24_2 = L24_2.scene_wrench
          L23_2.name = L24_2
          L23_2.type = "wrench"
          L24_2 = {}
          L25_2 = L11_2 * 100
          L24_2.x = L25_2
          L25_2 = L12_2 * 100
          L24_2.y = L25_2
          L25_2 = Config
          L25_2 = L25_2.Transition
          L25_2 = L25_2.scene_syringe
          L24_2.name = L25_2
          L24_2.type = "syringe"
          L25_2 = {}
          L26_2 = L14_2 * 100
          L25_2.x = L26_2
          L26_2 = L15_2 * 100
          L25_2.y = L26_2
          L26_2 = Config
          L26_2 = L26_2.Transition
          L26_2 = L26_2.scene_waterboard
          L25_2.name = L26_2
          L25_2.type = "jerrycan"
          L26_2 = {}
          L27_2 = L17_2 * 100
          L26_2.x = L27_2
          L27_2 = L18_2 * 100
          L26_2.y = L27_2
          L27_2 = Config
          L27_2 = L27_2.Transition
          L27_2 = L27_2.scene_pulltooth
          L26_2.name = L27_2
          L26_2.type = "pullTooth"
          L27_2 = {}
          L28_2 = L20_2 * 100
          L27_2.x = L28_2
          L28_2 = L21_2 * 100
          L27_2.y = L28_2
          L28_2 = Config
          L28_2 = L28_2.Transition
          L28_2 = L28_2.scene_electrocute
          L27_2.name = L28_2
          L27_2.type = "electrocute"
          L22_2[1] = L23_2
          L22_2[2] = L24_2
          L22_2[3] = L25_2
          L22_2[4] = L26_2
          L22_2[5] = L27_2
          L23_2 = SetNuiFocus
          L24_2 = true
          L25_2 = true
          L23_2(L24_2, L25_2)
          L23_2 = SendNUIMessage
          L24_2 = {}
          L24_2.action = "selecttorturescene"
          L24_2.scenes = L22_2
          L23_2(L24_2)
          TortureSceneSelector = true
        end
        ::lbl_353::
        L0_2 = IsDisabledControlJustReleased
        L1_2 = 0
        L2_2 = 47
        L0_2 = L0_2(L1_2, L2_2)
        if not L0_2 then
          L0_2 = IsDisabledControlJustReleased
          L1_2 = 1
          L2_2 = 47
          L0_2 = L0_2(L1_2, L2_2)
          if not L0_2 then
            L0_2 = IsDisabledControlJustReleased
            L1_2 = 2
            L2_2 = 47
            L0_2 = L0_2(L1_2, L2_2)
          end
        end
        if L0_2 then
          L0_2 = TriggerServerEvent
          L1_2 = "dz-torture:server:EndTorture"
          L0_2(L1_2)
          L0_2 = Config
          L0_2 = L0_2.Debug
          if L0_2 then
            L0_2 = print
            L1_2 = "Player canceled torture"
            L0_2(L1_2)
          end
          L0_2 = SendNUIMessage
          L1_2 = {}
          L1_2.action = "hidebuttons"
          L0_2(L1_2)
          CurrentStage = nil
        end
    end
    else
      L0_2 = Wait
      L1_2 = 500
      L0_2(L1_2)
    end
    ::lbl_391::
    L0_2 = Wait
    L1_2 = 0
    L0_2(L1_2)
  end
end
L0_1(L1_1)
L0_1 = CreateThread
function L1_1()
  local L0_2, L1_2, L2_2, L3_2
  while true do
    L0_2 = DisableControls
    if L0_2 then
      L0_2 = DisableAllControlActions
      L1_2 = 0
      L0_2(L1_2)
      L0_2 = EnableControlAction
      L1_2 = 0
      L2_2 = 1
      L3_2 = true
      L0_2(L1_2, L2_2, L3_2)
      L0_2 = EnableControlAction
      L1_2 = 0
      L2_2 = 2
      L3_2 = true
      L0_2(L1_2, L2_2, L3_2)
      L0_2 = EnableControlAction
      L1_2 = 0
      L2_2 = 249
      L3_2 = true
      L0_2(L1_2, L2_2, L3_2)
    else
      L0_2 = Wait
      L1_2 = 500
      L0_2(L1_2)
    end
    L0_2 = Wait
    L1_2 = 0
    L0_2(L1_2)
  end
end
L0_1(L1_1)
L0_1 = CreateThread
function L1_1()
  local L0_2, L1_2, L2_2
  while true do
    L0_2 = TortureStarted
    if L0_2 then
      L0_2 = SceneCoords
      L0_2 = L0_2.x
      if 0 ~= L0_2 then
        L0_2 = SceneCoords
        L0_2 = L0_2.y
        if 0 ~= L0_2 then
          L0_2 = SceneCoords
          L0_2 = L0_2.z
          if 0 ~= L0_2 then
            L0_2 = GetEntityCoords
            L1_2 = PlayerPedId
            L1_2, L2_2 = L1_2()
            L0_2 = L0_2(L1_2, L2_2)
            L1_2 = SceneCoords
            L0_2 = L0_2 - L1_2
            L0_2 = #L0_2
            if L0_2 > 15.0 then
              L0_2 = TriggerServerEvent
              L1_2 = "dz-torture:server:EndTorture"
              L0_2(L1_2)
              L0_2 = Config
              L0_2 = L0_2.Debug
              if L0_2 then
                L0_2 = print
                L1_2 = "Player went far from torture location"
                L0_2(L1_2)
              end
              L0_2 = Notify
              L1_2 = Config
              L1_2 = L1_2.Transition
              L1_2 = L1_2.notif_you_went_far
              L2_2 = 2
              L0_2(L1_2, L2_2)
            end
          end
        end
      end
    end
    L0_2 = Wait
    L1_2 = 1000
    L0_2(L1_2)
  end
end
L0_1(L1_1)
L0_1 = AddEventHandler
L1_1 = "onResourceStop"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if L1_2 == A0_2 then
    L1_2 = TriggerScreenblurFadeOut
    L2_2 = 400
    L1_2(L2_2)
    L1_2 = pairs
    L2_2 = Objects
    L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
    for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
      L7_2 = SetEntityAsMissionEntity
      L8_2 = L6_2
      L9_2 = true
      L10_2 = true
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = DeleteEntity
      L8_2 = L6_2
      L7_2(L8_2)
    end
    L1_2 = ResetEntityAlpha
    L2_2 = PlayerPedId
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2()
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end
end
L0_1(L1_1, L2_1)