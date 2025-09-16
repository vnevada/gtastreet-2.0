fx_version 'cerulean'
games {'gta5'}
lua54 "yes"

author 'T1GER#9080'
discord 'https://discord.gg/FdHkq5q'
description 'T1GER Library'
version '2.6.2'
documentation 'https://docs.t1ger.net/resources/t1ger-library/'

dependency 'ox_lib'

shared_scripts {
    '@ox_lib/init.lua',
	'config.lua'
}

client_scripts {
	'client/framework.lua',
	'client/utils.lua',
	'client/modules/*.lua',
	'client/minigames/*.lua'
}

server_scripts {
	'@mysql-async/lib/MySQL.lua',
	'server/framework.lua',
	'server/utils.lua',
	'server/modules/*.lua'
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
    'client/modules/*.lua',
    'client/minigames/*.lua',
    'client/framework.lua',
    'client/utils.lua',
    'server/modules/*.lua',
    'server/framework.lua',
    'server/utils.lua'
}
dependency '/assetpacks'