fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'lavie'
version '1.0.0'

client_script 'client/**.lua'
server_script 'server/**.lua'

shared_scripts {
    'shared/**.lua',
    '@ox_lib/init.lua',
}

dependencies {
    'vInjury'
}
