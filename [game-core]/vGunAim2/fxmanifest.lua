fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'HXVRMXN.dev & IcePickPlays & lavie'
description 'Weapon Animation Overhaul V2'
version '2.0.0'

shared_script '@ox_lib/init.lua'

client_script 'WAOverride.lua'

files {
    'cnt/*.meta',
    'stream/*.ycd'
}

data_file 'WEAPON_ANIMATIONS_FILE' 'cnt/*.meta'
