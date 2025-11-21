fx_version 'cerulean'
game 'gta5'

author 'Cloud'
description 'vCore Framework'

shared_scripts {
    'shared/vCore.lua',
    'shared/Util/format.lua',
    'shared/Vehicle/fuel.lua',
    'shared/Discord/log.lua',
    'shared/esx/getData.lua',
}

server_scripts {
    'shared/SQL/Player/server.lua',
    'shared/esx/server.lua',
    'test/server.lua',
    
}

client_scripts {
    'test/client.lua',
}
