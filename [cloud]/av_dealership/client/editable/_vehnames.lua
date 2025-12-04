local myAddonVehicles = {
    -- spawnName = is the code that you use to spawn the code (example: sultan)
    -- label = will be displayed in game
    ['buffalo4x'] = "Buffalo 4X", -- This is an example. copy/paste it and replace the values for every of your addon vehicles
    ['dl2016'] = "2015 RAM 1500",
    ['theramtrx21'] = "2021 RAM 1500 TRX",
    ['mustang65'] = "Ford Mustang 1965",
    ['sjdodge'] = "DodgeCharger SRT HellCat",
    ['yzfr7'] = "Yamaha R7",
}

function getVehicleName(model)
    dbug("getVehicleName(model)", model)
    return myAddonVehicles[model] or GetLabelText(GetDisplayNameFromVehicleModel(model)) or "Import"
end

CreateThread(function()
    for model, label in pairs(myAddonVehicles) do
	    AddTextEntry(model, label)
    end
end)