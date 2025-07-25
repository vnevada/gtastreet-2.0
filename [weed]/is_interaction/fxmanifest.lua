fx_version 'cerulean'

game 'gta5'

lua54 'yes'

files { 
    'html/index.html', 
    'html/second.html', 
    'html/css/*.css',
    'html/css/fonts/*.ttf',
    'html/js/jquery/*.js',
    'html/js/*.js'
}

client_scripts {
    'config.lua',
    'client/main.lua',
    'client/exports.lua'
}

exports {
    'GetLibObject' 
}

escrow_ignore {
    'config.lua'
}

dependency '/assetpacks'
