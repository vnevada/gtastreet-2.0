fx_version 	'cerulean'
game        'gta5'
lua54       'yes'

author  	'cartier'

client_scripts {
	'client/**.lua',
}

server_scripts {
	'server/**.lua',

	'@oxmysql/lib/MySQL.lua',
}

exports {
	'CraftAccessoryMenu',
	'CheckMenu'
}

shared_scripts {
    'shared/**.lua',

    '@es_extended/imports.lua',
	'@ox_lib/init.lua',
}

ui_page 'web/index.html'

files {
	'web/*',
    'web/**/*'
}