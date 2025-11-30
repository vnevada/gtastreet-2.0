







local resource = GetCurrentResourceName()

if resource == 'vCore' then return end
if GetResourceState('vCore') ~= 'started' then
    return print('^1Error: vCore is not started. Script: ' .. resource .. '^0')
end

vCore = exports['vCore']:getCore()