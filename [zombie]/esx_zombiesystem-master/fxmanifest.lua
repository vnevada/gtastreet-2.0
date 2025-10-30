fx_version 'cerulean'
game 'gta5'

author 'Dislaik'
description 'Zombie System for ESX Framework'
version '1.2.9'

shared_script 'config.lua'

client_scripts {
    'client/main.lua',
    'client/loot.lua'
}

server_scripts {
    '@es_extended/locale.lua',
    'server/main.lua'
}
