Config = {}

Config.Controls = {
    goUp = 85, -- [[Q]]
    goDown = 48, -- [[Z]]
    turnLeft = 14, -- [[SCROLLWHEEL DOWN]]
    turnRight = 15, -- [[SCROLLWHEEL UP]]
    goLeft = 34, -- [[A]]
    goRight = 35, -- [[D]]
    goForward = 32,  -- [[W]]
    goBackward = 33, -- [[S]]
    blockCommands = 47, -- [[G]]
    exitMoveMode = 74, -- [[G]]
}

Config.Offsets = { -- HOW MUCH SHOULD THE PED MOVE IN EACH DIRECTION AND (h) ROTATION
    x = 0.2,
    y = 0.2, 
    z = 0.2, 
    h = 3,
}

Config.MovementSpeed = 0.1 -- SPEED COEFFICIENT OF THE MOVEMENT, BIGGER THE NUMBER THE MORE FASTER THE MOVEMENT IS

Config.Command = "editpos"

Config.CommandSuggestion = "Di chuyển nhân vật của bạn"

Config.Lang = {
    ["move_up"] = "Di chuyển lên",
    ["move_down"] = "Di chuyển xuống",
    ["move_lr"] = "Di chuyển trái/phải",
    ["fwrd_bwrd"] = "Tiến/Lùi",
    ["rotate"] = "Xoay trái/phải",
    ["confirm"] = "Xác nhận vị trí",
    ["cancel"] = "Hủy vị trí"
}