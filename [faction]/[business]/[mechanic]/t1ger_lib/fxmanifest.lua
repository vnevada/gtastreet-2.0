fx_version 'cerulean'
games {'gta5'}
lua54 "yes"

author 'T1GER#9080'
discord 'https://discord.gg/FdHkq5q'
description 'T1GER Library'
version '2.3.8'
documentation 'https://docs.t1ger.net/resources/t1ger-library/'

dependency 'ox_lib'

client_scripts {
	'config.lua',
	'client/framework.lua',
	'client/utils.lua',
	'client/vehicleprops.lua'
}

server_scripts {
	'@mysql-async/lib/MySQL.lua',
	'config.lua',
	'server/framework.lua',
	'server/utils.lua'
}

shared_scripts {
    '@ox_lib/init.lua'
}

exports {
	'GetLib',
	'GetUtils'
}

server_exports {
	'GetLib',
	'GetUtils',
	'CreateVehicleMeta'
}

escrow_ignore {
    'config.lua',
    'client/*.lua',
    'server/*.lua'
}
dependency '/assetpacks'