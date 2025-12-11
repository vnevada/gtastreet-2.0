fx_version 'bodacious'
lua54 'yes'
games { 'rdr3', 'gta5' }
Author 'lion#7979 - vStudios'
description 'vStudios - Little Soul Dealership'
this_is_a_map 'yes'



-- DISCORD: lion#7979
-- vStudios: https://discord.gg/Cyz4HMmtjN

------------------------------------- AUDIO STUFF
files {
    'audio/centerdealer_game.dat151.rel'
}

data_file 'AUDIO_GAMEDATA' 'audio/centerdealer_game.dat'




------------------------------------- CODING STUFF
client_scripts {
    'client.lua',
    'Config.lua'
} 

shared_scripts {
    'Config.lua',
}

escrow_ignore {
    'Config.lua'
}


dependency '/assetpacks'