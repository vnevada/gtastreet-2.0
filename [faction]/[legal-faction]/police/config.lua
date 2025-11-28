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
PoliceCfg.HeliCam.MaxTargetDist   = 700   -- max distance for lock
PoliceCfg.HeliCam.Brightness      = 1.0   -- default spotlight brightness
PoliceCfg.HeliCam.SpotRadius      = 10.0  -- default spotlight radius
PoliceCfg.HeliCam.SpeedMeasure    = "MPH" -- "Km/h" or "MPH"