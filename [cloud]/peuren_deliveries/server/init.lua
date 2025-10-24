lib = exports.peuren_lib:Core()
lib.LoadLocales()

CreateThread(function()
    Stock.Load()
end)