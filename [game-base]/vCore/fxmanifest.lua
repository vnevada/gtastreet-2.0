fx_version 'cerulean'
game 'gta5'

author 'Cloud'
description 'vCore Framework'

shared_scripts {
    'shared/vCore.lua',
    'shared/config.lua',
    'shared/init.lua',
    'shared/Util/format.lua',
    'shared/Vehicle/fuel.lua',
    'shared/Discord/log.lua',
    'shared/esx/getData.lua',
    'shared/UI/notify.lua',
}

server_scripts {
    'shared/SQL/Player/server.lua',
    'shared/esx/server.lua',
    'test/server.lua',
    
}

client_scripts {
    '@ox_lib/init.lua',
    'client/actor.lua',
    'test/client.lua',

}

files {
    'shared/init.lua',
}