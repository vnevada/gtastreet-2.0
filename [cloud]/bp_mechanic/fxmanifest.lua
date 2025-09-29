
fx_version 'cerulean'
games { 'rdr3', 'gta5' }

author 'ByPislik'
description 'bp mechanic'
version '1.0.0'


shared_scripts {
	"@ox_lib/init.lua",
}

ui_page 'html/index.html'


files {
    'html/index.html',
    'html/assets/*.*',
    'html/*.js',
    'html/main.css',
    'html/icons/*.png',
    'html/sounds/*.*',
    'html/*.otf',
    'html/*.ttf',
    'html/*.wav',
    'html/*.png',
    'html/*.PNG',
    'html/*.jpg',
    'html/*.svg'





}



client_scripts {
    '@PolyZone/client.lua',
    '@PolyZone/BoxZone.lua',
    '@PolyZone/EntityZone.lua',
    '@PolyZone/CircleZone.lua',
    '@PolyZone/ComboZone.lua',
    'config.lua',
    'framework/cl_wrapper.lua',
    'client.lua',
    'mods.lua'
  
  
  }
  
server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'config.lua',
    'framework/sv_wrapper.lua',
    'server.lua'
}
  
  
  lua54 'yes'
  
  escrow_ignore {
    'framework/cl_wrapper.lua',
    'framework/sv_wrapper.lua',
    'config.lua',
    'client.lua',
    'server.lua',
    'mods.lua'
  }
  
  dependency 'bp_core'
  
  fx_version 'adamant'
  games {'gta5'}

dependency '/assetpacks'