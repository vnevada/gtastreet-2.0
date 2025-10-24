Interface = {
    Data = {},

    UpdateGroup = function(source, id, page, data)
        if not source or not id or not page or not data then return end 

        lib.Groups.SendEvent(source, id, 'peuren_deliveries:updateGroupInterface', {
            page = page, data = data
        })
    end
}