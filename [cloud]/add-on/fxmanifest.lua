fx_version 'cerulean'
game 'gta5'

name 'Evidence Objects'
version '1.0'
description 'Evidence Objects props'
author 'tugamars'



files {
    'stream/**/*.ytd',
    'stream/**/*.ydr',
    'stream/**/*.yft',
    'stream/markers.ytyp',
    'stream/policetape5.ytyp',
    'stream/fire_tape.ytyp',
    'stream/crime_scene_objects.ytyp',
}

data_file 'DLC_ITYP_REQUEST' 'stream/markers.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/policetape5.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/fire_tape.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/crime_scene_objects.ytyp'


escrow_ignore {
  'stream/*.ytd',
  'stream/*.ydr',
  'stream/*.yft',
  'main/server/modules/evidence/evidence-main.lua',
  'main/client/framework.lua',
  'main/client/tapeMenu.lua',
  'main/client/objectMenu.lua',
  'config.lua',
}



lua54 'yes'
dependency '/assetpacks'