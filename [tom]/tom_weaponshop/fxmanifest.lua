fx_version 'cerulean'
game 'gta5'
lua54 'yes'

ui_page 'nui/index.html'

files {
  'nui/index.html',
  'nui/style.css',
  'nui/app.js',
  'nui/images/*.png'
}

client_script 'client.lua'
server_scripts {
  '@oxmysql/lib/MySQL.lua',
  'server.lua'
}
