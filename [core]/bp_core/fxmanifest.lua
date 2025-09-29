
description 'cl'
name ' cl'
author 'core'
version 'v1.0.0'



client_scripts {
  'client.lua'
}


ui_page 'html/index.html'


files {
    'html/index.html',
    'html/*.js',
    'html/*.css',
}


server_scripts {

  'server.lua'
}


escrow_ignore {

}


lua54 'yes'

fx_version 'adamant'
games {'gta5'}
dependency '/assetpacks'