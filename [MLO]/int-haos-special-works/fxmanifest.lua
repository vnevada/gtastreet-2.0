fx_version 'cerulean'
game 'gta5'
this_is_a_map 'yes'
lua54 'yes'
author 'helnius' -- Discord: https://discord.gg/RGgqnsxvMv
description 'Haos Special Works Mechanic & Auto Part Shop'
version '1.0.1-release'

server_script 'version-check.lua'
client_script 'client.lua'

escrow_ignore {
    'version-check.lua',
    'client.lua',
    'stream/Non-Escrowed/**.ydr'
}


dependency '/assetpacks'