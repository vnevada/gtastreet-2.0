lib.Framework.RegisterCallback('peuren_deliveries:getStock', function(source, cb)
    cb(Stock.Get())
end)