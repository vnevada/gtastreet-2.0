fx_version 'cerulean'
game 'gta5'
lua54 'yes'
version '1.0.5'

author 'vezironi'
description 'A simple skill system for FiveM'

client_scripts {
    'client/*.lua',
    'shared/*.*',
}
shared_scripts {
    'shared/*.*',
    '@ox_lib/init.lua'
}
server_scripts {
    'server/*.lua',
    'shared/*.*',
}
ui_page 'html/index.html'
files {'html/**'}
escrow_ignore {
    'shared/*.lua',
    'client/*.lua',
    'server/*.lua'
}
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'