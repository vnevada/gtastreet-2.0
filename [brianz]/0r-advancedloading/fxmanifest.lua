fx_version 'cerulean'
game {'gta5'}
lua54 'yes'

author 'vezironi'
description 'Advanced Loading Screen'

scriptname '0r-advancedloading'
version '1.0.1'

server_scripts {
    'server/main.lua',
}

files {
    'config.js',
    'keys.js',
    'locales.js',
    'web/index.html',
    'web/api/*.*',
    'web/scripts/index.js',
    'web/css/style.css',
    'web/assets/**.*',
}

loadscreen 'web/index.html'
loadscreen_cursor 'yes'
dependency '/assetpacks'
loadscreen_manual_shutdown 'yes'