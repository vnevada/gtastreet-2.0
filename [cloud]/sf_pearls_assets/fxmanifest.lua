fx_version "cerulean"
game "gta5"

author "SouF Store"
title "Pearls Assets"

this_is_a_map "yes"

files {
    "stream/pearls_props.ytyp",
    "data/vehicles.meta",
    "data/carvariations.meta",
    "data/handling.meta",
    "data/mp_m_freemode_01_sf_pearls.meta",
    "data/mp_f_freemode_01_sf_pearls.meta",
}

data_file "DLC_ITYP_REQUEST" "pearls_props.ytyp"
data_file "HANDLING_FILE" "data/handling.meta"
data_file "VEHICLE_METADATA_FILE" "data/vehicles.meta"
data_file "VEHICLE_VARIATION_FILE" "data/carvariations.meta"
data_file "SHOP_PED_APPAREL_META_FILE" "data/mp_m_freemode_01_sf_pearls.meta"
data_file "SHOP_PED_APPAREL_META_FILE" "data/mp_f_freemode_01_sf_pearls.meta"

escrow_ignore {
    "stream/**",
    "data/**",
}
dependency '/assetpacks'