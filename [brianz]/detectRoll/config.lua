Config = {
    clientEvent = "onPlayerRoll",
    clientEventEnd = "onPlayerRollEnd",
    notifyServer = true,        -- set true if you also want a server notification
    serverEvent = "onPlayerRoll" -- server event name (if notifyServer = true)
}


RollAnims = {
    forward  = { dict = "move_action@generic@", name = "dive_roll_fwd" },
    backward = { dict = "move_action@generic@", name = "dive_roll_bwd" },
    left     = { dict = "move_action@generic@", name = "dive_roll_lft" },
    right    = { dict = "move_action@generic@", name = "dive_roll_rgt" },
}