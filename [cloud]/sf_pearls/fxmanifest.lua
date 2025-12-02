fx_version "cerulean" 
game "gta5"
lua54 'yes'
name 'sf_pearls'
author 'SouF Store' 
description 'The Ultimate FiveM Pearls Restaurant Job'
version '1.0.7'

shared_scripts {
    '@ox_lib/init.lua',
    'shared/requires.lua',
    'config.lua',
    'shared/sh_build.lua',
} 

client_scripts {
    'client/lock/*.lua',
    'client/*.lua',
} 

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/*.lua',
    'server/lock/*.lua',
} 

ui_page "web/index.html"

files {
    'locale/*.lua',
    'maps/*.lua',
    'images/**',
    'web/**',
}

escrow_ignore {
    'locale/*.lua',
    'maps/*.lua',
    'config.lua',
    'client/cl_utils.lua',
    'server/sv_utils.lua',
    'server/sv_logs.lua',
}

dependencies {
    '/server:7290',
    'ox_lib',   -- link download: https://github.com/overextended/ox_lib/releases/latest
    'sf_lib',   -- coming with script in keymaster
    'oxmysql',  -- link download: https://github.com/overextended/oxmysql/releases/latest
    'xsound',   -- link download: https://github.com/Xogy/xsound/releases/latest
}
dependency '/assetpacks'