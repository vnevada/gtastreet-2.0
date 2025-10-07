SatNav = {
  ["NONE"] = {icon = 0},
  ["UP"] = {icon = 1},
  ["DOWN"] = {icon = 2},
  ["LEFT"] = {icon = 3},
  ["RIGHT"] = {icon = 4},
  ["EXIT_LEFT"] = {icon = 5},
  ["EXIT_RIGHT"] = {icon = 6},
  ["UP_LEFT"] = {icon = 7},
  ["UP_RIGHT"] = {icon = 8},
  ["MERGE_RIGHT"] = {icon = 9},
  ["MERGE_LEFT"] = {icon = 10},
  ["UTURN"] = {icon = 11},
}

MinimapScaleform = {
  scaleform = nil,
}

local function getMinimap()
  return MinimapScaleform.scaleform
end

function SetSatNavDirection(direction)
  local dir = SatNav[direction]
  if type(direction) == 'number' then
      dir = direction
  end
  if dir then
      BeginScaleformMovieMethod(getMinimap(), "SET_SATNAV_DIRECTION")
      ScaleformMovieMethodAddParamInt(dir.icon)
      EndScaleformMovieMethod()
  end
end

function SetSatNavDistance(distance)
  BeginScaleformMovieMethod(getMinimap(), "SET_SATNAV_DISTANCE")
  ScaleformMovieMethodAddParamInt(distance)
  EndScaleformMovieMethod()
end

function SetSatNavState(show)
  BeginScaleformMovieMethod(getMinimap(), (show and "SHOW_SATNAV" or "HIDE_SATNAV"))
  EndScaleformMovieMethod()
end

function SetStallWarningState(show)
  BeginScaleformMovieMethod(getMinimap(), "SHOW_STALL_WARNING")
  ScaleformMovieMethodAddParamBool(show)
  EndScaleformMovieMethod()
end

function SetAbilityGlow(show)
  BeginScaleformMovieMethod(getMinimap(), "SET_ABILITY_BAR_GLOW")
  ScaleformMovieMethodAddParamBool(show)
  EndScaleformMovieMethod()
end

function SetAbilityVisible(show)
  BeginScaleformMovieMethod(getMinimap(), "SET_ABILITY_BAR_VISIBILITY_IN_MULTIPLAYER")
  ScaleformMovieMethodAddParamBool(show)
  EndScaleformMovieMethod()
end

function ShowYoke(x, y, vis, alpha)
  BeginScaleformMovieMethod(getMinimap(), "SHOW_YOKE")
  ScaleformMovieMethodAddParamFloat(show)
  ScaleformMovieMethodAddParamFloat(show)
  ScaleformMovieMethodAddParamBool(show)
  ScaleformMovieMethodAddParamInt(alpha)
  EndScaleformMovieMethod()
end

function SetHealthArmorType(type)
  BeginScaleformMovieMethod(getMinimap(), "SETUP_HEALTH_ARMOUR")
  ScaleformMovieMethodAddParamInt(type)
  EndScaleformMovieMethod()
end

function SetHealthAmount(amount)
  BeginScaleformMovieMethod(getMinimap(), "SET_PLAYER_HEALTH")
  ScaleformMovieMethodAddParamInt(amount)
  ScaleformMovieMethodAddParamFloat(0)
  ScaleformMovieMethodAddParamFloat(2000)
  ScaleformMovieMethodAddParamBool(false)
  EndScaleformMovieMethod()
end

function SetArmorAmount(amount)
  BeginScaleformMovieMethod(getMinimap(), "SET_PLAYER_ARMOUR")
  ScaleformMovieMethodAddParamInt(amount)
  ScaleformMovieMethodAddParamFloat(0)
  ScaleformMovieMethodAddParamFloat(2000)
  EndScaleformMovieMethod()
end

function SetAbilityAmount(amount)
  BeginScaleformMovieMethod(getMinimap(), "SET_ABILITY_BAR")
  ScaleformMovieMethodAddParamInt(amount)
  ScaleformMovieMethodAddParamInt(0)
  ScaleformMovieMethodAddParamFloat(100)
  EndScaleformMovieMethod()
end

function SetAirAmount(amount)
  BeginScaleformMovieMethod(getMinimap(), "SET_AIR_BAR")
  ScaleformMovieMethodAddParamFloat(amount)
  EndScaleformMovieMethod()
end

Citizen.CreateThread(function()
    SetMapZoomDataLevel(0, 0.96, 0.9, 0.08, 0.0, 0.0) -- Level 0
    SetMapZoomDataLevel(1, 1.6, 0.9, 0.08, 0.0, 0.0) -- Level 1
    SetMapZoomDataLevel(2, 8.6, 0.9, 0.08, 0.0, 0.0) -- Level 2
    SetMapZoomDataLevel(3, 12.3, 0.9, 0.08, 0.0, 0.0) -- Level 3
    SetMapZoomDataLevel(4, 24.3, 0.9, 0.08, 0.0, 0.0) -- Level 4
    SetMapZoomDataLevel(5, 55.0, 0.0, 0.1, 2.0, 1.0) -- ZOOM_LEVEL_GOLF_COURSE
    SetMapZoomDataLevel(6, 450.0, 0.0, 0.1, 1.0, 1.0) -- ZOOM_LEVEL_INTERIOR
    SetMapZoomDataLevel(7, 4.5, 0.0, 0.0, 0.0, 0.0) -- ZOOM_LEVEL_GALLERY
    SetMapZoomDataLevel(8, 11.0, 0.0, 0.0, 2.0, 3.0) -- ZOOM_LEVEL_GALLERY_MAXIMIZE
end)

Citizen.CreateThread(function()
    -- 1) Replace mask + texture chỉ 1 lần khi resource khởi động
    RequestStreamedTextureDict("squaremap", false)
    while not HasStreamedTextureDictLoaded("squaremap") do Wait(150) end
    SetMinimapClipType(0)
    AddReplaceTexture("platform:/textures/graphics", "radarmasksm", "squaremap", "radarmasksm")
    AddReplaceTexture("platform:/textures/graphics", "radarmask1g",   "squaremap", "radarmasksm")
    SetBlipAlpha(GetNorthRadarBlip(), 0)

    -- 2) Load scaleform minimap một lần
    MinimapScaleform.scaleform = RequestScaleformMovie("minimap")
    while not HasScaleformMovieLoaded(MinimapScaleform.scaleform) do Wait(0) end

    -- 3) Vòng lặp chính: chỉ show/minimap khi đang đi xe
    local wasInVeh = false
    while true do
      	local sleep = 1000
        
        local ped = PlayerPedId()
        local inVeh = IsPedInAnyVehicle(ped, false)

        if inVeh and not wasInVeh then
            -- khi mới vừa lên xe, ép render minimap lần đầu
            SetRadarBigmapEnabled(true, false)
            sleep = 50
            SetRadarBigmapEnabled(false, false)
        end

        wasInVeh = inVeh

        if inVeh then
            -- đang lái thì show minimap, set zoom và scaleform
            DisplayRadar(true)
            SetRadarZoom(1100)

            -- nếu muốn custom zoom-level via scaleform
            BeginScaleformMovieMethod(MinimapScaleform.scaleform, "SET_ZOOM_LEVEL")
            ScaleformMovieMethodAddParamInt(3)  -- ví dụ chọn level 3
            EndScaleformMovieMethod()
			      sleep = 50
        else
            -- xuống xe thì tắt hẳn
            DisplayRadar(false)
            sleep = 1000
        end
        -- print(sleep)
        Wait(sleep)
    end
end)


