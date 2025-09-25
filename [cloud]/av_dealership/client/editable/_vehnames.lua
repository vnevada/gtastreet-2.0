local myAddonVehicles = {
    -- spawnName = is the code that you use to spawn the code (example: sultan)
    -- label = will be displayed in game
    ['buffalo4x'] = "Buffalo 4X",-- This is an example. copy/paste it and replace the values for every of your addon vehicles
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