fx_version 'cerulean'
game 'gta5'

dependency {
	'identifier'
}


shared_scripts {
	'shared/weaponData.lua',
	'shared/config.lua',
}


client_scripts {
	'recoil/Live.lua',
	'recoil/sql.lua',
	'Timer/client.lua',
	'preload/cl.lua'
}


server_scripts {
	'@oxmysql/lib/MySQL.lua',
	'SQL/skill.lua',          
	'recoil/server.lua',
	'Timer/server.lua'
}

exports {
    'GetWeaponsByHash'
}

author 'CloudMay'
description 'Weapon system with recoil and spawn gun modules'
version '1.0.0'
