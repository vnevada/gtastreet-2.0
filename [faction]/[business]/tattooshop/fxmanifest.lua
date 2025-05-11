fx_version  'cerulean'
lua54       'yes'
game        'gta5'
author      'GTA:Street'
version     '1.0.0'
name        'v-appearance'
description 'V:Appearance - Developed by duydang'

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}

client_scripts {
    'function.lua',
    'client.lua',
}

shared_scripts {
    'tattooList.lua'
}

exports {
    'OpenTattooShop'
}

ui_page 'dist/index.html'

files { 
    'dist/index.html',
    'dist/vite.svg',
    'dist/assets/*.js',
    'dist/assets/*.css',
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}