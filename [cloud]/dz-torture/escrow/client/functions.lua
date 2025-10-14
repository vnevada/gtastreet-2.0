local L0_1, L1_1
function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = HasAnimDictLoaded
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = RequestAnimDict
    L2_2 = A0_2
    L1_2(L2_2)
    while true do
      L1_2 = HasAnimDictLoaded
      L2_2 = A0_2
      L1_2 = L1_2(L2_2)
      if L1_2 then
        break
      end
      L1_2 = Wait
      L2_2 = 0
      L1_2(L2_2)
    end
  end
end
RequestAndWaitAnimDict = L0_1
function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = HasModelLoaded
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = RequestModel
    L2_2 = A0_2
    L1_2(L2_2)
    while true do
      L1_2 = HasModelLoaded
      L2_2 = A0_2
      L1_2 = L1_2(L2_2)
      if L1_2 then
        break
      end
      L1_2 = Wait
      L2_2 = 0
      L1_2(L2_2)
    end
  end
end
RequestAndWaitModel = L0_1
function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = HasNamedPtfxAssetLoaded
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = RequestNamedPtfxAsset
    L2_2 = A0_2
    L1_2(L2_2)
    while true do
      L1_2 = HasNamedPtfxAssetLoaded
      L2_2 = A0_2
      L1_2 = L1_2(L2_2)
      if L1_2 then
        break
      end
      L1_2 = Wait
      L2_2 = 0
      L1_2(L2_2)
    end
  end
end
RequestAndWaitPtfx = L0_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = SceneCam
  if 0 == L0_2 then
    L0_2 = CreateCam
    L1_2 = "DEFAULT_ANIMATED_CAMERA"
    L2_2 = true
    L0_2 = L0_2(L1_2, L2_2)
    SceneCam = L0_2
    L0_2 = SetCamActive
    L1_2 = SceneCam
    L2_2 = true
    L0_2(L1_2, L2_2)
    L0_2 = RenderScriptCams
    L1_2 = true
    L2_2 = 0
    L3_2 = 3000
    L4_2 = 1
    L5_2 = 0
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
  end
end
CreateCamIfNotExist = L0_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = pairs
  L1_2 = Scenes
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = NetworkStopSynchronisedScene
    L7_2 = L5_2
    L6_2(L7_2)
  end
  L0_2 = {}
  Scenes = L0_2
end
StopSynchronisedScenes = L0_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L0_2 = GetEntityCoords
  L1_2 = PlayerPedId
  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L1_2()
  L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L1_2 = {}
  L2_2 = pairs
  L3_2 = GetActivePlayers
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L3_2()
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = PlayerId
    L8_2 = L8_2()
    if L7_2 ~= L8_2 then
      L8_2 = GetPlayerPed
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L9_2 = GetEntityCoords
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      L10_2 = L9_2 - L0_2
      L10_2 = #L10_2
      if L10_2 <= 5.0 then
        L11_2 = #L1_2
        L11_2 = L11_2 + 1
        L12_2 = {}
        L13_2 = GetPlayerServerId
        L14_2 = L7_2
        L13_2 = L13_2(L14_2)
        L12_2.id = L13_2
        L13_2 = GetPlayerName
        L14_2 = L7_2
        L13_2 = L13_2(L14_2)
        L12_2.name = L13_2
        L1_2[L11_2] = L12_2
      end
    end
  end
  return L1_2
end
GetClosestPlayers = L0_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = GetEntityCoords
  L1_2 = PlayerPedId
  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L1_2()
  L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L1_2 = {}
  L2_2 = pairs
  L3_2 = GetActivePlayers
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L3_2()
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = PlayerId
    L8_2 = L8_2()
    if L7_2 ~= L8_2 then
      L8_2 = GetPlayerPed
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L9_2 = GetEntityCoords
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      L10_2 = L9_2 - L0_2
      L10_2 = #L10_2
      if L10_2 <= 5.0 then
        L11_2 = #L1_2
        L11_2 = L11_2 + 1
        L12_2 = GetPlayerServerId
        L13_2 = L7_2
        L12_2 = L12_2(L13_2)
        L1_2[L11_2] = L12_2
      end
    end
  end
  L2_2 = TriggerServerEvent
  L3_2 = "dz-torture:server:GetNearPlayersNames"
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end
ClosestPlayersList = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = math
  L2_2 = L2_2.pi
  L2_2 = L2_2 / 180
  L3_2 = A0_2.x
  L2_2 = L2_2 * L3_2
  L1_2.x = L2_2
  L2_2 = math
  L2_2 = L2_2.pi
  L2_2 = L2_2 / 180
  L3_2 = A0_2.y
  L2_2 = L2_2 * L3_2
  L1_2.y = L2_2
  L2_2 = math
  L2_2 = L2_2.pi
  L2_2 = L2_2 / 180
  L3_2 = A0_2.z
  L2_2 = L2_2 * L3_2
  L1_2.z = L2_2
  L2_2 = {}
  L3_2 = math
  L3_2 = L3_2.sin
  L4_2 = L1_2.z
  L3_2 = L3_2(L4_2)
  L3_2 = -L3_2
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = math
  L5_2 = L5_2.cos
  L6_2 = L1_2.x
  L5_2, L6_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2 * L4_2
  L2_2.x = L3_2
  L3_2 = math
  L3_2 = L3_2.cos
  L4_2 = L1_2.z
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = math
  L5_2 = L5_2.cos
  L6_2 = L1_2.x
  L5_2, L6_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2 * L4_2
  L2_2.y = L3_2
  L3_2 = math
  L3_2 = L3_2.sin
  L4_2 = L1_2.x
  L3_2 = L3_2(L4_2)
  L2_2.z = L3_2
  return L2_2
end
RotationToDirection = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = GetGameplayCamRot
  L1_2 = L1_2()
  L2_2 = GetGameplayCamCoord
  L2_2 = L2_2()
  L3_2 = RotationToDirection
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = L2_2.x
  L6_2 = L3_2.x
  L6_2 = L6_2 * A0_2
  L5_2 = L5_2 + L6_2
  L4_2.x = L5_2
  L5_2 = L2_2.y
  L6_2 = L3_2.y
  L6_2 = L6_2 * A0_2
  L5_2 = L5_2 + L6_2
  L4_2.y = L5_2
  L5_2 = L2_2.z
  L6_2 = L3_2.z
  L6_2 = L6_2 * A0_2
  L5_2 = L5_2 + L6_2
  L4_2.z = L5_2
  L5_2 = GetShapeTestResult
  L6_2 = StartShapeTestRay
  L7_2 = L2_2.x
  L8_2 = L2_2.y
  L9_2 = L2_2.z
  L10_2 = L4_2.x
  L11_2 = L4_2.y
  L12_2 = L4_2.z
  L13_2 = -1
  L14_2 = PlayerPedId
  L14_2 = L14_2()
  L15_2 = 0
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = L6_2
  L11_2 = L7_2
  L12_2 = L9_2
  return L10_2, L11_2, L12_2
end
RayCastGamePlayCamera = L0_1
L0_1 = {}
Scaleforms = L0_1
L0_1 = {}
Instructional = L0_1
L0_1 = Scaleforms
function L1_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = RequestScaleformMovie
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  while true do
    L2_2 = HasScaleformMovieLoaded
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      break
    end
    L2_2 = Wait
    L3_2 = 0
    L2_2(L3_2)
  end
  return L1_2
end
L0_1.LoadMovie = L1_1
L0_1 = Scaleforms
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = PushScaleformMovieFunction
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = PopScaleformMovieFunctionVoid
  L2_2()
end
L0_1.PopVoid = L1_1
L0_1 = Scaleforms
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = PushScaleformMovieFunction
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = PushScaleformMovieFunctionParameterInt
  L4_2 = A2_2
  L3_2(L4_2)
  L3_2 = PopScaleformMovieFunctionVoid
  L3_2()
end
L0_1.PopInt = L1_1
L0_1 = Instructional
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = Scaleforms
  L0_2 = L0_2.LoadMovie
  L1_2 = "INSTRUCTIONAL_BUTTONS"
  L0_2 = L0_2(L1_2)
  L1_2 = Scaleforms
  L1_2 = L1_2.PopVoid
  L2_2 = L0_2
  L3_2 = "CLEAR_ALL"
  L1_2(L2_2, L3_2)
  L1_2 = Scaleforms
  L1_2 = L1_2.PopInt
  L2_2 = L0_2
  L3_2 = "SET_CLEAR_SPACE"
  L4_2 = 200
  L1_2(L2_2, L3_2, L4_2)
  return L0_2
end
L0_1.Init = L1_1
L0_1 = Instructional
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = 1
  L3_2 = #A1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = PushScaleformMovieFunction
    L7_2 = A0_2
    L8_2 = "SET_DATA_SLOT"
    L6_2(L7_2, L8_2)
    L6_2 = PushScaleformMovieFunctionParameterInt
    L7_2 = L5_2 - 1
    L6_2(L7_2)
    L6_2 = 1
    L7_2 = A1_2[L5_2]
    L7_2 = L7_2.codes
    L7_2 = #L7_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = _ENV
      L11_2 = "ScaleformMovieMethodAddParamPlayerNameString"
      L10_2 = L10_2[L11_2]
      L11_2 = GetControlInstructionalButton
      L12_2 = 0
      L13_2 = A1_2[L5_2]
      L13_2 = L13_2.codes
      L13_2 = L13_2[L9_2]
      L14_2 = true
      L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2, L14_2)
      L10_2(L11_2, L12_2, L13_2, L14_2)
    end
    L6_2 = BeginTextCommandScaleformString
    L7_2 = "STRING"
    L6_2(L7_2)
    L6_2 = AddTextComponentScaleform
    L7_2 = A1_2[L5_2]
    L7_2 = L7_2.text
    L6_2(L7_2)
    L6_2 = EndTextCommandScaleformString
    L6_2()
    L6_2 = PopScaleformMovieFunctionVoid
    L6_2()
  end
  L2_2 = Scaleforms
  L2_2 = L2_2.PopVoid
  L3_2 = A0_2
  L4_2 = "DRAW_INSTRUCTIONAL_BUTTONS"
  L2_2(L3_2, L4_2)
end
L0_1.SetControls = L1_1
L0_1 = Instructional
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Instructional
  L1_2 = L1_2.Init
  L1_2 = L1_2()
  L2_2 = Instructional
  L2_2 = L2_2.SetControls
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  return L1_2
end
L0_1.Create = L1_1