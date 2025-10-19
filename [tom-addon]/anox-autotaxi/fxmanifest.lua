fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'anox-autotaxi'
author 'Anox Studio'
description '🚕 Auto Taxi system compatible with ESX, QBCore, and QBox frameworks.'
version '1.0.1'

-- ========== SHARED FILES ==========
shared_scripts {
'@ox_lib/init.lua',
    'shared/config.lua',   
    'shared/*.lua',
    'bridge/loader.lua'
}

-- ========== CLIENT SIDE ==========
client_scripts {
    'bridge/client/*.lua',   -- Bridge adapters client
    'client/*.lua'           -- Core client logic (AutoTaxi behavior)
}

-- ========== SERVER SIDE ==========
server_scripts {
    '@oxmysql/lib/MySQL.lua',  -- DB (nếu cần logs/trips)
    'bridge/server/*.lua',     -- Bridge adapters server
    'server/*.lua'             -- Core server logic (payment, validation)
}

-- ========== LOCALE FILES ==========
files {
    'locales/*.json'
}

-- ========== DEPENDENCIES ==========
dependencies {
    'ox_lib',
    'oxmysql'
}

-- ========== METADATA ==========
provides {
    'anox-autotaxi'
}

-- ========== OPTIONAL: VERSION CHECKER ==========
-- Giúp script kiểm tra phiên bản mới khi khởi động
version_checker 'true'
