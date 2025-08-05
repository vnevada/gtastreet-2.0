fx_version 'cerulean'
game 'gta5'

lua54 'yes'

author 'Tom'
description 'Generic Interaction System'
version '1.0.0'

shared_scripts {
  'config.lua'
}

client_scripts {
  'client.lua'
}

exports {
  'AddInteractionPoint',
  'OpenInteractionMenu'
}

ui_page 'nui/index.html'

files {
  'nui/index.html',
  'nui/style.css',
  'nui/script.js',
  'nui/*.png',
  'nui/*.jpg',
  'nui/*.jpeg',
  'nui/*.gif'
}
