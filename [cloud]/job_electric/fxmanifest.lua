fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'electrician_job'
author 'hoangtrankhanh'
description 'Job Điện'

shared_script 'config.lua'

client_scripts {
    '@ox_lib/init.lua',
    '@ox_target/shared.lua',
    'client.lua'
}

server_scripts {
    'server.lua'
}

dependencies {
    'ox_lib',
    'ox_target'
}
