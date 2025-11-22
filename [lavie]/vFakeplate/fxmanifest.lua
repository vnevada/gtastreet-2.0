
fx_version "cerulean"
game "gta5"
lua54 "yes"

author "fashion.demon"
version "1.0"

shared_script "@ox_lib/init.lua"

server_script "config.lua"
server_script "server.lua"
client_script "client.lua"
file "locales/*.json"

ox_lib "locale"
