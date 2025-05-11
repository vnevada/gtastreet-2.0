lib.callback.register('ClothingStore:server:UpdatePlayerClothes', function(source, data)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        print(data.hatsAndHelmetsTexture)
        local clothes = {
            components = {
                { component_id = 0,  drawable = 0,  texture = 0 },
                { component_id = 1,  drawable = data.mask,  texture = data.maskTexture },
                { component_id = 2,  drawable = 0,  texture = 0 },
                { component_id = 3,  drawable = data.hands,  texture = data.handsTexture },
                { component_id = 4,  drawable = data.pants,  texture = data.pantsTexture },
                { component_id = 5,  drawable = data.bagsAndParachute,  texture = data.bagsAndParachuteTexture },
                { component_id = 6,  drawable = data.shoes,  texture = data.shoesTexture },
                { component_id = 7,  drawable = data.scarfAndChains,  texture = data.scarfAndChainsTexture },
                { component_id = 8,  drawable = data.shirt,  texture = data.shirtTexture },
                { component_id = 9,  drawable = data.bodyArmor,  texture = data.bodyArmorTexture },
                { component_id = 10, drawable = data.decals,  texture = data.decalsTexture },
                { component_id = 11, drawable = data.jackets,  texture = data.jacketsTexture }
            },
            props = {
                { prop_id = 0, drawable = data.hatsAndHelmets, texture = data.hatsAndHelmetsTexture },
                { prop_id = 1, drawable = data.glasses, texture = data.glassesTexture },
                { prop_id = 2, drawable = data.ear, texture = data.earTexture },
                { prop_id = 6, drawable = data.watches, texture = data.watchesTexture },
                { prop_id = 7, drawable = data.bracelets, texture = data.braceletsTexture }
            },
        }

        MySQL.query.await('UPDATE users SET clothes = ? WHERE identifier = ?', {json.encode(clothes), xPlayer.identifier})
        return true
    end
    return false
end)
