fx_version 'cerulean'

games { 'gta5' }


ui_page 'html/index.html'

files {
  'html/index.html',
  'html/script.js',
  'html/style.css',
  'html/*otf',
  'html/*png',
  'images/*.png',
  'images/*.jpg',
  'images/*.webp',
  'images/*.mp4',
  'fonts/*.ttf',
  'fonts/*.otf',
  'fonts/*.woff', 
  'sounds/*.ogg',
}

shared_scripts {
  '@ox_lib/init.lua',
	'shared/cores.lua',
  'shared/config.lua'
}


client_scripts{
  '@PolyZone/client.lua',
  'client/*.lua',
}

server_scripts {
  '@mysql-async/lib/MySQL.lua',
  'server/*.lua',
}



escrow_ignore {
  'client/*.lua',
  'server/*.lua',
  'shared/*.lua',
  'stream/[electric_nozzle]/electric_nozzle_typ.ytyp',
  'stream/[electric_nozzle]/electric_nozzle.ydr',
  'stream/[electric_charger]/electric_charger_typ.ytyp',
  'stream/[electric_charger]/electric_charger.ydr',
}

data_file 'DLC_ITYP_REQUEST' 'stream/[electric_nozzle]/electric_nozzle_typ.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/[electric_charger]/electric_charger_typ.ytyp'


lua54 "yes"

dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'
dependency '/assetpacks'