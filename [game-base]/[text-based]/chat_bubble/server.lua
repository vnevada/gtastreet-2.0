local v = exports.core_function
-- @desc Server-side /me handling
-- @author Elio
-- @version 3.0

-- Pre-load the language
local lang = Languages[Config.language]

-- @desc Handle /me command
local function onMeCommand(source, args)
    local text = lang.prefix .. table.concat(args, " ")
    if string.len(text) < 2 then return TriggerClientEvent('CoreFunction:client:SendErrorMessage', source, source, 'Nội dung bạn nhập ~r~quá ngắn~w~.') end
    local xPlayer = ESX.GetPlayerFromId(source)
    TriggerClientEvent('3dme:shareDisplay', -1, '* ' .. text, source, 194, 163, 218, 0, 0, 0.15, 5000, 25.0)
    -- TriggerClientEvent('3dme:shareDisplay', -1, '* ' .. xPlayer.getName() .. ' ' .. text, source, 194, 163, 218, 0, 0, 0.05, 5000)
end

-- Register the command
RegisterCommand(lang.commandName, onMeCommand)