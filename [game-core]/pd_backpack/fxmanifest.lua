fx_version 'cerulean'
game       'gta5'
lua54      'yes'

author 'Wasabi'

client_scripts {
  'client.lua'
}

server_scripts {
  'server.lua'
}

shared_scripts {
  '@ox_lib/init.lua',
  'config.lua',
  '@es_extended/imports.lua'
}

dependencies {
  'ox_inventory'
}
