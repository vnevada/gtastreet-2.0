fx_version  'cerulean'
game        'gta5'
lua54       'yes'

author      'v.cartier'


shared_scripts {
    '@ox_lib/init.lua',
    '@oxmysql/lib/MySQL.lua',
    '@es_extended/imports.lua',
    '@vCore/shared/init.lua',
}

client_scripts {
    'config.lua',
    'client.lua',
    'noclip.lua',
    
    '1_junior/cl.lua',
    '2_admin/cl.lua',
    '3_senior/cl.lua',
    '4_head/cl.lua',
    '5_manager/cl.lua'
}

server_scripts {
    'server.lua',
    
    '1_junior/sv.lua',
    '2_admin/sv.lua',
    '3_senior/sv.lua',
    '4_head/sv.lua',
    '5_manager/sv.lua'
}

exports {
    'GetAdminName'
}