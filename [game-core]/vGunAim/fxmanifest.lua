fx_version "cerulean"
game "gta5"
lua54 "yes"

files {
    "data/*.lua",
    "stream/weaponanimations.meta"
}

data_file "WEAPON_ANIMATIONS_FILE" "stream/weaponanimations.meta"

client_scripts {
    "@ox_lib/init.lua",
    "client/*.lua"
}
