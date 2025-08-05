fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'YourName'
version '1.0.0'
dependency 'ox_lib'
-- STREAMING OBJECTS
files {
    'stream/*.ydr',
    'stream/*.ytyp'
}

data_file 'DLC_ITYP_REQUEST' 'stream/cuffs_main.ytyp'

shared_scripts {
    '@ox_lib/init.lua',
    'shared/config.lua'
}


-- CLIENT
client_scripts {
    'client/cuff.lua',
    'client/escort.lua'
}

-- SERVER
server_scripts {
    'server/permissions.lua',    
    'server/cuff.lua',
    'server/escort.lua'
}
