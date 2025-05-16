fx_version "cerulean"

game "gta5"

shared_script "config.lua"

client_scripts {
    "client/*.lua",
}

ui_page "html/index.html"

files {
    "html/index.html",
    "html/style.css",
    "html/script.js",
    "html/*.png",
}

server_scripts {
    "server/*.lua"
}

lua54 'yes'

escrow_ignore {
    'client/editable_client.lua',
    'server/editable_server.lua',
    '[items]/*.lua',
    'config.lua',
    'client/*.lua',
    'server/*.lua',
}
dependency '/assetpacks'