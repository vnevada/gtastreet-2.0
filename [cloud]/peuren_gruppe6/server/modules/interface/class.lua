Interface = {
    Data = {},

    UpdateGroup = function(source, id, page, data)
        if not source or not id or not page then return end

        lib.Groups.SendEvent(source, id, 'peuren_gruppe6:updateGroupInterface', {
            page = page,
            data = data
        })
    end
}