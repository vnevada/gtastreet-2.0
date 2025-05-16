fx_version 'adamant'
game 'gta5'
lua54 'yes'

description 'ESX Car Mileage'

server_scripts {
	'@es_extended/imports.lua',
	'server/main.lua',
	'@mysql-async/lib/MySQL.lua'
}

client_scripts {
	'@es_extended/imports.lua',
	'client/main.lua'
}

exports {
	'GetVehicleMileage'
}