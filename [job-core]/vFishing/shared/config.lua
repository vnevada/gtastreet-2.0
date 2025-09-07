Rod = {}

Rod.Casual = 'casualfishingrod'
Rod.Mid    = 'midfishingrod'
Rod.Top    = 'topfishingrod'

Config = {}

Config.FishingZone = {
    vec4(-1764.9034423828, -1156.8691406250, 13.017953872681, 226.07420349121),
    vec4(-1758.2221679688, -1149.0910644531, 13.018281936646, 226.07420349121),
    vec4(-1753.7158203125, -1143.8026123047, 13.018355369568, 226.07420349121),
    vec4(-1747.2867431641, -1136.0782470703, 13.018491744995, 226.07420349121),
    vec4(-1742.3166503906, -1130.0129394531, 13.018580436707, 226.07420349121),
    vec4(-1769.3173828125, -1137.1445312500, 13.019122123718, 55.356750488281),
    vec4(-1764.0968017578, -1130.6600341797, 13.019228935242, 53.713001251221),
    vec4(-1758.2191162109, -1123.4462890625, 13.019111633301, 43.690307617188),
    vec4(-1746.0310058594, -1108.9353027344, 13.017733573914, 52.861011505127),
}

Config.SellingRate = {
    [4]  = {Increase = 30, Decrease = 0, Default = false},
    [5]  = {Increase = 30, Decrease = 0, Default = false},
    [6]  = {Increase = 30, Decrease = 0, Default = false},

    [7]  = {Increase = 15, Decrease = 0, Default = false},
    [8]  = {Increase = 15, Decrease = 0, Default = false},
    [9]  = {Increase = 15, Decrease = 0, Default = false},
    [10] = {Increase = 15, Decrease = 0, Default = false},

    [11] = {Increase = 0, Decrease = 0, Default = true},
    [12] = {Increase = 0, Decrease = 0, Default = true},
    [13] = {Increase = 0, Decrease = 0, Default = true},

    [14] = {Increase = 0, Decrease = 10, Default = false},
    [15] = {Increase = 0, Decrease = 10, Default = false},
    [16] = {Increase = 0, Decrease = 10, Default = false},

    [17] = {Increase = 20, Decrease = 0, Default = false},
    [18] = {Increase = 20, Decrease = 0, Default = false},

    [19] = {Increase = 0, Decrease = 0, Default = true},
    [20] = {Increase = 0, Decrease = 0, Default = true},
    [21] = {Increase = 0, Decrease = 0, Default = true},

    [22] = {Increase = 0, Decrease = 30, Default = false},
    [23] = {Increase = 0, Decrease = 30, Default = false},
    [24] = {Increase = 0, Decrease = 30, Default = false},
    [0]  = {Increase = 0, Decrease = 30, Default = false},
    [1]  = {Increase = 0, Decrease = 30, Default = false},
}

Config.ItemRewards = {
    {rate = 9,  name = "Cá chẽm",               item = 'fish_seabass'},
    {rate = 8,  name = "Cá vược vằn",           item = 'fish_stripedbass'},
    {rate = 4,  name = "Cá hồi",                item = 'fish_salmon'},
    {rate = 18, name = "Cá nục",                item = 'fish_scad'},
    {rate = 15, name = "Cá đục",                item = 'fish_smelt'},
    {rate = 1,  name = "Cá mập con",            item = 'fish_urbanmyth'},
    {rate = 14, name = "Cá thu",                item = 'fish_mackerel'},
    {rate = 14, name = "Cá mòi",                item = 'fish_sardine'},
    {rate = 6,  name = "Cá lưỡi trâu",          item = 'fish_halibut'},
    {rate = 7,  name = "Cá mú",                 item = 'fish_rockfish'}, 
    {rate = 12,  name = "Cá cơm",                item = 'fish_anchovy'},
    {rate = 10,  name = "Cá đù trắng",           item = 'fish_whitecroaker'},
    {rate = 12,  name = "Bao rác/vật ô nhiễm",   item = 'garbage_bag'},
}