Resmon = exports["0r_lib"]:GetCoreObject()
Inventory = {}
Lang = Config.Lang[Config.Locale]
PlayingSounds = {}
DoorStates = {}
Robbery = {}
local tablolar = {'0r_houses', '0r_realestate'} 
Requests = {}
ZoneAll = LoadResourceFile(GetCurrentResourceName(), "data/zones.json")
ServerCaches = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/caches.json")) or {}

local updateNotes = {
    "- Minor bug fixes made",
    "- By pressing the Meet with RealEstate button, you can now interact with the real estate agent."
}

if Config.DebugMode then
    AddEventHandler('onResourceStart', function(resourceName)
        if GetCurrentResourceName() == resourceName then
            local notesText = "^2[0R HOUSING]^7 Update Notes:\n"
            for _, note in ipairs(updateNotes) do
                notesText = notesText .. "^5" .. note .. "\n"
            end
        end
    end)
end

Inventory.custom = true 
Inventory.name = 'Inventory Not Detected'

GetGarageByName = function(label)
    local garage = {}
    
    for k,v in pairs(Config.GarageThemes) do
        if v.GarageLabel == label then
            return v
        end
    end    

    return 'Not Found'
end

GetHouseIdFromHCode = function(hcode)
    local id = 0 

    for k,v in pairs(Config.Houses) do
        if v.hcode == hcode then
            id = k
        end
    end

    return id
end


if GetResourceMetadata('qua_garagehouse', 'version') ~= '1.0.1' then
    print('^3[0R HOUSING]^4 Please update the ^3qua_garagehouse^4 map via keymaster.')
end

if Resmon.Lib.GetFramework() == 'QBCore' then
    local QBCore = exports["qb-core"]:GetCoreObject()
    for k,v in pairs(QBCore.Functions.GetPlayers()) do
        SetPlayerRoutingBucket(v, 0)
    end
end

if GetResourceState('ox_inventory') ~= 'missing' then
	Inventory.ox = true
    Inventory.name = 'Ox Inventory'
    Inventory.custom = false
end

if GetResourceState('inventory') ~= 'missing' then
	Inventory.chezza = true
    Inventory.name = 'Chezza Inventory'
    Inventory.custom = false
end

if GetResourceState('bp_inventory') ~= 'missing' then
    Inventory.bp = true
    Inventory.name = 'BP Inventory'
    Inventory.custom = false
end

if GetResourceState('qb-inventory') ~= 'missing' then
	Inventory.qb = true
    if GetResourceState('qb-inventory') ~= 'started' then
        print('^3[0R HOUSING]^9 qb-inventory must be started before the 0r_houses script.')
    end
    Inventory.name = 'QBCore Inventory'
    Inventory.custom = false
end

if GetResourceState('core_inventory') ~= 'missing' then
	Inventory.core = true
    Inventory.name = 'Core Inventory'
    Inventory.custom = false
end

if GetResourceState('pa-inventory') ~= 'missing' then
	Inventory.pa = true
    Inventory.name = 'PA Inventory'
    Inventory.custom = false
end

if GetResourceState('tgiann-inventory') ~= 'missing' then
	Inventory.tgiann = true
    Inventory.name = 'TGIANN Inventory'
    Inventory.custom = false
end

if GetResourceState('qs-inventory') ~= 'missing' then
	Inventory.qs = true
    Inventory.name = 'Quasar Inventory'
    Inventory.custom = false
end

if GetResourceState('lj-inventory') ~= 'missing' then
	Inventory.lj = true
    Inventory.name = 'LJ Inventory'
    Inventory.custom = false
end

if GetResourceState('origen_inventory') ~= 'missing' then
	Inventory.origen = true
    Inventory.name = 'Origen Inventory'
    Inventory.custom = false
end

if GetResourceState('origen_inventory') ~= 'missing' then
	Inventory.origen = true
    Inventory.name = 'Origen Inventory'
    Inventory.custom = false
end

if GetResourceState('ps-inventory') ~= 'missing' then
	Inventory.ps  = true
    Inventory.name = 'PS Inventory'
    Inventory.custom = false
end

if GetResourceState('codem-inventory') ~= 'missing' then
	Inventory.codem  = true
    Inventory.name = 'Codem Inventory'
    Inventory.custom = false
end

if GetResourceState('ls-inventory') ~= 'missing' then
	Inventory.LSInventory = true
    Inventory.name = 'LS Inventory'
    Inventory.custom = false
end

BaslatilmisOlmali = {
    '0r_lib',
    'ox_lib',
    'xsound',
    'screenshot-basic',
    'qua_garagehouse',
    'qua_nmotel',
}

local function checkScripts()
    for k,v in pairs(BaslatilmisOlmali) do
        if GetResourceState(v) ~= 'started' then
            print('^3[0R HOUSING]^9 In order for the script to run, "'..v..'" must be started first.')
        end    
    end
end

function createTableIfNotExists()
    MySQL.Async.execute([[
        CREATE TABLE IF NOT EXISTS `0r_houses` (
            `id` int(11) NOT NULL AUTO_INCREMENT,
            `hcode` varchar(255) NOT NULL,
            `address` varchar(255) NOT NULL,
            `name` varchar(255) NOT NULL,
            `discount` int(11) NOT NULL,
            `img` varchar(255) NOT NULL,
            `main` varchar(255) NOT NULL,
            `price` int(11) NOT NULL,
            `owner` varchar(255) DEFAULT NULL,
            `oname` varchar(255) DEFAULT NULL,
            `tenant` varchar(255) DEFAULT NULL,
            `theme` varchar(255) NOT NULL,
            `garageth` varchar(255) NOT NULL,
            `furnitures` text NOT NULL,
            `coords` text NOT NULL,
            `rentprice` int(11) NOT NULL,
            `rentable` int(11) NOT NULL,
            `hkeys` text NOT NULL,
            `vehicles` text NOT NULL,
            `garagecolor` varchar(255) NOT NULL,
            `centercoord` text NOT NULL,
            `blipcolor` int(11) NOT NULL,
            `ipl` varchar(255) NOT NULL,
            `date` datetime DEFAULT NULL,
            `duedate` datetime DEFAULT NULL,
            `payamount` int(11) NOT NULL,
            `alarmsystem` int(11) NOT NULL,
            `furnished` int(11) NOT NULL,
            `interiorid` int(11) NOT NULL,
            PRIMARY KEY (`id`)
        );
    ]], {}, function(affectedRows)
        -- loft house 6, 11, luxgaragehouse 5,6, 
        -- GetResourceState('hn_vinewood_houses') == 'missing'
        if Config.DebugMode then
            print('^2[0R HOUSING]^7 Table 0r_houses created or already exists')
        end
        MySQL.Async.fetchScalar([[
            SELECT COUNT(*) FROM `0r_houses`;
        ]], {}, function(count)
            if not Config.DontLoadAllDefaultHouses then
                if count == 0 then
                    MySQL.Async.execute([[
                        INSERT INTO `0r_houses` (`id`, `hcode`, `address`, `name`, `discount`, `img`, `main`, `price`, `owner`, `oname`, `tenant`, `theme`, `garageth`, `furnitures`, `coords`, `rentprice`, `rentable`, `hkeys`, `vehicles`, `garagecolor`, `centercoord`, `blipcolor`, `ipl`, `date`, `duedate`, `payamount`, `alarmsystem`, `furnished`, `interiorid`) VALUES
                        (8, 'pOii27', 'Vinewood Hills', 'Lux Garage House 1', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668c8d5d5f8.jpg', 'GarageHouse', 4500000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":677.3934326171875,\"z\":149.825927734375,\"x\":-615.5557250976563},\"garagecoord\":{\"y\":677.3934326171875,\"z\":149.825927734375,\"x\":-615.5557250976563},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":672.2340087890625,\"z\":151.5982666015625,\"x\":-606.1664428710938}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547}},{\"State\":false,\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219}},{\"State\":false,\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345}},{\"State\":false,\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279}},{\"State\":false,\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813}},{\"State\":false,\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147}},{\"State\":false,\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188}}]', '1', '{\"x\":-7.92729997634887,\"z\":265.4130859375,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (9, 'WU8KSr', 'Vinewood Hills', 'Lux Garage House 2', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668cd9e7cec.jpg', 'GarageHouse', 450000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":665.734130859375,\"z\":144.8953857421875,\"x\":-554.6639404296875},\"garagecoord\":{\"y\":665.734130859375,\"z\":144.8953857421875,\"x\":-554.6639404296875},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":663.746337890625,\"z\":145.4832763671875,\"x\":-559.460205078125}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547}},{\"State\":false,\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219}},{\"State\":false,\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345}},{\"State\":false,\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279}},{\"State\":false,\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813}},{\"State\":false,\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147}},{\"State\":false,\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188}}]', '1', '{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (10, 'U3H2PB', 'Vinewood Hills', 'Lux Garage House 3', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668cc1aba6e.jpg', 'GarageHouse', 560000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":603.396484375,\"z\":143.58514404296876,\"x\":-685.7545776367188},\"garagecoord\":{\"y\":603.396484375,\"z\":143.58514404296876,\"x\":-685.7545776367188},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":595.912353515625,\"z\":144.0159149169922,\"x\":-685.7579956054688}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (11, '0ucsTX', 'Vinewood Hills', 'Lux  Garage House 4', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668ce666ac1.jpg', 'GarageHouse', 360000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":591.713134765625,\"z\":141.798583984375,\"x\":-721.5210571289063},\"garagecoord\":{\"y\":591.713134765625,\"z\":141.798583984375,\"x\":-721.5210571289063},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":588.6187133789063,\"z\":142.0260009765625,\"x\":-704.3021850585938}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547}},{\"State\":false,\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219}},{\"State\":false,\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345}},{\"State\":false,\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279}},{\"State\":false,\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813}},{\"State\":false,\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147}},{\"State\":false,\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188}}]', '1', '{\"x\":-7.92729997634887,\"y\":-720.4290771484375,\"z\":265.4130859375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (12, 'vcdbsd', 'Vinewood Hills', 'Lux Garage House 5', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668cf24d5a5.jpg', 'GarageHouse', 760000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":600.9537353515625,\"z\":142.0464630126953,\"x\":-742.3015747070313},\"garagecoord\":{\"y\":600.9537353515625,\"z\":142.0464630126953,\"x\":-742.3015747070313},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":593.6337280273438,\"z\":142.47842407226566,\"x\":-733.2646484375}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547}},{\"State\":false,\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219}},{\"State\":false,\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345}},{\"State\":false,\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279}},{\"State\":false,\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813}},{\"State\":false,\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147}},{\"State\":false,\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188}}]', '1', '{\"x\":-7.92729997634887,\"y\":-720.4290771484375,\"z\":265.4130859375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (13, 'TDDPGp', 'Vinewood Hills', 'Lux Garage House 6', 20, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668cfe13263.jpg', 'GarageHouse', 450500, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":627.310302734375,\"z\":142.54872131347657,\"x\":-753.22021484375},\"garagecoord\":{\"y\":627.310302734375,\"z\":142.54872131347657,\"x\":-753.22021484375},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":620.4695434570313,\"z\":142.86282348632813,\"x\":-753.5009765625}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547}},{\"State\":false,\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219}},{\"State\":false,\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345}},{\"State\":false,\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279}},{\"State\":false,\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813}},{\"State\":false,\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147}},{\"State\":false,\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188}}]', '1', '{\"x\":-7.92729997634887,\"y\":-720.4290771484375,\"z\":265.4130859375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (14, 'UYmmdT', 'Vinewood Hills', 'Lux Garage House 7', 2, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d0a6a58e.jpg', 'GarageHouse', 1000000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":666.3475952148438,\"z\":145.1037750244141,\"x\":-768.7597045898438},\"garagecoord\":{\"y\":666.3475952148438,\"z\":145.1037750244141,\"x\":-768.7597045898438},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":650.4442138671875,\"z\":145.69590759277345,\"x\":-765.6380004882813}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547}},{\"State\":false,\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219}},{\"State\":false,\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345}},{\"State\":false,\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279}},{\"State\":false,\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813}},{\"State\":false,\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147}},{\"State\":false,\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188}}]', '1', '{\"x\":-7.92729997634887,\"y\":-720.4290771484375,\"z\":265.4130859375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (15, 'ettzMB', 'Vinewood Hills', 'Lux Garage House 8', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d16a30b7.jpg', 'GarageHouse', 560000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":818.6475219726563,\"z\":213.2727203369141,\"x\":-746.6029663085938},\"garagecoord\":{\"y\":818.6475219726563,\"z\":213.2727203369141,\"x\":-746.6029663085938},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":808.3258666992188,\"z\":215.030517578125,\"x\":-747.3163452148438}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547}},{\"State\":false,\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219}},{\"State\":false,\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345}},{\"State\":false,\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279}},{\"State\":false,\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813}},{\"State\":false,\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147}},{\"State\":false,\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188}}]', '1', '{\"x\":-7.92729997634887,\"y\":-720.4290771484375,\"z\":265.4130859375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (16, 'z6zEaO', 'Vinewood Hills', 'Lux Garage House 9', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d233f91a.jpg', 'GarageHouse', 800000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":866.4860229492188,\"z\":213.46029663085936,\"x\":-608.153564453125},\"garagecoord\":{\"y\":866.4860229492188,\"z\":213.46029663085936,\"x\":-608.153564453125},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":851.482421875,\"z\":211.48109436035157,\"x\":-596.8649291992188}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547}},{\"State\":false,\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219}},{\"State\":false,\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345}},{\"State\":false,\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279}},{\"State\":false,\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813}},{\"State\":false,\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147}},{\"State\":false,\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188}}]', '1', '{\"x\":-7.92729997634887,\"y\":-720.4290771484375,\"z\":265.4130859375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (17, 'xwRb84', 'Vinewood Hills', 'Lux Garage House 10', 6, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d3115a7d.jpg', 'GarageHouse', 950000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":797.9911499023438,\"z\":180.660888671875,\"x\":-483.2958679199219},\"garagecoord\":{\"y\":797.9911499023438,\"z\":180.660888671875,\"x\":-483.2958679199219},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":795.9400024414063,\"z\":184.3406219482422,\"x\":-494.0845031738281}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547}},{\"State\":false,\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219}},{\"State\":false,\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345}},{\"State\":false,\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279}},{\"State\":false,\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813}},{\"State\":false,\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147}},{\"State\":false,\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188}}]', '1', '{\"x\":-7.92729997634887,\"y\":-720.4290771484375,\"z\":265.4130859375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (18, 'CRYg08', 'Vinewood Hills', 'Loft House 1', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d45756ef.jpg', 'ApartmentLoft', 150000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":710.4425048828125,\"z\":152.0045623779297,\"x\":-522.6986694335938},\"garagecoord\":{\"y\":710.4425048828125,\"z\":152.0045623779297,\"x\":-522.6986694335938},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":709.2545166015625,\"z\":153.11508178710938,\"x\":-533.5376586914063}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156}},{\"State\":false,\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469}},{\"State\":false,\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625}},{\"State\":false,\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375}},{\"State\":false,\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344}},{\"State\":false,\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127}},{\"State\":false,\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453}},{\"State\":false,\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422}},{\"State\":false,\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235}},{\"State\":false,\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266}},{\"State\":false,\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953}},{\"State\":false,\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625}}]', '1', '{\"x\":-800.0999145507813,\"y\":338.3359069824219,\"z\":190.71580505371095}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (19, 'xByIuz', 'Vinewood Hills', 'Loft House 2', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d528a120.jpg', 'ApartmentLoft', 610000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":687.0327758789063,\"z\":145.4150848388672,\"x\":-559.3695678710938},\"garagecoord\":{\"y\":687.0327758789063,\"z\":145.4150848388672,\"x\":-559.3695678710938},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":684.626953125,\"z\":146.63323974609376,\"x\":-564.5065307617188}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156}},{\"State\":false,\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469}},{\"State\":false,\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625}},{\"State\":false,\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375}},{\"State\":false,\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344}},{\"State\":false,\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127}},{\"State\":false,\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453}},{\"State\":false,\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422}},{\"State\":false,\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235}},{\"State\":false,\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266}},{\"State\":false,\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953}},{\"State\":false,\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625}}]', '1', '{\"x\":-800.0999145507813,\"y\":338.3359069824219,\"z\":190.71580505371095}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (20, 'x23YLd', 'Vinewood Hills', 'Loft House 3', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d60b32ea.jpg', 'ApartmentLoft', 521000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":670.6785888671875,\"z\":163.0491943359375,\"x\":-395.3222961425781},\"garagecoord\":{\"y\":670.6785888671875,\"z\":163.0491943359375,\"x\":-395.3222961425781},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":664.6552124023438,\"z\":163.830078125,\"x\":-400.0139465332031}}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156}},{\"State\":false,\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469}},{\"State\":false,\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625}},{\"State\":false,\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375}},{\"State\":false,\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344}},{\"State\":false,\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127}},{\"State\":false,\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453}},{\"State\":false,\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422}},{\"State\":false,\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235}},{\"State\":false,\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266}},{\"State\":false,\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953}},{\"State\":false,\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625}}]', '1', '{\"x\":-800.0999145507813,\"y\":338.3359069824219,\"z\":190.71580505371095}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (21, 's0xP0h', 'Vinewood Hills', 'Loft House 4', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d6baea03.jpg', 'ApartmentLoft', 410000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":593.7831420898438,\"z\":190.4169464111328,\"x\":-223.97508239746098},\"garagecoord\":{\"y\":593.7831420898438,\"z\":190.4169464111328,\"x\":-223.97508239746098},\"doors\":[{\"coord\":{\"y\":588.2343139648438,\"z\":190.530990600586,\"x\":-233.07635498046876},\"Lock\":true}]}', 100, 1, '[]', '[{\"Props\":{\"modSmokeEnabled\":false,\"tireBurstState\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modDoorSpeaker\":-1,\"modShifterLeavers\":-1,\"dirtLevel\":2.38298470417284,\"modFrontWheels\":-1,\"modExhaust\":-1,\"model\":-1961627517,\"modPlateHolder\":-1,\"modHydrolic\":-1,\"bodyHealth\":1000.0592475178704,\"modCustomTiresF\":false,\"modGrille\":-1,\"modBrakes\":2,\"modAPlate\":-1,\"modXenon\":false,\"modWindows\":-1,\"modStruts\":-1,\"modEngineBlock\":-1,\"neonColor\":[255,0,255],\"modLivery\":-1,\"oilLevel\":4.76596940834568,\"wheelColor\":156,\"windowStatus\":{\"1\":true,\"2\":true,\"3\":true,\"4\":true,\"5\":true,\"6\":true,\"7\":true,\"0\":true},\"modSideSkirt\":-1,\"dashboardColor\":0,\"modBackWheels\":-1,\"modOrnaments\":-1,\"modAirFilter\":-1,\"xenonColor\":255,\"modHood\":-1,\"wheels\":0,\"wheelWidth\":0.0,\"modRoof\":-1,\"liveryRoof\":-1,\"modFender\":-1,\"modKit21\":-1,\"modVanityPlate\":-1,\"pearlescentColor\":2,\"fuelLevel\":65.13491524739108,\"modRearBumper\":-1,\"modAerials\":-1,\"modRightFender\":-1,\"modKit49\":-1,\"tankHealth\":1000.0592475178704,\"wheelSize\":0.0,\"modEngine\":3,\"modFrontBumper\":-1,\"plate\":\"ADMINCAR\",\"modTrimB\":-1,\"neonEnabled\":[false,false,false,false],\"modSpeakers\":-1,\"engineHealth\":1000.0592475178704,\"interiorColor\":0,\"modDial\":-1,\"doorStatus\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modKit47\":-1,\"modTrimA\":-1,\"modSpoilers\":-1,\"modFrame\":-1,\"modTurbo\":false,\"tyreSmokeColor\":[255,255,255],\"modArmor\":1,\"modTank\":-1,\"modSuspension\":3,\"modSteeringWheel\":-1,\"modTrunk\":-1,\"color1\":0,\"modDashboard\":-1,\"windowTint\":1,\"modKit17\":-1,\"modCustomTiresR\":false,\"extras\":{\"1\":true,\"11\":false,\"12\":true},\"headlightColor\":255,\"tireBurstCompletely\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modTransmission\":2,\"modSeats\":-1,\"modHorns\":-1,\"modKit19\":-1,\"plateIndex\":0,\"modArchCover\":-1,\"color2\":0,\"tireHealth\":{\"1\":1000.0,\"2\":1000.0,\"3\":1000.0,\"0\":1000.0}},\"Model\":\"STRETCH\",\"Type\":\"Guest\",\"Plate\":\"ADMINCAR\",\"State\":true,\"Coord\":{\"w\":274.1918029785156,\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398}},{\"State\":false,\"Coord\":{\"w\":274.1838073730469,\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707}},{\"State\":false,\"Coord\":{\"w\":274.1890869140625,\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398}},{\"State\":false,\"Coord\":{\"w\":274.189208984375,\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418}},{\"State\":false,\"Coord\":{\"w\":274.1836853027344,\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781}},{\"State\":false,\"Coord\":{\"w\":274.1834106445313,\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418}},{\"State\":false,\"Coord\":{\"w\":99.18360137939452,\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781}},{\"State\":false,\"Coord\":{\"w\":93.89910125732422,\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543}},{\"State\":false,\"Coord\":{\"w\":92.52120208740236,\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242}},{\"State\":false,\"Coord\":{\"w\":92.52249908447266,\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109}},{\"State\":false,\"Coord\":{\"w\":92.52320098876952,\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398}},{\"State\":false,\"Coord\":{\"w\":92.52349853515624,\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289}}]', '1', '{\"y\":338.3359069824219,\"z\":190.71580505371095,\"x\":-800.0999145507813}', 5, 'apa_v_mp_h_02_c', NULL, NULL, 0, 0, 0, 143873),
                        (22, 'eJC7D0', 'Vinewood Hills', 'The Luxuary House', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d777f6b1.jpg', 'noselected', 2500000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"stashes\":[{\"coord\":{\"y\":525.6582641601563,\"z\":170.6349334716797,\"x\":-2.20675230026245},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"wardrobe\":{\"y\":528.6612548828125,\"z\":170.635009765625,\"x\":8.95935916900634},\"garage\":[],\"garagecoord\":{\"y\":546.9526977539063,\"z\":176.1067352294922,\"x\":16.87056159973144},\"doors\":[{\"coord\":{\"y\":539.52685546875,\"z\":176.17764282226566,\"x\":7.51835823059082},\"hash\":308207762,\"Lock\":true},{\"coord\":{\"y\":514.4292602539063,\"z\":173.62806701660157,\"x\":-9.7962417602539},\"hash\":-1154592059,\"Lock\":true},{\"coord\":{\"y\":514.258544921875,\"z\":169.62960815429688,\"x\":-11.19528198242187},\"hash\":119729119,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"y\":525.6582641601563,\"z\":170.6349334716797,\"x\":-2.20675230026245}', 5, 'noipl', NULL, NULL, 0, 0, 0, 206849),
                        (23, 'bCDeFs', 'Vinewood Hills', 'Lux House 11', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d861cb6c.jpg', 'GarageHouse', 510000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"doors\":[{\"Lock\":true,\"coord\":{\"y\":555.8442993164063,\"z\":180.08216857910157,\"x\":45.86837768554687}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (24, 'BXi9Eh', 'Vinewood Hills', 'Loft House 5', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d915035b.jpg', 'ApartmentLoft', 410000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":565.9025268554688,\"z\":182.54177856445313,\"x\":97.4154281616211},\"garagecoord\":{\"y\":565.9025268554688,\"z\":182.54177856445313,\"x\":97.4154281616211},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":562.2493286132813,\"z\":182.5724639892578,\"x\":84.77717590332031}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"y\":338.3359069824219,\"z\":190.71580505371095,\"x\":-800.0999145507813}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (25, 'R67qaq', 'Vinewood Hills', 'Loft House 6', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668d9de4ff2.jpg', 'ApartmentLoft', 150000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":568.3280029296875,\"z\":183.3443298339844,\"x\":131.69723510742188},\"garagecoord\":{\"y\":568.3280029296875,\"z\":183.3443298339844,\"x\":131.69723510742188},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":565.9602661132813,\"z\":183.99786376953129,\"x\":127.91978454589844}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"y\":338.3359069824219,\"z\":190.71580505371095,\"x\":-800.0999145507813}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (26, 'g9ATYV', 'Vinewood Hills', 'Lux Garage House 12', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668da95c5c2.jpg', 'GarageHouse', 1400000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":815.7158203125,\"z\":172.3045196533203,\"x\":-1022.8856201171876},\"garagecoord\":{\"y\":815.7158203125,\"z\":172.3045196533203,\"x\":-1022.8856201171876},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":816.81982421875,\"z\":173.04962158203126,\"x\":-999.666259765625}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (27, 'aMhFGo', 'Vinewood Hills', 'Lux Garage House 13', 11, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668db5ee80a.jpg', 'GarageHouse', 500000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":801.9151611328125,\"z\":177.67755126953126,\"x\":-957.6382446289064},\"garagecoord\":{\"y\":801.9151611328125,\"z\":177.67755126953126,\"x\":-957.6382446289064},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":814.2763671875,\"z\":177.6127471923828,\"x\":-962.635986328125}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (28, '9QruMn', 'Vinewood Hills', 'Lux Garage House 14', 561000, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668dc179cf7.jpg', 'GarageHouse', 5, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":782.2809448242188,\"z\":186.18045043945313,\"x\":-904.5098266601564},\"garagecoord\":{\"y\":782.2809448242188,\"z\":186.18045043945313,\"x\":-904.5098266601564},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":777.0715942382813,\"z\":187.0391082763672,\"x\":-912.3116455078124}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887}', 5, 'noipl', NULL, NULL, 0, 0, 0, 218114),
                        (31, 'uuXTdZ', 'Vinewood Hills', 'Lux Garage House 15', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668dcc6b2bb.jpg', 'ApartmentLoft', 455000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":[],\"garagecoord\":{\"y\":705.1065673828125,\"z\":149.51522827148438,\"x\":-872.8053588867188},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":699.40185546875,\"z\":151.2707672119141,\"x\":-884.6089477539063}}]}', 100, 1, '[]', '[]', '1', '{\"x\":-800.0999145507813,\"z\":190.71580505371095,\"y\":338.3359069824219}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (32, 'geV6fR', 'Vinewood Hills', 'Lux Garage House 17', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668dd6a2a06.jpg', 'GarageHouse', 156000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":753.8381958007813,\"z\":183.7157440185547,\"x\":-594.1403198242188},\"garagecoord\":{\"y\":753.8381958007813,\"z\":183.7157440185547,\"x\":-594.1403198242188},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":764.0992431640625,\"z\":189.31027221679688,\"x\":-597.6734008789063}},{\"Lock\":true,\"coord\":{\"y\":772.1094970703125,\"z\":188.7070465087891,\"x\":-608.9653930664063}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"x\":-7.92729997634887,\"z\":265.4130859375,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (33, 'V6GZwj', 'Vinewood Hills', 'Loft House 8', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668de313101.jpg', 'ApartmentLoft', 670000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":617.0794677734375,\"z\":197.6001129150391,\"x\":-196.52581787109376},\"garagecoord\":{\"y\":617.0794677734375,\"z\":197.6001129150391,\"x\":-196.52581787109376},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":618.2930908203125,\"z\":199.6595458984375,\"x\":-189.10858154296876}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"z\":190.71580505371095,\"x\":-800.0999145507813,\"y\":338.3359069824219}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (34, 'R8mSCa', 'Vinewood Hills', 'Lux Garage House 18', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668df0985bd.jpg', 'GarageHouse', 500000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":600.3345336914063,\"z\":181.69610595703129,\"x\":-273.9566345214844},\"garagecoord\":{\"y\":600.3345336914063,\"z\":181.69610595703129,\"x\":-273.9566345214844},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":600.7899169921875,\"z\":181.5757598876953,\"x\":-293.7820739746094}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (35, 'bOB7Ub', 'Vinewood Hills', 'Lux Garage House 19', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668dfd4c2f0.jpg', 'GarageHouse', 5100000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":631.4268188476563,\"z\":172.353759765625,\"x\":-339.7162780761719},\"garagecoord\":{\"y\":631.4268188476563,\"z\":172.353759765625,\"x\":-339.7162780761719},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":625.4707641601563,\"z\":171.3567352294922,\"x\":-339.6642150878906}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (36, '7uMzFC', 'Vinewood Hills', 'Lux Garage House 20', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e0857bd2.jpg', 'GarageHouse', 570000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":597.0684814453125,\"z\":203.93460083007813,\"x\":-142.88223266601566},\"garagecoord\":{\"y\":597.0684814453125,\"z\":203.93460083007813,\"x\":-142.88223266601566},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":588.22607421875,\"z\":204.71058654785157,\"x\":-126.20806884765624}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (37, '8t9Rxa', 'Vinewood Hills', 'Loft House 11', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e13983a3.jpg', 'ApartmentLoft', 7600000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":610.1332397460938,\"z\":186.9511871337891,\"x\":211.6169586181641},\"garagecoord\":{\"y\":610.1332397460938,\"z\":186.9511871337891,\"x\":211.6169586181641},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":620.3734130859375,\"z\":187.6531982421875,\"x\":216.2957000732422}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"z\":190.71580505371095,\"x\":-800.0999145507813,\"y\":338.3359069824219}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (38, 'f2Imee', 'Vinewood Hills', 'Lux Garage House 22', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e1f01e7d.jpg', 'GarageHouse', 560000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":487.3435668945313,\"z\":147.71170043945313,\"x\":90.71123504638672},\"garagecoord\":{\"y\":487.3435668945313,\"z\":147.71170043945313,\"x\":90.71123504638672},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":486.312255859375,\"z\":148.2014312744141,\"x\":79.91807556152344}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (39, 'Q1YW9C', 'Vinewood Hills', 'Loft House 12', 6, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e29071c3.jpg', 'ApartmentLoft', 755000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":467.47857666015627,\"z\":146.73773193359376,\"x\":55.44359588623047},\"garagecoord\":{\"y\":467.47857666015627,\"z\":146.73773193359376,\"x\":55.44359588623047},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":468.7929382324219,\"z\":148.09555053710938,\"x\":43.27323150634765}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"z\":190.71580505371095,\"x\":-800.0999145507813,\"y\":338.3359069824219}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (41, 'Bk7els', 'Vinewood Hills', 'Lux Garage House 23', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e31b8478.jpg', 'GarageHouse', 780000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":469.04443359375,\"z\":145.80458068847657,\"x\":2.87273144721984},\"garagecoord\":{\"y\":469.04443359375,\"z\":145.80458068847657,\"x\":2.87273144721984},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":467.8767395019531,\"z\":145.8439483642578,\"x\":-7.96103525161743}},{\"Lock\":true,\"coord\":{\"y\":467.8451232910156,\"z\":145.84629821777345,\"x\":-7.84970998764038}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (42, 'HfDuPy', 'Vinewood Hills', 'Loft House 13', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e3cda182.jpg', 'ApartmentLoft', 716000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":496.4153442382813,\"z\":144.41246032714845,\"x\":-73.96634674072266},\"garagecoord\":{\"y\":496.4153442382813,\"z\":144.41246032714845,\"x\":-73.96634674072266},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":490.0590515136719,\"z\":144.8250732421875,\"x\":-66.85356140136719}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"z\":190.71580505371095,\"x\":-800.0999145507813,\"y\":338.3359069824219}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (43, 'yB5RPS', 'Vinewood Hills', 'Lux Garage House 24', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e474d253.jpg', 'GarageHouse', 500000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":502.4832458496094,\"z\":134.4622344970703,\"x\":-188.31932067871098},\"garagecoord\":{\"y\":502.4832458496094,\"z\":134.4622344970703,\"x\":-188.31932067871098},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":502.58343505859377,\"z\":137.42050170898438,\"x\":-174.57400512695313}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (44, 'CBwnKz', 'Vinewood Hills', 'Lux Garage House 25', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e5191d37.jpg', 'GarageHouse', 500000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":493.6238403320313,\"z\":125.8464584350586,\"x\":-245.169662475586},\"garagecoord\":{\"y\":493.6238403320313,\"z\":125.8464584350586,\"x\":-245.169662475586},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":488.0069580078125,\"z\":128.758056640625,\"x\":-230.2398223876953}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (45, 'ic0jXn', 'Vinewood Hills', 'Lux Garage House 26', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e59e66b7.jpg', 'GarageHouse', 671000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":480.39208984375,\"z\":112.87842559814452,\"x\":-316.3259582519531},\"garagecoord\":{\"y\":480.39208984375,\"z\":112.87842559814452,\"x\":-316.3259582519531},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":474.79840087890627,\"z\":111.8241958618164,\"x\":-311.6469421386719}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'orange', NULL, NULL, 0, 0, 0, 219138),
                        (46, 'etv1w3', 'West Vinewood', 'Loft Huse 14', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e6cf0a90.jpg', 'GarageHouse', 560000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":433.78265380859377,\"z\":109.40583801269533,\"x\":-320.0345153808594},\"garagecoord\":{\"y\":433.78265380859377,\"z\":109.40583801269533,\"x\":-320.0345153808594},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":431.0901489257813,\"z\":110.48233795166016,\"x\":-304.9817810058594}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (47, 'E00jKG', 'West Vinewood', 'Lux Garage House 27', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e76abc88.jpg', 'GarageHouse', 560000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":427.2762451171875,\"z\":96.85245513916016,\"x\":-515.307861328125},\"garagecoord\":{\"y\":427.2762451171875,\"z\":96.85245513916016,\"x\":-515.307861328125},\"doors\":[{\"coord\":{\"y\":433.4962463378906,\"z\":97.80770111083985,\"x\":-516.6295776367188},\"Lock\":true}]}', 100, 1, '[]', '[{\"Props\":{\"modSmokeEnabled\":false,\"tireBurstState\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modDoorSpeaker\":-1,\"modShifterLeavers\":-1,\"dirtLevel\":0.79432823472428,\"modFrontWheels\":-1,\"modExhaust\":-1,\"model\":-1961627517,\"modPlateHolder\":-1,\"modHydrolic\":-1,\"bodyHealth\":1000.0592475178704,\"modCustomTiresF\":false,\"modGrille\":-1,\"modBrakes\":2,\"modAPlate\":-1,\"modXenon\":false,\"modWindows\":-1,\"modStruts\":-1,\"modEngineBlock\":-1,\"neonColor\":[255,0,255],\"modLivery\":-1,\"oilLevel\":4.76596940834568,\"wheelColor\":156,\"windowStatus\":{\"1\":true,\"2\":true,\"3\":true,\"4\":true,\"5\":true,\"6\":true,\"7\":true,\"0\":true},\"modSideSkirt\":-1,\"dashboardColor\":0,\"modBackWheels\":-1,\"modOrnaments\":-1,\"modAirFilter\":-1,\"xenonColor\":255,\"modHood\":-1,\"wheels\":0,\"wheelWidth\":0.0,\"modRoof\":-1,\"liveryRoof\":-1,\"modFender\":-1,\"modKit21\":-1,\"modVanityPlate\":-1,\"pearlescentColor\":111,\"fuelLevel\":65.13491524739108,\"modRearBumper\":-1,\"modAerials\":-1,\"modRightFender\":-1,\"modKit49\":-1,\"tankHealth\":1000.0592475178704,\"wheelSize\":0.0,\"modEngine\":3,\"modFrontBumper\":-1,\"plate\":\"ADMINCAR\",\"modTrimB\":-1,\"neonEnabled\":[false,false,false,false],\"modSpeakers\":-1,\"engineHealth\":1000.0592475178704,\"interiorColor\":0,\"modDial\":-1,\"doorStatus\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modKit47\":-1,\"modTrimA\":-1,\"modSpoilers\":-1,\"modFrame\":-1,\"modTurbo\":false,\"tyreSmokeColor\":[255,255,255],\"modArmor\":1,\"modTank\":-1,\"modSuspension\":3,\"modSteeringWheel\":-1,\"modTrunk\":-1,\"color1\":4,\"modDashboard\":-1,\"windowTint\":1,\"modKit17\":-1,\"modCustomTiresR\":false,\"extras\":{\"1\":true,\"11\":true,\"12\":false},\"headlightColor\":255,\"tireBurstCompletely\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modTransmission\":2,\"modSeats\":-1,\"modHorns\":-1,\"modKit19\":-1,\"plateIndex\":0,\"modArchCover\":-1,\"color2\":4,\"tireHealth\":{\"1\":1000.0,\"2\":1000.0,\"3\":1000.0,\"0\":1000.0}},\"Model\":\"STRETCH\",\"Type\":\"Guest\",\"Plate\":\"ADMINCAR\",\"State\":false,\"Coord\":{\"w\":186.1259002685547,\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.2822875976563}},{\"State\":false,\"Coord\":{\"w\":4.52829980850219,\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375}},{\"State\":false,\"Coord\":{\"w\":184.37510681152345,\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531}},{\"State\":false,\"Coord\":{\"w\":4.01620006561279,\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.2822875976563}},{\"State\":false,\"Coord\":{\"w\":184.99319458007813,\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531}},{\"State\":false,\"Coord\":{\"w\":4.73339986801147,\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877}},{\"Props\":{\"modSmokeEnabled\":false,\"tireBurstState\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modDoorSpeaker\":-1,\"modShifterLeavers\":-1,\"dirtLevel\":2.38298470417284,\"modFrontWheels\":-1,\"modExhaust\":-1,\"model\":-1961627517,\"modPlateHolder\":-1,\"modHydrolic\":-1,\"bodyHealth\":1000.0592475178704,\"modCustomTiresF\":false,\"modGrille\":-1,\"modBrakes\":2,\"modAPlate\":-1,\"modXenon\":false,\"modWindows\":-1,\"modStruts\":-1,\"modEngineBlock\":-1,\"neonColor\":[255,0,255],\"modLivery\":-1,\"oilLevel\":4.76596940834568,\"wheelColor\":156,\"windowStatus\":{\"1\":true,\"2\":true,\"3\":true,\"4\":true,\"5\":true,\"6\":true,\"7\":true,\"0\":true},\"modSideSkirt\":-1,\"dashboardColor\":0,\"modBackWheels\":-1,\"modOrnaments\":-1,\"modAirFilter\":-1,\"xenonColor\":255,\"modHood\":-1,\"wheels\":0,\"wheelWidth\":0.0,\"modRoof\":-1,\"liveryRoof\":-1,\"modFender\":-1,\"modKit21\":-1,\"modVanityPlate\":-1,\"pearlescentColor\":111,\"fuelLevel\":65.13491524739108,\"modRearBumper\":-1,\"modAerials\":-1,\"modRightFender\":-1,\"modKit49\":-1,\"tankHealth\":1000.0592475178704,\"wheelSize\":0.0,\"modEngine\":3,\"modFrontBumper\":-1,\"plate\":\"ADMINCAR\",\"modTrimB\":-1,\"neonEnabled\":[false,false,false,false],\"modSpeakers\":-1,\"engineHealth\":1000.0592475178704,\"interiorColor\":0,\"modDial\":-1,\"doorStatus\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modKit47\":-1,\"modTrimA\":-1,\"modSpoilers\":-1,\"modFrame\":-1,\"modTurbo\":false,\"tyreSmokeColor\":[255,255,255],\"modArmor\":1,\"modTank\":-1,\"modSuspension\":3,\"modSteeringWheel\":-1,\"modTrunk\":-1,\"color1\":5,\"modDashboard\":-1,\"windowTint\":1,\"modKit17\":-1,\"modCustomTiresR\":false,\"extras\":{\"1\":true,\"11\":true,\"12\":false},\"headlightColor\":255,\"tireBurstCompletely\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modTransmission\":2,\"modSeats\":-1,\"modHorns\":-1,\"modKit19\":-1,\"plateIndex\":0,\"modArchCover\":-1,\"color2\":0,\"tireHealth\":{\"1\":1000.0,\"2\":1000.0,\"3\":1000.0,\"0\":1000.0}},\"Model\":\"STRETCH\",\"Type\":\"Guest\",\"Plate\":\"ADMINCAR\",\"State\":true,\"Coord\":{\"w\":97.36129760742188,\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877}}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'brick', NULL, NULL, 0, 0, 0, 219138),
                        (48, 'gapVSg', 'West Vinewood', 'Loft House 15', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e85d40f6.jpg', 'ApartmentLoft', 100000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":400.7065734863281,\"z\":100.66476440429688,\"x\":-576.3626708984375},\"garagecoord\":{\"y\":400.7065734863281,\"z\":100.66476440429688,\"x\":-576.3626708984375},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":402.4895935058594,\"z\":101.80532836914064,\"x\":-561.0390625}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"z\":190.71580505371095,\"x\":-800.0999145507813,\"y\":338.3359069824219}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873),
                        (49, 'TxVyKw', 'West Vinewood', 'Lux Garage House 28', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668e9545406.jpg', 'GarageHouse', 890000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":398.8465270996094,\"z\":101.6205825805664,\"x\":-605.0767822265625},\"garagecoord\":{\"y\":398.8465270996094,\"z\":101.6205825805664,\"x\":-605.0767822265625},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":393.00140380859377,\"z\":101.8825225830078,\"x\":-595.8220825195313}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (50, 'isl7S0', 'West Vinewood', 'Lux Garage House 29', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668ea25f0cc.jpg', 'GarageHouse', 500000, NULL, NULL, NULL, 'normal', 'GarageHouse', '[]', '{\"wardrobes\":[{\"y\":-722.822509765625,\"z\":265.4130859375,\"x\":-13.50500011444091}],\"stashes\":[{\"coord\":{\"y\":-720.4290771484375,\"z\":265.4130859375,\"x\":-7.92729997634887},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":400.1225280761719,\"z\":101.1888427734375,\"x\":-627.8956909179688},\"garagecoord\":{\"y\":400.1225280761719,\"z\":101.1888427734375,\"x\":-627.8956909179688},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":398.2046813964844,\"z\":101.62679290771485,\"x\":-615.7166748046875}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":22.71430015563965,\"y\":-677.7077026367188,\"z\":265.28228759765627,\"w\":186.1259002685547},\"State\":false},{\"Coord\":{\"x\":23.77599906921386,\"y\":-689.0374755859375,\"z\":265.2825927734375,\"w\":4.52829980850219},\"State\":false},{\"Coord\":{\"x\":13.72119998931884,\"y\":-677.7877807617188,\"z\":265.2820129394531,\"w\":184.37510681152345},\"State\":false},{\"Coord\":{\"x\":14.76379966735839,\"y\":-688.7426147460938,\"z\":265.28228759765627,\"w\":4.01620006561279},\"State\":false},{\"Coord\":{\"x\":4.90539979934692,\"y\":-679.4102783203125,\"z\":265.2829895019531,\"w\":184.99319458007813},\"State\":false},{\"Coord\":{\"x\":5.65710020065307,\"y\":-689.7520141601563,\"z\":265.28289794921877,\"w\":4.73339986801147},\"State\":false},{\"Coord\":{\"x\":-15.21860027313232,\"y\":-685.1268920898438,\"z\":265.28240966796877,\"w\":97.36129760742188},\"State\":false}]', '1', '{\"z\":265.4130859375,\"x\":-7.92729997634887,\"y\":-720.4290771484375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 219138),
                        (51, 'c2RyqY', 'Vinewood Hills', 'Lux Garage House 30', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668ead62e15.jpg', 'ApartmentLoft', 850000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":328.8052978515625,\"z\":190.71580505371098,\"x\":-797.993896484375}],\"stashes\":[{\"coord\":{\"y\":338.3359069824219,\"z\":190.71580505371098,\"x\":-800.0999145507813},\"name\":\"Bedroom Stash\",\"Lock\":true,\"stashWeight\":20}],\"garage\":{\"y\":496.9090881347656,\"z\":106.5089340209961,\"x\":-575.6215209960938},\"garagecoord\":{\"y\":496.9090881347656,\"z\":106.5089340209961,\"x\":-575.6215209960938},\"doors\":[{\"Lock\":true,\"coord\":{\"y\":491.87017822265627,\"z\":108.90325164794922,\"x\":-580.5382690429688}}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":-800.0999145507813,\"y\":338.3359069824219,\"z\":190.71580505371095}', 5, 'noipl', NULL, NULL, 0, 0, 0, 143873);
                    ]], {}, function(affectedRows)
                        if Config.DebugMode then
                            print('^2[0R HOUSING]^7 Default houses inserted into 0r_houses table')
                        end
                    end)

                    if GetResourceState('hn_expansion_41_houses') ~= 'missing' then
                        MySQL.Async.execute([[
                            INSERT INTO `0r_houses` (`id`, `hcode`, `address`, `name`, `discount`, `img`, `main`, `price`, `owner`, `oname`, `tenant`, `theme`, `garageth`, `furnitures`, `coords`, `rentprice`, `rentable`, `hkeys`, `vehicles`, `garagecolor`, `centercoord`, `blipcolor`, `ipl`, `date`, `duedate`, `payamount`, `alarmsystem`, `furnished`, `interiorid`) VALUES
                            (52, 'l6E7rs', 'Mirror Park', 'Mirrorpark 1', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668eb9e65e3.jpg', 'noselected', 25000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-525.6837158203125,\"z\":74.6576156616211,\"x\":1305.3338623046876}],\"stashes\":[{\"coord\":{\"y\":-525.3578491210938,\"z\":74.6576156616211,\"x\":1307.8233642578126},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-521.2385864257813,\"z\":71.31255340576172,\"x\":1313.244140625},\"doors\":[{\"coord\":{\"y\":-527.1372680664063,\"z\":71.58006286621094,\"x\":1302.56201171875},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-511.7397766113281,\"z\":71.61283874511719,\"x\":1308.3961181640626},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":1302.56201171875,\"y\":-527.1372680664063,\"z\":71.58006286621094}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (53, 'yXn1Mx', 'Mirror Park', 'Mirrorpark 2', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668ec660755.jpg', 'noselected', 30000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-527.9498291015625,\"z\":75.65066528320313,\"x\":1336.0501708984376}],\"stashes\":[{\"coord\":{\"y\":-524.982666015625,\"z\":75.64167022705078,\"x\":1337.3597412109376},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-534.8489990234375,\"z\":72.5978775024414,\"x\":1327.8800048828126},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-533.9366455078125,\"z\":72.5978775024414,\"x\":1325.3389892578126},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-521.5591430664063,\"z\":72.5798110961914,\"x\":1331.270751953125},\"hash\":-360988188,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"x\":1327.8800048828126,\"y\":-534.8489990234375,\"z\":72.5978775024414}', 5, 'noipl', NULL, NULL, 0, 0, 0, 1111975822),
                            (54, '0SCVDZ', 'Mirror Park', 'Mirrorpark 3', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668ed5b16c8.jpg', 'noselected', 35000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-545.0787353515625,\"z\":77.0886001586914,\"x\":1350.6612548828126}],\"stashes\":[{\"coord\":{\"y\":-544.9509887695313,\"z\":77.0886001586914,\"x\":1353.07080078125},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":100}],\"garage\":{\"y\":-540.8751831054688,\"z\":73.77404022216797,\"x\":1359.142333984375},\"doors\":[{\"coord\":{\"y\":-546.4667358398438,\"z\":74.01107788085938,\"x\":1347.7725830078126},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-531.423583984375,\"z\":74.04385375976563,\"x\":1354.4676513671876},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":1347.7725830078126,\"y\":-546.4667358398438,\"z\":74.01107788085938}', 5, 'noipl', NULL, NULL, 0, 1, 0, -774633815),
                            (55, 'uS3aBk', 'Mirror Park', 'Mirrorpark 4', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668f48daf01.jpg', 'noselected', 40000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-547.904296875,\"z\":77.89549255371094,\"x\":1380.8604736328126}],\"stashes\":[{\"coord\":{\"y\":-544.9099731445313,\"z\":77.88652038574219,\"x\":1382.28515625},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-554.5836791992188,\"z\":74.84272003173828,\"x\":1372.5701904296876},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-553.5972290039063,\"z\":74.84272003173828,\"x\":1370.0570068359376},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-541.3989868164063,\"z\":74.82465362548828,\"x\":1376.3489990234376},\"hash\":-360988188,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"x\":1372.5701904296876,\"y\":-554.5836791992188,\"z\":74.84272003173828}', 5, 'noipl', NULL, NULL, 0, 0, 0, 1111975822),
                            (56, 'GLwr9R', 'Tataviam Mountains', 'Mirrorpark 5', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668f55208b2.jpg', 'noselected', 25000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-569.9058227539063,\"z\":77.67402648925781,\"x\":1391.65673828125}],\"stashes\":[{\"coord\":{\"y\":-571.29736328125,\"z\":77.67398834228516,\"x\":1393.5787353515626},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-572.6570434570313,\"z\":74.33914184570313,\"x\":1400.165283203125},\"doors\":[{\"coord\":{\"y\":-568.8601684570313,\"z\":74.5964584350586,\"x\":1388.8062744140626},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-562.6419067382813,\"z\":74.62923431396485,\"x\":1404.0526123046876},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":1388.8062744140626,\"y\":-568.8601684570313,\"z\":74.5964584350586}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (57, '8QGqYP', 'Mirror Park', 'Mirrorpark 6', 8, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668f5fd2ca4.jpg', 'noselected', 30000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-596.0652465820313,\"z\":77.65711212158203,\"x\":1387.3045654296876}],\"stashes\":[{\"coord\":{\"y\":-598.3605346679688,\"z\":77.65711212158203,\"x\":1386.8646240234376},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-604.6178588867188,\"z\":74.33812713623047,\"x\":1388.5352783203126},\"doors\":[{\"coord\":{\"y\":-592.9889526367188,\"z\":74.57953643798828,\"x\":1386.6920166015626},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-603.2034301757813,\"z\":74.61231231689453,\"x\":1399.6064453125},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":1386.6920166015626,\"y\":-592.9889526367188,\"z\":74.57953643798828}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (58, 'ApDozn', 'Mirror Park', 'Mirrorpark 7', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668f6a31275.jpg', 'noselected', 30000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-609.2066650390625,\"z\":77.90788269042969,\"x\":1365.815185546875}],\"stashes\":[{\"coord\":{\"y\":-610.0625610351563,\"z\":77.77648162841797,\"x\":1363.7967529296876},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-616.845947265625,\"z\":74.33812713623047,\"x\":1359.88232421875},\"doors\":[{\"coord\":{\"y\":-606.6701049804688,\"z\":74.83038330078125,\"x\":1367.931884765625},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-623.1329345703125,\"z\":74.8631591796875,\"x\":1367.6180419921876},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":1367.931884765625,\"y\":-606.6701049804688,\"z\":74.83038330078125}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (59, 'Z6P69V', 'Mirror Park', 'Mirrorpark 8', 9, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668f755bf24.jpg', 'noselected', 40000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-602.915283203125,\"z\":77.91050720214844,\"x\":1331.86181640625}],\"stashes\":[{\"coord\":{\"y\":-605.547119140625,\"z\":77.90158081054688,\"x\":1329.9683837890626},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-598.6261596679688,\"z\":74.85779571533203,\"x\":1341.704833984375},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-600.2127075195313,\"z\":74.85779571533203,\"x\":1343.8892822265626},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-610.4374389648438,\"z\":74.83972930908203,\"x\":1334.7327880859376},\"hash\":-360988188,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"x\":1341.704833984375,\"y\":-598.6261596679688,\"z\":74.85779571533203}', 5, 'noipl', NULL, NULL, 0, 0, 0, 1111975822),
                            (60, 'DVbRzR', 'Mirror Park', 'Mirrorpark 9', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668f7f3d40a.jpg', 'noselected', 34000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-584.7123413085938,\"z\":76.44325256347656,\"x\":1321.0902099609376}],\"stashes\":[{\"coord\":{\"y\":-584.8767700195313,\"z\":76.44325256347656,\"x\":1318.785400390625},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-588.8247680664063,\"z\":72.93266296386719,\"x\":1312.6912841796876},\"doors\":[{\"coord\":{\"y\":-583.5065307617188,\"z\":73.36569213867188,\"x\":1323.9674072265626},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-598.3668212890625,\"z\":73.39846801757813,\"x\":1316.875732421875},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":1323.9674072265626,\"y\":-583.5065307617188,\"z\":73.36569213867188}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (61, '2PfmR1', 'Mirror Park', 'Mirrorpark 10', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668f9268e08.jpg', 'noselected', 30000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-575.9099731445313,\"z\":74.92909240722656,\"x\":1299.0262451171876}],\"stashes\":[{\"coord\":{\"y\":-576.5252075195313,\"z\":74.92909240722656,\"x\":1296.65869140625},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-581.7371826171875,\"z\":71.74606323242188,\"x\":1290.8228759765626},\"doors\":[{\"coord\":{\"y\":-574.5011596679688,\"z\":71.8515625,\"x\":1301.6683349609376},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-590.1670532226563,\"z\":71.88433837890625,\"x\":1296.5987548828126},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":1301.6683349609376,\"y\":-574.5011596679688,\"z\":71.8515625}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (62, 'A9bxIZ', 'Mirror Park', 'Mirrorpark 11', 6, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668f9e2bab4.jpg', 'noselected', 30000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-687.9280395507813,\"z\":70.32951354980469,\"x\":1326.389892578125}],\"stashes\":[{\"coord\":{\"y\":-687.67041015625,\"z\":70.32951354980469,\"x\":1328.813232421875},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-683.367431640625,\"z\":66.98519897460938,\"x\":1334.5421142578126},\"doors\":[{\"coord\":{\"y\":-689.2929077148438,\"z\":67.2519302368164,\"x\":1323.5921630859376},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-674.04150390625,\"z\":67.28470611572266,\"x\":1329.7979736328126},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":1323.5921630859376,\"y\":-689.2929077148438,\"z\":67.2519302368164}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (63, '0c96bf', 'Mirror Park', 'Mirrorpark 12', 7, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668fa918fa7.jpg', 'noselected', 34000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-690.9837646484375,\"z\":71.3224868774414,\"x\":1357.0908203125}],\"stashes\":[{\"coord\":{\"y\":-688.018798828125,\"z\":71.31354522705078,\"x\":1358.6763916015626},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-697.7107543945313,\"z\":68.26974487304688,\"x\":1348.9573974609376},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-696.7366333007813,\"z\":68.26974487304688,\"x\":1346.4393310546876},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-684.5077514648438,\"z\":68.25167846679688,\"x\":1352.671630859375},\"hash\":-360988188,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"x\":1348.9573974609376,\"y\":-697.7107543945313,\"z\":68.26974487304688}', 5, 'noipl', NULL, NULL, 0, 0, 0, 1111975822),
                            (64, 'aeSPtw', 'Mirror Park', 'Mirrorpark 13', 4, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668fb24d477.jpg', 'noselected', 35000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-708.47998046875,\"z\":72.76048278808594,\"x\":1371.1646728515626}],\"stashes\":[{\"coord\":{\"y\":-708.3126831054688,\"z\":72.76048278808594,\"x\":1373.482421875},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-703.6827392578125,\"z\":69.44580078125,\"x\":1380.0379638671876},\"doors\":[{\"coord\":{\"y\":-709.6874389648438,\"z\":69.68294525146485,\"x\":1368.292236328125},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-694.8123779296875,\"z\":69.7157211303711,\"x\":1375.352783203125},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":1368.292236328125,\"y\":-709.6874389648438,\"z\":69.68294525146485}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (65, 'KGpWdi', 'Tataviam Mountains', 'Mirrorpark 14', 9, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668fba47877.jpg', 'noselected', 32000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-712.123046875,\"z\":73.56736755371094,\"x\":1401.802490234375}],\"stashes\":[{\"coord\":{\"y\":-709.1517944335938,\"z\":73.55838775634766,\"x\":1403.0953369140626},\"name\":\"Main Stash\",\"Lock\":false,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-718.5266723632813,\"z\":70.51458740234375,\"x\":1393.156005859375},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-717.4795532226563,\"z\":70.51458740234375,\"x\":1390.66748046875},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-705.4375,\"z\":70.49652099609375,\"x\":1397.2535400390626},\"hash\":-360988188,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"x\":1393.156005859375,\"y\":-718.5266723632813,\"z\":70.51458740234375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 1111975822),
                            (66, 'KM5jv2', 'Tataviam Mountains', 'Mirrorpark 15', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668fc38fdbf.jpg', 'noselected', 31000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-734.032470703125,\"z\":73.34696197509766,\"x\":1411.923828125}],\"stashes\":[{\"coord\":{\"y\":-735.3301391601563,\"z\":73.3469467163086,\"x\":1413.5474853515626},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-737.328369140625,\"z\":70.0094985961914,\"x\":1419.779052734375},\"doors\":[{\"coord\":{\"y\":-732.9464111328125,\"z\":70.2693862915039,\"x\":1408.9378662109376},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-727.0997314453125,\"z\":70.30216217041016,\"x\":1424.3306884765626},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":1408.9378662109376,\"y\":-732.9464111328125,\"z\":70.2693862915039}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (67, 'vKaik4', 'Tataviam Mountains', 'Mirrorpark 16', 9, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668fcc33cf8.jpg', 'noselected', 5600, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-760.0728759765625,\"z\":73.33051300048828,\"x\":1406.959716796875}],\"stashes\":[{\"coord\":{\"y\":-762.4287719726563,\"z\":73.33049011230469,\"x\":1406.5594482421876},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-769.3751831054688,\"z\":70.0094985961914,\"x\":1408.7427978515626},\"doors\":[{\"coord\":{\"y\":-757.0234985351563,\"z\":70.25293731689453,\"x\":1406.5302734375},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-767.5504760742188,\"z\":70.28571319580078,\"x\":1419.1912841796876},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"z\":70.25293731689453,\"x\":1406.5302734375,\"y\":-757.0234985351563}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (68, 'fLH1fq', 'Mirror Park', 'Mirrorpark 17', 8, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668fd5489a1.jpg', 'noselected', 29999, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-772.838623046875,\"z\":73.579833984375,\"x\":1385.305419921875}],\"stashes\":[{\"coord\":{\"y\":-773.7813720703125,\"z\":73.579833984375,\"x\":1383.4306640625},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-778.3760375976563,\"z\":70.0094985961914,\"x\":1378.9866943359376},\"doors\":[{\"coord\":{\"y\":-770.490234375,\"z\":70.50225067138672,\"x\":1387.484130859375},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-786.9404907226563,\"z\":70.53502655029297,\"x\":1386.7711181640626},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"z\":70.50225067138672,\"x\":1387.484130859375,\"y\":-770.490234375}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (69, 'E8WHdC', 'Mirror Park', 'Mirrorpark 18', 20, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668fdfa1962.jpg', 'noselected', 42000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-765.83544921875,\"z\":73.58244323730469,\"x\":1351.348876953125}],\"stashes\":[{\"coord\":{\"y\":-768.362060546875,\"z\":73.57345581054688,\"x\":1349.15185546875},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-761.8060302734375,\"z\":70.5296630859375,\"x\":1361.2283935546876},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-763.445556640625,\"z\":70.5296630859375,\"x\":1363.37353515625},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-773.4434814453125,\"z\":70.5115966796875,\"x\":1353.969970703125},\"hash\":-360988188,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"z\":70.5296630859375,\"x\":1361.2283935546876,\"y\":-761.8060302734375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 1111975822),
                            (70, 'gpPIa5', 'Mirror Park', 'Mirrorpark 19', 20, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668fea3c56f.jpg', 'noselected', 41000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-747.3516235351563,\"z\":72.18968963623047,\"x\":1341.26513671875}],\"stashes\":[{\"coord\":{\"y\":-747.578125,\"z\":72.1896743774414,\"x\":1338.741943359375},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-752.3447265625,\"z\":68.6043701171875,\"x\":1331.8978271484376},\"doors\":[{\"coord\":{\"y\":-746.37109375,\"z\":69.11214447021485,\"x\":1344.095703125},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-761.054931640625,\"z\":69.1449203491211,\"x\":1336.6456298828126},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"z\":69.11214447021485,\"x\":1344.095703125,\"y\":-746.37109375}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (71, 'Rnz95H', 'Mirror Park', 'Mirrorpark 20', 20, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668ff3c8e52.jpg', 'noselected', 32000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-738.294921875,\"z\":70.60099029541016,\"x\":1319.3255615234376}],\"stashes\":[{\"coord\":{\"y\":-738.71533203125,\"z\":70.6009750366211,\"x\":1316.9737548828126},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-743.117431640625,\"z\":67.41670227050781,\"x\":1311.7249755859376},\"doors\":[{\"coord\":{\"y\":-736.7997436523438,\"z\":67.52342987060547,\"x\":1322.051513671875},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-752.3380737304688,\"z\":67.55620574951172,\"x\":1316.6033935546876},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"z\":67.52342987060547,\"x\":1322.051513671875,\"y\":-736.7997436523438}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (72, 'dLCKMU', 'Mirror Park', 'Mirrorpark 21', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66668ffd0bc51.jpg', 'noselected', 26000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-473.7027893066406,\"z\":70.17862701416016,\"x\":1251.4727783203126}],\"stashes\":[{\"coord\":{\"y\":-477.6457824707031,\"z\":70.1784896850586,\"x\":1249.927001953125},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-479.88812255859377,\"z\":70.36692810058594,\"x\":1258.8233642578126},\"hash\":285019966,\"Lock\":true},{\"coord\":{\"y\":-485.767578125,\"z\":70.36672973632813,\"x\":1256.6318359375},\"hash\":-1045856877,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"z\":70.36692810058594,\"x\":1258.8233642578126,\"y\":-479.88812255859377}', 5, 'noipl', NULL, NULL, 0, 0, 0, 2048611853),
                            (73, '4Z8Gh7', 'Mirror Park', 'Mirrorpark 22', 15, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690087509a.jpg', 'noselected', 32000, NULL, NULL, NULL, 'normal', 'nogarage', '[]', '{\"wardrobes\":[{\"y\":-561.33056640625,\"z\":69.6463623046875,\"x\":1232.2034912109376}],\"stashes\":[{\"coord\":{\"y\":-565.4086303710938,\"z\":69.64747619628906,\"x\":1231.57568359375},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-566.201171875,\"z\":69.83578491210938,\"x\":1240.6534423828126},\"hash\":285019966,\"Lock\":true},{\"coord\":{\"y\":-572.3616333007813,\"z\":69.83558654785156,\"x\":1239.46240234375},\"hash\":-1045856877,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"y\":-566.201171875,\"x\":1240.6534423828126,\"z\":69.83578491210938}', 5, 'noipl', NULL, NULL, 0, 0, 0, 2048611853),
                            (74, 'bcqeqP', 'Mirror Park', 'Mirrorpark 23', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_6666901237625.jpg', 'noselected', 40000, NULL, NULL, NULL, 'normal', 'nogarage', '[]', '{\"wardrobes\":[{\"y\":-611.7328491210938,\"z\":69.45494079589844,\"x\":1250.4847412109376}],\"stashes\":[{\"coord\":{\"y\":-614.6678466796875,\"z\":69.45503997802735,\"x\":1252.1982421875},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-620.1761474609375,\"z\":69.83869171142578,\"x\":1251.4365234375},\"hash\":714374552,\"Lock\":true},{\"coord\":{\"y\":-625.6508178710938,\"z\":69.85185241699219,\"x\":1237.83984375},\"hash\":-639325856,\"Lock\":true},{\"coord\":{\"y\":-625.6508178710938,\"z\":69.85185241699219,\"x\":1237.83984375},\"hash\":-639325856,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"y\":-620.1761474609375,\"x\":1251.4365234375,\"z\":69.83869171142578}', 5, 'noipl', NULL, NULL, 0, 0, 0, -707867056),
                            (75, '5p75yt', 'Mirror Park', 'Mirrorpark 24', 10, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690286ffd3.jpg', 'noselected', 45000, NULL, NULL, NULL, 'normal', 'nogarage', '[]', '{\"wardrobes\":[{\"y\":-728.1801147460938,\"z\":60.78565216064453,\"x\":1238.223876953125}],\"stashes\":[{\"coord\":{\"y\":-728.7002563476563,\"z\":60.83950424194336,\"x\":1234.988037109375},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-726.1757202148438,\"z\":61.22322463989258,\"x\":1230.1085205078126},\"hash\":714374552,\"Lock\":true},{\"coord\":{\"y\":-711.5192260742188,\"z\":61.23638916015625,\"x\":1229.9468994140626},\"hash\":-639325856,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"y\":-726.1757202148438,\"x\":1230.1085205078126,\"z\":61.22322463989258}', 5, 'noipl', NULL, NULL, 0, 0, 0, -707867056),
                            (76, 'a1111X', 'Mirror Park', 'Mirrorpark 25', 12, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_6666904848164.jpg', 'noselected', 32000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-571.7265014648438,\"z\":69.12922668457031,\"x\":1209.45947265625}],\"stashes\":[{\"coord\":{\"y\":-574.53271484375,\"z\":69.12922668457031,\"x\":1211.2139892578126},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-572.0084838867188,\"z\":64.34369659423828,\"x\":1188.219482421875},\"doors\":[{\"coord\":{\"y\":-575.7142944335938,\"z\":69.3175277709961,\"x\":1201.80908203125},\"hash\":285019966,\"Lock\":true},{\"coord\":{\"y\":-569.5336303710938,\"z\":69.31732940673828,\"x\":1202.8905029296876},\"hash\":-1045856877,\"Lock\":true}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156}},{\"State\":false,\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469}},{\"State\":false,\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625}},{\"State\":false,\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375}},{\"State\":false,\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344}},{\"State\":false,\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127}},{\"State\":false,\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453}},{\"State\":false,\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422}},{\"State\":false,\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235}},{\"State\":false,\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266}},{\"State\":false,\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953}},{\"State\":false,\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625}}]', '1', '{\"y\":-575.7142944335938,\"x\":1201.80908203125,\"z\":69.3175277709961}', 5, 'noipl', NULL, NULL, 0, 0, 0, 2048611853),
                            (77, 'TWCmDR', 'Mirror Park', 'My House', 12, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690581be50.jpg', 'noselected', 50000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-703.037109375,\"z\":58.47195053100586,\"x\":960.2250366210938}],\"stashes\":[{\"coord\":{\"y\":-706.6101684570313,\"z\":58.47192764282226,\"x\":962.4031372070313},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-687.7379760742188,\"z\":57.89118194580078,\"x\":971.0843505859376},\"doors\":[{\"coord\":{\"y\":-701.77392578125,\"z\":58.6602668762207,\"x\":970.1182250976564},\"hash\":285019966,\"Lock\":true},{\"coord\":{\"y\":-707.4346313476563,\"z\":58.66006851196289,\"x\":972.8251342773438},\"hash\":-1045856877,\"Lock\":true},{\"coord\":{\"y\":-701.5492553710938,\"z\":58.62183380126953,\"x\":966.0120239257813},\"hash\":664366313,\"Lock\":true}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156}},{\"State\":false,\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469}},{\"State\":false,\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625}},{\"State\":false,\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375}},{\"State\":false,\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344}},{\"State\":false,\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127}},{\"State\":false,\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453}},{\"State\":false,\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422}},{\"State\":false,\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235}},{\"State\":false,\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266}},{\"State\":false,\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953}},{\"State\":false,\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625}}]', '1', '{\"y\":-701.77392578125,\"x\":970.1182250976563,\"z\":58.6602668762207}', 5, 'noipl', NULL, NULL, 0, 0, 0, 2048611853),
                            (78, 'GF4ZCk', 'Mirror Park', 'Mirrorpark 27', 20, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66669062a191e.jpg', 'noselected', 45000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-670.0610961914063,\"z\":61.49545669555664,\"x\":957.18408203125}],\"stashes\":[{\"coord\":{\"y\":-668.91455078125,\"z\":61.64669418334961,\"x\":955.4630126953124},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-669.66162109375,\"z\":58.01362228393555,\"x\":944.6641845703124},\"doors\":[{\"coord\":{\"y\":-670.7093505859375,\"z\":58.56915664672851,\"x\":960.3532104492188},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-678.4847412109375,\"z\":58.6019287109375,\"x\":945.8389282226564},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[{\"State\":false,\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156}},{\"State\":false,\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469}},{\"State\":false,\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625}},{\"State\":false,\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375}},{\"State\":false,\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344}},{\"State\":false,\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127}},{\"State\":false,\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453}},{\"State\":false,\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422}},{\"State\":false,\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235}},{\"State\":false,\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266}},{\"State\":false,\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953}},{\"State\":false,\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625}}]', '1', '{\"y\":-670.7093505859375,\"x\":960.3532104492188,\"z\":58.56915664672851}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (79, 'y9msRU', 'Mirror Park', 'Mirrorpark 28', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_6666906dbce13.jpg', 'noselected', 34000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-620.3057250976563,\"z\":61.66315078735351,\"x\":893.1821899414063}],\"stashes\":[{\"coord\":{\"y\":-622.5070190429688,\"z\":61.65422439575195,\"x\":890.6710205078125},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-628.3417358398438,\"z\":58.05232620239258,\"x\":914.718994140625},\"doors\":[{\"coord\":{\"y\":-616.874755859375,\"z\":58.6104507446289,\"x\":903.2008056640624},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-618.6809692382813,\"z\":58.61044692993164,\"x\":905.20751953125},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-627.8926391601563,\"z\":58.5923843383789,\"x\":895.0324096679688},\"hash\":-360988188,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156,\"x\":514.4382934570313},\"State\":false},{\"Coord\":{\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469,\"x\":514.4879150390625},\"State\":false},{\"Coord\":{\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625,\"x\":514.3720092773438},\"State\":false},{\"Coord\":{\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375,\"x\":514.3494873046875},\"State\":false},{\"Coord\":{\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344,\"x\":514.4036865234375},\"State\":false},{\"Coord\":{\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.1834106445313,\"x\":514.3547973632813},\"State\":false},{\"Coord\":{\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939452,\"x\":523.8234252929688},\"State\":false},{\"Coord\":{\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422,\"x\":525.1951904296875},\"State\":false},{\"Coord\":{\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740236,\"x\":525.2363891601563},\"State\":false},{\"Coord\":{\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266,\"x\":525.1259765625},\"State\":false},{\"Coord\":{\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876952,\"x\":525.301513671875},\"State\":false},{\"Props\":{\"color2\":1,\"doorStatus\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modSuspension\":-1,\"modExhaust\":-1,\"modFender\":-1,\"modSteeringWheel\":-1,\"fuelLevel\":52.42566349180257,\"modSideSkirt\":-1,\"modHydrolic\":-1,\"modKit47\":-1,\"modShifterLeavers\":-1,\"modTrimB\":-1,\"wheels\":3,\"plate\":\"80FOL849\",\"engineHealth\":993.7046216400761,\"modTurbo\":false,\"modSpeakers\":-1,\"modBrakes\":-1,\"modXenon\":false,\"modCustomTiresR\":false,\"model\":1177543287,\"modDashboard\":-1,\"interiorColor\":0,\"modWindows\":-1,\"modKit21\":-1,\"neonColor\":[255,0,255],\"tireBurstCompletely\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"tankHealth\":999.2649192831461,\"pearlescentColor\":18,\"plateIndex\":0,\"color1\":1,\"modDial\":-1,\"modGrille\":-1,\"tyreSmokeColor\":[255,255,255],\"modSpoilers\":-1,\"xenonColor\":255,\"modOrnaments\":-1,\"modKit17\":-1,\"liveryRoof\":-1,\"modBackWheels\":-1,\"modAerials\":-1,\"oilLevel\":4.76596940834568,\"modArchCover\":-1,\"modKit49\":-1,\"headlightColor\":255,\"modPlateHolder\":-1,\"modStruts\":-1,\"dirtLevel\":0.0,\"modHood\":-1,\"modArmor\":-1,\"wheelWidth\":0.0,\"modSmokeEnabled\":false,\"modVanityPlate\":-1,\"modAirFilter\":-1,\"tireBurstState\":{\"1\":false,\"2\":false,\"3\":false,\"4\":false,\"5\":false,\"0\":false},\"modEngineBlock\":-1,\"modDoorSpeaker\":-1,\"extras\":{\"10\":false,\"12\":true,\"11\":false},\"wheelColor\":156,\"modCustomTiresF\":false,\"modFrame\":-1,\"windowStatus\":{\"1\":true,\"2\":true,\"3\":true,\"4\":false,\"5\":false,\"6\":true,\"7\":true,\"0\":true},\"modRoof\":-1,\"modFrontBumper\":-1,\"tireHealth\":{\"1\":1000.0,\"2\":1000.0,\"3\":1000.0,\"0\":1000.0},\"modTrimA\":-1,\"wheelSize\":0.0,\"modSeats\":-1,\"modRightFender\":-1,\"modHorns\":-1,\"neonEnabled\":[false,false,false,false],\"modAPlate\":-1,\"modEngine\":-1,\"bodyHealth\":996.0876063442489,\"modFrontWheels\":-1,\"modLivery\":-1,\"dashboardColor\":0,\"modTransmission\":-1,\"modTank\":-1,\"modKit19\":-1,\"modRearBumper\":-1,\"windowTint\":-1,\"modTrunk\":-1},\"Coord\":{\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515624,\"x\":525.289306640625},\"Model\":\"DUBSTA\",\"Plate\":\"80FOL849\",\"State\":false,\"Type\":\"Guest\"}]', '1', '{\"x\":903.2008056640625,\"z\":58.6104507446289,\"y\":-616.874755859375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 1111975822),
                            (80, '6rWtNG', 'Mirror Park', 'Mirrorpark 29', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690790b464.jpg', 'noselected', 37000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-586.9012451171875,\"z\":58.13240432739258,\"x\":851.8189697265625}],\"stashes\":[{\"coord\":{\"y\":-590.2025756835938,\"z\":58.1465950012207,\"x\":854.2649536132813},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":{\"y\":-592.0650634765625,\"z\":58.20070266723633,\"x\":870.849609375},\"doors\":[{\"coord\":{\"y\":-584.0521240234375,\"z\":58.33492660522461,\"x\":861.0792846679688},\"hash\":285019966,\"Lock\":true},{\"coord\":{\"y\":-589.0988159179688,\"z\":58.3347282409668,\"x\":864.8078002929688},\"hash\":-1045856877,\"Lock\":true}]}', 100, 1, '[]', '[{\"Coord\":{\"x\":514.4382934570313,\"y\":-2612.672119140625,\"z\":-39.00030136108398,\"w\":274.1918029785156},\"State\":false},{\"Coord\":{\"x\":514.4879150390625,\"y\":-2616.670166015625,\"z\":-39.0005989074707,\"w\":274.1838073730469},\"State\":false},{\"Coord\":{\"x\":514.3720092773438,\"y\":-2620.6767578125,\"z\":-39.00030136108398,\"w\":274.1890869140625},\"State\":false},{\"Coord\":{\"x\":514.3494873046875,\"y\":-2624.677734375,\"z\":-39.0004997253418,\"w\":274.189208984375},\"State\":false},{\"Coord\":{\"x\":514.4036865234375,\"y\":-2628.676513671875,\"z\":-39.00019836425781,\"w\":274.1836853027344},\"State\":false},{\"Coord\":{\"x\":514.3547973632813,\"y\":-2632.68115234375,\"z\":-39.0004997253418,\"w\":274.18341064453127},\"State\":false},{\"Coord\":{\"x\":523.8234252929688,\"y\":-2612.40087890625,\"z\":-39.00019836425781,\"w\":99.18360137939453},\"State\":false},{\"Coord\":{\"x\":525.1951904296875,\"y\":-2616.773193359375,\"z\":-39.0015983581543,\"w\":93.89910125732422},\"State\":false},{\"Coord\":{\"x\":525.2363891601563,\"y\":-2620.647216796875,\"z\":-38.99869918823242,\"w\":92.52120208740235},\"State\":false},{\"Coord\":{\"x\":525.1259765625,\"y\":-2624.65380859375,\"z\":-38.99990081787109,\"w\":92.52249908447266},\"State\":false},{\"Coord\":{\"x\":525.301513671875,\"y\":-2628.646484375,\"z\":-39.00030136108398,\"w\":92.52320098876953},\"State\":false},{\"Coord\":{\"x\":525.289306640625,\"y\":-2632.64697265625,\"z\":-39.00040054321289,\"w\":92.52349853515625},\"State\":false}]', '1', '{\"x\":861.0792846679688,\"z\":58.33492660522461,\"y\":-584.0521240234375}', 5, 'noipl', NULL, NULL, 0, 0, 0, 2048611853),
                            (81, 'OLKeFP', 'La Mesa', 'Mirrorpark 30', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690836f5a0.jpg', 'noselected', 60000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-553.7671508789063,\"z\":57.87226486206055,\"x\":845.5311279296875}],\"stashes\":[{\"coord\":{\"y\":-557.0859375,\"z\":57.87226486206055,\"x\":846.8519287109375},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-562.0719604492188,\"z\":58.25598526000976,\"x\":844.8030395507813},\"hash\":714374552,\"Lock\":true},{\"coord\":{\"y\":-563.3067016601563,\"z\":58.26914978027344,\"x\":830.1978149414063},\"hash\":-639325856,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"x\":844.8030395507813,\"z\":58.25598526000976,\"y\":-562.0719604492188}', 5, 'noipl', NULL, NULL, 0, 0, 0, -707867056),
                            (82, 'zLqAVq', 'Mirror Park', 'Mirrorpark 31', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_6666908d75962.jpg', 'noselected', 40999, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-486.9566650390625,\"z\":62.63315963745117,\"x\":906.517333984375}],\"stashes\":[{\"coord\":{\"y\":-484.8775939941406,\"z\":62.63311767578125,\"x\":908.0435180664064},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-489.769775390625,\"z\":59.55560684204101,\"x\":905.4651489257813},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-474.6512451171875,\"z\":59.58837890625,\"x\":898.942138671875},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"x\":905.4651489257813,\"z\":59.55560684204101,\"y\":-489.769775390625}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (83, 'm8K0Re', 'Mirror Park', 'Mirrorpark 32', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_66669098ad0aa.jpg', 'noselected', 43000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-424.4593505859375,\"z\":63.93233871459961,\"x\":985.1975708007813}],\"stashes\":[{\"coord\":{\"y\":-426.8553771972656,\"z\":63.9319839477539,\"x\":987.457763671875},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-432.15130615234377,\"z\":64.31600952148438,\"x\":987.9305419921876},\"hash\":714374552,\"Lock\":true},{\"coord\":{\"y\":-439.4761047363281,\"z\":64.32917785644531,\"x\":975.2346801757813},\"hash\":-639325856,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"x\":987.9305419921875,\"z\":64.31600952148438,\"y\":-432.15130615234377}', 5, 'noipl', NULL, NULL, 0, 0, 0, -707867056),
                            (84, 'mviWJG', 'Mirror Park', 'Mirrorpark 33', 5, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690a6b7eae.jpg', 'noselected', 45000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-385.0173034667969,\"z\":70.76214599609375,\"x\":1044.4117431640626}],\"stashes\":[{\"coord\":{\"y\":-382.3020324707031,\"z\":70.75315856933594,\"x\":1042.4698486328126},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-395.3543701171875,\"z\":67.70936584472656,\"x\":1045.9925537109376},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-396.9994812011719,\"z\":67.70936584472656,\"x\":1043.851806640625},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-385.31988525390627,\"z\":67.69129943847656,\"x\":1036.6424560546876},\"hash\":-360988188,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"x\":1045.9925537109376,\"z\":67.70936584472656,\"y\":-395.3543701171875}', 5, 'noipl', NULL, NULL, 0, 0, 0, 1111975822),
                            (85, 'qx3VX6', 'Mirror Park', 'Mirrorpark 34', 20, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690b175f36.jpg', 'noselected', 45000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-412.1889343261719,\"z\":67.5564956665039,\"x\":1108.439208984375}],\"stashes\":[{\"coord\":{\"y\":-566.7557983398438,\"z\":61.56335067749023,\"x\":919.6812133789064},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-569.9590454101563,\"z\":58.48580551147461,\"x\":918.9002685546876},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-555.06591796875,\"z\":58.51857757568359,\"x\":911.8777465820313},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"z\":58.48580551147461,\"y\":-569.9590454101563,\"x\":918.9002685546875}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815),
                            (86, 'Chr8E4', 'Mirror Park', 'Mirrorpark 35', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690bba4757.jpg', 'noselected', 50000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-547.2476196289063,\"z\":62.10324478149414,\"x\":943.2112426757813}],\"stashes\":[{\"coord\":{\"y\":-544.3251342773438,\"z\":62.09422302246094,\"x\":941.7938842773438},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-557.967041015625,\"z\":59.05044937133789,\"x\":942.9159545898438},\"hash\":676829377,\"Lock\":true},{\"coord\":{\"y\":-559.2673950195313,\"z\":59.05044555664062,\"x\":940.5498657226564},\"hash\":676829377,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"z\":59.05044937133789,\"y\":-557.967041015625,\"x\":942.9159545898438}', 5, 'noipl', NULL, NULL, 0, 0, 0, 1111975822),
                            (87, '5SGz4G', 'Mirror Park', 'Mirrorpark 37', 12, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690c5eab5e.jpg', 'noselected', 56000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-606.4916381835938,\"z\":59.84931945800781,\"x\":964.3407592773438}],\"stashes\":[{\"coord\":{\"y\":-605.3220825195313,\"z\":59.89268112182617,\"x\":968.2073974609376},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-596.88330078125,\"z\":60.08096694946289,\"x\":964.5789184570313},\"hash\":285019966,\"Lock\":true},{\"coord\":{\"y\":-594.923583984375,\"z\":60.08076858520508,\"x\":970.5396728515624},\"hash\":-1045856877,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"z\":60.08096694946289,\"y\":-596.88330078125,\"x\":964.5789184570313}', 5, 'noipl', NULL, NULL, 0, 0, 0, 2048611853),
                            (88, 'L0bFOn', 'Mirror Park', 'Mirrorpark 38', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690d40ac99.jpg', 'noselected', 56000, NULL, NULL, NULL, 'normal', 'Premium Garage', '[]', '{\"wardrobes\":[{\"y\":-462.353271484375,\"z\":61.43738555908203,\"x\":953.8983154296876}],\"stashes\":[{\"coord\":{\"y\":-463.8863830566406,\"z\":61.43740463256836,\"x\":950.8506469726564},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-463.6361389160156,\"z\":61.82106018066406,\"x\":945.2449951171876},\"hash\":714374552,\"Lock\":true},{\"coord\":{\"y\":-450.68756103515627,\"z\":61.83422470092773,\"x\":938.3768310546876},\"hash\":-639325856,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"z\":61.82106018066406,\"y\":-463.6361389160156,\"x\":945.2449951171875}', 5, 'noipl', NULL, NULL, 0, 0, 0, -707867056),
                            (89, 'HnOWPs', 'Mirror Park', 'Mirrorpark 39', 15, 'https://raw.githubusercontent.com/kibradev/data/main/house/img_666690df33fc4.jpg', 'noselected', 34000, NULL, NULL, NULL, 'normal', 'nogarage', '[]', '{\"wardrobes\":[{\"y\":-413.0758666992188,\"z\":70.75202178955078,\"x\":1103.414794921875}],\"stashes\":[{\"coord\":{\"y\":-415.1909484863281,\"z\":70.75202178955078,\"x\":1104.38330078125},\"name\":\"Main Stash\",\"Lock\":true,\"stashWeight\":50}],\"garage\":[],\"doors\":[{\"coord\":{\"y\":-410.71234130859377,\"z\":67.67451477050781,\"x\":1101.1798095703126},\"hash\":1858068139,\"Lock\":true},{\"coord\":{\"y\":-412.31390380859377,\"z\":67.70729064941406,\"x\":1117.5675048828126},\"hash\":1598828405,\"Lock\":true}]}', 100, 1, '[]', '[]', '1', '{\"z\":67.67451477050781,\"y\":-410.71234130859377,\"x\":1101.1798095703126}', 5, 'noipl', NULL, NULL, 0, 0, 0, -774633815);
                        ]], {}, function(affectedRows)
                            if Config.DebugMode then
                                print('^2[0R HOUSING]^7 Mirrorpark houses inserted into 0r_houses table')
                            end
                        end)
                    end

                    if GetResourceState('hn_vinewood_houses') ~= 'missing' then
                        MySQL.Async.execute([[
                            INSERT INTO `0r_houses` (`id`, `hcode`, `address`, `name`, `discount`, `img`, `main`, `price`, `owner`, `oname`, `tenant`, `theme`, `garageth`, `furnitures`, `coords`, `rentprice`, `rentable`, `hkeys`, `vehicles`, `garagecolor`, `centercoord`, `blipcolor`, `ipl`, `date`, `duedate`, `payamount`, `alarmsystem`, `furnished`, `interiorid`) VALUES
                            (90, 'z5a0j4', 'Downtown Vinewood', 'Vinewood House 1', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/89.jpg', 'noselected', 60000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"stashes\":[{\"stashWeight\":50,\"Lock\":true,\"name\":\"Main Stash\",\"coord\":{\"x\":351.37188720703127,\"y\":436.735595703125,\"z\":144.28465270996095}}],\"doors\":[{\"hash\":-622282472,\"coord\":{\"x\":345.4329528808594,\"y\":441.2943420410156,\"z\":148.46800231933595}},{\"hash\":992683993,\"coord\":{\"x\":344.6086120605469,\"y\":438.1160888671875,\"z\":148.44094848632813}},{\"hash\":-2033750052,\"coord\":{\"x\":349.0224914550781,\"y\":435.7728271484375,\"z\":150.5323028564453}},{\"hash\":992683993,\"coord\":{\"x\":344.6086120605469,\"y\":438.1160888671875,\"z\":148.44094848632813}}],\"wardrobes\":[{\"x\":346.1155700683594,\"y\":436.47235107421877,\"z\":144.28465270996095}],\"wardrobe\":{\"x\":346.1155700683594,\"y\":436.47235107421877,\"z\":144.28465270996095},\"garage\":[]}', 100, 0, '[]', '[]', '0', '{\"x\":351.37188720703127,\"y\":436.735595703125,\"z\":144.28465270996095}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (91, 'aAX0Jw', 'Vinewood Hills', 'Vinewood House 2', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/89.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":220.38079833984376,\"y\":615.975830078125,\"z\":184.3113555908203},\"wardrobes\":[{\"x\":220.38079833984376,\"y\":615.975830078125,\"z\":184.3113555908203}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":216.231201171875,\"y\":619.4013061523438,\"z\":184.31129455566407},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":217.43052673339845,\"y\":612.2039794921875,\"z\":188.49465942382813},\"hash\":-622282472},{\"coord\":{\"x\":220.22393798828126,\"y\":613.9296264648438,\"z\":188.4676055908203},\"hash\":992683993},{\"coord\":{\"x\":217.66246032714845,\"y\":618.9784545898438,\"z\":189.56204223632813},\"hash\":-2033750052}]}', 100, 0, '[]', '[]', '0', '{\"x\":216.231201171875,\"y\":619.4013061523438,\"z\":184.31129455566407}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (92, 'l9Kiq4', 'Vinewood Hills', 'Vinewood House 3', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/90.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":129.5978546142578,\"y\":551.9892578125,\"z\":180.82398986816407},\"wardrobes\":[{\"x\":129.5978546142578,\"y\":551.9892578125,\"z\":180.82398986816407}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":131.42611694335938,\"y\":557.4148559570313,\"z\":180.823974609375},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":124.6690902709961,\"y\":553.7839965820313,\"z\":185.00730895996095},\"hash\":-622282472},{\"coord\":{\"x\":131.1658477783203,\"y\":554.8641967773438,\"z\":187.071044921875},\"hash\":-2033750052},{\"coord\":{\"x\":127.25138092041016,\"y\":551.7560424804688,\"z\":184.98025512695313},\"hash\":992683993}]}', 100, 0, '[]', '[]', '0', '{\"x\":131.42611694335938,\"y\":557.4148559570313,\"z\":180.823974609375}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (93, 'YHAFUv', 'Vinewood Hills', 'Vinewood House 4', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/91.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-681.3499755859375,\"y\":597.2691650390625,\"z\":140.022216796875},\"wardrobes\":[{\"x\":-681.3499755859375,\"y\":597.2691650390625,\"z\":140.022216796875}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-683.0432739257813,\"y\":602.4923706054688,\"z\":140.02220153808595},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-686.2036743164063,\"y\":595.5886840820313,\"z\":144.20559692382813},\"hash\":-622282472},{\"coord\":{\"x\":-682.9204711914063,\"y\":595.5512084960938,\"z\":144.1785430908203},\"hash\":992683993},{\"coord\":{\"x\":-682.4313354492188,\"y\":601.244873046875,\"z\":144.9245147705078},\"hash\":-2033750052}]}', 100, 0, '[]', '[]', '0', '{\"x\":-683.0432739257813,\"y\":602.4923706054688,\"z\":140.02220153808595}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (94, '2M2EvT', 'Vinewood Hills', 'Vinewood House 5', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/92.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-744.0490112304688,\"y\":587.117919921875,\"z\":139.66024780273438},\"wardrobes\":[{\"x\":-744.0490112304688,\"y\":587.117919921875,\"z\":139.66024780273438}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-739.4794311523438,\"y\":589.7632446289063,\"z\":139.66026306152345},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-746.7247924804688,\"y\":591.51171875,\"z\":143.84361267089845},\"hash\":-622282472},{\"coord\":{\"x\":-741.1951293945313,\"y\":587.9346923828125,\"z\":145.90774536132813},\"hash\":-2033750052},{\"coord\":{\"x\":-746.1812744140625,\"y\":588.2736206054688,\"z\":143.81655883789063},\"hash\":992683993}]}', 100, 0, '[]', '[]', '0', '{\"x\":-739.4794311523438,\"y\":589.7632446289063,\"z\":139.66026306152345}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (95, 'LbZXSK', 'Vinewood Hills', 'Vinewood House 6', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/93.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-761.5927124023438,\"y\":612.7403564453125,\"z\":139.96632385253907},\"wardrobes\":[{\"x\":-761.5927124023438,\"y\":612.7403564453125,\"z\":139.96632385253907}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-755.6049194335938,\"y\":612.5062255859375,\"z\":139.96629333496095},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-760.8374633789063,\"y\":617.9179077148438,\"z\":144.14964294433595},\"hash\":-622282472},{\"coord\":{\"x\":-758.0430908203125,\"y\":611.9545288085938,\"z\":146.2142791748047},\"hash\":-2033750052},{\"coord\":{\"x\":-762.0913696289063,\"y\":614.8833618164063,\"z\":144.12258911132813},\"hash\":992683993}]}', 100, 0, '[]', '[]', '0', '{\"x\":-755.6049194335938,\"y\":612.5062255859375,\"z\":139.96629333496095}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (96, 'yarTVR', 'Vinewood Hills', 'Vinewood House 7', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/94.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-854.923583984375,\"y\":688.8767700195313,\"z\":146.28994750976563},\"wardrobes\":[{\"x\":-854.923583984375,\"y\":688.8767700195313,\"z\":146.28994750976563}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-853.399169921875,\"y\":694.5208740234375,\"z\":146.28973388671876},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-859.8444213867188,\"y\":690.960693359375,\"z\":150.47312927246095},\"hash\":-622282472},{\"coord\":{\"x\":-853.352294921875,\"y\":692.0685424804688,\"z\":152.5367889404297},\"hash\":-2033750052},{\"coord\":{\"x\":-857.2535400390625,\"y\":688.943603515625,\"z\":150.44607543945313},\"hash\":992683993}]}', 100, 0, '[]', '[]', '0', '{\"x\":-853.399169921875,\"y\":694.5208740234375,\"z\":146.28973388671876}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (97, 'NBSNKB', 'Vinewood Hills', 'Vinewood House 8', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/95.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-907.4002685546875,\"y\":685.8492431640625,\"z\":149.2490234375},\"wardrobes\":[{\"x\":-907.4002685546875,\"y\":685.8492431640625,\"z\":149.2490234375}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-906.1668090820313,\"y\":691.5,\"z\":149.2489776611328},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-912.4808349609375,\"y\":687.9391479492188,\"z\":153.4323272705078},\"hash\":-622282472},{\"coord\":{\"x\":-905.9886474609375,\"y\":689.0457763671875,\"z\":155.4963836669922},\"hash\":-2033750052}]}', 100, 0, '[]', '[]', '0', '{\"x\":-906.1668090820313,\"y\":691.5,\"z\":149.2489776611328}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (98, '756gUp', 'Vinewood Hills', 'Vinewood House 9', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/96.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-1188.90185546875,\"y\":685.9297485351563,\"z\":145.43026733398438},\"wardrobes\":[{\"x\":-1188.90185546875,\"y\":685.9297485351563,\"z\":145.43026733398438}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-1192.336181640625,\"y\":690.56884765625,\"z\":145.4302215576172},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-1193.9012451171876,\"y\":683.5130004882813,\"z\":149.6134796142578},\"hash\":-622282472},{\"coord\":{\"x\":-1190.3643798828126,\"y\":689.0682373046875,\"z\":151.67828369140626},\"hash\":-2033750052},{\"coord\":{\"x\":-1190.667236328125,\"y\":684.0811157226563,\"z\":149.58642578125},\"hash\":992683993}]}', 100, 0, '[]', '[]', '0', '{\"x\":-1192.336181640625,\"y\":690.56884765625,\"z\":145.4302215576172}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (99, 'UlVTuP', 'GWC and Golfing Society', 'Vinewood House 10', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/97.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-1286.9979248046876,\"y\":442.04669189453127,\"z\":95.27949523925781},\"wardrobes\":[{\"x\":-1286.9979248046876,\"y\":442.04669189453127,\"z\":95.27949523925781}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-1285.489501953125,\"y\":447.5924377441406,\"z\":95.27947998046875},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-1292.044677734375,\"y\":444.43682861328127,\"z\":99.46278381347656},\"hash\":-622282472},{\"coord\":{\"x\":-1285.494873046875,\"y\":445.1274108886719,\"z\":101.52621459960938},\"hash\":-2033750052},{\"coord\":{\"x\":-1289.58837890625,\"y\":442.25799560546877,\"z\":99.43572998046875},\"hash\":992683993}]}', 100, 0, '[]', '[]', '0', '{\"x\":-1285.489501953125,\"y\":447.5924377441406,\"z\":95.27947998046875}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (100, 'IZxPzy', 'Vinewood Hills', 'Vinewood House 11', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/98.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-1148.1553955078126,\"y\":538.8170776367188,\"z\":99.110107421875},\"wardrobes\":[{\"x\":-1148.1553955078126,\"y\":538.8170776367188,\"z\":99.110107421875}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-1147.3873291015626,\"y\":544.6445922851563,\"z\":99.1091537475586},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-1153.4100341796876,\"y\":540.4248046875,\"z\":103.29337310791016},\"hash\":-622282472},{\"coord\":{\"x\":-1147.0494384765626,\"y\":542.1332397460938,\"z\":105.35681915283203},\"hash\":-2033750052},{\"coord\":{\"x\":-1150.642578125,\"y\":538.6578369140625,\"z\":103.26631164550781},\"hash\":992683993}]}', 100, 0, '[]', '[]', '0', '{\"x\":-1147.3873291015626,\"y\":544.6445922851563,\"z\":99.1091537475586}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (101, 'uS2z3E', 'Vinewood Hills', 'Vinewood House 12', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/99.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-977.853515625,\"y\":575.5873413085938,\"z\":99.59553527832031},\"wardrobes\":[{\"x\":-977.853515625,\"y\":575.5873413085938,\"z\":99.59553527832031}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-974.9486694335938,\"y\":580.75048828125,\"z\":99.59555053710938},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-982.2352905273438,\"y\":578.863037109375,\"z\":103.77886962890625},\"hash\":-622282472},{\"coord\":{\"x\":-980.2315673828125,\"y\":576.2619018554688,\"z\":103.75181579589844},\"hash\":992683993},{\"coord\":{\"x\":-975.4578247070313,\"y\":579.4055786132813,\"z\":104.47802734375},\"hash\":-2033750052}]}', 100, 0, '[]', '[]', '0', '{\"x\":-974.9486694335938,\"y\":580.75048828125,\"z\":99.59555053710938}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (102, 'QOOEeh', 'Vinewood Hills', 'Vinewood House 13', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/100.jpg', 'noselected', 70000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-952.0114135742188,\"y\":567.503662109375,\"z\":99.03150177001953},\"wardrobes\":[{\"x\":-952.0114135742188,\"y\":567.503662109375,\"z\":99.03150177001953}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-948.6373291015625,\"y\":571.7633056640625,\"z\":99.03150177001953},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-955.9124145507813,\"y\":570.9067993164063,\"z\":103.2148208618164},\"hash\":-622282472},{\"coord\":{\"x\":-954.3187255859375,\"y\":568.0361328125,\"z\":103.18775939941406},\"hash\":992683993},{\"coord\":{\"x\":-949.15869140625,\"y\":570.3521728515625,\"z\":104.30503845214844},\"hash\":-2033750052}]}', 100, 0, '[]', '[]', '0', '{\"x\":-948.6373291015625,\"y\":571.7633056640625,\"z\":99.03150177001953}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291),
                            (103, 'nkNGQQ', 'Vinewood Hills', 'Vinewood House 14', 1, 'https://raw.githubusercontent.com/kibradev/data/main/house/101.jpg', 'noselected', 700000, NULL, NULL, NULL, 'normal', '0', '[]', '{\"wardrobe\":{\"x\":-554.2354125976563,\"y\":764.4646606445313,\"z\":183.97454833984376},\"wardrobes\":[{\"x\":-554.2354125976563,\"y\":764.4646606445313,\"z\":183.97454833984376}],\"garage\":[],\"stashes\":[{\"name\":\"Main Stash\",\"stashWeight\":50,\"coord\":{\"x\":-557.0284423828125,\"y\":769.7594604492188,\"z\":183.97447204589845},\"Lock\":true}],\"doors\":[{\"coord\":{\"x\":-559.0281982421875,\"y\":762.6112060546875,\"z\":188.1577911376953},\"hash\":-622282472},{\"coord\":{\"x\":-555.773193359375,\"y\":763.0425415039063,\"z\":188.1307373046875},\"hash\":992683993},{\"coord\":{\"x\":-556.1067504882813,\"y\":768.7523193359375,\"z\":188.7733917236328},\"hash\":-2033750052}]}', 100, 0, '[]', '[]', '0', '{\"x\":-557.0284423828125,\"y\":769.7594604492188,\"z\":183.97447204589845}', 3, 'noipl', NULL, NULL, 0, 0, 0, -1000479291);
                        ]], {}, function(affectedRows)
                            if Config.DebugMode then
                                print('^2[0R HOUSING]^7 Vinewood houses inserted into 0r_houses table ^4[NEW MAPS]')
                            end
                        end)
                    end
                end
            end
        end)
    end)

    MySQL.Async.execute([[
        CREATE TABLE IF NOT EXISTS `0r_realestate` (
            `id` int(11) NOT NULL AUTO_INCREMENT,
            `rcode` varchar(255) NOT NULL,
            `name` varchar(255) NOT NULL,
            `job` varchar(255) NOT NULL DEFAULT '',
            `money` float NOT NULL,
            `responsible` longtext NOT NULL,
            `access` longtext NOT NULL,
            `recentsales` longtext NOT NULL,
            `moneylogs` longtext NOT NULL,
            PRIMARY KEY (`id`)
        );
    ]], {}, function(affectedRows)
        if Config.DebugMode then
            print('^2[0R HOUSING]^7 Table 0r_realestate created or already exists')
        end
        MySQL.Async.fetchScalar([[
            SELECT COUNT(*) FROM `0r_realestate`;
        ]], {}, function(count)
            if not Config.DontLoadAllDefaultHouses then
                if count == 0 then
                    MySQL.Async.execute([[
                        INSERT INTO `0r_realestate` (`id`, `rcode`, `name`, `job`, `money`, `responsible`, `access`, `recentsales`, `moneylogs`) VALUES
                        (1, 'RSr8AXp', 'Vinewood', 'police', 1, '{\"CHIL\":true,\"HORS\":true}', 'null', '[]', '[]'),
                        (2, 'RuDas14', 'Cenabet Emlak', 'realestate', 22663000, '{\"MIRR\":true}', 'null', '[]', '[]');
                    ]], {}, function(affectedRows)
                        if Config.DebugMode then
                            print('^2[0R HOUSING]^7 RealEstates inserted into 0r_realestate table')
                        end
                    end)
                end
            end
        end)
    end)
    
end

function StartServer()
    CheckJson()
    createTableIfNotExists()
    Wait(1000)
    Config.Houses = MySQL.query.await('SELECT * FROM 0r_houses')
    for k,v in pairs(Config.Houses) do
        v.coords = json.decode(v.coords)
        v.centercoord = json.decode(v.centercoord)
        v.furnitures = json.decode(v.furnitures)
        v.vehicles = json.decode(v.vehicles)

        if not Config.MetaDataSystem then
            v.hkeys = json.decode(v.hkeys)
        end

        v.interiorid = tonumber(v.interiorid)
        if v.tenant ~= Lang["noTenants"] then
            v.tenantName = Resmon.Lib.GetPlayerOfflineName(v.tenant)
        end
        v.price = tonumber(v.price)
    end

    Config.RealEstates = MySQL.query.await('SELECT * FROM 0r_realestate')
    for k,v in pairs(Config.RealEstates) do
        v.data = json.decode(v.data)
        if v.access ~= nil then
            v.access = json.decode(v.access)
        end

        v.moneylogs = json.decode(v.moneylogs)
        v.responsible = json.decode(v.responsible)
        v.recentsales = json.decode(v.recentsales)
    end

    if GetResourceState('ox_inventory') ~= 'missing' then
        OxInventoryStash()
    end

    if Config.DebugMode then
        print('^2[0R HOUSING]^7 Used Inventory: ^5'..Inventory.name)
    end

    if GetResourceState('hn_vinewood_houses') ~= 'missing' then
        local requiredDeleted = {
            25,
            37,
            12,
            13
        }
        
        for k,v in ipairs(requiredDeleted) do
            MySQL.query('DELETE FROM 0r_houses WHERE id = ?', { v }, function()
                -- print('Deleted Houses: 25, 37, 12, 13')
            end)
        end
    end
end

Resmon.Lib.Callback.Register('0R:Houses:Server:DoorDataLoad', function(source, cb)
    cb(DoorStates)
end)

-- function CheckPerm(source)
--     local Auth = false
--     local PlayerIdentifiers = GetPlayerIdentifiers(source)
    
--     for i, id in ipairs(PlayerIdentifiers) do
--         for k,v in pairs(Config.Admins) do
--             if id == v then
--                 Auth = true
--             end
--         end

--         if id == Config.ServerOwner then
--             Auth = true
--         end
--     end

--     return Auth
-- end

local function OpenAdminMenu(source)
    local Check = CheckIdentification(source)
    if Config.TestServerMode then
        Check = true
    end
    TriggerClientEvent('0R:Houses:Client:OpenAdminMenu', source, Check)
end

Resmon.Lib.Callback.Register('0R:NewHouse:CreateHousing', function(source, cb, data, coords, location, interior, int2, hash)
    local newHouseCode = Resmon.Lib.A11566D()
    local newHouseName = data.name 
    local newHousePrice = tonumber(data.price)
    local newHouseDiscount = tonumber(data.discount) 
    local newHouseImg = data.img 

    if data.type == 'mlo' then
        data.theme = 'noselected'
    end

    if location == nil then
        location = 'Unkown Address'
    end

    local newHouseTheme = data.theme 
    local newHouseHasGarage = data.hasGarage 
    local newHouseHasAlarm = data.hasAlarm 
    local newHouseHasRentable = data.hasRentable 
    local newHouseFurnitures = data.hasFurnitures
    local newHouseGarage = data.garage
    
    if data.type == 'mlo' then
        for k,v in pairs(coords.doors) do
            v.hash = tonumber(v.hash)
        end
    end
    
    local newHouse = {
        hcode = newHouseCode,
        address = location,
        name = newHouseName,
        discount = newHouseDiscount,
        img = newHouseImg,
        main = newHouseTheme,
        price = newHousePrice,
        owner = nil,
        oname = nil,
        tenant = nil,
        theme = 'normal',
        coords = coords,
        rentprice = 100,
        hkeys = {},
        vehicles = {},
        garagecolor = 0,
        centercoord = {x = coords.stashes[1].coord.x, y = coords.stashes[1].coord.y, z = coords.stashes[1].coord.z},
        blipcolor = Config.HouseBlipSettings.DefaultColor,
        ipl = 'red',
        date = nil, 
        duedate = nil,
        payamount = 0,
        furnished = 0,
        interiorid = hash
    }

    if newHouseHasGarage then
        newHouse.garageth = newHouseGarage
        newHouse.coords.garage = coords["garagecoord"]
        local grg = GetGarageByName(newHouseGarage)
        newHouse.vehicles = grg.GarageParkCoords
    else
        newHouse.garageth = 0
        newHouse.coords.garage = {}
        newHouse.vehicles = {}
    end

    if not newHouse.vehicles then
        newHouse.vehicles = 'notGarage'
    else
        newHouse.vehicles = json.encode(newHouse.vehicles)
    end

    if newHouseFurnitures == 'Selected' then
        if Config.HouseThemes[data.theme].EmptyIpl then
            newHouse.furnished = 1
            newHouse.furnitures = Config.HouseThemes[data.theme].DefaultFurnitures
        else
            newHouse.furnitures = {}
        end 
    else
        newHouse.furnitures = {}
    end

    if newHouseHasRentable == 'Selected'  then
        newHouse.rentable = 1
    else
        newHouse.rentable = 0
    end

    if newHouseHasAlarm  == 'Selected' then
        newHouse.alarmsystem = 1 
    else
        newHouse.alarmsystem = 0
    end

    MySQL.insert('INSERT INTO 0r_houses (hcode, address, name, discount, img, main, price, owner, oname, tenant, theme, garageth, furnitures, coords, rentprice, rentable, hkeys, vehicles, garagecolor, centercoord, blipcolor, ipl, date, duedate, payamount, alarmsystem, furnished, interiorid) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', {
        newHouse.hcode,
        newHouse.address,
        newHouse.name,
        newHouse.discount,
        newHouse.img,
        newHouse.main,
        newHouse.price,
        nil,
        nil,
        nil,
        'normal',
        newHouse.garageth,
        json.encode(newHouse.furnitures),
        json.encode(newHouse.coords),
        newHouse.rentprice,
        newHouse.rentable,
        '[]',
        newHouse.vehicles,
        0,
        json.encode(newHouse.centercoord),
        3,
        'noipl',
        nil,
        nil,
        0,
        newHouse.alarmsystem,
        newHouse.furnished,
        newHouse.interiorid
    }, function()
        Config.Houses[#Config.Houses+1] = newHouse
        TriggerClientEvent('0R:Houses:Client:CreatedNewHouse', -1, newHouse)
        cb(true)
    end)
end) 

CheckIdentification = function(source)
    -- if type(Resmon.Lib.CheckPlayerPermission) ~= 'function' then print('^6[0R HOUSING] ^3Please update the 0R Lib.') end
    return Resmon.Lib.CheckPlayerPermission(source, Config.HouseAdminMenuPermissionNames)
end

RegisterNetEvent('0R:Houses:Server:SavePlayerMugShot', function(data)
    local src = source
    local xPlayer = Resmon.Lib.GetPlayerFromSource(src)
    local full = xPlayer.identifier
    local base64Image = data
    local editIdentifier = string.gsub(full, ":", "_")
    local filePath = '/web/pimg/'..editIdentifier..'.png'
    local file = io.open(filePath, "r")

    if Resmon.Lib.GetFramework() == 'ESX' then
        editIdentifier = string.gsub(xPlayer.identifier, ":", "_")
    end

    local filePath = '/web/pimg/'..editIdentifier..'.png'

    Resmon.Lib.SaveImage(GetCurrentResourceName(),  base64Image, filePath)
end)

CheckJson = function()
    local file = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/zones.json"))
    if file == nil then
        SaveResourceFile(GetCurrentResourceName(), "data/zones.json", json.encode(zoneNames), -1)
    else
        ZoneAll = LoadResourceFile(GetCurrentResourceName(), "data/zones.json")
    end

    Config.Admins = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/permissions.json"))
    Config.Settings = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/settings.json"))
    ZoneAll = json.decode(ZoneAll)
end

CheckJob = function(xPlayer)
    local access, id = false, 0 
    for k,v in pairs(Config.RealEstates) do
        if v.job == xPlayer.job.name then
            access = true 
            id = k
        end
    end
    
    return access, id
end

Resmon.Lib.Callback.Register('0R:NewHouse:Server:AddPerm', function(source, cb, data)
    local admins = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/permissions.json"))
    local check = true

    if data.type == 'add' then
        for k,v in pairs(admins) do
            if v == data.license then
                check = false
            end
        end
    end

    if check then
        if data.type == 'add' then
            admins[#admins+1] = data.license 
        elseif data.type == 'delete' then
            for k,v in pairs(admins) do
                if v == data.license then
                    table.remove(admins, k)
                end
            end
        end
        SaveResourceFile(GetCurrentResourceName(), "data/permissions.json", json.encode(admins), -1)
        Config.Admins = admins
        cb(Config.Admins)
    end
end)

Resmon.Lib.Callback.Register('0R:House:Server:SetPlayerReal', function(source, cb, data)
    local real = GetRealEstateFromRCode(data.rcode)
    local realData = Config.RealEstates[real]
    local targetSrc = tonumber(data.source)
    local xTarget = Resmon.Lib.GetPlayerFromSource(targetSrc)
    if realData.job ~= data.source then
        if data.type == 'change' then
            Resmon.Lib.SetPlayerJob(data.source, realData.job, Config.RealEstateDefaultLevel)
            cb('ok')
        else
            if realData.owner ~= data.source then
                Resmon.Lib.SetPlayerJob(data.source, 'unemployed', 0)
                cb(true)
            else
                cb('dont')
            end
        end
    else
        cb('already')
    end
end)

function RealEstatesAdmin(source)
    local source = source
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
    local check, id = CheckJob(xPlayer)
    if not check and id == 0 then return print('[You are not authorised to access the property menu] = '..xPlayer.name) end
    local employee = Resmon.Lib.GetJobEmployeeCount(Config.RealEstates[id].job)
    local bayData = {name = xPlayer.name, identifier = xPlayer.identifier}
    TriggerClientEvent('0R:Houses:Client:OpenRealEstatesMenu', xPlayer.source, check, id, bayData, employee)
end

function RealEstatesAdmin2()
    local source = source
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
    local check, id = CheckJob(xPlayer)
    if not check and id == 0 then return end
    local employee = Resmon.Lib.GetJobEmployeeCount(Config.RealEstates[id].job)
    local bayData = {name = xPlayer.name, identifier = xPlayer.identifier}
    TriggerClientEvent('0R:Houses:Client:OpenRealEstatesMenu', xPlayer.source, check, id, bayData, employee)
end

RegisterCommand(Config.OpenAdminMenuCommand, OpenAdminMenu)

if Config.RealEstate then
    RegisterCommand(Config.OpenRealEstatesMenu, RealEstatesAdmin)
end

local function CreateHouse(source)
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
    local found = false
    local id = 0

    for k,v in pairs(Config.RealEstates) do
        if xPlayer.job.name == v.job then
            if xPlayer.job.gradelevel == Config.RealEstateBossLevel then
                found = true
                id = k
            end
        end
    end

    TriggerClientEvent('0R:House:OpenCreateHouse', source, found, id)
end

RegisterCommand(Config.CreateHouseCommandForRealEstate, CreateHouse)

GetHouseFromName = function(name)
    return Config.HouseThemes[name]
end

local function UniqueHouseNameCheck(name)
    local Houses = Config.Houses 
    local check = false

    for k,v in pairs(Houses) do
        if v.name == name then
            check = true 
        end
    end

    return check
end

Resmon.Lib.Callback.Register('0R:House:Server:DeleteReal', function(source, cb, rcode)
    local real = GetRealEstateFromRCode(rcode)
    local Zones = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/zones.json"))
    MySQL.Async.execute('DELETE FROM 0r_realestate WHERE rcode = ?', { rcode }, function()
        for k,v in pairs(Zones) do
            if v.Using == rcode then
                v.Using = false
            end
        end
        SaveResourceFile(GetCurrentResourceName(), "data/zones.json", json.encode(Zones), -1)
        table.remove(Config.RealEstates, real)
        TriggerClientEvent('0R:House:Delete:Real', -1, real, Zones)
        cb(true)
    end)
end)

function FindVehicleInGarage(plate, house)
    for no, vehicle in pairs(Config.Houses[house].vehicles) do
        if vehicle.State then
            if vehicle.Props.plate == plate then
                return no
            end
        end
    end
end

Resmon.Lib.Callback.Register('0R:House:KnockDoor', function(source, cb, id)
    local CacheData = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/caches.json"))
    local houseOwner = Config.Houses[id].owner
    local Requester = Resmon.Lib.GetPlayerFromSource(source)
    if houseOwner ~= nil then
        local HouseOwnerSrc = Resmon.Lib.GetPlayerByIdentifier(houseOwner)
        if HouseOwnerSrc ~= nil then
            TriggerClientEvent('0R:Houses:Client:SendAccessMenu', HouseOwnerSrc, Config.Houses[id].hcode, 'house', Requester.name, Requester.source, Requester.identifier)
            cb(true)
        else
            cb(false)
        end
    else
        cb(false)
    end

    for k,v in pairs(CacheData) do
        if v.House == Config.Houses[id].hcode then
            local inHousePlayerSrc = Resmon.Lib.GetPlayerByIdentifier(v.Identifier)
            local doorData = Config.HouseThemes[Config.Houses[id].main].ExitCoord
            if inHousePlayerSrc ~= nil then
                if not PlayingSounds[id] then
                    PlayingSounds[id] = true
                    exports["xsound"]:PlayUrlPos(inHousePlayerSrc, "DoorBell"..id, Config.DoorBellSound, 1.0, vec3(doorData.x, doorData.y, doorData.z))
                    exports["xsound"]:Distance(inHousePlayerSrc, "DoorBell"..id, 100.0)
                    -- exports["xsound"]:Pause(inHousePlayerSrc, "DoorBell"..id)
                    PlayingSounds[id] = false
                end
            end
        end
    end
end)

Resmon.Lib.Callback.Register('0R:House:UpdateIPLColor', function(source, cb, data)
    local houseid = GetHouseIdFromHCode(data.hcode)
    Config.Houses[houseid].ipl = data.ipl 
    MySQL.update('UPDATE 0r_houses SET ipl = ? WHERE hcode = ?', {data.ipl, data.hcode})
    TriggerClientEvent('0R:House:UpdateIPLColor', -1, houseid, data.ipl)
    local CacheData = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/caches.json"))
    for k,v in pairs(CacheData) do
        if v.House == Config.Houses[houseid].hcode then
            local inHousePlayerSrc = Resmon.Lib.GetPlayerByIdentifier(v.Identifier)
            if inHousePlayerSrc ~= nil then
                TriggerClientEvent('UpdateHouseTheme:House', inHousePlayerSrc, houseid)
            end
        end
    end
    cb(true)
end)

RegisterCommand('enterhouse', function(source, args)
    if args[1] == nil then return end
    local houseId = tonumber(args[1])
    local checkAuth = CheckPerm(source)
    if Config.Houses[houseId] == nil then return end
    TriggerClientEvent('0R:House:EnterHouse', source, checkAuth, houseId)
end)

Resmon.Lib.Callback.Register('0R:House:UpdateIPLColorGarage', function(source, cb, data)
    local houseid = GetHouseIdFromHCode(data.hcode)
    Config.Houses[houseid].garagecolor = data.ipl 
    MySQL.update('UPDATE 0r_houses SET garagecolor = ? WHERE hcode = ?', {data.ipl, data.hcode})
    TriggerClientEvent('0R:House:UpdateIPLColorGarage', -1, houseid, data.ipl)
    -- local CacheData = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/caches.json"))
    
    -- for k,v in pairs(CacheData) do
    --     if v.House == Config.Houses[houseid].hcode then
    --         local inHousePlayerSrc = Resmon.Lib.GetPlayerByIdentifier(v.Identifier)
    --         if inHousePlayerSrc ~= nil then
    --             TriggerClientEvent('UpdateHouseTheme:House', inHousePlayerSrc, houseid)
    --         end
    --     end
    -- end
    cb(true)
end)

Resmon.Lib.Callback.Register('0R:Houses:Server:CreateNewRealEstate', function(source, cb, data, areas, arman)
    local rcode = 'R'..Resmon.Lib.A11566D()
    local Zones = json.decode(LoadResourceFile(GetCurrentResourceName(), "data/zones.json"))
    local access2 = nil 
    if data.access ~= 'none' then
        data.access = arman 
        access2 = json.encode(arman)
    else
        data.access = nil
        access2 = nil
    end

    for area, value in pairs(areas) do
        Zones[area].Using = rcode
    end
    
    local realestate = {
        id = #Config.RealEstates+1,
        rcode = rcode,
        name = data.rname,
        money = tonumber(data.rmoney),
        responsible = areas,
        job = data.rjob,
        access = data.access,
        moneylogs = {},
        recentsales = {}
    }

    MySQL.insert('INSERT INTO 0r_realestate (rcode, name, job, money, responsible, access, recentsales, moneylogs) VALUES (?, ?, ?, ?, ?, ?, ?, ?)', {
        realestate.rcode,
        realestate.name,
        realestate.job,
        realestate.money,
        json.encode(realestate.responsible),
        access2,
        '[]',
        '[]'
    }, function()
        Config.RealEstates[#Config.RealEstates+1] = realestate
        SaveResourceFile(GetCurrentResourceName(), "data/zones.json", json.encode(Zones), -1)
        TriggerClientEvent('0R:Houses:Client:CreatedNewRealEstate', -1, realestate, Zones)
        cb("createdNewRealEstate")
    end)
end)

function AddFurniture(houseid)
    Config.Houses[houseid].furnitures["allah"] = {
        item = "apa_heist_apart2_door",
        placed = true,
        rotation = {
            y = -0.0,
            z = 95.5068130493164,
            x = 0.0
        },
        coord = {
            y = -677.1138916015625,
            z = 265.56268310546877,
            w = 95.5068130493164,
            x = -12.30473709106445
        }
    }


    MySQL.update('UPDATE 0r_houses SET furnitures = ? WHERE hcode = ?', {json.encode(Config.Houses[houseid].furnitures), Config.Houses[houseid].hcode})
    TriggerClientEvent('0R:House:RegisterNewFurniture', -1, "DoorNot", houseid, {
        item = "apa_heist_apart2_door",
        placed = true,
        rotation = {
            y = -0.0,
            z = 95.5068130493164,
            x = 0.0
        },

        coord = {
            y = -677.1138916015625,
            z = 265.56268310546877,
            w = 95.5068130493164,
            x = -12.30473709106445
        }
    })
end

addMoneyRealEst = function(real, money)
    local realData = GetRealEstateFromRCode(real) 
    Config.RealEstates[realData].money = Config.RealEstates[realData].money + money 
    MySQL.update('UPDATE 0r_realestate SET money = ? WHERE rcode = ?', {Config.RealEstates[realData].money, real})
    TriggerClientEvent('0R:House:Update:RealMoney', -1, realData, money)
end

Resmon.Lib.Callback.Register('0R:Houses:BuyOrRentHouse', function(source, cb, data)
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source) 
    local houseid = GetHouseIdFromHCode(data.hcode)
    local playerMoney = xPlayer[data.payment]

    if Config.UseCustomBankScript then
        playerMoney = Config.CustomBank.getMoney(source, 'bank')
    end
    
    local houseData = Config.Houses[houseid]
    local houseTheme = Config.HouseThemes[houseData.main]
    local ipl = 'noipl'
    local houseG = GetGarageByName(houseData.garageth)

    local getPlayerHouses = GetPlayerHouses(source, 'satilik')

    if data.kiraorbuy ~= 'buyAll' then
        getPlayerHouses = GetPlayerHouses(source, 'kiralik')
    end

    if data.kiraorbuy == 'buyAll' then
        if #getPlayerHouses >= Config.HousePurchaseLimit then
            return cb('limitDolu')
        end
    else
        if #getPlayerHouses >= Config.HouseRentLimit then
            return cb('limitDolu')
        end
    end

    if data.evIPL ~= nil then
        ipl = data.evIPL
    end

    if houseData.main ~= 'noselected' and Config.HouseThemes[houseData.main].IPLS ~= nil  then
        if houseTheme ~= nil then
            if data.evIPL ~= nil then
                ipl = data.evIPL
            else
                local rndm = math.random(1, #Config.HouseThemes[houseData.main].IPLS - 1)
                ipl = Config.HouseThemes[houseData.main].IPLS[rndm].ipl
            end
        end
    end

    local count = 1 
    
    if data.sparekey then
        count = 2
    end

    if data.kiraorbuy == 'buyAll' then
        data.salePrice = tonumber(data.salePrice)
        if houseData.owner ~= nil then
            return cb("full")
        end
        if playerMoney >= data.salePrice then
            if not Config.UseCustomBankScript then
                xPlayer.RemoveMoney(data.payment, data.salePrice)
                if data.varmi ~= nil and tonumber(data.varmi) ~= 0 then
                    addMoneyRealEst(Config.RealEstates[tonumber(data.varmi)].rcode, data.salePrice)
                end
            else
                Config.CustomBank.removeMoney(source, data.payment, data.salePrice)
            end
            if houseTheme ~= nil then
                if next(houseTheme.DefaultFurnitures) ~= nil and houseTheme.DefaultFurnitures ~= nil then
                    Config.Houses[houseid].furnitures = houseTheme.DefaultFurnitures 
                end
            else
                Config.Houses[houseid].furnitures = {}
            end

            if data.furnitures == true then
                data.furnitures = 1
            elseif data.furnitures == false then
                if houseData.main == 'GarageHouse' then
                    AddFurniture(houseid)
                end
                data.furnitures = 0
            end

            MySQL.update('UPDATE 0r_houses SET owner = ?, oname = ?, furnitures = ?, furnished = ?, ipl = ?, vehicles = ? WHERE hcode = ?', {xPlayer.identifier, xPlayer.name, json.encode(Config.Houses[houseid].furnitures), data.furnitures, ipl, json.encode(Config.Houses[houseid].vehicles), data.hcode}, function()
            end)

            Config.Houses[houseid].owner = xPlayer.identifier 
            Config.Houses[houseid].oname = xPlayer.name
            Config.Houses[houseid].blipcolor = 2
            Config.Houses[houseid].ipl = ipl
            Config.Houses[houseid].furnished = data.furnitures
            Config.Houses[houseid].vehicles = houseG.GarageParkCoords
            TriggerClientEvent('Update:HouseData', -1, houseid, Config.Houses[houseid])
            GivePlayerHouseKey(source, data.hcode, count, data.kiraorbuy)
            if data.varmi ~= 0 then
                AddRecentSale(xPlayer, tonumber(data.varmi), data.salePrice, houseData.name)
            end
            cb("success")
        else
            cb("notEnoughMoney")
        end
    else
        local giveaccessrent = false
        if Config.Houses[houseid].owner ~= xPlayer.identifier and Config.Houses[houseid].rentable == 1 then
            if Config.RentalControlSystem then
                local evSahibiSource = Resmon.Lib.GetPlayerByIdentifier(Config.Houses[houseid].owner)
                local evSahibi = Resmon.Lib.GetPlayerFromSource(evSahibiSource)
                if evSahibi then
                    local evSahibiCoords = evSahibi.coords
                    local playerCoords = xPlayer.coords
                    if #(evSahibiCoords - playerCoords) <= 5.0 then
                        giveaccessrent = true
                    end
                end

                if not giveaccessrent then
                    return cb('evSahibiYok')
                end
            end

            data.rentPrice = tonumber(data.rentPrice)
            data.day = tonumber(data.day)
            if playerMoney >= data.rentPrice then
                if not Config.UseCustomBankScript then
                    xPlayer.RemoveMoney(data.payment, data.rentPrice)
                else
                    Config.CustomBank.removeMoney(source, data.payment, data.rentPrice)
                end
                local currentDate = os.date("*t") 
                local rentalDays = tonumber(data.day) 
        
                local endRentalDate = os.time({
                    year = currentDate.year,
                    month = currentDate.month,
                    day = currentDate.day + rentalDays,
                    hour = currentDate.hour,
                    min = currentDate.min,
                    sec = currentDate.sec
                })
        
                local rentDate = os.date("%Y-%m-%d", os.time(currentDate))
                local dueDate = os.date("%Y-%m-%d", endRentalDate)
                
                MySQL.update('UPDATE 0r_houses SET tenant = ?, date = ?, duedate = ?, rentable = ?, payamount = ? WHERE hcode = ?', {xPlayer.identifier, rentDate, dueDate, 3, data.rentPrice, data.hcode}, function()
                    Config.Houses[houseid].tenant = xPlayer.identifier 
                    Config.Houses[houseid].tenantName = xPlayer.name 
                    Config.Houses[houseid].date = rentDate
                    Config.Houses[houseid].duedate = dueDate
                    Config.Houses[houseid].rentable = 3
                    TriggerClientEvent('0R:Houses:Client:SetHouseNewTenant', -1, xPlayer.identifier, houseid, rentDate, dueDate, 3 ,xPlayer.name)
                    GivePlayerHouseKey(source, data.hcode, count, data.kiraorbuy)
                    cb("successRented")
                end)
            else
                cb("canNotRent")
            end
        else
            cb("notSame")
        end
    end
end)

function GivePlayerHouseKey(source, hcode, count, typev)
    if not count then count = 1 end
    local house = GetHouseIdFromHCode(hcode) 
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
    local houseData = Config.Houses[house]
    local givedCard = false
    if Config.MetaDataSystem then
        local MetaData = {HouseId = house, hCode = hcode, HouseName = houseData.name, Address = houseData.address}
        if Inventory.ox then
            local metadata = {HouseId = house, hCode = hcode, description = string.format(Lang.itemDesc, houseData.name, houseData.address)}
            exports.ox_inventory:AddItem(xPlayer.source, Config.HouseKeyItemName, count, metadata)
            givedCard = true
        elseif Inventory.bp then
            exports['bp_inventory']:AddItem(xPlayer.source, Config.HouseKeyItemName, count, MetaData)
        elseif Inventory.qb or Inventory.lj or Inventory.ps or Inventory.LSInventory or Inventory.pa or Inventory.tgiann then
            xPlayer.AddItem(Config.HouseKeyItemName, count, nil, MetaData)
            givedCard = true
        elseif Inventory.origen then
            exports['origen_inventory']:AddItem(xPlayer.source, Config.HouseKeyItemName, count, nil, MetaData)
        elseif Inventory.qs then
            exports['qs-inventory']:AddItem(xPlayer.source, Config.HouseKeyItemName, count, nil, MetaData)
            givedCard = true
        elseif Inventory.codem then
            exports["codem-inventory"]:AddItem(xPlayer.source, Config.HouseKeyItemName, count, nil, MetaData)
            givedCard = true
        elseif Inventory.core then
            local inventory = inventory or 'content-' ..  xPlayer.identifier
            exports['core_inventory']:addItem(inventory, Config.HouseKeyItemName, count, MetaData)
            givedCard = true
        end
    else
        local foundKey = Config.Houses[house].hkeys[xPlayer.identifier]
        if not foundKey then
            Config.Houses[house].hkeys[xPlayer.identifier] = {identifier = xPlayer.identifier, type = typev, name = xPlayer.name}
            MySQL.update('UPDATE 0r_houses SET hkeys = ? WHERE hcode = ?', {json.encode(Config.Houses[house].hkeys), hcode})
            TriggerClientEvent('0R:Houses:Client:UpdateHouseKeys', source, house, xPlayer.identifier, typev, xPlayer.name)
        else
            TriggerClientEvent('0R:Lib:Notify', xPlayer.source, {title = Lang.error, text = Lang.alreadyHave, type = 'error'})
        end 
    end

    if givedCard then 
        TriggerClientEvent('0R:Lib:Notify', source, {title = Lang.successfull, text = Lang.givedkeys, type = 'success'})
    end

    return givedCard
end

GetRealEstateZones = function(rcode)
    local zones = {}

    for k,v in pairs(ZoneAll) do
        if v.Using == rcode then
            zones[k] = true
        end
    end

    return zones
end

function OxInventoryStash()
    if not Inventory.ox then return end
    local ox_inventory = exports.ox_inventory
    for k,v in pairs(Config.Houses) do
        if v.coords.stashes ~= nil then
            for q,s in pairs(v.coords.stashes) do
                local StashCode = v.hcode..'_'..q
                if Config.StashesNeverClear then
                    StashCode = k..'_'..q
                end
                ox_inventory:RegisterStash(StashCode, v.name.. ' | '..q, 100, tonumber(s.stashWeight)*1000, nil)
            end
        end
    end
end

RegisterNetEvent('0R:HouseOxStashLoad', OxInventoryStash)

Resmon.Lib.Callback.Register('0R:Houses:UpdateHouseData', function(source, cb, data)
    local houseid = GetHouseIdFromHCode(data.hcode) 
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
    local xPlayerBank = xPlayer.bank
    if Config.UseCustomBankScript then
        xPlayerBank = Config.CustomBank.getMoney(source, 'bank')
    end
    if data.type == 'stash' then
        if xPlayerBank >= tonumber(data.money) then
            if not Config.UseCustomBankScript then
                xPlayer.RemoveMoney('bank', tonumber(data.money))
            else
                Config.CustomBank.removeMoney(source, 'bank', tonumber(data.money))
            end
            for k,v in pairs(Config.Houses[houseid].coords.stashes) do
                v.stashWeight = tonumber(data.value)
            end
            MySQL.update('UPDATE 0r_houses SET coords = ? WHERE hcode = ?', {json.encode(Config.Houses[houseid].coords), data.hcode})
            TriggerClientEvent('0R:Houses:UpdateStashWeights', -1, houseid, tonumber(data.value))
            OxInventoryStash()
            cb(true)
        else
            cb(false)
        end
    else
        Config.Houses[houseid][data.type] = data.value
        MySQL.update('UPDATE 0r_houses SET '..data.type..' = ? WHERE hcode = ?', {data.value, data.hcode})
        TriggerClientEvent('0R:Houses:Client:UpdateData', -1, houseid, data.type, data.value)
        cb(true)
    end
end)

GetPlayerHouses = function(source, tv)
    local pData = Resmon.Lib.GetPlayerFromSource(source)
    local playerHouses = {}
    for k,v in pairs(Config.Houses) do
        if tv == 'satilik' then
            if v.owner == pData.identifier then
                playerHouses[#playerHouses+1] = {HouseName = v.name, HousePrice = v.price, DiscountValue = v.discount, Tenant = v.tenant}
            end
        else
            if v.tenant == pData.identifier then
                playerHouses[#playerHouses+1] = {HouseName = v.name, HousePrice = v.price, DiscountValue = v.discount, Tenant = v.tenant}
            end
        end
    end

    return playerHouses
end

GetPlayerHousesByCid = function(source)
    local playerHouses = {}
    for k,v in pairs(Config.Houses) do
        if v.owner == source then
            playerHouses[#playerHouses+1] = {HouseName = v.name, HousePrice = v.price, DiscountValue = v.discount, Tenant = v.tenant, coords = vec3(v.coords.doors[1].coord.x, v.coords.doors[1].coord.y, v.coords.doors[1].coord.z)}
        end
    end

    return playerHouses
end

exports('GetPlayerHouses', GetPlayerHouses)
exports('GetPlayerHousesByCitizenId', GetPlayerHousesByCid)

Resmon.Lib.Callback.Register('0R:Houses:CheckPlayerMoney', function(source, cb, money)
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source) 
    local xPlayerBank = xPlayer.bank
    if Config.UseCustomBankScript then
        xPlayerBank = Config.CustomBank.getMoney(source, 'bank')
    end

    if xPlayerBank >= money then
        cb(true)
    else
        cb(false)
    end
end)

Resmon.Lib.Callback.Register('0R:Houses:Server:RemoveArea' , function(source, cb, data)
    local id = GetRealEstateFromRCode(data.rcode) 
    local real = Config.RealEstates[id]
    local found = nil

    if ZoneAll[data.name].Using == real.rcode then
        found = 'yeah'
        ZoneAll[data.name].Using = false 
    else
        if ZoneAll[data.name].Using == false then
            ZoneAll[data.name].Using = real.rcode 
            found = 'buhar'
        else
            found = 'notFound'
        end
    end

    if found == 'yeah' then
        ZoneAll[data.name].Using = false
        cb("removed")
    else
        ZoneAll[data.name].Using = real.rcode
        cb("added")
    end

    local zunes = GetRealEstateZones(data.rcode)
    Config.RealEstates[id].responsible = zunes
    MySQL.update('UPDATE 0r_realestate SET responsible = ? WHERE rcode = ? ', {json.encode(zunes), data.rcode})
    SaveResourceFile(GetCurrentResourceName(), "data/zones.json", json.encode(ZoneAll), -1)
    TriggerClientEvent('0R:Houses:Client:UpdateZone', -1, ZoneAll, data.name)
    TriggerClientEvent('0R:Houses:Client:UpdateRealEstateData2', -1, id, 'responsible', zunes)
end)

-- RegisterCommand('setra', function(source, args) SetPlayerRoutingBucket(source, 0)  end)

Resmon.Lib.Callback.Register('0R:Houses:Server:EditNewRealEstate', function(source, cb, data, access)
    local dataid = GetRealEstateFromRCode(data.rcode)
    Config.RealEstates[dataid].money = tonumber(data.money)
    Config.RealEstates[dataid].name = data.name
    Config.RealEstates[dataid].job = data.job

    if data.access ~= nil then
        data.access = access
    end

    Config.RealEstates[dataid].access = data.access

    MySQL.update('UPDATE 0r_realestate SET name = ?, money = ?, job = ?, access = ? WHERE rcode = ?', {data.name, tonumber(data.money), data.job, json.encode(data.access), data.rcode}, function()
        TriggerClientEvent('0R:Houses:Client:UpdateRealEstateData', -1, dataid, data)
        cb(true)
    end)
end)

GetRealEstateFromRCode = function(rcode)
    local rcodeV = nil 

    for k,v in pairs(Config.RealEstates) do
        if v.rcode == rcode then
            rcodeV = k
        end
    end

    return rcodeV
end


RegisterCommand('setallblips', function()
    for k,v in pairs(Config.Houses) do
        v.blipcolor = 1
        MySQL.update('UPDATE 0r_houses SET blipcolor = ? WHERE hcode = ?', {1, v.hcode})
    end
end)

Resmon.Lib.Callback.Register('0R:Houses:Server:UpdateHouseTheme', function(source, cb, data)
    local SelectedHouse = GetHouseIdFromHCode(data.hcode)
    local GetThemeData = GetThemeByName(data.newtheme)
    Config.Houses[SelectedHouse].main = data.newtheme
    Config.Houses[SelectedHouse].coords.stashes = GetThemeData.stashes
    Config.Houses[SelectedHouse].coords.wardrobes = GetThemeData.wardrobes
    MySQL.update('UPDATE 0r_houses SET main = ?, coords = ? WHERE hcode = ?', {data.newtheme, json.encode(Config.Houses[SelectedHouse].coords), data.hcode}, function()
        TriggerClientEvent('0R:Houses:Client:UpdateData', -1, SelectedHouse, 'main', data.newtheme)
        TriggerClientEvent('0R:Houses:Client:UpdateData', -1, SelectedHouse, 'coords', Config.Houses[SelectedHouse].coords)
        cb(true)
    end)
end)

AddMoneylog = function(source, real, type, money)
    local realID = GetRealEstateFromRCode(real)
    Config.RealEstates[realID].moneylogs[#Config.RealEstates[realID].moneylogs+1] = {
        type =  type,
        money = money,
    }
    MySQL.update('UPDATE 0r_realestate SET moneylogs = ? WHERE rcode = ?', {json.encode(Config.RealEstates[realID].moneylogs), real})
    TriggerClientEvent('0R:House:Client:AddMoneyLog', source, realID, {
        type =  type,
        money = money,
    }, Config.RealEstates[realID].money)
end

Resmon.Lib.Callback.Register('0R:House:UpdateRealMoney', function(source, cb, typae, money, id)
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
    local realData = Config.RealEstates[id]
    local process = false
    local xPlayerBank = xPlayer.bank
    if Config.UseCustomBankScript then
        Config.CustomBank.getMoney(source, 'bank')
    end
    local cbtype = nil

    if typae ==  'withdraw' then
        if Config.RealEstates[id].money >= money then
            if not Config.UseCustomBankScript then
                xPlayer.GiveAccountMoney('bank', money)
            else
                Config.CustomBank.addMoney(source, 'bank', money)
            end

            Config.RealEstates[id].money = Config.RealEstates[id].money - money
            cbtype = 'withdrawsucc'
            process = true
        else
            cbtype = 'withdrawerror'
        end
    else
        if xPlayerBank >= money then
            if not Config.UseCustomBankScript then
                xPlayer.RemoveMoney('bank', money)
            else
                Config.CustomBank.removeMoney(source, 'bank', money)
            end
            Config.RealEstates[id].money = Config.RealEstates[id].money + money
            cbtype = 'depositsuccess'
            process = true
        else
            cbtype = 'depositerror'
        end
    end

    if process then
        MySQL.update('UPDATE 0r_realestate SET money = ? WHERE rcode = ?', {Config.RealEstates[id].money, realData.rcode})
        AddMoneylog(source, realData.rcode, typae, money)
        cb(cbtype)
    end
end)

Resmon.Lib.Callback.Register('0R:House:Update:RealData', function(source, cb, data, typex)
    local src = source
    local dataid = GetRealEstateFromRCode(data.rcode)
    if typex ~= 'owner' then
        Config.RealEstates[dataid][typex] = data.name
        MySQL.update('UPDATE 0r_realestate SET '..typex..' = ? WHERE rcode = ?', {data.name, data.rcode})
    else
        local xPlayer = Resmon.Lib.GetPlayerFromSource(src)
        local xTarget = Resmon.Lib.GetPlayerFromSource(tonumber(data.name))
        Resmon.Lib.SetPlayerJob(xPlayer.identifier, 'unemployed', 0)
        Resmon.Lib.SetPlayerJob(xTarget.identifier, Config.RealEstates[dataid].job, Config.RealEstateBossLevel)
    end

    cb(true)
end)


GetThemeByName = function(theme)
    return Config.HouseThemes[theme]
end

Resmon.Lib.Callback.Register('0R:Houses:Client:ResetFurnitures', function(source, cb, data)
    local SelectedHouse = GetHouseIdFromHCode(data.hcode)

    if #Config.Houses[SelectedHouse].furnitures == 0 then
        return cb(false)
    end

    Config.Houses[SelectedHouse].furnitures = {}
    MySQL.update('UPDATE 0r_houses SET furnitures = ? WHERE hcode = ?', {{}, data.hcode}, function()
        TriggerClientEvent('0R:Houses:Client:UpdateData', -1, SelectedHouse, 'furnitures', {})
        cb(true)
    end)
end)

Resmon.Lib.Callback.Register('0R:Houses:Client:HouseSettings', function(source, cb, data, newCoords)
    local SelectedHouse = GetHouseIdFromHCode(data.hcode)

    Config.Houses[SelectedHouse].name = data.name 
    Config.Houses[SelectedHouse].discount = data.discount 
    Config.Houses[SelectedHouse].price = data.price 

    local Doors = newCoords.doors 
    local Stashes = newCoords.stash
    local wardrobes = newCoords.wardrobe

    if Config.Houses[SelectedHouse].main == 'noselected' then
        if next(Doors) ~= nil then
            SaveCoordSetting(SelectedHouse, 'doors', Doors)
        end
        
        if next(Stashes) ~= nil then
            SaveCoordSetting(SelectedHouse, 'stashes', Stashes)
        end
     
        if next(wardrobes) ~= nil then
            SaveCoordSetting(SelectedHouse, 'wardrobes', wardrobes)
        end
    end

    MySQL.update('UPDATE 0r_houses SET name = ?, discount = ?, price = ? WHERE hcode = ?', {data.name, data.discount, data.price, data.hcode}, function()
        TriggerClientEvent('0R:Houses:Client:UpdateData', -1, SelectedHouse, 'name', data.name)
        TriggerClientEvent('0R:Houses:Client:UpdateData', -1, SelectedHouse, 'discount', data.discount)
        TriggerClientEvent('0R:Houses:Client:UpdateData', -1, SelectedHouse, 'price', data.price)
        cb(true)
    end)
end)

AddRecentSale = function(buyer, realestate, houseprice, housename)
    local real = Config.RealEstates[realestate]
    if real == nil then return end
    local rsale = {
        playername = buyer.name,
        housename = housename,
        houseprice = houseprice,
        identifier = buyer.identifier
    }

    Config.RealEstates[realestate].recentsales[#real.recentsales+1] = rsale
    MySQL.update('UPDATE 0r_realestate SET recentsales = ? WHERE rcode = ?', {json.encode(Config.RealEstates[realestate].recentsales), real.rcode}, function()
        TriggerClientEvent('0R:Houses:Client:UpdateRecentSale', -1, realestate, rsale)
    end)
end

SaveCoordSetting = function(SelectedHouse, type, data)
    Config.Houses[SelectedHouse].coords[type] = data
    local coordData = MySQL.query.await('SELECT * FROM 0r_houses WHERE hcode = ?', {Config.Houses[SelectedHouse].hcode})
    coordData[1].coords = json.decode(coordData[1].coords)

    for q,s in pairs(data) do
        if type == 'doors' then
            s.hash = tonumber(s.hash)
            s.coord = {x = s.coord.x, y = s.coord.y, z = s.coord.z}
        else
            s = {x = s.x, y = s.y, z = s.z}
        end
        coordData[1].coords[type][q] = s
    end

    Config.Houses[SelectedHouse].coords = coordData[1].coords
    MySQL.update('UPDATE 0r_houses SET coords = ? WHERE hcode = ?', {json.encode(Config.Houses[SelectedHouse].coords), Config.Houses[SelectedHouse].hcode}, function()
        TriggerClientEvent('0R:Houses:Client:UpdateData', -1, SelectedHouse, 'coords', coordData[1].coords)
    end)
end

Resmon.Lib.Callback.Register('0R:Houses:Server:DeleteHouse', function(source, cb, data)
    for k,v in pairs(data) do
        if v ~= false then
            local SelectedHouse = GetHouseIdFromHCode(data.hcode)
            MySQL.query('DELETE FROM 0r_houses WHERE hcode = ?', {data.hcode}, function()
                table.remove(Config.Houses, SelectedHouse)
                TriggerClientEvent('0R:Houses:Client:DeleteHouse', -1, SelectedHouse)
                cb(true)
            end)
        end
    end
end)

Resmon.Lib.Callback.Register('0R:Houses:Client:GetActivePlayers', function(source, cb, data)
    local AllPlayers = Resmon.Lib.AllPlayers()
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
    local Players = {}

    for k,v in pairs(AllPlayers) do
        local vPlayer = Resmon.Lib.GetPlayerFromSource(v)
        -- if vPlayer.identifier ~= xPlayer.identifier then
            if #(xPlayer.coords - vPlayer.coords) <= 10.0 then
                table.insert(Players, {playerName = vPlayer.name, near = true, identifier = vPlayer.identifier, source = vPlayer.source, jobName = vPlayer.job.name})
            else
                table.insert(Players, {playerName = vPlayer.name, near = false, identifier = vPlayer.identifier, source = vPlayer.source, jobName = vPlayer.job.name})
            end
        -- end
    end
    
    cb(Players)
end)

Resmon.Lib.Callback.Register('0R:House:BuyAlarm', function(source, cb, hcode)
    local house = GetHouseIdFromHCode(hcode)
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
    local xPlayerBank = xPlayer.bank
    if Config.UseCustomBankScript then
        xPlayerBank = Config.CustomBank.getMoney(source, 'bank')
    end
    if xPlayerBank >= Config.Features.AlarmSystem then
        Config.Houses[house].alarmsystem = 1
        MySQL.update('UPDATE 0r_houses SET alarmsystem = ? WHERE hcode = ?', {1, hcode})
        TriggerClientEvent('0R:Houses:Client:UpdateData', -1, house, 'alarmsystem', 1)
        if not Config.UseCustomBankScript then
            xPlayer.RemoveMoney('bank', Config.Features.AlarmSystem)
        else
            Config.CustomBank.removeMoney(source, 'bank', Config.Features.AlarmSystem)
        end
        cb(true)
    else
        cb(false)
    end
end)

if Config.MetaDataSystem then
    if Inventory.qb or Inventory.lj or Inventory.ps or Inventory.pa or Inventory.tgiann or Inventory.bp then
        Resmon.Lib.RegisterUsableItem(Config.HouseKeyItemName, function(source, item)
            local Player = Resmon.Lib.GetPlayerFromSource(source)
            if Player then
                local kibV = {hCode = item.info.hCode} 
                TriggerClientEvent('0R:Houses:Client:OpenHouseDoor', source, kibV)
            end
        end)
    elseif Inventory.origen then
        exports.origen_inventory:CreateUseableItem(Config.HouseKeyItemName, function(source, item)
            local Player = Resmon.Lib.GetPlayerFromSource(source)
            if Player then
                local kibV = {hCode = item.info.hCode} 
                TriggerClientEvent('0R:Houses:Client:OpenHouseDoor', source, kibV)
            end
        end)
    elseif Inventory.qs then
        exports['qs-inventory']:CreateUsableItem(Config.HouseKeyItemName, function(source, item)
            local Player = Resmon.Lib.GetPlayerFromSource(source)
            if Player then
                local kibV = {hCode = item.info.hCode} 
                TriggerClientEvent('0R:Houses:Client:OpenHouseDoor', source, kibV)
            end
        end)
    elseif Inventory.core then
        Resmon.Lib.RegisterUsableItem(Config.HouseKeyItemName, function(source, item)
            local Player = Resmon.Lib.GetPlayerFromSource(source)
            if Player then
                local kibV = {hCode = item.info.hCode} 
                TriggerClientEvent('0R:Houses:Client:OpenHouseDoor', source, kibV)
            end
        end)
    elseif Inventory.codem then
        Resmon.Lib.RegisterUsableItem(Config.HouseKeyItemName, function(source, item, itemData)
            local Player = Resmon.Lib.GetPlayerFromSource(source)
            if Player then
                local usedItem = item or itemData
                if usedItem and usedItem.info and usedItem.info.hCode then
                    local kibV = { hCode = usedItem.info.hCode }
                    TriggerClientEvent('0R:Houses:Client:OpenHouseDoor', source, kibV)
                end
            end
        end)
        
    elseif Inventory.LSInventory then
        Resmon.Lib.RegisterUsableItem(Config.HouseKeyItemName, function(source, item)
            local Player = Resmon.Lib.GetPlayerFromSource(source)
            if Player then
                local kibV = {HouseCode = item.info.hCode} 
                TriggerClientEvent('0R:Houses:Client:OpenHouseDoor', source, kibV)
            end
        end)
    end
end

RegisterCommand('hupdate', function(source, args)
    local check = CheckPerm(source)
    if not check then return end

    if args[1] ~= nil and args[2] ~= nil then
        local themeID = args[1]
        local themeWeight = tonumber(args[2])

        for k,v in pairs(Config.Houses) do
            if v.main == themeID then
                for q,s in pairs(v.coords.stashes) do
                    s.stashWeight = themeWeight
                    if GetResourceState('ox_inventory') ~= 'missing' then
                        OxInventoryStash()
                    end
                    MySQL.update('UPDATE 0r_houses SET coords = ? WHERE hcode = ?', {json.encode(v.coords), v.hcode})
                    TriggerClientEvent('House:NewStashWeight', -1, k, themeWeight)
                end
            end
        end
    end
end)

Resmon.Lib.Callback.Register('0R:House:NewHouseKey', function(source, cb, data)
    if not data.type then data.type = 'copy' end
    local house = GetHouseIdFromHCode(data.hcode)
    local xPlayer = Resmon.Lib.GetPlayerFromSource(source)
    local xPlayerBank = xPlayer.bank
    if Config.UseCustomBankScript then
        xPlayerBank = Config.CustomBank.getMoney(source, 'bank')
    end
    if data.type == 'copy' then
        if xPlayerBank >= Config.HouseKeyCopyPrice then
            if not Config.UseCustomBankScript then
                xPlayer.RemoveMoney('bank', Config.HouseKeyCopyPrice)
            else
                Config.CustomBank.removeMoney(source, 'bank', Config.HouseKeyCopyPrice)
            end
            GivePlayerHouseKey(source, data.hcode, 1, false)
        else
            cb(false)
        end
    else
        if xPlayerBank >= Config.HouseKeyChangePrice then
            if not Config.UseCustomBankScript then
                xPlayer.RemoveMoney('bank', Config.HouseKeyChangePrice)
            else
                Config.CustomBank.removeMoney(source, 'bank', Config.HouseKeyChangePrice)
            end
            local newHouseCode = Resmon.Lib.A11566D()
            MySQL.update('UPDATE 0r_houses SET hcode = ? WHERE hcode = ?', {newHouseCode, data.hcode})
            Config.Houses[house].hcode = newHouseCode
            TriggerClientEvent('0R:House:UpdateHouseKey', -1, house, newHouseCode)
            GivePlayerHouseKey(source, newHouseCode, 1, false)
        else
            cb(false)
        end
    end
end)

Resmon.Lib.Callback.Register('0R:Houses:Server:UpdateHouseOwner', function(source, cb, data)
    local House = GetHouseIdFromHCode(data.hcode)
    local NewOwnerSource = tonumber(data.source)
    local NewOwner = Resmon.Lib.GetPlayerFromSource(NewOwnerSource)
    local HouseData = Config.Houses[House]

    if data.type == 'houseHost' or data.type == 'transfer' then
        MySQL.update('UPDATE 0r_houses SET owner = ?, oname = ? WHERE hcode = ?', {NewOwner.identifier, NewOwner.name, Config.Houses[House].hcode}, function()
            Config.Houses[House].owner = NewOwner.identifier 
            Config.Houses[House].oname = NewOwner.name
            TriggerClientEvent('0R:Houses:Client:UpdateData', -1, House, 'owner', NewOwner.identifier)
            TriggerClientEvent('0R:Houses:Client:UpdateData', -1, House, 'oname', NewOwner.name)
            TriggerClientEvent('0R:Lib:Notify', NewOwnerSource, {title = Lang.successfull, text = string.format(Lang.transferet, HouseData.name), type = 'success'})
            cb(NewOwner.name)
        end)
    else
        if HouseData.owner ~= NewOwner.identifier then
            MySQL.update('UPDATE 0r_houses SET tenant = ? WHERE hcode = ?', {NewOwner.identifier, Config.Houses[House].hcode}, function()
                Config.Houses[House].owner = NewOwner.identifier 
                Config.Houses[House].oname = NewOwner.name
                TriggerClientEvent('0R:Houses:Client:UpdateData', -1, House, 'tenant', NewOwner.identifier)
                cb(NewOwner.name)
            end)
        else
            cb(false)
        end
    end
end)