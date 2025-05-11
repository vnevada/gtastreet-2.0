-- Author: Ayazwai
-- Github: https://github.com/ayazwai
-- Discord: https://discord.gg/0resmon
-- LinkendIn: https://www.linkedin.com/in/ayaz-ekrem-770305212/

fx_version 'bodacious'
lua54 'yes'
game 'gta5'

--[[ Resource Information ]]--

author 'Ayazwai'
version '1.0.6'
scriptname 'wais-evidence'

--[[ Resource Information ]]--

client_scripts {
    'config.lua',
    'client.lua',
}

server_scripts {
    'config.lua',
    'server.lua',
    '@mysql-async/lib/MySQL.lua',
}

escrow_ignore {
    'config.lua',
    'client.lua',
    'server.lua',
}

dependencys {
    'wais-compatibility',
}

ui_page "html/dist/index.html"
files {
    'html/dist/*.js',
    'html/dist/index.html',

    'html/public/*.png',
    'html/public/*.json',
    'html/public/css/*.*',
    'html/public/fonts/*.*',
    'html/public/images/*.*',
}

dependency '/assetpacks'