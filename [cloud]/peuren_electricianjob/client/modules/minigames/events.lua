RegisterNUICallback("closeMinigame", function(success, cb)
    Minigames:StopMinigame(success)
    cb("ok")
end)