Interface = {
    Data = {},

    ---@param source number
    ---@param id string
    ---@param page string
    ---@param data table
    ---@return nil
    UpdateGroup = function(source, id, page, data)
        if not source or not id or not page then return end

        lib.Groups.SendEvent(source, id, 'peuren_electricianjob:updateGroupInterface', {
            page = page, data = data
        })
    end
}