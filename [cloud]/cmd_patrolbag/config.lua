Config = {}

-- Job Configuration
Config.JobWhitelist = { 'police' }

-- NPC Configuration
Config.NPC = {
    model = `s_m_y_cop_01`,
    coords = vec4(0.0, 0.0, 0.0, 90.0),
    distance = 2.0,
    showOpenOption = false
}

-- Bag Configuration
Config.BagItem = 'patrolbag'
Config.BagStash = { slots = 45, weight = 50000 }
Config.OneBagInInventory = true
Config.PreventBagInBag = true

-- Seeding Configuration
Config.SeedOnFirstOpen = true
Config.SeedItems = {
            { name = 'empty_invoice_print', count = 10 },
            { name = 'roadcone', count = 10 },
            { name = 'barrier', count = 10 },
            { name = 'spikestrip', count = 5 },
            { name = 'zipties', count = 5 },
            { name = 'sidecutter', count = 2 },
            { name = 'elastic_bandage', count = 10 },
            { name = 'tourniquet', count = 5 },
            { name = 'armor_plate', count = 4 },
            { name = 'evidence_bag', count = 10 },
            { name = 'evidence_cleaner', count = 5 },
            { name = 'breathalyzer', count = 1 },
            { name = 'radio', count = 1 },
            { name = 'bandage', count = 1 },
            { name = 'medikit', count = 1 },
            
}

-- Notification Configuration
Config.Notify = { type = 'inform', pos = 'top-right', ms = 4500 }

-- Performance Configuration
Config.Performance = {
    bagStatusInterval = 5000, -- ms - How often to check bag status
    cacheExpiry = 60000, -- ms - How long to cache job checks
    maxStashes = 500, -- Maximum number of stashes to keep in memory
    modelRequestTimeout = 10000, -- ms - Timeout for model requests
    debugMode = false -- Enable debug logging
}

-- Security Configuration
Config.Security = {
    actionCooldown = 1000, -- ms - Cooldown between actions
    maxIdentifierRange = { min = 100000, max = 999999 }, -- Range for bag IDs
    maxAttemptsPerMinute = 20 -- Max actions per player per minute
}

-- Text Configuration (easier for translation)
Config.Text = {
    npcTake = 'Nhận túi từ cảnh sát',
    npcOpen = 'Mở túi cảnh sát', 
    npcReturn = 'Trả lại túi cảnh sát',
    noAccess = 'Không có quyền truy cập',
    alreadyHave = 'Bạn đã có một túi rồi',
    noSpace = 'Không còn chỗ trống',
    issued = 'Đã phát',
    notFound = 'Bạn không có túi nào',
    returned = 'Đã trả lại',
    removeFailed = 'Xóa thất bại',
    bagInBag = 'Không thể bỏ túi vào trong túi khác',
    onlyOneBag = 'Chỉ được phép có một túi',
    cooldown = 'Khóa kéo bị kẹt',
    rateLimited = 'Túi bị kẹt lại'
}
