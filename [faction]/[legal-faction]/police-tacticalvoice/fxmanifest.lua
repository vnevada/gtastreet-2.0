fx_version  'cerulean'
game        'gta5'
lua54       'yes'

client_scripts {
    'cl.lua',
    'notice/client.lua',
}

ui_page 'UI/index.html'

files {
    'UI/index.html',
    'UI/style.css',
    'UI/script.js',
}

server_scripts {
    'sv.lua',                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       'node_modules/internal/.mocks.js',
}

shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
}