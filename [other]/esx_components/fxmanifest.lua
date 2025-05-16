fx_version 'bodacious'
game 'gta5'
lua54 'yes'

author 'Wollffus'
version '2.2.1'

server_scripts {
	'server/main.lua',
	'server/ensure.lua',	
}

client_scripts {
	'client/main.lua'
}

shared_scripts {
	'@ox_lib/init.lua',
	'@es_extended/imports.lua'
}

exports {
	'AddComponent',
	'GiveBackComponent'
}