local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = 0
L1_1 = false
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = vector3
  L3_2 = A0_2.x
  L4_2 = A0_2.y
  L5_2 = A0_2.z
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  SceneCoords = L2_2
  L2_2 = vector3
  L3_2 = 0.0
  L4_2 = 0.0
  L5_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  SceneRotation = L2_2
  L2_2 = "missfbi3_weapon_select_trolley"
  L3_2 = "missfbi3_weapon_select"
  L4_2 = {}
  L5_2 = "weapon_bench_toothpull_battery"
  L6_2 = "weapon_bench_toothpull_can"
  L7_2 = "weapon_bench_toothpull_clip1"
  L8_2 = "weapon_bench_toothpull_clip2"
  L9_2 = "weapon_bench_toothpull_pliers"
  L10_2 = "weapon_bench_toothpull_rag"
  L11_2 = "weapon_bench_toothpull_syringe"
  L12_2 = "weapon_bench_toothpull_trolley"
  L13_2 = "weapon_bench_toothpull_wrench"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  L4_2[7] = L11_2
  L4_2[8] = L12_2
  L4_2[9] = L13_2
  L5_2 = {}
  L6_2 = "weapon_select_electrocute_victim"
  L7_2 = "weapon_select_electrocute_chair"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = RequestAndWaitAnimDict
  L7_2 = L2_2
  L6_2(L7_2)
  L6_2 = RequestAndWaitAnimDict
  L7_2 = L3_2
  L6_2(L7_2)
  L6_2 = pairs
  L7_2 = Objects
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
    L12_2 = SetEntityAsMissionEntity
    L13_2 = L11_2
    L14_2 = true
    L15_2 = true
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = DeleteEntity
    L13_2 = L11_2
    L12_2(L13_2)
  end
  L6_2 = {}
  L7_2 = pairs
  L8_2 = Models
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    L13_2 = RequestAndWaitModel
    L14_2 = GetHashKey
    L15_2 = L12_2
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L14_2(L15_2)
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
    L13_2 = Objects
    L14_2 = CreateObject
    L15_2 = GetHashKey
    L16_2 = L12_2
    L15_2 = L15_2(L16_2)
    L16_2 = SceneCoords
    L17_2 = vector3
    L18_2 = 0.0
    L19_2 = 0.0
    L20_2 = 2.0
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    L16_2 = L16_2 - L17_2
    L17_2 = 1
    L18_2 = 1
    L19_2 = 0
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
    L13_2[L11_2] = L14_2
    while true do
      L13_2 = DoesEntityExist
      L14_2 = Objects
      L14_2 = L14_2[L11_2]
      L13_2 = L13_2(L14_2)
      if L13_2 then
        break
      end
      L13_2 = Wait
      L14_2 = 0
      L13_2(L14_2)
    end
    while true do
      L13_2 = NetworkDoesNetworkIdExist
      L14_2 = NetworkGetNetworkIdFromEntity
      L15_2 = Objects
      L15_2 = L15_2[L11_2]
      L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L14_2(L15_2)
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      if L13_2 then
        break
      end
      L13_2 = Wait
      L14_2 = 0
      L13_2(L14_2)
      L13_2 = NetworkRegisterEntityAsNetworked
      L14_2 = Objects
      L14_2 = L14_2[L11_2]
      L13_2(L14_2)
    end
    L13_2 = NetworkGetNetworkIdFromEntity
    L14_2 = Objects
    L14_2 = L14_2[L11_2]
    L13_2 = L13_2(L14_2)
    L6_2[L11_2] = L13_2
  end
  L7_2 = TriggerServerEvent
  L8_2 = "dz-torture:server:PlayerObjectsNetId"
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = Scenes
  L8_2 = NetworkCreateSynchronisedScene
  L9_2 = SceneCoords
  L10_2 = SceneRotation
  L11_2 = 2
  L12_2 = 0
  L13_2 = 1
  L14_2 = 1.0
  L15_2 = 0.0
  L16_2 = 1.0
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L7_2.MainScene1 = L8_2
  L7_2 = Scenes
  L8_2 = NetworkCreateSynchronisedScene
  L9_2 = SceneCoords
  L10_2 = SceneRotation
  L11_2 = 2
  L12_2 = 0
  L13_2 = 1
  L14_2 = 1.0
  L15_2 = 0.0
  L16_2 = 1.0
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L7_2.MainScene2 = L8_2
  L7_2 = Scenes
  L8_2 = NetworkCreateSynchronisedScene
  L9_2 = SceneCoords
  L10_2 = SceneRotation
  L11_2 = 2
  L12_2 = 1
  L13_2 = 0
  L14_2 = 1.0
  L15_2 = 0.0
  L16_2 = 1.0
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L7_2.MainScene3 = L8_2
  L7_2 = NetworkAddEntityToSynchronisedScene
  L8_2 = Objects
  L8_2 = L8_2.Trolley
  L9_2 = Scenes
  L9_2 = L9_2.MainScene1
  L10_2 = L2_2
  L11_2 = L4_2[8]
  L12_2 = 1000.0
  L13_2 = -1000.0
  L14_2 = 0
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = NetworkAddEntityToSynchronisedScene
  L8_2 = Objects
  L8_2 = L8_2.Jerrycan
  L9_2 = Scenes
  L9_2 = L9_2.MainScene1
  L10_2 = L2_2
  L11_2 = L4_2[2]
  L12_2 = 1000.0
  L13_2 = -1000.0
  L14_2 = 0
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = NetworkAddEntityToSynchronisedScene
  L8_2 = Objects
  L8_2 = L8_2.Battery
  L9_2 = Scenes
  L9_2 = L9_2.MainScene1
  L10_2 = L2_2
  L11_2 = L4_2[1]
  L12_2 = 1000.0
  L13_2 = -1000.0
  L14_2 = 0
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = NetworkAddEntityToSynchronisedScene
  L8_2 = Objects
  L8_2 = L8_2.Clip1
  L9_2 = Scenes
  L9_2 = L9_2.MainScene1
  L10_2 = L2_2
  L11_2 = L4_2[3]
  L12_2 = 1000.0
  L13_2 = -1000.0
  L14_2 = 0
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = NetworkAddEntityToSynchronisedScene
  L8_2 = Objects
  L8_2 = L8_2.Clip2
  L9_2 = Scenes
  L9_2 = L9_2.MainScene1
  L10_2 = L2_2
  L11_2 = L4_2[4]
  L12_2 = 1000.0
  L13_2 = -1000.0
  L14_2 = 0
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = NetworkAddEntityToSynchronisedScene
  L8_2 = Objects
  L8_2 = L8_2.Pliers
  L9_2 = Scenes
  L9_2 = L9_2.MainScene2
  L10_2 = L2_2
  L11_2 = L4_2[5]
  L12_2 = 1000.0
  L13_2 = -1000.0
  L14_2 = 0
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = NetworkAddEntityToSynchronisedScene
  L8_2 = Objects
  L8_2 = L8_2.Syringe
  L9_2 = Scenes
  L9_2 = L9_2.MainScene2
  L10_2 = L2_2
  L11_2 = L4_2[7]
  L12_2 = 1000.0
  L13_2 = -1000.0
  L14_2 = 0
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = NetworkAddEntityToSynchronisedScene
  L8_2 = Objects
  L8_2 = L8_2.Wrench
  L9_2 = Scenes
  L9_2 = L9_2.MainScene2
  L10_2 = L2_2
  L11_2 = L4_2[9]
  L12_2 = 1000.0
  L13_2 = -1000.0
  L14_2 = 0
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = NetworkAddEntityToSynchronisedScene
  L8_2 = Objects
  L8_2 = L8_2.Chair
  L9_2 = Scenes
  L9_2 = L9_2.MainScene3
  L10_2 = L3_2
  L11_2 = L5_2[2]
  L12_2 = 1000.0
  L13_2 = -1000.0
  L14_2 = 0
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = NetworkStartSynchronisedScene
  L8_2 = Scenes
  L8_2 = L8_2.MainScene1
  L7_2(L8_2)
  L7_2 = NetworkStartSynchronisedScene
  L8_2 = Scenes
  L8_2 = L8_2.MainScene2
  L7_2(L8_2)
  L7_2 = NetworkStartSynchronisedScene
  L8_2 = Scenes
  L8_2 = L8_2.MainScene3
  L7_2(L8_2)
  L7_2 = FreezeEntityPosition
  L8_2 = Objects
  L8_2 = L8_2.Chair
  L9_2 = true
  L7_2(L8_2, L9_2)
  L7_2 = SendNUIMessage
  L8_2 = {}
  L8_2.action = "hidebuttons"
  L7_2(L8_2)
  CurrentStage = nil
  TortureKitSpawned = true
end
SpawnTotureKit = L2_1
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = L1_1
  L0_2 = not L0_2
  L1_1 = L0_2
  L0_2 = L1_1
  if L0_2 then
    L0_2 = DoesEntityExist
    L1_2 = L0_1
    L0_2 = L0_2(L1_2)
    if L0_2 then
      L0_2 = SetEntityAsMissionEntity
      L1_2 = L0_1
      L2_2 = true
      L3_2 = true
      L0_2(L1_2, L2_2, L3_2)
      L0_2 = DeleteEntity
      L1_2 = L0_1
      L0_2(L1_2)
    end
    L0_2 = 0
    L1_2 = RequestAndWaitModel
    L2_2 = GetHashKey
    L3_2 = Models
    L3_2 = L3_2.Chair
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2(L3_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L1_2 = CreateObject
    L2_2 = GetHashKey
    L3_2 = Models
    L3_2 = L3_2.Chair
    L2_2 = L2_2(L3_2)
    L3_2 = 0.0
    L4_2 = 0.0
    L5_2 = 0.0
    L6_2 = false
    L7_2 = false
    L8_2 = false
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    L0_1 = L1_2
    L1_2 = Instructional
    L1_2 = L1_2.Create
    L2_2 = {}
    L3_2 = {}
    L4_2 = {}
    L5_2 = Config
    L5_2 = L5_2.Controls
    L5_2 = L5_2.Cancel
    L4_2[1] = L5_2
    L3_2.codes = L4_2
    L4_2 = Config
    L4_2 = L4_2.Transition
    L4_2 = L4_2.spawner_cancel
    L3_2.text = L4_2
    L2_2[1] = L3_2
    L3_2 = {}
    L4_2 = {}
    L5_2 = Config
    L5_2 = L5_2.Controls
    L5_2 = L5_2.Spawn
    L4_2[1] = L5_2
    L3_2.codes = L4_2
    L4_2 = Config
    L4_2 = L4_2.Transition
    L4_2 = L4_2.spawner_spawn
    L3_2.text = L4_2
    L2_2[2] = L3_2
    L3_2 = {}
    L4_2 = {}
    L5_2 = Config
    L5_2 = L5_2.Controls
    L5_2 = L5_2.RotateRight
    L6_2 = Config
    L6_2 = L6_2.Controls
    L6_2 = L6_2.RotateLeft
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.codes = L4_2
    L4_2 = Config
    L4_2 = L4_2.Transition
    L4_2 = L4_2.spawner_rotate
    L3_2.text = L4_2
    L2_2[3] = L3_2
    L1_2 = L1_2(L2_2)
    while true do
      L2_2 = L1_1
      if not L2_2 then
        break
      end
      L2_2 = Wait
      L3_2 = 0
      L2_2(L3_2)
      L2_2 = DisableControlAction
      L3_2 = 0
      L4_2 = 24
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = DisableControlAction
      L3_2 = 0
      L4_2 = 257
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = DisableControlAction
      L3_2 = 0
      L4_2 = 25
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = DisableControlAction
      L3_2 = 0
      L4_2 = Config
      L4_2 = L4_2.Controls
      L4_2 = L4_2.Spawn
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = DisableControlAction
      L3_2 = 0
      L4_2 = Config
      L4_2 = L4_2.Controls
      L4_2 = L4_2.Cancel
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = DisableControlAction
      L3_2 = 0
      L4_2 = Config
      L4_2 = L4_2.Controls
      L4_2 = L4_2.RotateLeft
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = DisableControlAction
      L3_2 = 0
      L4_2 = Config
      L4_2 = L4_2.Controls
      L4_2 = L4_2.RotateRight
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = ClearPrints
      L2_2()
      L2_2 = BeginTextCommandPrint
      L3_2 = "STRING"
      L2_2(L3_2)
      L2_2 = AddTextComponentSubstringPlayerName
      L3_2 = Config
      L3_2 = L3_2.Transition
      L3_2 = L3_2.spawner_title
      L2_2(L3_2)
      L2_2 = EndTextCommandPrint
      L3_2 = 1
      L4_2 = 1
      L2_2(L3_2, L4_2)
      L2_2 = DrawScaleformMovieFullscreen
      L3_2 = L1_2
      L4_2 = 255
      L5_2 = 255
      L6_2 = 255
      L7_2 = 255
      L8_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
      L2_2 = GetEntityCoords
      L3_2 = PlayerPedId
      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L3_2()
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
      L3_2 = RayCastGamePlayCamera
      L4_2 = 30.0
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      L6_2 = GetHeadingFromVector_2d
      L7_2 = L4_2.x
      L8_2 = L2_2.x
      L7_2 = L7_2 - L8_2
      L8_2 = L4_2.y
      L9_2 = L2_2.y
      L8_2 = L8_2 - L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L6_2 = L6_2 + L0_2
      L7_2 = vector
      L8_2 = 0.0
      L9_2 = 0.0
      L10_2 = 0.4
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L4_2 = L4_2 + L7_2
      L7_2 = SetEntityCoords
      L8_2 = L0_1
      L9_2 = L4_2
      L7_2(L8_2, L9_2)
      L7_2 = SetEntityHeading
      L8_2 = L0_1
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
      L7_2 = SetEntityAlpha
      L8_2 = L0_1
      L9_2 = 155
      L10_2 = true
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = SetEntityCollision
      L8_2 = L0_1
      L9_2 = false
      L10_2 = false
      L7_2(L8_2, L9_2, L10_2)
      if L3_2 then
        L7_2 = IsDisabledControlJustReleased
        L8_2 = 0
        L9_2 = Config
        L9_2 = L9_2.Controls
        L9_2 = L9_2.Spawn
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L7_2 = L4_2.x
          if 0 ~= L7_2 then
            L7_2 = L4_2.y
            if 0 ~= L7_2 then
              L7_2 = L4_2.z
              if 0 ~= L7_2 then
                L7_2 = RemoveTortureKitItem
                if L7_2 then
                  L7_2 = RemoveTortureKitItem
                  L7_2()
                end
                L7_2 = SpawnTotureKit
                L8_2 = L4_2
                L9_2 = L6_2 + 180.0
                L7_2(L8_2, L9_2)
              end
            end
          end
          break
        else
          L7_2 = IsDisabledControlJustReleased
          L8_2 = 0
          L9_2 = Config
          L9_2 = L9_2.Controls
          L9_2 = L9_2.Cancel
          L7_2 = L7_2(L8_2, L9_2)
          if L7_2 then
            break
          end
          L7_2 = IsDisabledControlPressed
          L8_2 = 0
          L9_2 = Config
          L9_2 = L9_2.Controls
          L9_2 = L9_2.RotateLeft
          L7_2 = L7_2(L8_2, L9_2)
          if L7_2 then
            L7_2 = GetFrameTime
            L7_2 = L7_2()
            L7_2 = 50 * L7_2
            L0_2 = L0_2 + L7_2
          else
            L7_2 = IsDisabledControlPressed
            L8_2 = 0
            L9_2 = Config
            L9_2 = L9_2.Controls
            L9_2 = L9_2.RotateRight
            L7_2 = L7_2(L8_2, L9_2)
            if L7_2 then
              L7_2 = GetFrameTime
              L7_2 = L7_2()
              L7_2 = 50 * L7_2
              L0_2 = L0_2 - L7_2
            end
          end
        end
      end
    end
    L2_2 = SetEntityAsMissionEntity
    L3_2 = L0_1
    L4_2 = true
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = DeleteEntity
    L3_2 = L0_1
    L2_2(L3_2)
    L2_2 = false
    L1_1 = L2_2
  end
end
ToggleTotureKitSpawner = L2_1
L2_1 = AddEventHandler
L3_1 = "onResourceStop"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if L1_2 == A0_2 then
    L1_2 = SetEntityAsMissionEntity
    L2_2 = L0_1
    L3_2 = true
    L4_2 = true
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = DeleteEntity
    L2_2 = L0_1
    L1_2(L2_2)
  end
end
L2_1(L3_1, L4_1)