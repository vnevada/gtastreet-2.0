fx_version 'cerulean'

game 'gta5'

lua54 'yes'

escrow_ignore {
    'config.lua',
    'client/utils.lua',
    'client/main.lua',
    'client/creator.lua',
    'client/buyLab.lua',
    'client/keys.lua',
    'client/interior.lua',
    'client/cleaning.lua',
    'client/buildmode.lua',
    'client/weed.lua',
    'client/water.lua',
    'client/laptop.lua',
    'client/orders.lua',
    'client/sellLab.lua',
    'server/utils.lua',
    'server/configurable.lua',
    'server/main.lua',
    'server/creator.lua',
    'server/buyLab.lua',
    'server/keys.lua',
    'server/interior.lua',
    'server/cleaning.lua',
    'server/buildmode.lua',
    'server/weed.lua',
    'server/water.lua',
    'server/laptop.lua',
    'server/orders.lua',
    'server/sellLab.lua'
}

client_scripts {
    'config.lua',
    'client/utils.lua',
    'client/main.lua',
    'client/creator.lua',
    'client/buyLab.lua',
    'client/keys.lua',
    'client/interior.lua',
    'client/cleaning.lua',
    'client/buildmode.lua',
    'client/weed.lua',
    'client/water.lua',
    'client/laptop.lua',
    'client/orders.lua',
    'client/sellLab.lua'
}

server_scripts {
    'config.lua',
    'server/utils.lua',
    'server/configurable.lua',
    'server/main.lua',
    'server/creator.lua',
    'server/buyLab.lua',
    'server/keys.lua',
    'server/interior.lua',
    'server/cleaning.lua',
    'server/buildmode.lua',
    'server/weed.lua',
    'server/water.lua',
    'server/laptop.lua',
    'server/orders.lua',
    'server/sellLab.lua'
}

ui_page 'html/index.html'

files { 
    'html/index.html', 
    'html/css/*.css',
    'html/css/fonts/*.ttf',
    'html/css/jquery/*.css',
    'html/css/apps/*.css',
    'html/js/jquery/*.js',
    'html/js/*.js',
    'html/js/apps/*.js',
    'html/img/*.png',
    'html/img/*.jpg',
    'html/img/apps/*.png',
    'html/img/apps/parts-shop/*.png',
    'html/img/apps/darkweb/*.png',
    'html/img/apps/control/*.png',
    'html/img/apps/bills/*.png',
    'html/audio/*.mp3',
    'locales/*.json'
}
dependency '/assetpacks'