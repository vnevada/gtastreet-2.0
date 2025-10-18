RegisterNetEvent('peuren_electricianjob:client:TakeTool', function(data)
    if not data then return end
    Vehicle.TakeTool(data.tool, data.vehicle)
end)