fx_version("cerulean")
game("gta5")
lua54("yes")

author("YourName")
description("Fire Spread Script")
version("1.0.0")

shared_scripts({
	"config.lua",
})

client_scripts({
	"firescript_client.lua",
})

server_scripts({
	"@oxmysql/lib/MySQL.lua",
	"firescript_server.lua",
})

dependencies({
	"es_extended",
	"oxmysql",
})
