PoliceCfg = PoliceCfg or {}          -- keep existing table if already defined
PoliceCfg.Megaphone = PoliceCfg.Megaphone or {}  -- make sure subtable exists
PoliceCfg.HeliCam = PoliceCfg.HeliCam or {}  -- make sure subtable exists


-- Megaphone
PoliceCfg.Megaphone.Debug  = true
PoliceCfg.Megaphone.Range  = 200.0
PoliceCfg.Megaphone.Volume = 1.8

-- Heli Cam
PoliceCfg.HeliCam.Debug           = true
PoliceCfg.HeliCam.FOVMax          = 80.0
PoliceCfg.HeliCam.FOVMin          = 1.0   -- max zoom level (smaller fov = more zoom)
PoliceCfg.HeliCam.ZoomSpeed       = 6.0   -- camera zoom speed
PoliceCfg.HeliCam.SpeedLR         = 8.0   -- pan speed left-right
PoliceCfg.HeliCam.SpeedUD         = 8.0   -- pan speed up-down
PoliceCfg.HeliCam.ToggleHeliCam   = 26    -- INPUT_CONTEXT (E)
PoliceCfg.HeliCam.ToggleVision    = 25    -- INPUT_AIM (Right mouse button)
PoliceCfg.HeliCam.ToggleRappel    = 154   -- INPUT_DUCK (X)
PoliceCfg.HeliCam.ToggleSpotlight = 183   -- INPUT_PhoneCameraGrid (G)
PoliceCfg.HeliCam.ToggleLockOn    = 22    -- INPUT_SPRINT (Spacebar)
PoliceCfg.HeliCam.ToggleDisplay   = 44    -- INPUT_COVER (Q)
PoliceCfg.HeliCam.LightUpKey      = 246   -- INPUT_MP_TEXT_CHAT_TEAM (Y)
PoliceCfg.HeliCam.LightDownKey    = 173   -- INPUT_CELLPHONE_DOWN (Arrow Down)
PoliceCfg.HeliCam.RadiusUpKey     = 137   -- INPUT_VEH_PUSHBIKE_SPRINT (CapsLock)
PoliceCfg.HeliCam.RadiusDownKey   = 21    -- INPUT_SPRINT (Left Shift)
PoliceCfg.HeliCam.MaxTargetDist   = 700   -- max distance for lock
PoliceCfg.HeliCam.Brightness      = 1.0   -- default spotlight brightness
PoliceCfg.HeliCam.SpotRadius      = 10.0  -- default spotlight radius
PoliceCfg.HeliCam.SpeedMeasure    = "MPH" -- "Km/h" or "MPH"