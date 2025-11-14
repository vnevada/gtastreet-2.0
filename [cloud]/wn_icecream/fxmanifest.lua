fx_version 'cerulean'
game 'gta5'

author 'sh0rtys'
description 'Brewery job for ESX. Credits to BzZz for icecream props and Baspel for popsicle porps <3 ! Also credits to Vox for his PolarIce map !'
version '1.1.0'
lua54 'yes'

client_scripts {
    '@es_extended/locale.lua',
	'locales/*.lua',
    'client.lua',
    'config.lua'
}

server_scripts {
    '@es_extended/locale.lua',
	'locales/*.lua',
    'server.lua'
}

escrow_ignore {
    'locales/*.lua',
    'server.lua',
    'config.lua',
    'client.lua',
    'install/*.txt',
    'install/*.sql',
    'install/images/.png',
    'stream/*.ydr',
    'stream/*.ytp',
}

shared_scripts {'@es_extended/imports.lua','@ox_lib/init.lua','config.lua'}

data_file 'DLC_ITYP_REQUEST' 'stream/bzzz_food_icecream_pack.ytyp'

data_file 'DLC_ITYP_REQUEST' 'stream/baspel_popsicle_pack.ytyp'

dependencies {
    'es_extended',
    'ox_lib',
    'ox_inventory'
}
dependency '/assetpacks'