config = {}



config.imagesHost = "./images/" 



config.shops = { 
    ['convenienceshop'] = {
        ['name'] = 'Shop',
        ['coords'] = {
            { ['blip'] = vector3(25.75, -1345.5, 29.5), ['identity'] = "247" },
            { ['blip'] = vector3(-48.42, -1757.87, 29.43), ['identity'] = "ltd" },
            { ['blip'] = vector3(-707.42, -914.59, 19.22), ['identity'] = "ltd" },
            { ['blip'] = vector3(-1222.27, -906.59, 12.33), ['identity'] = "licor" },
            { ['blip'] = vector3(-1487.7, -378.6, 40.17), ['identity'] = "licor" },
            { ['blip'] = vector3(1163.61, -323.94, 69.21), ['identity'] = "ltd" },
            { ['blip'] = vector3(374.21, 327.8, 103.57), ['identity'] = "247" },
            { ['blip'] = vector3(2555.58, 382.11, 108.63), ['identity'] = "247" },
            { ['blip'] = vector3(-2967.83, 391.63, 15.05), ['identity'] = "licor" },
            { ['blip'] = vector3(-3041.04, 585.14, 7.91), ['identity'] = "247" },
            { ['blip'] = vector3(1135.67, -982.97, 46.42), ['identity'] = "247" },
            { ['blip'] = vector3(-3243.91, 1001.32, 12.84), ['identity'] = "247" },
            { ['blip'] = vector3(548.13, 2669.47, 42.16), ['identity'] = "247" },
            { ['blip'] = vector3(1165.35, 2709.39, 38.16), ['identity'] = "licor" },
            { ['blip'] = vector3(1960.23, 3742.13, 32.35), ['identity'] = "247" },
            { ['blip'] = vector3(1697.98, 4924.48, 42.07), ['identity'] = "ltd" },
            { ['blip'] = vector3(2677.09, 3281.33, 55.25), ['identity'] = "247" },
            { ['blip'] = vector3(-1820.75, 793.07, 138.12), ['identity'] = "247" },
            { ['blip'] = vector3(1393.61, 3604.98, 34.99), ['identity'] = "licor" },
            { ['blip'] = vector3(1984.61, 3051.93, 47.22), ['identity'] = "licor" },
            { ['blip'] = vector3(1729.77, 6416.24, 35.04), ['identity'] = "247" }
        },
        ['itens'] = {
            { itemIndex = "pao", itemName = "Water", itemPrice = 1000 },        
            { itemIndex = "agua", itemName = "Beer", itemPrice = 1000 },   
            { itemIndex = "radio", itemName = "radio", itemPrice = 1000 },   
        
        }
    },



    ['ammunation'] = {
        ['name'] = 'AMMUNATION',
        ['coords'] = {
            { ['blip'] = vector3(22.65, -1106.97, 29.8), ['identity'] = 'ammu' },
            { ['blip'] = vector3(809.56, -2157.66, 29.62), ['identity'] = 'ammu' },
            { ['blip'] = vector3(1693.71, 3760.54, 34.71), ['identity'] = 'ammu' },
            { ['blip'] = vector3(252.31, -50.68, 69.95), ['identity'] = 'ammu' },
            { ['blip'] = vector3(841.75, -1033.94, 28.2), ['identity'] = 'ammu' },
            { ['blip'] = vector3(-330.19, 6084.47, 31.46), ['identity'] = 'ammu' },
            { ['blip'] = vector3(-661.63, -934.93, 21.83), ['identity'] = 'ammu' },
            { ['blip'] = vector3(-1305.6, -394.94, 36.7), ['identity'] = 'ammu' },
            { ['blip'] = vector3(2567.29, 293.96, 108.74), ['identity'] = 'ammu' },
            { ['blip'] = vector3(-3172.03, 1088.45, 20.84), ['identity'] = 'ammu' },
        },
        ['itens'] = {
            { itemIndex = 'weapon_pistol', itemName = "Pistol", itemPrice = 110000 },
            { itemIndex = 'weapon_snspistol', itemName = "Sns Pistol", itemPrice = 100000 },
            { itemIndex = 'weapon_knife', itemName = "Knife", itemPrice = 90000 },
            { itemIndex = 'weapon_bat', itemName = "Bat", itemPrice = 110000 },
        }
    },


 
}

config.logos = { 
    ['default'] = 'https://cdn.discordapp.com/attachments/830569806683439115/900006022775709736/robs.png',
    ['247'] = 'https://cdn.discordapp.com/attachments/830569806683439115/900006660716777542/247.png', 
    ['ltd'] = 'https://cdn.discordapp.com/attachments/830569806683439115/900006021953638410/ltd.png', 
    ['licor'] = 'https://cdn.discordapp.com/attachments/830569806683439115/900006022775709736/robs.png',
    ['ammu'] = 'https://cdn.discordapp.com/attachments/830569806683439115/900006881332973578/ammo.png',
}

config.lang = {
    PressE = function(x,y,z) DrawText3D(x,y,z+0.2,'~w~Press ~g~[E]~w~ open shop') end,
}


function DrawText3D(x,y,z,text)
	local onScreen,_x,_y = World3dToScreen2d(x,y,z)
	SetTextFont(4)
	SetTextScale(0.35,0.35)
	SetTextColour(255,255,255,100)
	SetTextEntry("STRING")
	SetTextCentre(1)
	AddTextComponentString(text)
	DrawText(_x,_y)
	local factor = (string.len(text)) / 400
	DrawRect(_x,_y+0.0125,0.01+factor,0.03,0,0,0,100)
end