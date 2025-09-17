fx_version "bodacious"
game "gta5"
lua54 "yes"

name "placeobj"
description "placeobj"
author "JesusBGK"
version "1.1.3"


dependency {
	'identifier'
}

shared_scripts {
	"@ox_lib/init.lua",
	-- "@vrp/lib/Utils.lua",
	"shared/config.lua",
    "shared/functions.lua",
	"shared/*.lua",
}

ui_page 'ui/index.html'

files {
    'ui/index.html',
    'ui/style.css',
    'ui/script.js',
}

client_scripts {
    "utils/cl_utils.lua",
    "client/main.lua",
    "client/events.lua",
    "client/barrier.lua",
    "client/event/*.lua",
}


server_scripts {
	"@oxmysql/lib/MySQL.lua",
    "utils/sv_utils.lua",
    "server/event/*",
	"server/*",
}

files {
	"images/*",
	"locales/*.json"
}

exports {
    "RegisterPlaceObjCallback",
    "GetPlaceObjCallback"
}