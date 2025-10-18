fx_version 'cerulean'
game 'gta5'
lua54 'yes'

description 'Remove Vehicle Livery Item'
version '1.0.0'

client_scripts {
    'cl.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'sv.lua'
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}

dependency 'ox_inventory'

exports {
    'useItem'
}
