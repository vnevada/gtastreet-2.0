-- English
local Translations = {
    menu = {
        title = "Animations",
        description = "Hãy sử dụng hành động vào đúng bối cảnh",
        exit = "Thoát"
    },
    notifications = {
        request_cancelled = "Yêu cầu đã bị hủy.",
        request_timed_out = "Yêu cầu đã hết thời gian.",
        no_players_nearby = "Không có người chơi nào ở gần.",
        no_emote_to_cancel = "Không có biểu tượng cảm xúc để hủy.",
        quick_slot_empty = "Không tìm thấy hành động nào trên slot %{slot}.",
        waiting_for_a_decision = "Đang chờ một quyết định. Hủy bỏ"
    },
    categories = {
        all = "Tất cả",
        favorites = "Yêu thích",
        general = "Chung",
        dances = "Khiêu vũ",
        expressions = "Biểu cảm ",
        walks = "Dáng đi",
        syncedemotes = "Hành đồng chia sẽ",
    }
}

Lang = Lang or Locale:new({
    phrases = Translations,
    warnOnMissing = true
})