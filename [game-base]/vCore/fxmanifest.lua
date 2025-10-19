fx_version 'cerulean'
game 'gta5'

author 'Cloud'
description 'vCore Framework'

shared_scripts {
    'shared/vCore.lua',
    'shared/Util/format.lua',
    'shared/Vehicle/fuel.lua',
}

server_scripts {
    'test/server.lua',
    'shared/SQL/Player/server.lua',
}

client_scripts {
    'test/client.lua',
}
