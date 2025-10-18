lib = exports.peuren_lib:Core()
lib.LoadLocales()

Citizen.CreateThread(function()
    Calls.Init()

    while true do
        Citizen.Wait(60000)
        for k,_ in pairs(Players.Data) do
            Players.CheckSkillsOverTime(k)
        end
    end
end)