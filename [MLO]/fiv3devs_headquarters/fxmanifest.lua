fx_version 'adamant'
game 'gta5'
lua54 'yes'
this_is_a_map 'yes'

ui_page 'script/nui/badland.html'

client_scripts {
	'5d_entityset.lua',
	'script/client-side/main.lua',
	'script/client-side/config.lua'
}

files {
	'script/nui/badland.html',
	'script/nui/badland.js',
	'script/nui/badland.css',
	'script/nui/ascensore.mp3'
}

dependencies { 
    '/server:4960',     -- SERVER build 4960 or above is required.
    '/gameBuild:2545'  -- GAME build 2545 or above is required.
}

escrow_ignore { 
  '5d_entityset.lua',
  'script/client-side/config.lua'
}
dependency '/assetpacks'