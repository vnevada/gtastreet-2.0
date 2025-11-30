fx_version 'cerulean'
game 'gta5'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
    'html/icons/*.png',
    'stream/minimap.gfx',
    'stream/minimap.ytd',
    'stream/squaremap.ytd'
}

client_script 'client.lua'

shared_script '@vCore/init.lua'

data_file 'MINIMAP_OVERRIDE' 'stream/minimap.gfx'
data_file 'TEXTFILE_METAFILE' 'stream/minimap.ytd'
data_file 'TEXTFILE_METAFILE' 'stream/squaremap.ytd'




