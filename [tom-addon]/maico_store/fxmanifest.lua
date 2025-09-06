fx_version("cerulean")
game("gta5")

lua54("yes")

author("you")
description("Simple ox_target food & drink stall")
version("1.0.0")

shared_script("config.lua")

client_scripts({
	"@ox_lib/init.lua", -- nếu bạn có ox_lib (không bắt buộc cho script này)
	"client.lua",
})

server_scripts({
	"@oxmysql/lib/MySQL.lua", -- nếu dùng; không bắt buộc ở đây
	"server.lua",
})

ui_page("html/index.html")

files({
	"html/index.html",
	"html/style.css",
	"html/app.js",
})

dependencies({
	"ox_target",
})
