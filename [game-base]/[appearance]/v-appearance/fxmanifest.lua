fx_version  'cerulean'
lua54       'yes'
game        'gta5'
author      'GTA:Street'
version     '1.0.0'
name        'v-appearance'
description 'V:Appearance - Developed by duydang'

server_scripts {
    'server.lua',
    '@oxmysql/lib/MySQL.lua',
}

client_scripts {
    'client.lua',
    'components/*.lua',
}

ui_page 'dist/index.html'

files { 
    'dist/index.html',
    'dist/vite.svg',
    'dist/assets/*.js',
    'dist/assets/*.css',
}

shared_scripts {
    '@es_extended/imports.lua',
    '@ox_lib/init.lua',
}