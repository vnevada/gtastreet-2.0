fx_version 'cerulean'
game 'gta5'
lua54 'yes'


dependency 'ox_lib'
dependency 'es_extended'

-- Files stream model / ytyp
files {
    'stream/*.ydr',
    'stream/*.ytyp'
}

data_file 'DLC_ITYP_REQUEST' 'stream/cuffs_main.ytyp'

-- Shared config
shared_scripts {
    'shared/config.lua'
}

-- Server scripts
server_scripts {
    'server/permissions.lua',    
    'server/cuff.lua',
    'server/escort.lua'
}

-- Client scripts
client_scripts {
    'client/cuff.lua',
    'client/escort.lua'
}


