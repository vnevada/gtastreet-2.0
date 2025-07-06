fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'
version     '1.0.0'

client_scripts {
    'client/**.lua',
}

exports {
    'ShowPlayerTask',
    'CheckPlayerTask',
    'SetPlayerTask',
    'StartTutorial'
}

server_script {
    'server/**.lua',
    
    '@oxmysql/lib/MySQL.lua',
}

shared_scripts {
    'shared/**.lua',
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}
