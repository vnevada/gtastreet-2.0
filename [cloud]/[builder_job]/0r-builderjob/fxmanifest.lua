fx_version "cerulean"
lua54 "yes"
game "gta5"
name "0r-builderjob"
author "0resmon & alikoc.dev"
version "1.0.5"
description "Builder Job | alikoc.dev"

shared_scripts {
	"@ox_lib/init.lua",
	"config/main.lua",
	"modules/init.lua",
}

files {
	"locales/*.json",
	"modules/**/client.lua",
	"modules/bridge/init.lua",
	"config/**/*.lua",
	"ui/build/index.html",
	"ui/build/**/*",
}

client_scripts {
	"core/**/client.lua",
	"client.lua",
}

server_scripts {
	"@oxmysql/lib/MySQL.lua",
	"core/**/server.lua",
	"server.lua",
}

ui_page "ui/build/index.html"

dependencies {
	"ox_lib",
	"oxmysql",
	"0r_lib",
	"builderjob-assets",
	"builderjob-vehicles"
}

escrow_ignore "**/*.lua"
dependency '/assetpacks'