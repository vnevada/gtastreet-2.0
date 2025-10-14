local L0_1, L1_1
L0_1 = {}
TortureScenes = L0_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = pairs
  L1_2 = ParticleFxs
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = StopParticleFxLooped
    L7_2 = L5_2
    L8_2 = false
    L6_2(L7_2, L8_2)
  end
  L0_2 = {}
  ParticleFxs = L0_2
end
StopParticleFxs = L0_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L0_2 = CurrentTorturePosition
  if 1 == L0_2 then
    L0_2 = "missfbi3_weapon_select_trolley"
    L1_2 = {}
    L2_2 = "weapon_bench_toothpull_battery"
    L3_2 = "weapon_bench_toothpull_can"
    L4_2 = "weapon_bench_toothpull_clip1"
    L5_2 = "weapon_bench_toothpull_clip2"
    L6_2 = "weapon_bench_toothpull_pliers"
    L7_2 = "weapon_bench_toothpull_rag"
    L8_2 = "weapon_bench_toothpull_syringe"
    L9_2 = "weapon_bench_toothpull_trolley"
    L10_2 = "weapon_bench_toothpull_wrench"
    L1_2[1] = L2_2
    L1_2[2] = L3_2
    L1_2[3] = L4_2
    L1_2[4] = L5_2
    L1_2[5] = L6_2
    L1_2[6] = L7_2
    L1_2[7] = L8_2
    L1_2[8] = L9_2
    L1_2[9] = L10_2
    L2_2 = RequestAndWaitAnimDict
    L3_2 = L0_2
    L2_2(L3_2)
    L2_2 = Scenes
    L3_2 = NetworkCreateSynchronisedScene
    L4_2 = SceneCoords
    L5_2 = SceneRotation
    L6_2 = 2
    L7_2 = 0
    L8_2 = 1
    L9_2 = 1.0
    L10_2 = 0.0
    L11_2 = 1.0
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L2_2.MainScene1 = L3_2
    L2_2 = Scenes
    L3_2 = NetworkCreateSynchronisedScene
    L4_2 = SceneCoords
    L5_2 = SceneRotation
    L6_2 = 2
    L7_2 = 0
    L8_2 = 1
    L9_2 = 1.0
    L10_2 = 0.0
    L11_2 = 1.0
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L2_2.MainScene2 = L3_2
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Trolley
    L4_2 = Scenes
    L4_2 = L4_2.MainScene1
    L5_2 = L0_2
    L6_2 = L1_2[8]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Jerrycan
    L4_2 = Scenes
    L4_2 = L4_2.MainScene1
    L5_2 = L0_2
    L6_2 = L1_2[2]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Battery
    L4_2 = Scenes
    L4_2 = L4_2.MainScene1
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip1
    L4_2 = Scenes
    L4_2 = L4_2.MainScene1
    L5_2 = L0_2
    L6_2 = L1_2[3]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip2
    L4_2 = Scenes
    L4_2 = L4_2.MainScene1
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Pliers
    L4_2 = Scenes
    L4_2 = L4_2.MainScene2
    L5_2 = L0_2
    L6_2 = L1_2[5]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Syringe
    L4_2 = Scenes
    L4_2 = L4_2.MainScene2
    L5_2 = L0_2
    L6_2 = L1_2[7]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Wrench
    L4_2 = Scenes
    L4_2 = L4_2.MainScene2
    L5_2 = L0_2
    L6_2 = L1_2[9]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkStartSynchronisedScene
    L3_2 = Scenes
    L3_2 = L3_2.MainScene1
    L2_2(L3_2)
    L2_2 = NetworkStartSynchronisedScene
    L3_2 = Scenes
    L3_2 = L3_2.MainScene2
    L2_2(L3_2)
  else
    L0_2 = CurrentTorturePosition
    if 2 == L0_2 then
      L0_2 = "missfbi3_weapon_select"
      L1_2 = {}
      L2_2 = "weapon_select_electrocute_victim"
      L3_2 = "weapon_select_electrocute_chair"
      L1_2[1] = L2_2
      L1_2[2] = L3_2
      L2_2 = RequestAndWaitAnimDict
      L3_2 = L0_2
      L2_2(L3_2)
      L2_2 = Scenes
      L3_2 = NetworkCreateSynchronisedScene
      L4_2 = SceneCoords
      L5_2 = SceneRotation
      L6_2 = 2
      L7_2 = 0
      L8_2 = 1
      L9_2 = 1.0
      L10_2 = 0.0
      L11_2 = 1.0
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
      L2_2.MainScene3 = L3_2
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.MainScene3
      L5_2 = L0_2
      L6_2 = L1_2[1]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.MainScene3
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
      L2_2 = NetworkStartSynchronisedScene
      L3_2 = Scenes
      L3_2 = L3_2.MainScene3
      L2_2(L3_2)
    end
  end
end
L0_1.main = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = DoScreenFadeOut
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = "missfbi3_weapon_select"
  L1_2 = {}
  L2_2 = "weapon_select_wrench_player"
  L3_2 = "weapon_select_wrench_victim"
  L4_2 = "weapon_select_wrench_chair"
  L5_2 = "weapon_select_wrench_wrench"
  L6_2 = "weapon_select_wrench_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.PickingWrench = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.PickingWrench
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Wrench
    L4_2 = Scenes
    L4_2 = L4_2.PickingWrench
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.PickingWrench
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.PickingWrench
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.PickingWrench
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-wrench-intro"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "weapon_select_wrench_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = DoScreenFadeIn
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "weapon_select_wrench_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_wrench"
  L3_2 = {}
  L4_2 = "wrench_idle_player"
  L5_2 = "wrench_idle_victim"
  L6_2 = "wrench_idle_chair"
  L7_2 = "wrench_idle_wrench"
  L8_2 = "wrench_idle_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.WrenchIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.WrenchIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Wrench
    L6_2 = Scenes
    L6_2 = L6_2.WrenchIdle
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.WrenchIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.WrenchIdle
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.WrenchIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "wrench_idle_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "wrench-scenes"
    L4_2(L5_2)
  end
end
L0_1.wrench = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_wrench"
  L1_2 = {}
  L2_2 = "wrench_attack_right_player"
  L3_2 = "wrench_attack_right_victim"
  L4_2 = "wrench_attack_right_chair"
  L5_2 = "wrench_attack_right_wrench"
  L6_2 = "wrench_attack_right_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.WrenchAttackRight = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.WrenchAttackRight
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Wrench
    L4_2 = Scenes
    L4_2 = L4_2.WrenchAttackRight
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.WrenchAttackRight
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.WrenchAttackRight
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.WrenchAttackRight
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-wrench-right"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "wrench_attack_right_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "wrench_attack_right_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_wrench"
  L3_2 = {}
  L4_2 = "wrench_idle_player"
  L5_2 = "wrench_idle_victim"
  L6_2 = "wrench_idle_chair"
  L7_2 = "wrench_idle_wrench"
  L8_2 = "wrench_idle_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.WrenchIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.WrenchIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Wrench
    L6_2 = Scenes
    L6_2 = L6_2.WrenchIdle
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.WrenchIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.WrenchIdle
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.WrenchIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "wrench_idle_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "wrench-scenes"
    L4_2(L5_2)
  end
end
L0_1["wrench-right"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_wrench"
  L1_2 = {}
  L2_2 = "wrench_attack_left_player"
  L3_2 = "wrench_attack_left_victim"
  L4_2 = "wrench_attack_left_chair"
  L5_2 = "wrench_attack_left_wrench"
  L6_2 = "wrench_attack_left_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.WrenchAttackLeft = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.WrenchAttackLeft
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Wrench
    L4_2 = Scenes
    L4_2 = L4_2.WrenchAttackLeft
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.WrenchAttackLeft
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.WrenchAttackLeft
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.WrenchAttackLeft
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-wrench-left"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "wrench_attack_left_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "wrench_attack_left_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_wrench"
  L3_2 = {}
  L4_2 = "wrench_idle_player"
  L5_2 = "wrench_idle_victim"
  L6_2 = "wrench_idle_chair"
  L7_2 = "wrench_idle_wrench"
  L8_2 = "wrench_idle_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.WrenchIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.WrenchIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Wrench
    L6_2 = Scenes
    L6_2 = L6_2.WrenchIdle
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.WrenchIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.WrenchIdle
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.WrenchIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "wrench_idle_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "wrench-scenes"
    L4_2(L5_2)
  end
end
L0_1["wrench-left"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_wrench"
  L1_2 = {}
  L2_2 = "wrench_attack_mid_player"
  L3_2 = "wrench_attack_mid_victim"
  L4_2 = "wrench_attack_mid_chair"
  L5_2 = "wrench_attack_mid_wrench"
  L6_2 = "wrench_attack_mid_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.WrenchAttackMiddle = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.WrenchAttackMiddle
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Wrench
    L4_2 = Scenes
    L4_2 = L4_2.WrenchAttackMiddle
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.WrenchAttackMiddle
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.WrenchAttackMiddle
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.WrenchAttackMiddle
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-wrench-middle"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "wrench_attack_mid_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "wrench_attack_mid_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_wrench"
  L3_2 = {}
  L4_2 = "wrench_idle_player"
  L5_2 = "wrench_idle_victim"
  L6_2 = "wrench_idle_chair"
  L7_2 = "wrench_idle_wrench"
  L8_2 = "wrench_idle_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.WrenchIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.WrenchIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Wrench
    L6_2 = Scenes
    L6_2 = L6_2.WrenchIdle
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.WrenchIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.WrenchIdle
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.WrenchIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "wrench_idle_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "wrench-scenes"
    L4_2(L5_2)
  end
end
L0_1["wrench-middle"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = DoScreenFadeOut
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = TortureScenes
  L0_2 = L0_2.main
  L0_2()
  L0_2 = RenderScriptCams
  L1_2 = false
  L2_2 = false
  L3_2 = 0
  L4_2 = 1
  L5_2 = 0
  L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
  L0_2 = DestroyCam
  L1_2 = SceneCam
  L2_2 = false
  L0_2(L1_2, L2_2)
  SceneCam = 0
  L0_2 = CurrentTorturePosition
  if 1 == L0_2 then
    L0_2 = ClearPedTasks
    L1_2 = PlayerPedId
    L1_2, L2_2, L3_2, L4_2, L5_2, L6_2 = L1_2()
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
    L0_2 = SetEntityCoords
    L1_2 = PlayerPedId
    L1_2 = L1_2()
    L2_2 = GetOffsetFromEntityInWorldCoords
    L3_2 = Objects
    L3_2 = L3_2.Trolley
    L4_2 = 0.0
    L5_2 = -1.0
    L6_2 = -0.7
    L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
    L0_2 = SetEntityHeading
    L1_2 = PlayerPedId
    L1_2 = L1_2()
    L2_2 = GetEntityHeading
    L3_2 = Objects
    L3_2 = L3_2.Trolley
    L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2)
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
  end
  L0_2 = Wait
  L1_2 = 500
  L0_2(L1_2)
  L0_2 = DoScreenFadeIn
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 500
  L0_2(L1_2)
  AlreadyInScene = false
  DisableControls = false
end
L0_1["wrench-exit"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = DoScreenFadeOut
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = "missfbi3_weapon_select"
  L1_2 = {}
  L2_2 = "weapon_select_waterboard_player"
  L3_2 = "weapon_select_waterboard_victim"
  L4_2 = "weapon_select_waterboard_chair"
  L5_2 = "weapon_select_waterboard_jerrycan"
  L6_2 = "weapon_select_waterboard_rag"
  L7_2 = "weapon_select_waterboard_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.PickingJerrycan = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.PickingJerrycan
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Jerrycan
    L4_2 = Scenes
    L4_2 = L4_2.PickingJerrycan
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.PickingJerrycan
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.PickingJerrycan
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.PickingJerrycan
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-jerrycan-intro"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "weapon_select_waterboard_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = DoScreenFadeIn
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "weapon_select_waterboard_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_waterboard"
  L3_2 = {}
  L4_2 = "waterboard_idle_player"
  L5_2 = "waterboard_idle_victim"
  L6_2 = "waterboard_idle_chair"
  L7_2 = "waterboard_idle_jerrycan"
  L8_2 = "waterboard_idle_rag"
  L9_2 = "waterboard_idle_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.JerrycanIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.JerrycanIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Jerrycan
    L6_2 = Scenes
    L6_2 = L6_2.JerrycanIdle
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.JerrycanIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.JerrycanIdle
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.JerrycanIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "waterboard_idle_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "jerrycan-scenes"
    L4_2(L5_2)
  end
end
L0_1.jerrycan = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_waterboard"
  L1_2 = {}
  L2_2 = "waterboard_kick_player"
  L3_2 = "waterboard_kick_victim"
  L4_2 = "waterboard_kick_chair"
  L5_2 = "waterboard_kick_jerrycan"
  L6_2 = "waterboard_kick_rag"
  L7_2 = "waterboard_kick_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.JerrycanKickPlayer = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.JerrycanKickPlayer
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Jerrycan
    L4_2 = Scenes
    L4_2 = L4_2.JerrycanKickPlayer
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.JerrycanKickPlayer
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.JerrycanKickPlayer
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.JerrycanKickPlayer
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-jerrycan-drown"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "waterboard_kick_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "waterboard_kick_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_waterboard"
  L3_2 = {}
  L4_2 = "waterboard_loop_player"
  L5_2 = "waterboard_loop_victim"
  L6_2 = "waterboard_loop_chair"
  L7_2 = "waterboard_loop_jerrycan"
  L8_2 = "waterboard_loop_rag"
  L9_2 = "waterboard_loop_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L4_2 = RequestAndWaitPtfx
  L5_2 = "scr_fbi3"
  L4_2(L5_2)
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.JerrycanDrownLoop = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.JerrycanDrownLoop
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Jerrycan
    L6_2 = Scenes
    L6_2 = L6_2.JerrycanDrownLoop
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = UseParticleFxAsset
    L5_2 = "scr_fbi3"
    L4_2(L5_2)
    L4_2 = ParticleFxs
    L5_2 = ParticleFxs
    L5_2 = #L5_2
    L5_2 = L5_2 + 1
    L6_2 = StartNetworkedParticleFxLoopedOnEntity
    L7_2 = "scr_fbi3_dirty_water_pour"
    L8_2 = Objects
    L8_2 = L8_2.Jerrycan
    L9_2 = 0.15
    L10_2 = 0.025
    L11_2 = 0.2
    L12_2 = 0.0
    L13_2 = 0.0
    L14_2 = 0.0
    L15_2 = 1.0
    L16_2 = false
    L17_2 = false
    L18_2 = false
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L4_2[L5_2] = L6_2
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.JerrycanDrownLoop
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.JerrycanDrownLoop
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
      L4_2 = CreateThread
      function L5_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
        L0_3 = GetGameTimer
        L0_3 = L0_3()
        L0_3 = L0_3 + 2000
        while true do
          L1_3 = DoesEntityExist
          L2_3 = NetworkGetEntityFromNetworkId
          L3_3 = ObjectsNetIds
          L3_3 = L3_3.Jerrycan
          L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3 = L2_3(L3_3)
          L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
          if L1_3 then
            break
          end
          L1_3 = GetGameTimer
          L1_3 = L1_3()
          if not (L0_3 > L1_3) then
            break
          end
          L1_3 = Wait
          L2_3 = 0
          L1_3(L2_3)
        end
        L1_3 = DoesEntityExist
        L2_3 = NetworkGetEntityFromNetworkId
        L3_3 = ObjectsNetIds
        L3_3 = L3_3.Jerrycan
        L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3 = L2_3(L3_3)
        L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
        if L1_3 then
          L1_3 = Objects
          L2_3 = NetworkGetEntityFromNetworkId
          L3_3 = ObjectsNetIds
          L3_3 = L3_3.Jerrycan
          L2_3 = L2_3(L3_3)
          L1_3.Jerrycan = L2_3
          L1_3 = UseParticleFxAsset
          L2_3 = "scr_fbi3"
          L1_3(L2_3)
          L1_3 = ParticleFxs
          L2_3 = ParticleFxs
          L2_3 = #L2_3
          L2_3 = L2_3 + 1
          L3_3 = StartNetworkedParticleFxLoopedOnEntity
          L4_3 = "scr_fbi3_dirty_water_pour"
          L5_3 = Objects
          L5_3 = L5_3.Jerrycan
          L6_3 = 0.15
          L7_3 = 0.025
          L8_3 = 0.2
          L9_3 = 0.0
          L10_3 = 0.0
          L11_3 = 0.0
          L12_3 = 1.0
          L13_3 = false
          L14_3 = false
          L15_3 = false
          L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
          L1_3[L2_3] = L3_3
        end
      end
      L4_2(L5_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.JerrycanDrownLoop
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "waterboard_loop_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 2000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "jerrycan-stop"
    L4_2(L5_2)
  end
end
L0_1["jerrycan-drown"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = StopParticleFxs
  L0_2()
  L0_2 = "missfbi3_waterboard"
  L1_2 = {}
  L2_2 = "waterboard_outro_player"
  L3_2 = "waterboard_outro_victim"
  L4_2 = "waterboard_outro_chair"
  L5_2 = "waterboard_outro_jerrycan"
  L6_2 = "waterboard_outro_rag"
  L7_2 = "waterboard_outro_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.JerrycanDrownStop = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.JerrycanDrownStop
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Jerrycan
    L4_2 = Scenes
    L4_2 = L4_2.JerrycanDrownStop
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.JerrycanDrownStop
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.JerrycanDrownStop
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.JerrycanDrownStop
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-jerrycan-stop"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "waterboard_outro_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "waterboard_outro_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_waterboard"
  L3_2 = {}
  L4_2 = "waterboard_idle_player"
  L5_2 = "waterboard_idle_victim"
  L6_2 = "waterboard_idle_chair"
  L7_2 = "waterboard_idle_jerrycan"
  L8_2 = "waterboard_idle_rag"
  L9_2 = "waterboard_idle_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.JerrycanIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.JerrycanIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Jerrycan
    L6_2 = Scenes
    L6_2 = L6_2.JerrycanIdle
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.JerrycanIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.JerrycanIdle
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.JerrycanIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "waterboard_idle_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "jerrycan-scenes"
    L4_2(L5_2)
  end
end
L0_1["jerrycan-stop"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = DoScreenFadeOut
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = TortureScenes
  L0_2 = L0_2.main
  L0_2()
  L0_2 = RenderScriptCams
  L1_2 = false
  L2_2 = false
  L3_2 = 0
  L4_2 = 1
  L5_2 = 0
  L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
  L0_2 = DestroyCam
  L1_2 = SceneCam
  L2_2 = false
  L0_2(L1_2, L2_2)
  SceneCam = 0
  L0_2 = CurrentTorturePosition
  if 1 == L0_2 then
    L0_2 = ClearPedTasks
    L1_2 = PlayerPedId
    L1_2, L2_2, L3_2, L4_2, L5_2, L6_2 = L1_2()
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
    L0_2 = SetEntityCoords
    L1_2 = PlayerPedId
    L1_2 = L1_2()
    L2_2 = GetOffsetFromEntityInWorldCoords
    L3_2 = Objects
    L3_2 = L3_2.Trolley
    L4_2 = 0.0
    L5_2 = -1.0
    L6_2 = -0.7
    L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
    L0_2 = SetEntityHeading
    L1_2 = PlayerPedId
    L1_2 = L1_2()
    L2_2 = GetEntityHeading
    L3_2 = Objects
    L3_2 = L3_2.Trolley
    L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2)
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
  end
  L0_2 = Wait
  L1_2 = 500
  L0_2(L1_2)
  L0_2 = DoScreenFadeIn
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 500
  L0_2(L1_2)
  AlreadyInScene = false
  DisableControls = false
end
L0_1["jerrycan-exit"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = DoScreenFadeOut
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = "missfbi3_weapon_select"
  L1_2 = {}
  L2_2 = "weapon_select_pliers_player"
  L3_2 = "weapon_select_pliers_victim"
  L4_2 = "weapon_select_pliers_pliers"
  L5_2 = "weapon_select_pliers_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.PickingPullTooth = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.PickingPullTooth
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Pliers
    L4_2 = Scenes
    L4_2 = L4_2.PickingPullTooth
    L5_2 = L0_2
    L6_2 = L1_2[3]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.PickingPullTooth
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.PickingPullTooth
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-pullTooth-intro"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "weapon_select_pliers_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = DoScreenFadeIn
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "weapon_select_pliers_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_toothpull"
  L3_2 = {}
  L4_2 = "pull_tooth_idle_player"
  L5_2 = "pull_tooth_idle_victim"
  L6_2 = "pull_tooth_idle_pliers"
  L7_2 = "pull_tooth_idle_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 1
  L10_2 = 0
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.PullToothIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.PullToothIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Pliers
    L6_2 = Scenes
    L6_2 = L6_2.PullToothIdle
    L7_2 = L2_2
    L8_2 = L3_2[3]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.PullToothIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.PullToothIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "pull_tooth_idle_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "pullTooth-scenes"
    L4_2(L5_2)
  end
end
L0_1.pullTooth = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_toothpull"
  L1_2 = {}
  L2_2 = "pull_tooth_intro_player"
  L3_2 = "pull_tooth_intro_victim"
  L4_2 = "pull_tooth_intro_pliers"
  L5_2 = "pull_tooth_intro_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.PullToothIntro = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.PullToothIntro
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Pliers
    L4_2 = Scenes
    L4_2 = L4_2.PullToothIntro
    L5_2 = L0_2
    L6_2 = L1_2[3]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.PullToothIntro
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.PullToothIntro
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-pullTooth-pull"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "pull_tooth_intro_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "pull_tooth_intro_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_toothpull"
  L3_2 = {}
  L4_2 = "pull_tooth_loop_player"
  L5_2 = "pull_tooth_loop_victim"
  L6_2 = "pull_tooth_loop_pliers"
  L7_2 = "pull_tooth_loop_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.PullToothLoop = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.PullToothLoop
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Pliers
    L6_2 = Scenes
    L6_2 = L6_2.PullToothLoop
    L7_2 = L2_2
    L8_2 = L3_2[3]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = DoesEntityExist
    L5_2 = OtherTorturePed
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = CreateThread
      function L5_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
        L0_3 = Wait
        L1_3 = 200
        L0_3(L1_3)
        L0_3 = UseParticleFxAsset
        L1_3 = "scr_fbi3"
        L0_3(L1_3)
        L0_3 = ParticleFxs
        L1_3 = ParticleFxs
        L1_3 = #L1_3
        L1_3 = L1_3 + 1
        L2_3 = StartParticleFxLoopedOnPedBone
        L3_3 = "scr_fbi3_blood_mouth"
        L4_3 = OtherTorturePed
        L5_3 = 0.0
        L6_3 = 0.1
        L7_3 = 0.0
        L8_3 = 0.0
        L9_3 = 0.0
        L10_3 = 0.0
        L11_3 = 31086
        L12_3 = 1.0
        L13_3 = false
        L14_3 = false
        L15_3 = false
        L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
        L0_3[L1_3] = L2_3
      end
      L4_2(L5_2)
    end
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.PullToothLoop
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = CreateThread
      function L5_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
        L0_3 = Wait
        L1_3 = 200
        L0_3(L1_3)
        L0_3 = UseParticleFxAsset
        L1_3 = "scr_fbi3"
        L0_3(L1_3)
        L0_3 = ParticleFxs
        L1_3 = ParticleFxs
        L1_3 = #L1_3
        L1_3 = L1_3 + 1
        L2_3 = StartParticleFxLoopedOnPedBone
        L3_3 = "scr_fbi3_blood_mouth"
        L4_3 = PlayerPedId
        L4_3 = L4_3()
        L5_3 = 0.0
        L6_3 = 0.1
        L7_3 = 0.0
        L8_3 = 0.0
        L9_3 = 0.0
        L10_3 = 0.0
        L11_3 = 31086
        L12_3 = 1.0
        L13_3 = false
        L14_3 = false
        L15_3 = false
        L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
        L0_3[L1_3] = L2_3
      end
      L4_2(L5_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.PullToothLoop
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "pull_tooth_loop_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 2000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "pullTooth-stop"
    L4_2(L5_2)
  end
end
L0_1["pullTooth-pull"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = DoesEntityExist
  L1_2 = Objects
  L1_2 = L1_2.ToothObject
  L0_2 = L0_2(L1_2)
  if L0_2 then
    L0_2 = SetEntityAsMissionEntity
    L1_2 = Objects
    L1_2 = L1_2.ToothObject
    L2_2 = true
    L3_2 = true
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = DeleteEntity
    L1_2 = Objects
    L1_2 = L1_2.ToothObject
    L0_2(L1_2)
  end
  L0_2 = StopParticleFxs
  L0_2()
  L0_2 = "missfbi3_toothpull"
  L1_2 = {}
  L2_2 = "pull_tooth_outro_b_player"
  L3_2 = "pull_tooth_outro_b_victim"
  L4_2 = "pull_tooth_outro_b_pliers"
  L5_2 = "pull_tooth_outro_b_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.PullToothOutro = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = RequestAndWaitModel
    L3_2 = GetHashKey
    L4_2 = "prop_ld_tooth"
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2(L4_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L2_2 = Objects
    L3_2 = CreateObject
    L4_2 = GetHashKey
    L5_2 = "prop_ld_tooth"
    L4_2 = L4_2(L5_2)
    L5_2 = GetEntityCoords
    L6_2 = PlayerPedId
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L6_2()
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L6_2 = true
    L7_2 = true
    L8_2 = false
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
    L2_2.ToothObject = L3_2
    while true do
      L2_2 = NetworkDoesNetworkIdExist
      L3_2 = NetworkGetNetworkIdFromEntity
      L4_2 = Objects
      L4_2 = L4_2.ToothObject
      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2(L4_2)
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      if L2_2 then
        break
      end
      L2_2 = Wait
      L3_2 = 0
      L2_2(L3_2)
      L2_2 = NetworkRegisterEntityAsNetworked
      L3_2 = Objects
      L3_2 = L3_2.ToothObject
      L2_2(L3_2)
    end
    L2_2 = AttachEntityToEntity
    L3_2 = Objects
    L3_2 = L3_2.ToothObject
    L4_2 = PlayerPedId
    L4_2 = L4_2()
    L5_2 = GetPedBoneIndex
    L6_2 = PlayerPedId
    L6_2 = L6_2()
    L7_2 = 60309
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = 0.0
    L7_2 = 0.0
    L8_2 = 0.0
    L9_2 = 0.0
    L10_2 = 0.0
    L11_2 = 0.0
    L12_2 = false
    L13_2 = false
    L14_2 = false
    L15_2 = false
    L16_2 = 2
    L17_2 = true
    L18_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.PullToothOutro
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Pliers
    L4_2 = Scenes
    L4_2 = L4_2.PullToothOutro
    L5_2 = L0_2
    L6_2 = L1_2[3]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.PullToothOutro
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.PullToothOutro
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-pullTooth-stop"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "pull_tooth_outro_b_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "pull_tooth_outro_b_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = SetEntityAsMissionEntity
  L3_2 = Objects
  L3_2 = L3_2.ToothObject
  L4_2 = true
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = DeleteEntity
  L3_2 = Objects
  L3_2 = L3_2.ToothObject
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_toothpull"
  L3_2 = {}
  L4_2 = "pull_tooth_idle_player"
  L5_2 = "pull_tooth_idle_victim"
  L6_2 = "pull_tooth_idle_pliers"
  L7_2 = "pull_tooth_idle_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.PullToothIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.PullToothIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Pliers
    L6_2 = Scenes
    L6_2 = L6_2.PullToothIdle
    L7_2 = L2_2
    L8_2 = L3_2[3]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.PullToothIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.PullToothIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "pull_tooth_idle_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "pullTooth-scenes"
    L4_2(L5_2)
  end
end
L0_1["pullTooth-stop"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_toothpull"
  L1_2 = {}
  L2_2 = "pull_tooth_outro_player"
  L3_2 = "pull_tooth_outro_victim"
  L4_2 = "pull_tooth_outro_chair"
  L5_2 = "pull_tooth_outro_pliers"
  L6_2 = "pull_tooth_outro_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.5
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.PullToothExit = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.PullToothExit
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Pliers
    L4_2 = Scenes
    L4_2 = L4_2.PullToothExit
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.PullToothExit
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.PullToothExit
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.PullToothExit
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-pullTooth-exit"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "pull_tooth_outro_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = 6300
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = DoScreenFadeOut
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = Wait
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = TortureScenes
  L2_2 = L2_2.main
  L2_2()
  L2_2 = RenderScriptCams
  L3_2 = false
  L4_2 = false
  L5_2 = 0
  L6_2 = 1
  L7_2 = 0
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = DestroyCam
  L3_2 = SceneCam
  L4_2 = false
  L2_2(L3_2, L4_2)
  SceneCam = 0
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = ClearPedTasks
    L3_2 = PlayerPedId
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L3_2()
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = SetEntityCoords
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = GetOffsetFromEntityInWorldCoords
    L5_2 = Objects
    L5_2 = L5_2.Trolley
    L6_2 = 0.0
    L7_2 = -1.0
    L8_2 = -0.7
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = SetEntityHeading
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = GetEntityHeading
    L5_2 = Objects
    L5_2 = L5_2.Trolley
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L2_2 = Wait
  L3_2 = 500
  L2_2(L3_2)
  L2_2 = DoScreenFadeIn
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = Wait
  L3_2 = 500
  L2_2(L3_2)
  AlreadyInScene = false
  DisableControls = false
end
L0_1["pullTooth-exit"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = DoScreenFadeOut
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = "missfbi3_weapon_select"
  L1_2 = {}
  L2_2 = "weapon_select_electrocute_player"
  L3_2 = "weapon_select_electrocute_victim"
  L4_2 = "weapon_select_electrocute_chair"
  L5_2 = "weapon_select_electrocute_l_clip"
  L6_2 = "weapon_select_electrocute_r_clip"
  L7_2 = "weapon_select_electrocute_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.PickingElectrocuteClips = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.PickingElectrocuteClips
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip1
    L4_2 = Scenes
    L4_2 = L4_2.PickingElectrocuteClips
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip2
    L4_2 = Scenes
    L4_2 = L4_2.PickingElectrocuteClips
    L5_2 = L0_2
    L6_2 = L1_2[5]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.PickingElectrocuteClips
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.PickingElectrocuteClips
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.PickingElectrocuteClips
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-electrocute-intro"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "weapon_select_electrocute_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = DoScreenFadeIn
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "weapon_select_electrocute_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_electrocute"
  L3_2 = {}
  L4_2 = "clamp_wait_loop_player"
  L5_2 = "clamp_wait_loop_victim"
  L6_2 = "clamp_wait_loop_chair"
  L7_2 = "clamp_wait_loop_r_clip"
  L8_2 = "clamp_wait_loop_l_clip"
  L9_2 = "clamp_wait_loop_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.ElectrocuteIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip1
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteIdle
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip2
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteIdle
    L7_2 = L2_2
    L8_2 = L3_2[5]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteIdle
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.ElectrocuteIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "clamp_wait_loop_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "electrocute-scenes"
    L4_2(L5_2)
  end
end
L0_1.electrocute = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_electrocute"
  L1_2 = {}
  L2_2 = "clamp_right_intro_player"
  L3_2 = "clamp_right_intro_victim"
  L4_2 = "clamp_right_intro_chair"
  L5_2 = "clamp_right_intro_r_clip"
  L6_2 = "clamp_right_intro_l_clip"
  L7_2 = "clamp_right_intro_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.ElectrocuteRightIntro = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteRightIntro
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip1
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteRightIntro
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip2
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteRightIntro
    L5_2 = L0_2
    L6_2 = L1_2[5]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteRightIntro
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteRightIntro
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.ElectrocuteRightIntro
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-electrocute-right"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "clamp_right_intro_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "clamp_right_intro_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_electrocute"
  L3_2 = {}
  L4_2 = "clamp_right_loop_player"
  L5_2 = "clamp_right_loop_victim"
  L6_2 = "clamp_right_loop_chair"
  L7_2 = "clamp_right_loop_r_clip"
  L8_2 = "clamp_right_loop_l_clip"
  L9_2 = "clamp_right_loop_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.ElectrocuteRightLoop = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteRightLoop
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip1
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteRightLoop
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip2
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteRightLoop
    L7_2 = L2_2
    L8_2 = L3_2[5]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteRightLoop
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteRightLoop
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.ElectrocuteRightLoop
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "clamp_right_loop_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "electrocute-spark-stop"
    L4_2(L5_2)
  end
end
L0_1["electrocute-right"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_electrocute"
  L1_2 = {}
  L2_2 = "clamp_left_intro_player"
  L3_2 = "clamp_left_intro_victim"
  L4_2 = "clamp_left_intro_chair"
  L5_2 = "clamp_left_intro_r_clip"
  L6_2 = "clamp_left_intro_l_clip"
  L7_2 = "clamp_left_intro_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.ElectrocuteLeftIntro = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteLeftIntro
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip1
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteLeftIntro
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip2
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteLeftIntro
    L5_2 = L0_2
    L6_2 = L1_2[5]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteLeftIntro
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteLeftIntro
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.ElectrocuteLeftIntro
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-electrocute-left"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "clamp_left_intro_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "clamp_left_intro_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_electrocute"
  L3_2 = {}
  L4_2 = "clamp_left_loop_player"
  L5_2 = "clamp_left_loop_victim"
  L6_2 = "clamp_left_loop_chair"
  L7_2 = "clamp_left_loop_r_clip"
  L8_2 = "clamp_left_loop_l_clip"
  L9_2 = "clamp_left_loop_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.ElectrocuteLeftLoop = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteLeftLoop
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip1
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteLeftLoop
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip2
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteLeftLoop
    L7_2 = L2_2
    L8_2 = L3_2[5]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteLeftLoop
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteLeftLoop
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.ElectrocuteLeftLoop
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "clamp_left_loop_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "electrocute-spark-stop"
    L4_2(L5_2)
  end
end
L0_1["electrocute-left"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_electrocute"
  L1_2 = {}
  L2_2 = "electrocute_both_intro_player"
  L3_2 = "electrocute_both_intro_victim"
  L4_2 = "electrocute_both_intro_chair"
  L5_2 = "electrocute_both_intro_r_clip"
  L6_2 = "electrocute_both_intro_l_clip"
  L7_2 = "electrocute_both_intro_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.ElectrocuteBothIntro = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteBothIntro
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip1
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteBothIntro
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip2
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteBothIntro
    L5_2 = L0_2
    L6_2 = L1_2[5]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteBothIntro
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteBothIntro
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.ElectrocuteBothIntro
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-electrocute-both"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "electrocute_both_intro_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "electrocute_both_intro_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_electrocute"
  L3_2 = {}
  L4_2 = "electrocute_both_loop_player"
  L5_2 = "electrocute_both_loop_victim"
  L6_2 = "electrocute_both_loop_chair"
  L7_2 = "electrocute_both_loop_r_clip"
  L8_2 = "electrocute_both_loop_l_clip"
  L9_2 = "electrocute_both_loop_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L4_2 = RequestAndWaitPtfx
  L5_2 = "core"
  L4_2(L5_2)
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.ElectrocuteBothLoop = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteBothLoop
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip1
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteBothLoop
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip2
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteBothLoop
    L7_2 = L2_2
    L8_2 = L3_2[5]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = CreateThread
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
      L0_3 = Wait
      L1_3 = 200
      L0_3(L1_3)
      L0_3 = UseParticleFxAsset
      L1_3 = "core"
      L0_3(L1_3)
      L0_3 = ParticleFxs
      L1_3 = ParticleFxs
      L1_3 = #L1_3
      L1_3 = L1_3 + 1
      L2_3 = StartParticleFxLoopedOnPedBone
      L3_3 = "fire_ped_smoulder"
      L4_3 = OtherTorturePed
      L5_3 = 0.0
      L6_3 = 0.0
      L7_3 = 0.0
      L8_3 = 0.0
      L9_3 = 0.0
      L10_3 = 0.0
      L11_3 = 39317
      L12_3 = 1.0
      L13_3 = false
      L14_3 = false
      L15_3 = false
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
      L0_3[L1_3] = L2_3
    end
    L4_2(L5_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteBothLoop
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteBothLoop
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
      L4_2 = CreateThread
      function L5_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
        L0_3 = Wait
        L1_3 = 200
        L0_3(L1_3)
        L0_3 = UseParticleFxAsset
        L1_3 = "core"
        L0_3(L1_3)
        L0_3 = ParticleFxs
        L1_3 = ParticleFxs
        L1_3 = #L1_3
        L1_3 = L1_3 + 1
        L2_3 = StartParticleFxLoopedOnPedBone
        L3_3 = "fire_ped_smoulder"
        L4_3 = PlayerPedId
        L4_3 = L4_3()
        L5_3 = 0.0
        L6_3 = 0.0
        L7_3 = 0.0
        L8_3 = 0.0
        L9_3 = 0.0
        L10_3 = 0.0
        L11_3 = 39317
        L12_3 = 1.0
        L13_3 = false
        L14_3 = false
        L15_3 = false
        L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
        L0_3[L1_3] = L2_3
      end
      L4_2(L5_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.ElectrocuteBothLoop
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "electrocute_both_loop_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "electrocute-both-stop"
    L4_2(L5_2)
  end
end
L0_1["electrocute-both"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_electrocute"
  L1_2 = {}
  L2_2 = "electrocute_spark_player"
  L3_2 = "electrocute_spark_victim"
  L4_2 = "electrocute_spark_chair"
  L5_2 = "electrocute_spark_r_clip"
  L6_2 = "electrocute_spark_l_clip"
  L7_2 = "electrocute_spark_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = RequestAndWaitPtfx
  L3_2 = "scr_fbi3"
  L2_2(L3_2)
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.ElectrocuteSpark = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteSpark
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip1
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteSpark
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip2
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteSpark
    L5_2 = L0_2
    L6_2 = L1_2[5]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = CreateThread
    function L3_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
      L0_3 = Wait
      L1_3 = 200
      L0_3(L1_3)
      L0_3 = UseParticleFxAsset
      L1_3 = "scr_fbi3"
      L0_3(L1_3)
      L0_3 = ParticleFxs
      L1_3 = ParticleFxs
      L1_3 = #L1_3
      L1_3 = L1_3 + 1
      L2_3 = _ENV
      L3_3 = "StartNetworkedParticleFxNonLoopedOnEntity"
      L2_3 = L2_3[L3_3]
      L3_3 = "scr_fbi3_elec_sparks"
      L4_3 = Objects
      L4_3 = L4_3.Clip1
      L5_3 = 0.0
      L6_3 = 0.0
      L7_3 = 0.0
      L8_3 = 0.0
      L9_3 = 0.0
      L10_3 = 0.0
      L11_3 = 1.0
      L12_3 = false
      L13_3 = false
      L14_3 = false
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
      L0_3[L1_3] = L2_3
    end
    L2_2(L3_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteSpark
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteSpark
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.ElectrocuteSpark
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-electrocute-spark"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "electrocute_spark_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "electrocute_spark_player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_electrocute"
  L3_2 = {}
  L4_2 = "clamp_wait_loop_player"
  L5_2 = "clamp_wait_loop_victim"
  L6_2 = "clamp_wait_loop_chair"
  L7_2 = "clamp_wait_loop_r_clip"
  L8_2 = "clamp_wait_loop_l_clip"
  L9_2 = "clamp_wait_loop_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.ElectrocuteIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip1
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteIdle
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip2
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteIdle
    L7_2 = L2_2
    L8_2 = L3_2[5]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteIdle
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.ElectrocuteIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "clamp_wait_loop_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "electrocute-scenes"
    L4_2(L5_2)
  end
end
L0_1["electrocute-spark-stop"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_electrocute"
  L1_2 = {}
  L2_2 = "electrocute_both_outro_player"
  L3_2 = "electrocute_both_outro_victim"
  L4_2 = "electrocute_both_outro_chair"
  L5_2 = "electrocute_both_outro_r_clip"
  L6_2 = "electrocute_both_outro_l_clip"
  L7_2 = "electrocute_both_outro_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.ElectrocuteStop = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteStop
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip1
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteStop
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip2
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteStop
    L5_2 = L0_2
    L6_2 = L1_2[5]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteStop
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteStop
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.ElectrocuteStop
  L2_2(L3_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "electrocute_both_outro_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = 2000
  L2_2(L3_2)
  L2_2 = StopParticleFxs
  L2_2()
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "missfbi3_electrocute"
  L3_2 = {}
  L4_2 = "clamp_wait_loop_player"
  L5_2 = "clamp_wait_loop_victim"
  L6_2 = "clamp_wait_loop_chair"
  L7_2 = "clamp_wait_loop_r_clip"
  L8_2 = "clamp_wait_loop_l_clip"
  L9_2 = "clamp_wait_loop_cam"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 0
  L10_2 = 1
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.ElectrocuteIdle = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteIdle
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip1
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteIdle
    L7_2 = L2_2
    L8_2 = L3_2[4]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = NetworkAddEntityToSynchronisedScene
    L5_2 = Objects
    L5_2 = L5_2.Clip2
    L6_2 = Scenes
    L6_2 = L6_2.ElectrocuteIdle
    L7_2 = L2_2
    L8_2 = L3_2[5]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteIdle
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.ElectrocuteIdle
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.ElectrocuteIdle
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "clamp_wait_loop_cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "selecttorturesubscene"
    L5_2.scene = "electrocute-scenes"
    L4_2(L5_2)
  end
end
L0_1["electrocute-both-stop"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = "missfbi3_electrocute"
  L1_2 = {}
  L2_2 = "electrocute_both_outro_player"
  L3_2 = "electrocute_both_outro_victim"
  L4_2 = "electrocute_both_outro_chair"
  L5_2 = "electrocute_both_outro_r_clip"
  L6_2 = "electrocute_both_outro_l_clip"
  L7_2 = "electrocute_both_outro_cam"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.6
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.ElectrocuteExit = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteExit
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip1
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteExit
    L5_2 = L0_2
    L6_2 = L1_2[4]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = NetworkAddEntityToSynchronisedScene
    L3_2 = Objects
    L3_2 = L3_2.Clip2
    L4_2 = Scenes
    L4_2 = L4_2.ElectrocuteExit
    L5_2 = L0_2
    L6_2 = L1_2[5]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteExit
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.ElectrocuteExit
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.ElectrocuteExit
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-electrocute-exit"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "electrocute_both_outro_cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = Wait
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = DoScreenFadeOut
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = Wait
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = TortureScenes
  L2_2 = L2_2.main
  L2_2()
  L2_2 = RenderScriptCams
  L3_2 = false
  L4_2 = false
  L5_2 = 0
  L6_2 = 1
  L7_2 = 0
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = DestroyCam
  L3_2 = SceneCam
  L4_2 = false
  L2_2(L3_2, L4_2)
  SceneCam = 0
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = ClearPedTasks
    L3_2 = PlayerPedId
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L3_2()
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = SetEntityCoords
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = GetOffsetFromEntityInWorldCoords
    L5_2 = Objects
    L5_2 = L5_2.Trolley
    L6_2 = 0.0
    L7_2 = -1.0
    L8_2 = -0.7
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = SetEntityHeading
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = GetEntityHeading
    L5_2 = Objects
    L5_2 = L5_2.Trolley
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L2_2 = Wait
  L3_2 = 500
  L2_2(L3_2)
  L2_2 = DoScreenFadeIn
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = Wait
  L3_2 = 500
  L2_2(L3_2)
  AlreadyInScene = false
  DisableControls = false
end
L0_1["electrocute-exit"] = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = DoScreenFadeOut
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = "MISSFBI3_SYRINGE"
  L1_2 = {}
  L2_2 = "Weapon_Select_Syringe_Player"
  L3_2 = "flatline_intro_victim"
  L4_2 = "flatline_intro_chair"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L2_2 = RequestAndWaitAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = Scenes
  L3_2 = NetworkCreateSynchronisedScene
  L4_2 = SceneCoords
  L5_2 = SceneRotation
  L6_2 = 2
  L7_2 = 1
  L8_2 = 0
  L9_2 = 1.0
  L10_2 = 0.0
  L11_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.SyringeSelect = L3_2
  L2_2 = CurrentTorturePosition
  if 1 == L2_2 then
    L2_2 = NetworkAddPedToSynchronisedScene
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = Scenes
    L4_2 = L4_2.SyringeSelect
    L5_2 = L0_2
    L6_2 = L1_2[1]
    L7_2 = 1000.0
    L8_2 = -1000.0
    L9_2 = 1033
    L10_2 = 0
    L11_2 = 1000.0
    L12_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = AttachEntityToEntity
    L3_2 = Objects
    L3_2 = L3_2.Syringe
    L4_2 = PlayerPedId
    L4_2 = L4_2()
    L5_2 = GetPedBoneIndex
    L6_2 = PlayerPedId
    L6_2 = L6_2()
    L7_2 = 28422
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = 0.0
    L7_2 = 0.0
    L8_2 = 0.0
    L9_2 = 0.0
    L10_2 = 0.0
    L11_2 = 0.0
    L12_2 = false
    L13_2 = false
    L14_2 = false
    L15_2 = false
    L16_2 = 2
    L17_2 = true
    L18_2 = 0
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  else
    L2_2 = CurrentTorturePosition
    if 2 == L2_2 then
      L2_2 = NetworkAddPedToSynchronisedScene
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = Scenes
      L4_2 = L4_2.SyringeSelect
      L5_2 = L0_2
      L6_2 = L1_2[2]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 1033
      L10_2 = 0
      L11_2 = 1000.0
      L12_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L2_2 = NetworkAddEntityToSynchronisedScene
      L3_2 = Objects
      L3_2 = L3_2.Chair
      L4_2 = Scenes
      L4_2 = L4_2.SyringeSelect
      L5_2 = L0_2
      L6_2 = L1_2[3]
      L7_2 = 1000.0
      L8_2 = -1000.0
      L9_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L2_2 = NetworkStartSynchronisedScene
  L3_2 = Scenes
  L3_2 = L3_2.SyringeSelect
  L2_2(L3_2)
  L2_2 = TriggerEvent
  L3_2 = "dz-torture:client:TortureActionTriggered"
  L4_2 = CurrentTorturePosition
  L5_2 = "scene-syringe"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = CreateCamIfNotExist
  L2_2()
  L2_2 = PlayCamAnim
  L3_2 = SceneCam
  L4_2 = "Weapon_Select_Syringe_Cam"
  L5_2 = L0_2
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 0
  L9_2 = 2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = DoScreenFadeIn
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = Wait
  L3_2 = GetAnimDuration
  L4_2 = L0_2
  L5_2 = "Weapon_Select_Syringe_Player"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 1000
  L3_2 = L3_2 - 10
  L2_2(L3_2)
  L2_2 = TortureStarted
  if not L2_2 then
    return
  end
  L2_2 = "MISSFBI3_SYRINGE"
  L3_2 = {}
  L4_2 = "Syringe_Use_Player"
  L5_2 = "Syringe_Use_Victim"
  L6_2 = "Syringe_Use_Chair"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L4_2 = RequestAndWaitAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = Scenes
  L5_2 = NetworkCreateSynchronisedScene
  L6_2 = SceneCoords
  L7_2 = SceneRotation
  L8_2 = 2
  L9_2 = 1
  L10_2 = 0
  L11_2 = 1.0
  L12_2 = 0.0
  L13_2 = 1.0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2.SyringeUsage = L5_2
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = NetworkAddPedToSynchronisedScene
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = Scenes
    L6_2 = L6_2.SyringeUsage
    L7_2 = L2_2
    L8_2 = L3_2[1]
    L9_2 = 1000.0
    L10_2 = -1000.0
    L11_2 = 1033
    L12_2 = 0
    L13_2 = 1000.0
    L14_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  else
    L4_2 = CurrentTorturePosition
    if 2 == L4_2 then
      L4_2 = NetworkAddPedToSynchronisedScene
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = Scenes
      L6_2 = L6_2.SyringeUsage
      L7_2 = L2_2
      L8_2 = L3_2[2]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 1033
      L12_2 = 0
      L13_2 = 1000.0
      L14_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L4_2 = NetworkAddEntityToSynchronisedScene
      L5_2 = Objects
      L5_2 = L5_2.Chair
      L6_2 = Scenes
      L6_2 = L6_2.SyringeUsage
      L7_2 = L2_2
      L8_2 = L3_2[3]
      L9_2 = 1000.0
      L10_2 = -1000.0
      L11_2 = 0
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L4_2 = NetworkStartSynchronisedScene
  L5_2 = Scenes
  L5_2 = L5_2.SyringeUsage
  L4_2(L5_2)
  L4_2 = CreateCamIfNotExist
  L4_2()
  L4_2 = PlayCamAnim
  L5_2 = SceneCam
  L6_2 = "Syringe_Use_Cam"
  L7_2 = L2_2
  L8_2 = SceneCoords
  L9_2 = SceneRotation
  L10_2 = 0
  L11_2 = 2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Wait
  L5_2 = GetAnimDuration
  L6_2 = L2_2
  L7_2 = "Syringe_Use_Player"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2 * 1000
  L5_2 = L5_2 - 1010
  L4_2(L5_2)
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = DetachEntity
    L5_2 = Objects
    L5_2 = L5_2.Syringe
    L6_2 = false
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = TortureStarted
  if not L4_2 then
    return
  end
  L4_2 = DoScreenFadeOut
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = TortureScenes
  L4_2 = L4_2.main
  L4_2()
  L4_2 = RenderScriptCams
  L5_2 = false
  L6_2 = false
  L7_2 = 0
  L8_2 = 1
  L9_2 = 0
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = DestroyCam
  L5_2 = SceneCam
  L6_2 = false
  L4_2(L5_2, L6_2)
  SceneCam = 0
  L4_2 = CurrentTorturePosition
  if 1 == L4_2 then
    L4_2 = ClearPedTasks
    L5_2 = PlayerPedId
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L5_2()
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L4_2 = SetEntityCoords
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = GetOffsetFromEntityInWorldCoords
    L7_2 = Objects
    L7_2 = L7_2.Trolley
    L8_2 = 0.0
    L9_2 = -1.0
    L10_2 = -0.7
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L4_2 = SetEntityHeading
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = GetEntityHeading
    L7_2 = Objects
    L7_2 = L7_2.Trolley
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L4_2 = Wait
  L5_2 = 500
  L4_2(L5_2)
  L4_2 = DoScreenFadeIn
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = Wait
  L5_2 = 500
  L4_2(L5_2)
  AlreadyInScene = false
  DisableControls = false
end
L0_1.syringe = L1_1
L0_1 = TortureScenes
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  AlreadyInScene = true
  DisableControls = true
  L0_2 = DoScreenFadeOut
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = StopParticleFxs
  L0_2()
  L0_2 = CurrentTorturePosition
  if 1 == L0_2 then
    L0_2 = DetachEntity
    L1_2 = Objects
    L1_2 = L1_2.Syringe
    L2_2 = false
    L3_2 = true
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = SetEntityAsMissionEntity
    L1_2 = Objects
    L1_2 = L1_2.ToothObject
    L2_2 = true
    L3_2 = true
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = DeleteEntity
    L1_2 = Objects
    L1_2 = L1_2.ToothObject
    L0_2(L1_2)
  end
  L0_2 = Wait
  L1_2 = 10
  L0_2(L1_2)
  L0_2 = CurrentTorturePosition
  if 1 == L0_2 then
    L0_2 = TortureScenes
    L0_2 = L0_2.main
    L0_2()
  end
  L0_2 = RenderScriptCams
  L1_2 = false
  L2_2 = false
  L3_2 = 0
  L4_2 = 1
  L5_2 = 0
  L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
  L0_2 = DestroyCam
  L1_2 = SceneCam
  L2_2 = false
  L0_2(L1_2, L2_2)
  SceneCam = 0
  L0_2 = CurrentTorturePosition
  if 1 == L0_2 then
    L0_2 = ClearPedTasks
    L1_2 = PlayerPedId
    L1_2, L2_2, L3_2, L4_2, L5_2, L6_2 = L1_2()
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
    L0_2 = SetEntityCoords
    L1_2 = PlayerPedId
    L1_2 = L1_2()
    L2_2 = GetOffsetFromEntityInWorldCoords
    L3_2 = Objects
    L3_2 = L3_2.Trolley
    L4_2 = 0.0
    L5_2 = -1.0
    L6_2 = -0.7
    L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
    L0_2 = SetEntityHeading
    L1_2 = PlayerPedId
    L1_2 = L1_2()
    L2_2 = GetEntityHeading
    L3_2 = Objects
    L3_2 = L3_2.Trolley
    L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2)
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
  end
  L0_2 = Wait
  L1_2 = 500
  L0_2(L1_2)
  L0_2 = DoScreenFadeIn
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = Wait
  L1_2 = 500
  L0_2(L1_2)
  AlreadyInScene = false
  DisableControls = false
end
L0_1["default-exit"] = L1_1