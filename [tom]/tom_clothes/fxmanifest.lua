fx_version 'cerulean'
game 'gta5'

author 'Tom'
description 'Clothing system using metadata (jacket) for ox_inventory'
version '1.0.0'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
}
-- Chia sẻ file dùng chung
shared_script 'config.lua'

-- Chạy client + server
client_script 'client.lua'
server_script 'server.lua'

-- Nếu bạn có items riêng, bạn có thể dùng dòng này để ox_inventory tự load
-- Nhưng chỉ cần thiết nếu bạn tách `items.lua` riêng
-- files { 'data/items.lua' }

-- Nếu cần dùng shared exports từ ESX / ox_inventory (khuyến khích để an toàn)
lua54 'yes'
