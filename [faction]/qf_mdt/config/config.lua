Config = {}

-- Language
-- Supported languages: 
--    'en' - English/US
--    'fr' - French 
--    'pl' - Polish 
--    'de' - Deutsch 
--    'es' - Spanish

Config.Locale = 'en'

Config.Frameworks = {
    ESX = {
        enabled = GetResourceState('es_extended') == 'started' and true or false,
    },
    QBCore = {
        enabled = GetResourceState('qb-core') == 'started' and true or false,
    },
	QBox = {
        enabled = GetResourceState('qbx-core') == 'started' and true or false,
    },
    VRP = {
        enabled = false, --// if you are using vRP, set it to true
    }
}

Config.Society = {
    name = "society_police",
    jobname = "police",
    label = "LSPD",
    percentToBoss = 0.80,
    percentToWorker = 0.20,
}

Config.Billings = {
    esx_society = false,
    qb_banking = false,
    bcs_CompanyManager = false,
    vms_bossmenu = false,
    okokBanking = false,
    okokBilling = false,
    codemBilling = false,
    zerio_invoice = false,
    esx_billing = false,
    qs_billing = false,
    cs_billing = false,
    tgg_billing = false,
    brutal_billing = false,
    peleg_billing = false,
}

Config.Banks = {
    qf_banking = false,
    okokBanking = false,
    codeMBanking = false,
    brutal_banking = false,
    renewed_banking = false,
}

Config.Phones = {
    hype_phone = false,
    qs_smartphone = false,
    qs_smartphone_pro = false,
    yflip_phone = false,
    yseries_phone = false,
    lb_phone = true,
    qb_phone = false,
    gks_phone_v1 = false,
    gks_phone_v2 = false,
    road_phone = false,
    npwd_phone = false,
    okok_phone = false,
    piotreq_phone = false,
}

Config.Licenses = {
    bcs_license = false,
    esx_license = true,
    cs_license = false,
    qb_license = false,
    buty_license = false,
}

Config.MaxDistanceToJailFine = 15

Config.Show = {
    Radio = true,
    Nearest = true,
    BadgeSystem = false
}

Config.UsingRadio = {
    pma_voice = true,
}

Config.Jobs = {
    OneJob = false,
    OnDuty = {
        ['police'] = true,
    },

    KickDuty = {
        name = 'unemployed',
        data = {
            grade = 0,
            set_grade = true,
            same_grade = false,
        }
    },

    AccessToManagementFunctions = {
        fromGrade = 3
    },

    CityStatus = {
        Message = {
            enabled = true,
            event = "chat:addMessage",
            prefix = "LSPD",
            icon = "fas fa-newspaper"
        }
    },

    ShowHours = true,
    ShowFines = true,
    BlockProfiles = 3,
    ResetHours = 3,
    AddRemoveLicense = 3,
}

Config.MessageColors = {
    BlackCode = {20, 20, 20},
    RedCode = {255, 0, 0},
    OrangeCode = {255, 123, 0},
    GreenCode = {120, 255, 120},
}

Config.ToggleMDT = {
    key = 'DELETE',
    commandName = 'mdtlspd',
    keymappingLabel = 'Open tablet [LSPD]'
}

Config.Properties = {
    qb_apartments = false, --// if you are using qb-apartments, set it to true
    esx_property_old = false, --// if you are using esx_property [not newest using SQL], set it to true
    esx_property_legacy = false, --// if you are using esx_property [newest using JSON], set it to true
    qs_housing = false, --// if you are using qs_housing, set it to true
    loaf_housing = false, --// if you are using loaf_housing, set it to true
    bcs_housing = false, --// if you are using bcs_housing, set it to true
    nolag_properties = false, --// if you are using nolag_properties, set it to true
    ps_housing = false, --// if you are using ps-housing, set it to true
    rx_housing = false, --// if you are using rx_housing, set it to true
    origen_housing = false, --// if you are using origen_housing, set it to true
    teamsgg_properties = false, --// if you are using teamsgg_properties, set it to true
    jpr_housing = false, --// if you are using jpr_housing, set it to true
    ak47_housing = false, --// if you are using ak47_housing, set it to true
    ak47_qb_housing = false, --// if you are using ak47_qb_housing, set it to true
    _0r_houses = false, --// if you are using _0r_houses, set it to true
    qbx_properties = false, --// if you are using qbx_properties, set it to true
    oi_housing = false, --// if you are using onlyinnovations_housing, set it to true
}

Config.BlockSettings = {
    blockSettings = false,
    blockSettingsGrade = 0,
}

Config.Dispatch = {
    qf_dispatch = false,
    cd_dispatch = false,
    linden_dispatch = false,
    qs_dispatch = false,
    rcore_dispatch = false,
    opto_dispatch = true,
    tk_dispatch = false,
    core_dispatch = false,
    ps_dispatch = false,
    codem_dispatch = false,

    IgnoredJobs = {
        "police",
    }
}

Config.DispatchAlertsNotify = false -- // If you have turn on dispatch_notify (if you don't it wouldnt work), and you add alert to mdt, player would be notifited abt it on top right corner

-- // Only works if you are using qf_dispatch then make sure the value in Config.Dispatch -> qf_dispatch is true
Config.DefaultAlertsDelay = 6

Config.DefaultAlerts = {
    ['Speeding'] = true,
    ['Shooting'] = true,
    ['Autotheft'] = true,
    ['Melee'] = true,
    ['PlayerDowned'] = true
}

Config.WeaponBlacklist = {
    'WEAPON_GRENADE',
    'WEAPON_BZGAS',
    'WEAPON_MOLOTOV',
    'WEAPON_STICKYBOMB',
    'WEAPON_PROXMINE',
    'WEAPON_SNOWBALL',
    'WEAPON_PIPEBOMB',
    'WEAPON_BALL',
    'WEAPON_SMOKEGRENADE',
    'WEAPON_FLARE',
    'WEAPON_PETROLCAN',
    'WEAPON_FIREEXTINGUISHER',
    'WEAPON_HAZARDCAN',
    'WEAPON_RAYCARBINE',
    'WEAPON_STUNGUN'
}

Config.Jails = {
    pickle_prisons = false,
    pickle_prisons_jailName = "default",
    rcore_prison = false,
    brutal_policejob_jail = false,
    qb_prison = false,
    esx_jailer_xlem0n = false,
    esx_qalle_jail = false,
    s7pack_jail = false,
    tk_jail = false,
    u_jail = false,
    dbl_jail = false,
    xt_prison = false,
    p_prison = false,
    r_prison = false,
}

Config.Sounds = {
    Default = { -- // PlaySoundFrontend(-1, "Mission_Pass_Notify", "DLC_HEISTS_GENERAL_FRONTEND_SOUNDS", 0)
        use = false,
        frontArgs1 = "Mission_Pass_Notify",
        frontArgs2 = "DLC_HEISTS_GENERAL_FRONTEND_SOUNDS",
    },
    Custom = { -- // Custom sound from your file with .ogg extension from sounds folder
        use = false,
        triggerName = "InteractSound_CL:PlayOnOne", --//InteractSound event name
        fileName = "demo", --//InteractSound filename
        volume = 0.2, --//InteractSound sound volume
    }
}

Config.GenderTable = {
    sqlUserName = 'sex', -- How you have named gender table in users (f.e. sex or gender) !!!!! SKIP THIS PART IF YOU HAVE QBCore
    sqlNames = {
        ['male'] = 'm', -- If you have in users data f.e. "1" as male set it to "1" or just 1 depends on what data you use, if you have "m" set it to "m" and so on.
        ['female'] = 'f', -- If you have in users data f.e. "0" as female set it to "0" or just 0 depends on what data you use, if you have "f" set it to "f" and so on.
    }
}

Config.CitizenLicenses = {
    {
        sqlName = 'drive',
        isText = true, -- If you want icon set it to false, if you want text, set it to true!
        translateLicense = 'B', -- If "isText" is false set it to => ""!
        licenseIcon = '', -- search here => https://fontawesome.com/icons // If "isText" is true set it to => ""
    },
    {
        sqlName = 'drive_bike',
        isText = true, -- If you want icon set it to false, if you want text, set it to true!
        translateLicense = 'A', -- If "isText" is false set it to => ""
        licenseIcon = '', -- search here => https://fontawesome.com/icons // If "isText" is true set it to => ""
    },
    {
        sqlName = 'drive_truck',
        isText = true, -- If you want icon set it to false, if you want text, set it to true!
        translateLicense = 'C', -- If "isText" is false set it to => ""
        licenseIcon = '', -- search here => https://fontawesome.com/icons // If "isText" is true set it to => ""
    },
    {
        sqlName = 'weapon',
        isText = false, -- If you want icon set it to false, if you want text, set it to true!
        translateLicense = '', -- If "isText" is false set it to => ""!
        licenseIcon = 'fa-solid fa-gun', -- search here => https://fontawesome.com/icons // If "isText" is true set it to => ""
    },
}

Config.Navbar = {
    home = true,
    annoucements = true,
    files = true,
    sep_files = false,
    police_list = true,
    house_list = true,
    radio_codes = true,
    warrants = true,
    evidences = true,
    notifications = true,
    dispatch = true,
    customcars = false,
}

Config.Colors = {
    ['0'] = "Metallic Black",
    ['1'] = "Metallic Graphite Black",
    ['2'] = "Metallic Black Steel",
    ['3'] = "Metallic Dark Silver",
    ['4'] = "Metallic Silver",
    ['5'] = "Metallic Blue Silver",
    ['6'] = "Metallic Steel Gray",
    ['7'] = "Metallic Shadow Silver",
    ['8'] = "Metallic Stone Silver",
    ['9'] = "Metallic Midnight Silver",
    ['10'] = "Metallic Gun Metal",
    ['11'] = "Metallic Anthracite Grey",
    ['12'] = "Matte Black",
    ['13'] = "Matte Gray",
    ['14'] = "Matte Light Grey",
    ['15'] = "Util Black",
    ['16'] = "Util Black Poly",
    ['17'] = "Util Dark silver",
    ['18'] = "Util Silver",
    ['19'] = "Util Gun Metal",
    ['20'] = "Util Shadow Silver",
    ['21'] = "Worn Black",
    ['22'] = "Worn Graphite",
    ['23'] = "Worn Silver Grey",
    ['24'] = "Worn Silver",
    ['25'] = "Worn Blue Silver",
    ['26'] = "Worn Shadow Silver",
    ['27'] = "Metallic Red",
    ['28'] = "Metallic Torino Red",
    ['29'] = "Metallic Formula Red",
    ['30'] = "Metallic Blaze Red",
    ['31'] = "Metallic Graceful Red",
    ['32'] = "Metallic Garnet Red",
    ['33'] = "Metallic Desert Red",
    ['34'] = "Metallic Cabernet Red",
    ['35'] = "Metallic Candy Red",
    ['36'] = "Metallic Sunrise Orange",
    ['37'] = "Metallic Classic Gold",
    ['38'] = "Metallic Orange",
    ['39'] = "Matte Red",
    ['40'] = "Matte Dark Red",
    ['41'] = "Matte Orange",
    ['42'] = "Matte Yellow",
    ['43'] = "Util Red",
    ['44'] = "Util Bright Red",
    ['45'] = "Util Garnet Red",
    ['46'] = "Worn Red",
    ['47'] = "Worn Golden Red",
    ['48'] = "Worn Dark Red",
    ['49'] = "Metallic Dark Green",
    ['50'] = "Metallic Racing Green",
    ['51'] = "Metallic Sea Green",
    ['52'] = "Metallic Olive Green",
    ['53'] = "Metallic Green",
    ['54'] = "Metallic Gasoline Blue Green",
    ['55'] = "Matte Lime Green",
    ['56'] = "Util Dark Green",
    ['57'] = "Util Green",
    ['58'] = "Worn Dark Green",
    ['59'] = "Worn Green",
    ['60'] = "Worn Sea Wash",
    ['61'] = "Metallic Midnight Blue",
    ['62'] = "Metallic Dark Blue",
    ['63'] = "Metallic Saxony Blue",
    ['64'] = "Metallic Blue",
    ['65'] = "Metallic Mariner Blue",
    ['66'] = "Metallic Harbor Blue",
    ['67'] = "Metallic Diamond Blue",
    ['68'] = "Metallic Surf Blue",
    ['69'] = "Metallic Nautical Blue",
    ['70'] = "Metallic Bright Blue",
    ['71'] = "Metallic Purple Blue",
    ['72'] = "Metallic Spinnaker Blue",
    ['73'] = "Metallic Ultra Blue",
    ['74'] = "Metallic Bright Blue",
    ['75'] = "Util Dark Blue",
    ['76'] = "Util Midnight Blue",
    ['77'] = "Util Blue",
    ['78'] = "Util Sea Foam Blue",
    ['79'] = "Uil Lightning blue",
    ['80'] = "Util Maui Blue Poly",
    ['81'] = "Util Bright Blue",
    ['82'] = "Matte Dark Blue",
    ['83'] = "Matte Blue",
    ['84'] = "Matte Midnight Blue",
    ['85'] = "Worn Dark blue",
    ['86'] = "Worn Blue",
    ['87'] = "Worn Light blue",
    ['88'] = "Metallic Taxi Yellow",
    ['89'] = "Metallic Race Yellow",
    ['90'] = "Metallic Bronze",
    ['91'] = "Metallic Yellow Bird",
    ['92'] = "Metallic Lime",
    ['93'] = "Metallic Champagne",
    ['94'] = "Metallic Pueblo Beige",
    ['95'] = "Metallic Dark Ivory",
    ['96'] = "Metallic Choco Brown",
    ['97'] = "Metallic Golden Brown",
    ['98'] = "Metallic Light Brown",
    ['99'] = "Metallic Straw Beige",
    ['100'] = "Metallic Moss Brown",
    ['101'] = "Metallic Biston Brown",
    ['102'] = "Metallic Beechwood",
    ['103'] = "Metallic Dark Beechwood",
    ['104'] = "Metallic Choco Orange",
    ['105'] = "Metallic Beach Sand",
    ['106'] = "Metallic Sun Bleeched Sand",
    ['107'] = "Metallic Cream",
    ['108'] = "Util Brown",
    ['109'] = "Util Medium Brown",
    ['110'] = "Util Light Brown",
    ['111'] = "Metallic White",
    ['112'] = "Metallic Frost White",
    ['113'] = "Worn Honey Beige",
    ['114'] = "Worn Brown",
    ['115'] = "Worn Dark Brown",
    ['116'] = "Worn straw beige",
    ['117'] = "Brushed Steel",
    ['118'] = "Brushed Black Steel",
    ['119'] = "Brushed Aluminium",
    ['120'] = "Chrome",
    ['121'] = "Worn Off White",
    ['122'] = "Util Off White",
    ['123'] = "Worn Orange",
    ['124'] = "Worn Light Orange",
    ['125'] = "Metallic Securicor Green",
    ['126'] = "Worn Taxi Yellow",
    ['127'] = "Police Car Blue",
    ['128'] = "Matte Green",
    ['129'] = "Matte Brown",
    ['130'] = "Worn Orange",
    ['131'] = "Matte White",
    ['132'] = "Worn White",
    ['133'] = "Worn Olive Army Green",
    ['134'] = "Pure White",
    ['135'] = "Hot Pink",
    ['136'] = "Salmon pink",
    ['137'] = "Metallic Vermillion Pink",
    ['138'] = "Orange",
    ['139'] = "Green",
    ['140'] = "Blue",
    ['141'] = "Mettalic Black Blue",
    ['142'] = "Metallic Black Purple",
    ['143'] = "Metallic Black Red",
    ['144'] = "hunter green",
    ['145'] = "Metallic Purple",
    ['146'] = "Metallic Dark Blue",
    ['147'] = "Black",
    ['148'] = "Matte Purple",
    ['149'] = "Matte Dark Purple",
    ['150'] = "Metallic Lava Red",
    ['151'] = "Matte Forest Green",
    ['152'] = "Matte Olive Drab",
    ['153'] = "Matte Desert Brown",
    ['154'] = "Matte Desert Tan",
    ['155'] = "Matte Foilage Green",
    ['156'] = "Default Alloy Color",
    ['157'] = "Epsilon Blue",
    ['158'] = "Pure Gold",
    ['159'] = "Brushed Gold",
    ['160'] = "MP100"
}