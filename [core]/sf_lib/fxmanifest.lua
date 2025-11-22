fx_version "cerulean"
game "gta5"
lua54 'yes'
name 'sf_lib'
author 'Soufiane'
description 'A library of shared functions to utilise in other resources created by SouF Store.'
version '1.1.2'

shared_scripts {
    '@ox_lib/init.lua',
    'Config.lua',
    'Shared/*.lua',
} 

client_scripts {
    'Bridge/**/Client.lua',
    'Client/*.lua',
} 

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'Bridge/**/Server.lua',
    'Server/*.lua',
} 

escrow_ignore {
    'Config.lua',
    'Bridge/**/*.lua',
}

dependencies {
    '/assetpacks',
    '/server:7290',
    '/onesync',
    'ox_lib'
}
dependency '/assetpacks'