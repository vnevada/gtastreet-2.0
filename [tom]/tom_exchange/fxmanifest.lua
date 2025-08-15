fx_version 'cerulean'
game 'gta5'

name 'tom_exchange_machine'
description 'Vending/Machine mở UI đổi Cash ⇄ Chip bằng tom_interaction'
author 'you'
version '1.0.0'
lua54 'yes'

-- UI của bạn
ui_page 'nui/index.html'

files {
    'nui/index.html',
    'nui/**/*.html',
    'nui/**/*.css',
    'nui/**/*.js'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

-- Nếu bạn dùng resource tom_interaction riêng, nên khai báo dependency (không bắt buộc)
dependency 'tom_interaction'
