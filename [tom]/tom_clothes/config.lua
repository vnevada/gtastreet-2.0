Config = {}

Config.DefaultBuyPrices = {
  jacket = 300,
  pants  = 200,
  shoes  = 180,
  hat    = 120,
  gloves = 120,
  earring = 150,
  bag = 250,
  chain = 400,
  watch = 500,
  glasses = 220,
  bracelet = 180,
  mask = 160
}

Config.ClothesSellPrices = {
    jacket = {
        [1] = 150,
        [2] = 120,
    },
    pants = {
        [1] = 100,
        [2] = 90,
    },
    shoes = {
        [1] = 80,
        [2] = 75,
    },
    hat = {
        [1] = 50,
        [2] = 45,
    },
    gloves = { [1] = 40, [2] = 45 },
    earring = { [1] = 35, [2] = 38 },
    bag = { [1] = 80, [2] = 85 },
    chain = { [1] = 60, [2] = 65 },
    watch = { [1] = 75, [2] = 78 },
    glasses = { [1] = 50, [2] = 55 },
    bracelet = { [1] = 45, [2] = 50 },
    mask = { [1] = 30, [2] = 35 }
}

Config.Descriptions = {
    jacket = {
        [1] = 'Áo khoác da sành điệu',
        [2] = 'Áo hoodie ấm áp',
    },
    pants = {
        [1] = 'Quần jean xanh đậm',
        [2] = 'Quần jogger thể thao',
    },
    shoes = {
        [1] = 'Giày sneaker trắng',
        [2] = 'Giày boot cao cổ',
    },
    hat = {
        [1] = 'Nón lưỡi trai đỏ',
        [2] = 'Mũ bảo hiểm đen',
    },
    gloves = {
        [1] = 'Găng tay da đen',
        [2] = 'Găng tay chiến thuật',
    },
    earring = {
        [1] = 'Bông tai vàng',
        [2] = 'Bông tai kim cương',
    },
    bag = {
        [1] = 'Túi du lịch',
        [2] = 'Túi đeo chéo thời trang',
    },
    chain = {
        [1] = 'Dây chuyền bạc',
        [2] = 'Dây chuyền vàng',
    },
    watch = {
        [1] = 'Đồng hồ thể thao',
        [2] = 'Đồng hồ Rolex',
    },
    glasses = {
        [1] = 'Kính râm thời trang',
        [2] = 'Kính phi công',
    },
    bracelet = {
        [1] = 'Vòng tay da',
        [2] = 'Vòng tay bạc',
    },
    mask = {
        [1] = 'Khẩu trang đen',
        [2] = 'Khẩu trang y tế',
    }
}

-- Danh sách ID áo tương ứng với drawable và texture
Config.Jackets = {
    [1] = {
        male = { { drawable = 1, texture = 0 } },
        female = { { drawable = 1, texture = 0 } }
    },
    [3] = {
        male = { { drawable = 3, texture = 0 } },
        female = { { drawable = 3, texture = 0 } }
    },
    [4] = {
        male = { { drawable = 4, texture = 0 } }
    },
    [5] = {
        male = { { drawable = 5, texture = 0 } },
        female = { { drawable = 5, texture = 0 } }
    },
    [6] = {
        female = { { drawable = 6, texture = 0 } }
    },
    [7] = {
        female = { { drawable = 7, texture = 0 } }
    },
    [9] = {
        female = { { drawable = 9, texture = 0 } }
    },
    [11] = {
        female = { { drawable = 11, texture = 0 } }
    },
    [13] = {
        female = { { drawable = 13, texture = 0 } }
    },
    [14] = {
        male = { { drawable = 14, texture = 0 } }
    },
    [63] = {
        female = { { drawable = 63, texture = 0 } }
    },
    [66] = {
        male = { { drawable = 66, texture = 0 } }
    },
    [68] = {
        male = { { drawable = 68, texture = 0 } }
    },
    [72] = {
        male = { { drawable = 72, texture = 0 } }
    },
    [75] = {
        male = { { drawable = 75, texture = 0 } }
    },
    [76] = {
        male = { { drawable = 76, texture = 0 } }
    },
    [79] = {
        male = { { drawable = 79, texture = 0 } }
    },
    [84] = {
        male = { { drawable = 84, texture = 0 } }
    },
    [90] = {
        male = { { drawable = 90, texture = 0 } }
    },
    [105] = {
        male = { { drawable = 105, texture = 0 } }
    },
    [112] = {
        male = { { drawable = 112, texture = 0 } }
    },
    [123] = {
        male = { { drawable = 123, texture = 0 } }
    },
    [124] = {
        male = { { drawable = 124, texture = 0 } }
    },
    [125] = {
        male = { { drawable = 125, texture = 0 } }
    },
    [126] = {
        male = { { drawable = 126, texture = 0 } }
    },
    [127] = {
        male = { { drawable = 127, texture = 0 } }
    },
    [154] = {
        male = { { drawable = 154, texture = 0 } }
    },
    [157] = {
        male = { { drawable = 157, texture = 0 } }
    },
    [164] = {
        female = { { drawable = 164, texture = 0 } }
    },
    [167] = {
        male = { { drawable = 167, texture = 0 } }
    },
    [171] = {
        male = { { drawable = 171, texture = 0 } }
    },
    [184] = {
        male = { { drawable = 184, texture = 0 } }
    },
    [205] = {
        male = { { drawable = 205, texture = 0 } }
    },
    [225] = {
        male = { { drawable = 225, texture = 0 } }
    },
    [226] = {
        male = { { drawable = 226, texture = 0 } }
    },
    [229] = {
        male = { { drawable = 229, texture = 0 } }
    },
    [253] = {
        male = { { drawable = 253, texture = 0 } }
    },
    [261] = {
        male = { { drawable = 261, texture = 0 } }
    },
    [262] = {
        male = { { drawable = 262, texture = 0 } }
    },
    [306] = {
        male = { { drawable = 306, texture = 0 } }
    },
    [308] = {
        male = { { drawable = 308, texture = 0 } }
    },
    [334] = {
        male = { { drawable = 334, texture = 0 } }
    },
    [335] = {
        male = { { drawable = 335, texture = 0 } }
    },
    [343] = {
        male = { { drawable = 343, texture = 0 } }
    },
    [350] = {
        male = { { drawable = 350, texture = 0 } }
    },
    [357] = {
        male = { { drawable = 357, texture = 0 } }
    },
    [382] = {
        male = { { drawable = 382, texture = 0 } }
    },
    [388] = {
        male = { { drawable = 388, texture = 0 } }
    },
    [389] = {
        male = { { drawable = 389, texture = 0 } }
    }
}



Config.Pants = {
    [0] = {
        male   = { { drawable = 0, texture = 0 } },
        female = { { drawable = 0, texture = 0 } }
    },
    [1] = {
        male   = { { drawable = 1, texture = 0 } },
        female = { { drawable = 1, texture = 0 } }
    },
    [2] = {
        female = { { drawable = 2, texture = 0 } }
    },
    [3] = {
        male   = { { drawable = 3, texture = 0 } },
        female = { { drawable = 3, texture = 0 } }
    },
    [6] = {
        male   = { { drawable = 6, texture = 0 } },
        female = { { drawable = 6, texture = 0 } }
    },
    [7] = {
        female = { { drawable = 7, texture = 0 } },
        male   = { { drawable = 7, texture = 0 } }
    },
    [9] = {
        female = { { drawable = 9, texture = 0 } }
    },
    [11] = {
        female = { { drawable = 11, texture = 0 } }
    },
    [12] = {
        female = { { drawable = 12, texture = 0 } }
    },
    [15] = {
        male = { { drawable = 15, texture = 0 } },
    },
    [16] = {
        female = { { drawable = 16, texture = 0 } }
    },
    [17] = {
        male = { { drawable = 17, texture = 0 } },
    },
    [25] = {
        male = { { drawable = 25, texture = 0 } }
    },
    [26] = {
        male = { { drawable = 26, texture = 0 } }
    },
    [47] = {
        male = { { drawable = 47, texture = 0 } }
    },
    [48] = {
        male = { { drawable = 48, texture = 0 } }
    },
    [49] = {
        male = { { drawable = 49, texture = 0 } }
    },
    [58] = {
        male = { { drawable = 58, texture = 0 } }
    },
    [60] = {
        male = { { drawable = 60, texture = 0 } }
    },
    [63] = {
        male = { { drawable = 63, texture = 0 } }
    },
    [64] = {
        male = { { drawable = 64, texture = 0 } }
    },
    [72] = {
        male = { { drawable = 72, texture = 0 } }
    },
    [76] = {
        male = { { drawable = 76, texture = 0 } }
    },
    [82] = {
    male = { { drawable = 82, texture = 0 } },
    },
    [98] = {
        male = { { drawable = 98, texture = 0 } }
    },
    [112] = {
        male = { { drawable = 112, texture = 0 } }
    },
    [117] = {
        male = { { drawable = 117, texture = 0 } }
    },
    [119] = {
        male = { { drawable = 119, texture = 0 } }
    },
    [122] = {
        male = { { drawable = 122, texture = 0 } }
    },
    [126] = {
        male = { { drawable = 126, texture = 0 } }
    },
    [129] = {
        male = { { drawable = 129, texture = 0 } }
    },
    [132] = {
        male = { { drawable = 132, texture = 0 } }
    },
    [135] = {
        male = { { drawable = 135, texture = 0 } }
    },
    [141] = {
        male = { { drawable = 141, texture = 0 } }
    },
    [142] = {
        male = { { drawable = 142, texture = 0 } }
    }
}




Config.Shoes = {
    [1] = {
        male   = { { drawable = 1, texture = 0 } },
        female = { { drawable = 1, texture = 0 } }
    },
    [2] = {
        female = { { drawable = 2, texture = 0 } }
    },
    [3] = {
        male   = { { drawable = 3, texture = 0 } },
        female = { { drawable = 3, texture = 0 } }
    },
    [4] = {
        male   = { { drawable = 4, texture = 0 } },
        female = { { drawable = 4, texture = 0 } }
    },
    [5] = {
        male   = { { drawable = 5, texture = 0 } }
    },
    [6] = {
        male   = { { drawable = 6, texture = 0 } },
        female = { { drawable = 6, texture = 0 } }
    },
    [7] = {
        male   = { { drawable = 7, texture = 0 } },
        female = { { drawable = 7, texture = 0 } }
    },
    [8] = {
        male = { { drawable = 8, texture = 0 } }
    },
    [9] = {
        male = { { drawable = 9, texture = 0 } }
    },
    [10] = {
        male  = { { drawable = 10, texture = 0 } },
        female = { { drawable = 10, texture = 0 } }
    },
    [11] = {
        female = { { drawable = 11, texture = 0 } }
    },
    [14] = {
        female = { { drawable = 14, texture = 0 } }
    },
    [15] = {
        female = { { drawable = 15, texture = 0 } }
    },
    [21] = {
        male = { { drawable = 21, texture = 0 } }
    },
    [25] = {
        male = { { drawable = 25, texture = 0 } }
    },
    [48] = {
        male = { { drawable = 48, texture = 0 } }
    },
    [49] = {
        male = { { drawable = 49, texture = 0 } }
    },
    [62] = {
        male = { { drawable = 62, texture = 0 } }
    },
    [65] = {
        male = { { drawable = 65, texture = 0 } }
    },
    [75] = {
        male = { { drawable = 75, texture = 0 } }
    },
    [93] = {
        male = { { drawable = 93, texture = 0 } }
    },
    [94] = {
        male = { { drawable = 94, texture = 0 } }
    },
    [95] = {
        male = { { drawable = 95, texture = 0 } }
    },
    [99] = {
        male = { { drawable = 99, texture = 0 } }
    }
}




Config.Hats = {
    [2] = {
        male = { { drawable = 2, texture = 0 } }
    },
    [4] = {
        male = { { drawable = 4, texture = 0 } },
        female = { { drawable = 4, texture = 0 } }
    },
    [5] = {
        male = { { drawable = 5, texture = 0 } },
        female = { { drawable = 5, texture = 0 } }
    },
    [7] = {
        female = { { drawable = 7, texture = 0 } }
    },
    [12] = {
        male = { { drawable = 12, texture = 0 } }
    },
    [14] = {
        male = { { drawable = 14, texture = 0 } },
        female = { { drawable = 14, texture = 0 } }
    },
    [20] = {
        male = { { drawable = 20, texture = 0 } }
    },
    [21] = {
        female = { { drawable = 21, texture = 0 } }
    },
    [22] = {
        female = { { drawable = 22, texture = 0 } }
    },
    [45] = {
        male = { { drawable = 45, texture = 0 } }
    },
    [54] = {
        female = { { drawable = 54, texture = 0 } }
    },
    [81] = {
        female = { { drawable = 81, texture = 0 } }
    },
    [87] = {
        male = { { drawable = 87, texture = 0 } }
    },
    [120] = {
        male = { { drawable = 120, texture = 0 } }
    },
    [135] = {
        female = { { drawable = 135, texture = 0 } }
    },
    [136] = {
        male = { { drawable = 136, texture = 0 } }
    },
    [142] = {
        male = { { drawable = 142, texture = 0 } }
    },
    [157] = {
        male = { { drawable = 157, texture = 0 } }
    },
    [155] = {
        male = { { drawable = 155, texture = 0 } },
        female = { { drawable = 155, texture = 0 } }
    },
    [162] = {
        female = { { drawable = 162, texture = 0 } }
    }
}




Config.Gloves = {
    [1] = { male = { { drawable = 1, texture = 0 } }, female = { { drawable = 11, texture = 0 } } },
    [2] = { male = { { drawable = 2, texture = 0 } }, female = { { drawable = 12, texture = 0 } } },
}

Config.Earrings = {
    [1] = { male = { { drawable = 3, texture = 0 } }, female = { { drawable = 13, texture = 0 } } },
    [2] = { male = { { drawable = 4, texture = 0 } }, female = { { drawable = 14, texture = 0 } } },
}

Config.Bags = {
    [40] = {
        male = {
            { drawable = 40, texture = 0 }
        },
        female = {
            { drawable = 40, texture = 0 }
        }
    },
    [44] = {
        male = {
            { drawable = 44, texture = 0 }
        },
        female = {
            { drawable = 44, texture = 0 }
        }
    },
    [82] = {
        male = {
            { drawable = 82, texture = 0 }
        },
        female = {
            { drawable = 82, texture = 0 }
        }
    },
    [86] = {
        male = {
            { drawable = 86, texture = 0 }
        },
        female = {
            { drawable = 86, texture = 0 }
        }
    },
}

Config.Chains = {
    [1] = { male = { { drawable = 7, texture = 0 } }, female = { { drawable = 17, texture = 0 } } },
    [2] = { male = { { drawable = 8, texture = 0 } }, female = { { drawable = 18, texture = 0 } } },
}

Config.Watches = {
    [2]  = { female = { { drawable = 2, texture = 0 } } },
    [3]  = {
        male = { { drawable = 3, texture = 0 } },
        female = { { drawable = 3, texture = 0 } }
    },
    [4]  = {
        male = { { drawable = 4, texture = 0 } },
        female = { { drawable = 4, texture = 0 } }
    },
    [5]  = { female = { { drawable = 5, texture = 0 } } },
    [6]  = { male = { { drawable = 6, texture = 0 } } },
    [7]  = { female = { { drawable = 7, texture = 0 } } },
    [10] = {
        male = { { drawable = 10, texture = 0 } }
    },
    [19] = {
        male = { { drawable = 19, texture = 0 } },
        female = { { drawable = 19, texture = 0 } }
    },
    [20] = {
        male = { { drawable = 20, texture = 0 } },
        female = { { drawable = 20, texture = 0 } }
    },
    [21] = { female = { { drawable = 21, texture = 0 } } },
    [22] = { male = { { drawable = 22, texture = 0 } }, female = { { drawable = 22, texture = 0 } } },
    [23] = { male = { { drawable = 23, texture = 0 } }, female = { { drawable = 23, texture = 0 } } },
    [24] = { female = { { drawable = 24, texture = 0 } } },
    [25] = { female = { { drawable = 25, texture = 0 } } },
    [26] = { female = { { drawable = 26, texture = 0 } } },
    [27] = { female = { { drawable = 27, texture = 0 } } },
    [28] = { female = { { drawable = 28, texture = 0 } } },
    [29] = { female = { { drawable = 29, texture = 0 } } },
    [30] = { male = { { drawable = 30, texture = 0 } } },
    [31] = { male = { { drawable = 31, texture = 0 } } },
    [32] = { male = { { drawable = 32, texture = 0 } } },
    [33] = { male = { { drawable = 33, texture = 0 } } }
}




Config.Glasses = {
    [1] = {
        male = {
            { drawable = 0, texture = 0 }
        },
        female = {
            { drawable = 1, texture = 0 },
            { drawable = 1, texture = 1 },
            { drawable = 1, texture = 2 },
            { drawable = 1, texture = 5 },
            { drawable = 1, texture = 7 },
            { drawable = 1, texture = 8 },
            { drawable = 1, texture = 9 },
        }
    },
    [2] = {
        male = {
            { drawable = 1, texture = 0 }
        },
        female = {
            { drawable = 2, texture = 0 },
            { drawable = 2, texture = 1 },
            { drawable = 2, texture = 2 },
            { drawable = 2, texture = 5 },
            { drawable = 2, texture = 6 },
        }
    },
    [3] = {
        female = {
            { drawable = 3, texture = 0 }
        }
    },
    [4] = {
        female = {
            { drawable = 4, texture = 0 }
        }
    },
    [5] = {
        female = {
            { drawable = 5, texture = 0 }
        }
    },
    [7] = {
        female = {
            { drawable = 7, texture = 0 }
        }
    },
    [8] = {
        female = {
            { drawable = 8, texture = 0 }
        }
    },
    [9] = {
        female = {
            { drawable = 9, texture = 0 }
        }
    }
}


Config.Bracelets = {
    [0] = {
        male = {
            { drawable = 0, texture = 0 }
        },
        female = {
            { drawable = 0, texture = 0 }
        }
    },
    [1] = {
        male = {
            { drawable = 1, texture = 0 }
        },
        female = {
            { drawable = 1, texture = 0 }
        }
    },
    [2] = {
        male = {
            { drawable = 2, texture = 0 }
        },
        female = {
            { drawable = 2, texture = 0 }
        }
    },
    [3] = {
        male = {
            { drawable = 3, texture = 0 }
        },
        female = {
            { drawable = 3, texture = 0 }
        }
    },
    [4] = {
        male = {
            { drawable = 4, texture = 0 }
        },
        female = {
            { drawable = 4, texture = 0 }
        }
    },
    [5] = {
        male = {
            { drawable = 5, texture = 0 }
        },
        female = {
            { drawable = 5, texture = 0 }
        }
    },
    [6] = {
        male = {
            { drawable = 6, texture = 0 }
        },
        female = {
            { drawable = 6, texture = 0 }
        }
    },
    [7] = {
        male = {
            { drawable = 7, texture = 0 }
        },
        female = {
            { drawable = 7, texture = 0 }
        }
    },
    [8] = {
        male = {
            { drawable = 8, texture = 0 }
        },
        female = {
            { drawable = 8, texture = 0 }
        }
    },
    [9] = {
        female = {
            { drawable = 9, texture = 0 }
        }
    },
    [10] = {
        female = {
            { drawable = 10, texture = 0 }
        }
    },
    [11] = {
        female = {
            { drawable = 11, texture = 0 }
        }
    },
    [12] = {
        female = {
            { drawable = 12, texture = 0 }
        }
    },
    [13] = {
        female = {
            { drawable = 13, texture = 0 }
        }
    },
    [14] = {
        female = {
            { drawable = 14, texture = 0 }
        }
    },
    [15] = {
        female = {
            { drawable = 15, texture = 0 }
        }
    },
}

Config.Masks = {
     [4] = {
        male = {
            { drawable = 4, texture = 0 }
        }
    },
    [6] = {
        male = {
            { drawable = 6, texture = 0 }
        }
    },
    [11] = {
        male = {
            { drawable = 11, texture = 0 }
        }
    },
    [14] = {
        male = {
            { drawable = 14, texture = 0 }
        }
    },
    [15] = {
        male = {
            { drawable = 15, texture = 0 }
        }
    },
    [16] = {
        male = {
            { drawable = 16, texture = 0 }
        }
    },
    [29] = {
        male = {
            { drawable = 29, texture = 0 }
        }
    },
    [35] = {
        male = {
            { drawable = 35, texture = 0 }
        }
    },
    [36] = {
        male = {
            { drawable = 36, texture = 0 }
        }
    },
    [37] = {
        male = {
            { drawable = 37, texture = 0 }
        }
    },
    [38] = {
        male = {
            { drawable = 38, texture = 0 }
        }
    },
    [50] = {
        male = {
            { drawable = 50, texture = 0 }
        }
    },
    [51] = {
        male = {
            { drawable = 51, texture = 0 }
        }
    },
    [52] = {
        male = {
            { drawable = 52, texture = 0 }
        }
    },
    [53] = {
        male = {
            { drawable = 53, texture = 0 }
        }
    },
    [54] = {
        male = {
            { drawable = 54, texture = 0 }
        }
    },
    [57] = {
        male = {
            { drawable = 57, texture = 0 }
        }
    },
    [111] = {
        male = {
            { drawable = 111, texture = 0 }
        }
    },
    [119] = {
        male = {
            { drawable = 119, texture = 0 }
        }
    },
    [169] = {
        male = {
            { drawable = 169, texture = 0 }
        }
    },
    [185] = {
        male = {
            { drawable = 185, texture = 0 }
        }
    },
}


Config.LuxuryItems = {
    jacket = {
        [101] = { price = 1000, desc = "Áo Vest Cao Cấp", male = { drawable = 50, texture = 0 }, female = { drawable = 60, texture = 0 } },
    },
    watch = {
        [201] = { price = 1500, desc = "Rolex Chính Hãng", male = { drawable = 30, texture = 0 }, female = { drawable = 40, texture = 0 } },
    },
    glasses = {
        [301] = { price = 1200, desc = "Kính Gucci", male = { drawable = 10, texture = 0 }, female = { drawable = 20, texture = 0 } },
    }
}

function GetGender()
    return GetEntityModel(PlayerPedId()) == GetHashKey("mp_m_freemode_01") and 'male' or 'female'
end

function GetJacketDrawable(id)
    local gender = GetGender()
    local jacket = Config.Jackets[id]
    if jacket and jacket[gender] and jacket[gender][1] then
        return jacket[gender][1].drawable, jacket[gender][1].texture
    end
    return 15, 0 -- fallback
end

function GetPantsDrawable(id)
    local gender = GetGender()
    local pants = Config.Pants[id]
    if pants and pants[gender] and pants[gender][1] then
        return pants[gender][1].drawable, pants[gender][1].texture
    end
    return 21, 0
end

function GetShoesDrawable(id)
    local gender = GetGender()
    local shoes = Config.Shoes[id]
    if shoes and shoes[gender] and shoes[gender][1] then
        return shoes[gender][1].drawable, shoes[gender][1].texture
    end
    return 34, 0
end

function GetHatDrawable(id)
    local gender = GetGender()
    local hat = Config.Hats[id]
    if hat and hat[gender] and hat[gender][1] then
        return hat[gender][1].drawable, hat[gender][1].texture
    end
    return -1, 0
end

function GetGlovesDrawable(id)
    local gender = GetGender()
    local acc = Config.Gloves[id]
    if acc and acc[gender] and acc[gender][1] then
        return acc[gender][1].drawable, acc[gender][1].texture
    end
    return -1, 0
end

function GetEarringDrawable(id)
    local gender = GetGender()
    local acc = Config.Earrings[id]
    if acc and acc[gender] and acc[gender][1] then
        return acc[gender][1].drawable, acc[gender][1].texture
    end
    return -1, 0
end

function GetBagDrawable(id)
    local gender = GetGender()
    local acc = Config.Bags[id]
    if acc and acc[gender] and acc[gender][1] then
        return acc[gender][1].drawable, acc[gender][1].texture
    end
    return -1, 0
end

function GetChainDrawable(id)
    local gender = GetGender()
    local acc = Config.Chains[id]
    if acc and acc[gender] and acc[gender][1] then
        return acc[gender][1].drawable, acc[gender][1].texture
    end
    return -1, 0
end

function GetWatchDrawable(id)
    local gender = GetGender()
    local acc = Config.Watches[id]
    if acc and acc[gender] and acc[gender][1] then
        return acc[gender][1].drawable, acc[gender][1].texture
    end
    return -1, 0
end

function GetGlassesDrawable(id)
    local gender = GetGender()
    local acc = Config.Glasses[id]
    if acc and acc[gender] and acc[gender][1] then
        return acc[gender][1].drawable, acc[gender][1].texture
    end
    return -1, 0
end

function GetBraceletDrawable(id)
    local gender = GetGender()
    local acc = Config.Bracelets[id]
    if acc and acc[gender] and acc[gender][1] then
        return acc[gender][1].drawable, acc[gender][1].texture
    end
    return -1, 0
end

function GetMaskDrawable(id)
    local gender = GetGender()
    local acc = Config.Masks[id]
    if acc and acc[gender] and acc[gender][1] then
        return acc[gender][1].drawable, acc[gender][1].texture
    end
    return -1, 0
end


