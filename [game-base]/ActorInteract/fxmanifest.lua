fx_version 'cerulean'
game 'gta5'

name "Actor_Interact"
author "vCore"
version "1.0.0"

shared_scripts {
	'@vCore/shared/init.lua',
	'@ox_lib/init.lua',
    '@es_extended/imports.lua',
	'shared/*.lua'
}

client_scripts {
	'client/config.lua',
	'client/shop.lua',
	'client/main.lua',
}

server_scripts {
	'config.lua',
	'server/shop.lua',
	'server/main.lua',
}
