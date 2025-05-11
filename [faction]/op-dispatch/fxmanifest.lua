fx_version 'cerulean'
game 'gta5'
lua54 'yes'
author 'Opto Studios'
description 'Opto-Studios Police Dispatch'
version '2.0.0'

client_scripts {
    'client/**.lua',
}

server_scripts {
    'server/**.lua',
}

shared_scripts {
    'config.lua',
    'locale.lua',
    '@ox_lib/init.lua',
}

ui_page 'ui/ui.html'

files {
    'ui/ui.html',
    'ui/css/main.css',
    'ui/js/app.js',
    'ui/js/draggable.js'
}
