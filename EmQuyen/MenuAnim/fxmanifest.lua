fx_version 'cerulean'
game 'gta5'

lua54 'yes'

shared_script 'config.lua'

server_script 'server.lua'
client_scripts{
    'NativeUI.lua',
    'client.lua'
}
files {
    'config.lua',
    'stream/**'
}

data_file 'ANIM_DICTIONARY' 'stream/**/*.ycd'

