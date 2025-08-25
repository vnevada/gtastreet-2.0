fx_version 'cerulean'
game 'gta5'
lua54 'yes'
this_is_a_map 'yes'
author 'QF Developers'
description '[QF] Advanced MDT for LSPD'
version '4.2.6'

shared_scripts {
    'config/translations/shared.lua',
    'config/translations/pl.lua',
    'config/translations/en.lua',
    'config/translations/de.lua',
    'config/translations/es.lua',
    'config/translations/fr.lua',
    'config/config.lua',
    'config/config_tariff.lua',
    'config/config_citystatuses.lua',
    'config/config_vehicles.lua',
}

client_scripts {
    "callbacks/client.lua",
    'config/client/config_editable.lua',
    'config/client/config_framework.lua',
    'config/client/config_death.lua',
    'config/client/config_codes.lua',
    'config/client/config_prop.lua',
    'config/client/config_languages.lua',
    "client/main.lua",
}

server_scripts {
    '@oxmysql/lib/MySQL.lua', --// Use this SQL system for better optimization and functions
    -- '@vrp/lib/utils.lua', -- // uncomment this if you are using vRP

    "callbacks/server.lua",
    'config/server/config_framework.lua',
    'config/server/config_sql.lua',
    'config/server/config_editable.lua',
    'config/server/config_webhooks.lua',
    'server/main.lua',
    'server/version.lua'
}

ui_page {'web/build/index.html'}

files {
	'web/build/index.html',
	'web/build/**/*',
    'web/images/*.png',
}

escrow_ignore {
    'config/translations/shared.lua',
    'config/translations/pl.lua',
    'config/translations/en.lua',
    'config/translations/de.lua',
    'config/translations/es.lua',
    'config/translations/fr.lua',
    'config/config.lua',
    'config/config_tariff.lua',
    'config/config_citystatuses.lua',
    'config/config_vehicles.lua',

    "callbacks/client.lua",
    'config/client/config_editable.lua',
    'config/client/config_framework.lua',
    'config/client/config_death.lua',
    'config/client/config_codes.lua',
    'config/client/config_prop.lua',
    'config/client/config_languages.lua',
    "client/main.lua",

    "callbacks/server.lua",
    'config/server/config_framework.lua',
    'config/server/config_sql.lua',
    'config/server/config_editable.lua',
    'config/server/config_webhooks.lua',
    'server/main.lua',

    'stream/prop_cs_tablet_mdt.ytyp',
    'stream/prop_cs_tablet_mdt.ytd',
    'stream/prop_cs_tablet_mdt.ydr',
}

dependencies {
    'oxmysql', -- Required for proper operation of tablet queries. Also supported "mysql-async".
    '/server:4752', -- ⚠️PLEASE READ⚠️ This requires at least server build 4700 or higher
}

data_file 'DLC_ITYP_REQUEST' 'stream/prop_cs_tablet_mdt.ytyp'
dependency '/assetpacks'