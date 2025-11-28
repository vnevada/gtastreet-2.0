Config = {}

Config.TriggerSecurity = 'fiveguard'

-- reminder: update this config file if you add new mechanic garages or allowed jobs
-- gtastreet-2.0\[vehicle-core]\vehicleGarage\config.lua

Config.Mechanic = {
    ['benny'] = {
        Name = 'Benny\'s Garage',
        GarageCoords = vec4(-187.92, -1335.21, 31.31, 93.90),
        SpawnCoords = vec4(-182.50, -1334.00, 31.30, 359.86),
    },
    ['tuner'] = {
        Name = 'Tuner\'s Garage',
        GarageCoords = vec4(864.74, -2022.31, 30.28, 261.87),
        SpawnCoords = vec4(859.92, -2016.20, 30.13, 350.63),
    },
    ['hayes'] = {
        Name = 'Hayes Auto',
        GarageCoords = vec4(1131.60, -792.03, 57.60, 267.70),
        SpawnCoords = vec4(1121.25, -791.36, 57.74, 352.82),
    },
    ['gruppe6'] = {
        Name = 'Gruppe Sechs',
        GarageCoords = vec4(-670.21, -732.35, 27.51, 28.95),
        SpawnCoords = vec4(-671.99, -738.29, 27.68, 87.83),
    },
}

Config.AllowedJob = {
    ['gruppe6'] = {
        gruppe6 = true,
    }
}