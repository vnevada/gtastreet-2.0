fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Cloud'
description 'Modular ESX Resource'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    '@oxmysql/lib/MySQL.lua',
    '@es_extended/imports.lua',
    'config.lua',
}

client_scripts {
    '**/cl.lua',
}

server_scripts {
    '**/sv.lua',
}

dependencies {
    'es_extended',
    'ox_lib',
    'xsound',
}

exports {
}