fx_version 'cerulean'
games      { 'gta5' }
lua54 'yes'

author 'KuzQuality | Kuzkay'
description 'PhyOffroad'
version '1.4.3'


--
-- Server
--

server_scripts {
    'mixed/constants.lua',
    'config.lua',
    'server/server.lua',
}

--
-- Client
--

client_scripts {
    'mixed/constants.lua',
    'config.lua',
    'client/cache.lua',
    'client/main.lua',
    'client/functions.lua',
    'client/client.lua',
    'client/handling.lua',
}

