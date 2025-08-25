ESX = exports['es_extended']:getSharedObject()

RegisterCommand('giveclothes', function(source, args)
    local genderArg = args[1] and args[1]:lower()
    local clothType = args[2] and args[2]:lower()
    local id = tonumber(args[3])
    local variant = tonumber(args[4]) or 1

    if not genderArg or not clothType or not id then
        TriggerClientEvent('chat:addMessage', source, {
            args = {
                '^1Cú pháp:',
                '/giveclothes [male|female] [jacket|pants|shoes|hat|accessory] [id] [biến thể]'
            }
        })
        return
    end

    if genderArg ~= "male" and genderArg ~= "female" then
        TriggerClientEvent('chat:addMessage', source, {
            args = { '^1Lỗi:', 'Giới tính không hợp lệ. Dùng male hoặc female.' }
        })
        return
    end

    local configMap = {
        jacket = Config.Jackets,
        pants = Config.Pants,
        shoes = Config.Shoes,
        hat = Config.Hats,
        gloves = Config.Gloves,
        earring = Config.Earrings,
        bag = Config.Bags,
        chain = Config.Chains,
        watch = Config.Watches,
        glasses = Config.Glasses,
        bracelet = Config.Bracelets,
        mask = Config.Masks
    }

    local labelMap = {
        jacket = 'Áo Khoác',
        pants = 'Quần',
        shoes = 'Giày',
        hat = 'Nón',
        gloves = 'Găng Tay',
        earring = 'Bông Tai',
        bag = 'Túi',
        chain = 'Dây Chuyền',
        watch = 'Đồng Hồ',
        glasses = 'Kính',
        bracelet = 'Vòng Tay',
        mask = 'Khẩu Trang'
    }

    local typeConfig = configMap[clothType]
    if not typeConfig or not typeConfig[id] or not typeConfig[id][genderArg] then
        TriggerClientEvent('chat:addMessage', source, {
            args = { '^1Lỗi:', ('Không tìm thấy ID %s cho giới tính %s.'):format(id, genderArg) }
        })
        return
    end

    local entry = typeConfig[id][genderArg][variant]
    if not entry or not entry.drawable then
        TriggerClientEvent('chat:addMessage', source, {
            args = { '^1Lỗi:', ('Không tìm thấy biến thể %s cho ID %s (%s).'):format(variant, id, genderArg) }
        })
        return
    end

    local drawable = entry.drawable
    local texture = entry.texture or 0

    local metadata = {
        id = id,
        gender = genderArg,
        texture = texture,
        drawable = drawable,
        label = ('%s ID %s - Màu %s'):format(labelMap[clothType], id, texture),
        imageurl = string.format("https://gtastreet.com/images/%s_%s_%d_%d.png", genderArg, clothType, id, texture),
        description = Config.Descriptions[clothType] and Config.Descriptions[clothType][id] or nil
    }

    print('[DEBUG SERVER] Đang thêm item:')
    print('  gender:', genderArg)
    print('  type:', clothType)
    print('  id:', id)
    print('  variant:', variant)
    print('  drawable:', drawable)
    print('  texture:', texture)
    print('  image:', metadata.imageurl)

    local success = exports.ox_inventory:AddItem(source, clothType, 1, metadata)
    if not success then
        TriggerClientEvent('chat:addMessage', source, {
            args = { '^1Lỗi:', 'Không thể thêm item vào inventory (có thể full hoặc lỗi).' }
        })
        return
    end

    TriggerClientEvent('chat:addMessage', source, {
        args = {
            '^2Thành công:',
            ('Đã nhận %s ID %s - Màu %s (%s)'):format(labelMap[clothType], id, texture, genderArg)
        }
    })
end, false)


-------------------------- SHOP QUAN AO -------------------------------------------

RegisterNetEvent('tom_clothes:sellItem', function(name, slot)
    local xPlayer = ESX.GetPlayerFromId(source)
    local item = exports.ox_inventory:GetSlot(source, slot)

    if not item or item.name ~= name then return end

    local id = item.metadata and item.metadata.id
    local price = Config.ClothesSellPrices[name] and Config.ClothesSellPrices[name][id]

    if not price then return end

    exports.ox_inventory:RemoveItem(source, name, 1, nil, slot)
    xPlayer.addMoney(price)
    TriggerClientEvent('esx:showNotification', source, ('💰 Bạn đã bán %s với giá $%s'):format(item.metadata.label, price))
end)

ESX.RegisterServerCallback('tom_clothes:getRandomClothes', function(source, cb, gender, isLuxury)
    gender = gender or "male"
    local allItems = {}

    local function shuffle(tbl)
        for i = #tbl, 2, -1 do
            local j = math.random(1, i)
            tbl[i], tbl[j] = tbl[j], tbl[i]
        end
    end

    local useLuxury = isLuxury == true or isLuxury == "true"

    local categories = {
        pants = { label = "Quần" },
        jacket = { label = "Áo" },
        shoes = { label = "Giày" },
        hat = { label = "Nón" },
        gloves = { label = "Găng Tay" },
        earring = { label = "Bông Tai" },
        bag = { label = "Túi" },
        chain = { label = "Dây Chuyền" },
        watch = { label = "Đồng Hồ" },
        glasses = { label = "Kính" },
        bracelet = { label = "Vòng Tay" },
        mask = { label = "Khẩu Trang" }
    }

    for clothType, info in pairs(categories) do
        local items = {}
        if useLuxury then
            local config = Config.LuxuryItems[clothType]
            if config then
                for id, entry in pairs(config) do
                    local data = entry[gender]
                    if data then
                        table.insert(items, {
                            id = id,
                            name = clothType,
                            label = entry.desc or (info.label .. " #" .. id),
                            description = entry.desc or ("Mẫu #" .. id),
                            price = entry.price or 1500,
                            image = string.format("https://gtastreet.com/images/%s_%s_%d_%d.png?v=4", gender, clothType, data.drawable, data.texture or 0),
                            drawable = data.drawable,
                            texture = data.texture or 0,
                            slot = clothType
                        })
                    end
                end
            end
        else
            local configMap = {
                pants = "Pants",
                jacket = "Jackets",
                shoes = "Shoes",
                hat = "Hats",
                gloves = "Gloves",
                earring = "Earrings",
                bag = "Bags",
                chain = "Chains",
                watch = "Watches",
                glasses = "Glasses",
                bracelet = "Bracelets",
                mask = "Masks"
            }

            local configName = configMap[clothType]
            local config = Config[configName]

            if config then
                for id, entry in pairs(config) do
                    if entry[gender] and entry[gender][1] then
                        local item = entry[gender][1]
                        local price = 250
                        local price = (Config.DefaultBuyPrices and Config.DefaultBuyPrices[clothType]) or 250
                        if Config and Config.ClothesSellPrices and Config.ClothesSellPrices[clothType] then
                            price = Config.ClothesSellPrices[clothType][id] or price
                        end
                        table.insert(items, {
                            id = id,
                            name = clothType,
                            label = info.label .. " ID " .. id,
                            description = Config.Descriptions[clothType] and Config.Descriptions[clothType][id] or ("Mẫu #" .. id),
                            price = price,
                            image = string.format("https://gtastreet.com/images/%s_%s_%d_%d.png?v=4", gender, clothType, id, item.texture or 0),
                            drawable = item.drawable,
                            texture = item.texture or 0,
                            slot = clothType
                        })
                    end
                end
            end
        end

        shuffle(items)

        for i = 1, math.min(15, #items) do
            table.insert(allItems, items[i])
        end
    end

    cb(allItems)
end)



RegisterServerEvent("tom_clothes:handleCheckout")
AddEventHandler("tom_clothes:handleCheckout", function(cart)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end

    local total = 0
    for _, item in ipairs(cart) do
        total = total + (item.price or 0)
    end

    if xPlayer.getMoney() < total then
        TriggerClientEvent("ox_lib:notify", source, {
            type = "error",
            description = "Bạn không đủ tiền để thanh toán!"
        })
        return
    end

    xPlayer.removeMoney(total)

    for _, item in ipairs(cart) do
        local clothType = item.name
        local gender = item.gender or "male" -- fallback mặc định
        local id = item.id
        local drawable = item.drawable
        local texture = item.texture or 0

        local labelMap = {
            jacket = 'Áo Khoác',
            pants = 'Quần',
            shoes = 'Giày',
            hat = 'Nón',
            gloves = 'Găng Tay',
            earring = 'Bông Tai',
            bag = 'Túi',
            chain = 'Dây Chuyền',
            watch = 'Đồng Hồ',
            glasses = 'Kính',
            bracelet = 'Vòng Tay',
            mask = 'Khẩu Trang'
        }

        local label = ('%s ID %s - Màu %s'):format(labelMap[clothType] or "Trang Phục", id, texture)

        local metadata = {
            id = id,
            gender = gender,
            texture = texture,
            drawable = drawable,
            label = label,
            imageurl = string.format("https://gtastreet.com/images/%s_%s_%d_%d.png", gender, clothType, id, texture),
            description = Config.Descriptions[clothType] and Config.Descriptions[clothType][id] or nil
        }

        local success = exports.ox_inventory:AddItem(source, clothType, 1, metadata)
        if not success then
            TriggerClientEvent('ox_lib:notify', source, {
                type = "error",
                description = ("Không thể thêm %s vào túi đồ."):format(clothType)
            })
        end
    end

    TriggerClientEvent("ox_lib:notify", source, {
        type = "success",
        description = "Mua hàng thành công! Đã thêm vào túi đồ."
    })
end)

RegisterNetEvent("tom_clothes:saveClothes", function(jsonData)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then
        print("[SERVER] ❌ Không tìm thấy xPlayer từ source:", src)
        return
    end

    -- ✅ In toàn bộ identifier để kiểm tra
    print("[DEBUG] GetPlayerIdentifiers:")
    local identifier = xPlayer.getIdentifier()

    if not identifier then
        print("[SERVER] ❌ Không lấy được identifier từ xPlayer.")
        return
    end


    -- ✅ Tiếp tục lưu đồ
    print("[SERVER] 🔄 Đang lưu clothes cho:", identifier)
    print("[SERVER] 📦 Dữ liệu gửi lên:", jsonData)

    exports.oxmysql:update('UPDATE users SET clothes = ? WHERE identifier = ?', {
        jsonData, identifier
    }, function(affectedRows)
        if affectedRows > 0 then
            print("[SERVER] ✅ Lưu clothes thành công.")
        else
            print("[SERVER] ⚠️ Không có dòng nào bị ảnh hưởng. Có thể sai identifier hoặc cột 'clothes' không tồn tại.")
        end
    end)
end)












