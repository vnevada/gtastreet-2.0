fx_version("cerulean")
game("gta5")
lua54("yes")

ui_page("html/index.html")

files({ "html/index.html", "html/style.css", "html/app.js" })

shared_scripts({
	"@ox_lib/init.lua",
})

client_scripts({
	"client/lspd_tickets.lua",
})

server_scripts({
	"@oxmysql/lib/MySQL.lua",
	"server/perm.lua", -- <-- module quyền
	"server/lspd_tickets.lua",
})

dependencies({ "ox_lib" })
