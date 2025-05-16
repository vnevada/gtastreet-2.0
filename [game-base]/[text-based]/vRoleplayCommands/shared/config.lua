Config = {}

Config.Logs = {
    Enable  = true,
    Name    = 'GTA:S @ Chat Logs'
}

Config.Commands = {
    ['b'] = {
        cmd     = 'b',
        color   = {r = 191, g = 191, b = 191},
        hook    = 'https://discord.com/api/webhooks/1270671505457676330/6KJoIoQxTjCxKpx-71SU15tYD5Myhgs459wFBj_kR9dsUnTqOLp3SebpHllmLEamtUbl',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/b', 'Dùng để trò chuyện nội dung OOC với những người chơi ở gần.', {
                {name = "nội dung", help = "Nội dung sẽ hiển thị lên kênh chat: (( [1] Nevada Houston: Back to IC ))"}
            })
        end
    },
    ['ooc'] = {
        cmd     = 'ooc',
        color   = {r = 189, g = 223, b = 240},
        hook    = 'https://discord.com/api/webhooks/1270671679747784797/zh6u5ytE1dSJC4xqcmbLwgN7bA2ewDo0efz_Yy13xRWOfv2xaVQEpDVVLExy0ccS9taf',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/ooc', 'Dùng để trò chuyện nội dung OOC toàn máy chủ.', {
                { name = "nội dung", help = "Nội dung sẽ hiển thị lên kênh chat: (( [Global - 1] Nevada Houston: Hi, everyone... ))" }
            })
        end
    },
    ['me'] = {
        cmd     = 'me',
        color   = {r = 194, g = 162, b = 218},
        hook    = 'https://discord.com/api/webhooks/1270671788506087424/XAnG5_TyfTHaCH-IZiycvsqv-LN7dG5Lg10upx1e9ImQzTnUYqqFg-ve5xHw7CRpdLaq',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/me', 'Dùng để miêu tả hành động mà nhân vật bạn sắp thực hiện.', {
                { name = "hành động", help = "Hành động mà nhân vật bạn sắp làm: /me lay chia khoa ra va mo cua phuong tien."}
            })
        end
    },
    ['melow'] = {
        cmd     = 'melow',
        color   = {r = 194, g = 162, b = 218},
        hook    = 'https://discord.com/api/webhooks/1270671788506087424/XAnG5_TyfTHaCH-IZiycvsqv-LN7dG5Lg10upx1e9ImQzTnUYqqFg-ve5xHw7CRpdLaq',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/melow', 'Dùng để miêu tả hành động mà nhân vật bạn sắp thực hiện. (khoảng cách không xa)', {
                { name = "hành động", help = "Hành động mà nhân vật bạn sắp làm: /melow lay chia khoa ra va mo cua phuong tien."}
            })
        end
    },
    ['do'] = {
        cmd     = 'do',
        color   = {r = 194, g = 162, b = 218},
        hook    = 'https://discord.com/api/webhooks/1270671904688308254/joQIzn9J-tUKhl51nn9z3cdDIp8iDFrnvyF15HcXe1p-uD1La4NL3rZ1kLxgjBMlzsOp',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/do', 'Dùng để miêu tả hiện vật xung quanh để tương tác lại với người chơi khác.', {
                {name = "nội dung", help = "Nội dung sẽ hiển thị lên kênh chat: /do cái nón của Dasion màu đỏ, /do Dasion đã bất tỉnh sau cú va chạm với Chou."}
            })
        end
    },
    ['dolow'] = {
        cmd     = 'dolow',
        color   = {r = 194, g = 162, b = 218},
        hook    = 'https://discord.com/api/webhooks/1270671904688308254/joQIzn9J-tUKhl51nn9z3cdDIp8iDFrnvyF15HcXe1p-uD1La4NL3rZ1kLxgjBMlzsOp',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/do', 'Dùng để miêu tả hiện vật xung quanh để tương tác lại với người chơi khác. (khoảng cách không xa)', {
                {name = "nội dung", help = "Nội dung sẽ hiển thị lên kênh chat: /dolow cái nón của Dasion màu đỏ, /dolow Dasion đã bất tỉnh sau cú va chạm với Chou."}
            })
        end
    },
    ['pmto'] = {
        cmd     = 'pm',
        color   = {r = 222, g = 202, b = 75},
        hook    = 'https://discord.com/api/webhooks/1270672959903633460/e78ZVQkmgrv0mD-_16GHpC9lQ-z2bW1-O8dQMt0I2yKGiiqbk9Gt4SbwofivChxyl9Y8',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/pm', 'Dùng để nhắn tin riêng từ xa với người chơi khác bằng nội dung OOC.', {
                { name = "Player ID",    help = "Hãy nhập ID của người chơi bạn muốn gửi tin nhắn."},
                { name = "nội dung",     help = "Nội dung bạn muốn gửi đến người chơi khác"},
            })
        end
    },
    ['pmby'] = {
        cmd     = 'pm',
        color   = {r = 222, g = 171, b = 75},
        hook    = 'https://discord.com/api/webhooks/1270672959903633460/e78ZVQkmgrv0mD-_16GHpC9lQ-z2bW1-O8dQMt0I2yKGiiqbk9Gt4SbwofivChxyl9Y8',
        suggestion = function()
        end
    },
    ['pm'] = {
        cmd     = 'pm',
        color   = {r = 222, g = 171, b = 75},
        hook    = 'https://discord.com/api/webhooks/1270672959903633460/e78ZVQkmgrv0mD-_16GHpC9lQ-z2bW1-O8dQMt0I2yKGiiqbk9Gt4SbwofivChxyl9Y8',
        suggestion = function()
        end
    },

    ['cw'] = {
        cmd     = 'cw',
        color   = {r = 122, g = 122, b = 122},
        hook    = 'https://discord.com/api/webhooks/1270673172085084241/SP40Pyf-2ccq7MuSdOpn5IpagqdHqB4RIU8DeeEz9aLyNfSA0OZOzKc-FFbwpoXYiYIl',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/cw', 'Dùng để trò chuyện thì thầm trên phương tiện (chỉ những người trên phương tiện thấy).', {
                { name = "nội dung", help = "Nội dung bạn muốn nói với những người trên phương tiện (IC)" }
            })
        end
    },
    ['news'] = {
        cmd     = 'news',
        color   = {r = 224, g = 157, b = 99},
        hook    = 'https://discord.com/api/webhooks/1270673313861210113/wTDX-xGTMA7DM1Zo7gNy9xSNGyVOf9P8gVGSYCP-hT6f5N2-bJu55oq1HHG5Kt2gRdzn',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/news', 'Dùng để thông báo, cập nhật tin tức trực tiếp bằng Text-chat dành cho News.', {
                { name = "nội dung", help = "Nội dung bạn muốn gửi đến mọi người thông qua kênh tin tức." }
            })
        end
    },
    ['gov'] = {
        cmd     = 'gov',
        color   = {r = 59, g = 55, b = 176},
        hook    = 'https://discord.com/api/webhooks/1270673313861210113/wTDX-xGTMA7DM1Zo7gNy9xSNGyVOf9P8gVGSYCP-hT6f5N2-bJu55oq1HHG5Kt2gRdzn',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/gov', 'Dùng để thông báo, cập nhật tin tức trực tiếp bằng Text-chat dành cho Faction Leader.', {
                { name = "nội dung", help = "Nội dung bạn muốn gửi đến mọi người thông qua kênh Government." }
            })
        end
    },
    ['lw'] = {
        cmd     = 'lw',
        color   = {r = 59, g = 55, b = 176},
        hook    = 'https://discord.com/api/webhooks/1270673313861210113/wTDX-xGTMA7DM1Zo7gNy9xSNGyVOf9P8gVGSYCP-hT6f5N2-bJu55oq1HHG5Kt2gRdzn',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/lw', 'Dùng để cảnh báo trực tiếp bằng Text-chat dành cho Faction Leader.', {
                { name = "nội dung", help = "Nội dung bạn muốn gửi đến mọi người thông qua kênh Laws Warning." }
            })
        end
    },
    ['bads'] = {
        cmd     = 'bads',
        color   = {r = 26, g = 112, b = 26},
        hook    = 'https://discord.com/api/webhooks/1270673397977845783/-6XfhpcPy9kWijDevExv_RwynLtSnaH_a1M78_i5IumPyVk34NS19wdxMGwvTM68S02C',
        suggestion = function()
            TriggerEvent('chat:addSuggestion', '/bads', 'Dùng để thực hiện quảng cáo trên toàn thành phố bằng Tex-chat.', {
                {name = "nội dung", help = "Nội dung bạn muốn gửi đến mọi người thông qua kênh quảng cáo."}
            })
        end
    },
}