fx_version 'cerulean'
game 'gta5'

description 'ID Registration System for PD and City Hall'

ui_page 'html/id_register.html'

files {
    'html/*.html',
    'html/*.css',
    'html/*.png',
    'html/*.jpg',
    'html/*.ttf',
    'html/*.js',
}

client_scripts {
    'client.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}


