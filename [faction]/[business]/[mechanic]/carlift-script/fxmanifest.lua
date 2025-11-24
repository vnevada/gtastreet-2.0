author '0-Scripts'
description 'Carlift script for helnius - Mechanic & Car Part Shop MLO'
version '1.0.0'

fx_version 'cerulean'
game 'gta5'
lua54 'yes'

escrow_ignore {
    '**/client/**.lua',
    '**/server/**.lua',
    '**/shared/**.lua'
}

client_scripts {
    '**/client/**.lua'
}

server_scripts {
    '**/server/**.lua'
}

shared_scripts {
    '**/shared/**.lua'
}

files {
    'data/audio_helnius_mechanic_sounds.dat54.rel',
    'audiodirectory/helnius_sounds.awc'
}

data_file 'AUDIO_WAVEPACK' 'audiodirectory'
data_file 'AUDIO_SOUNDDATA' 'data/audio_helnius_mechanic_sounds.dat'


dependency '/assetpacks'