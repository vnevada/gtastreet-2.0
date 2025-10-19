fx_version  'adamant'
game        'gta5'
lua54       'yes'

author 'v.cartier'

client_scripts {
    'client.lua',
}

server_scripts {
    'server.lua',
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
    '@oxmysql/lib/MySQL.lua',
}

ui_page 'NUI/index.html'

files {
	'NUI/index.html',
	'NUI/style.css',
    'NUI/font/JosefinSans-Bold.ttf',
	'NUI/JS/**.js',
	'NUI/imgs/**.png'
}

dependency 'vCore'