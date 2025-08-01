fx_version 'cerulean'
lua54 'yes'
game 'gta5'

ui_page 'nui/index.html'

files {
    'nui/index.html',
    'nui/style.css',
    'nui/script.js',
    'nui/tom.jpg'
}

shared_script 'config.lua'
client_script 'client.lua'
server_script 'server.lua'
client_exports {
    'useBoombox'
}

escrow_ignore {
    'config.lua', -- nếu bạn muốn cho phép chỉnh sửa
    'nui/*'       -- nếu bạn muốn cho phép chỉnh HTML/CSS
}