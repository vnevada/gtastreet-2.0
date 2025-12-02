fx_version "cerulean"

game "gta5"

version "1.3.3"

author "0Resmon Studio's"

writer "Kibra"

description "Created by 0Resmon Studio's Advanced Housing System"

client_scripts {
    "modules/utils/zone.lua",
    "modules/utils/pedShot.lua",
    "modules/utils//entity.lua",
    "config/client_editable.lua",
    "modules/utils/target.lua",
    "modules/house/client.lua",
    'modules/utils/object.lua',
    "modules/threads/new_threads.lua",
    "modules/events/client.lua",
}

server_scripts {
    "@oxmysql/lib/MySQL.lua",
    'modules/utils/zone.lua',
    "modules/house/server.lua",
    "modules/events/server.lua",
    "modules/house/version.lua",
    "config/server_editable.lua",
}

shared_scripts {
    "@ox_lib/init.lua",
    "locales/en.lua",
    "locales/tr.lua",
    "locales/es.lua",
    "locales/fr.lua",
    "locales/ro.lua",
    "locales/de.lua",
    "locales/pt.lua",
    "config/main.lua",
    'config/house_themes.lua',
    'config/garage_themes.lua',
    'config/furnitures_list.lua',
}

ui_page "web/index.html"

files {
    'web/index.html',
    "web/css/*.css",
    "hash.json",
    "web/pimg/*.png",
    "web/addonvehicles/*.png",
    "web/housedata/*.png",
    "web/js/*",
    "web/assets/*.png",
    'web/dist/**/*',
    "web/fonts/*"
}

escrow_ignore {
 "modules/utils/zone.lua",
 "modules/utils/pedShot.lua",
 "modules/utils/entity.lua",
 "modules/house/client.lua",
 'modules/utils/object.lua',
 "modules/events/client.lua",
 "modules/house/version.lua",
 "modules/events/server.lua",
 'modules/house/server.lua',
    "modules/utils/target.lua",
    "modules/threads/new_threads.lua",
    "locales/en.lua",
    "locales/tr.lua",
    "locales/es.lua",
    "locales/ro.lua",
    "locales/de.lua",
    "locales/fr.lua",
    "config/main.lua",
    'config/house_themes.lua',
    'config/garage_themes.lua',
    'config/furnitures_list.lua',
    "config/client_editable.lua",
    "config/server_editable.lua",
}

dependencies {
    "0r_lib",
    "oxmysql",
    "ox_lib",
    "bob74_ipl",
    "xsound",
    "qua_garagehouse",
    "screenshot-basic"
}

lua54 "yes"
dependency '/assetpacks'