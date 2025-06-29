fx_version  'adamant'
game        'gta5'
lua54       'yes'


client_scripts {
    'config.lua',
    'cl.lua'
}
server_script {
    '@oxmysql/lib/MySQL.lua',
    'sv.lua'   
}

exports {
    'Random',
    
    'noAccess',
    'GetPlayerAdmin',
    'GetPlayerModerator',
    'SendAdminMessage',

    'AdvancedNotify',
    'Notify',

    'SendClientMessage',
    'SendErrorMessage',
    'ArgsNull',
    'ShowNotice',

    'drawPlayerStatus',
    'GivePlayerCash',
    'FinePlayerCash',
    'GetPlayerCash',

    'GetPlayerOnline',
    
    'SetPlayerRoutingBucket',
    'GetPlayerRoutingBucket',

    'SetPlayerCrouch',
    'GetPlayerCrouch'
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua'
}