local ESX = exports.es_extended:getSharedObject()

local currentGloves, currentEarring, currentBag, currentChain, currentWatch, currentGlasses, currentBracelet, currentMask = nil, nil, nil, nil, nil, nil, nil, nil

local currentTexture = nil
local selectedGender = 'male'
local originalOutfit = nil
local clothingCam = nil

RegisterNetEvent("tom_clothes:openLuxuryShop")
AddEventHandler("tom_clothes:openLuxuryShop", function(gender)
    openSellClothesUI(gender, true) -- ✅ phải truyền `true` ở đây
end)

-- MỞ SHOP THƯỜNG (nam/nữ)
RegisterNetEvent("tom_clothes:openShop")
AddEventHandler("tom_clothes:openShop", function(gender)
    -- gender: "male" hoặc "female"
    openSellClothesUI(gender or "male", false)  -- false = shop thường
end)




RegisterNetEvent('tom_clothes:useClothes', function(slot, item)
    print('[DEBUG] tom_clothes:useClothes called')
    print('[DEBUG] item:', json.encode(item))

    if not item or not item.metadata or not item.metadata.id then
        print('[ERROR] metadata.id nil')
        ESX.ShowNotification('❌ Mục không hợp lệ.')
        return
    end

    local actualGender = GetEntityModel(PlayerPedId()) == GetHashKey("mp_m_freemode_01") and 'male' or 'female'
    if item.metadata.gender and item.metadata.gender ~= actualGender then
        ESX.ShowNotification('🚫 Đây là trang phục dành cho giới tính khác, bạn không thể sử dụng.')
        return
    end

    local id = item.metadata.id
    local name = item.name
    local ped = PlayerPedId()
    local drawable, texture

    if name == 'jacket' then
        drawable = item.metadata.drawable
        texture = item.metadata.texture or 0
        if not drawable then return ESX.ShowNotification('❌ Không tìm thấy áo trong config.') end

        if currentJacket == id then
            PlayClothingAnim()
            Wait(800)
            SetPedComponentVariation(ped, 11, 15, 0, 2)

            -- Set lại torso cho đúng (tuỳ giới tính)
            if actualGender == "male" then
                SetPedComponentVariation(ped, 3, 15, 0, 2) -- torso mặc định nam
            else
                SetPedComponentVariation(ped, 3, 15, 0, 2) -- có thể là 15, hoặc 3 tuỳ mẫu skin nữ bạn đang dùng
            end
            ESX.ShowNotification(('👕 Đã cởi Áo ID %s'):format(id))
            currentJacket = nil
            SaveCurrentClothesToServer()
        else
            PlayClothingAnim()
            Wait(800)
            SetPedComponentVariation(ped, 11, drawable, texture, 2)
            ESX.ShowNotification(('✅ Đã mặc Áo ID %s'):format(id))
            currentJacket = id
            currentTexture = texture
            SaveCurrentClothesToServer()
        end

    elseif name == 'pants' then
        drawable, texture = GetPantsDrawable(id)
        if not drawable then return ESX.ShowNotification('❌ Không tìm thấy Quần trong config.') end

        if currentPants == id then
            SetPedComponentVariation(ped, 4, 21, 0, 2)
            ESX.ShowNotification(('👖 Đã cởi Quần ID %s'):format(id))
            currentPants = nil
            SaveCurrentClothesToServer()
        else
            SetPedComponentVariation(ped, 4, drawable, texture, 2)
            ESX.ShowNotification(('✅ Đã mặc Quần ID %s'):format(id))
            currentPants = id
            SaveCurrentClothesToServer()
        end

    elseif name == 'shoes' then
        drawable, texture = GetShoesDrawable(id)
        if not drawable then return ESX.ShowNotification('❌ Không tìm thấy Giày trong config.') end

        if currentShoes == id then
            SetPedComponentVariation(ped, 6, 34, 0, 2)
            ESX.ShowNotification(('👟 Đã tháo Giày ID %s'):format(id))
            currentShoes = nil
            SaveCurrentClothesToServer()
        else
            SetPedComponentVariation(ped, 6, drawable, texture, 2)
            ESX.ShowNotification(('✅ Đã mang Giày ID %s'):format(id))
            currentShoes = id
            SaveCurrentClothesToServer()
        end

    elseif name == 'hat' then
        drawable, texture = GetHatDrawable(id)
        if drawable == -1 then return ESX.ShowNotification('❌ Không tìm thấy Nón trong config.') end

        if currentHat == id then
            ClearPedProp(ped, 0)
            ESX.ShowNotification(('🧢 Đã tháo Nón ID %s'):format(id))
            currentHat = nil
            SaveCurrentClothesToServer()
        else
            SetPedPropIndex(ped, 0, drawable, texture, true)
            ESX.ShowNotification(('✅ Đã đội Nón ID %s'):format(id))
            currentHat = id
            SaveCurrentClothesToServer()
        end

    elseif name == 'gloves' then
        drawable, texture = GetGlovesDrawable(id)
        if drawable == -1 then return ESX.ShowNotification('❌ Không tìm thấy Găng Tay trong config.') end

        if currentGloves == id then
            SetPedComponentVariation(ped, 3, 15, 0, 2)
            ESX.ShowNotification(('🧤 Đã tháo Găng Tay ID %s'):format(id))
            currentGloves = nil
            SaveCurrentClothesToServer()
        else
            SetPedComponentVariation(ped, 3, drawable, texture, 2)
            ESX.ShowNotification(('✅ Đã đeo Găng Tay ID %s'):format(id))
            currentGloves = id
            SaveCurrentClothesToServer()
        end

    elseif name == 'earring' then
        drawable, texture = GetEarringDrawable(id)
        if drawable == -1 then return ESX.ShowNotification('❌ Không tìm thấy Bông Tai trong config.') end

        if currentEarring == id then
            ClearPedProp(ped, 2)
            ESX.ShowNotification(('✨ Đã tháo Bông Tai ID %s'):format(id))
            currentEarring = nil
            SaveCurrentClothesToServer()
        else
            SetPedPropIndex(ped, 2, drawable, texture, true)
            ESX.ShowNotification(('✅ Đã đeo Bông Tai ID %s'):format(id))
            currentEarring = id
            SaveCurrentClothesToServer()
        end

    elseif name == 'bag' then
        drawable, texture = GetBagDrawable(id)
        if drawable == -1 then return ESX.ShowNotification('❌ Không tìm thấy Túi trong config.') end

        if currentBag == id then
            SetPedComponentVariation(ped, 5, 0, 0, 2)
            ESX.ShowNotification(('🎒 Đã tháo Túi ID %s'):format(id))
            currentBag = nil
            SaveCurrentClothesToServer()
        else
            SetPedComponentVariation(ped, 5, drawable, texture, 2)
            ESX.ShowNotification(('✅ Đã đeo Túi ID %s'):format(id))
            currentBag = id
            SaveCurrentClothesToServer()
        end

    elseif name == 'chain' then
        drawable, texture = GetChainDrawable(id)
        if drawable == -1 then return ESX.ShowNotification('❌ Không tìm thấy Dây Chuyền trong config.') end

        if currentChain == id then
            SetPedComponentVariation(ped, 7, 0, 0, 2)
            ESX.ShowNotification(('📿 Đã tháo Dây Chuyền ID %s'):format(id))
            currentChain = nil
            SaveCurrentClothesToServer()
        else
            SetPedComponentVariation(ped, 7, drawable, texture, 2)
            ESX.ShowNotification(('✅ Đã đeo Dây Chuyền ID %s'):format(id))
            currentChain = id
            SaveCurrentClothesToServer()
        end

    elseif name == 'watch' then
        drawable, texture = GetWatchDrawable(id)
        if drawable == -1 then return ESX.ShowNotification('❌ Không tìm thấy Đồng Hồ trong config.') end

        if currentWatch == id then
            ClearPedProp(ped, 6)
            ESX.ShowNotification(('⌚ Đã tháo Đồng Hồ ID %s'):format(id))
            currentWatch = nil
            SaveCurrentClothesToServer()
        else
            SetPedPropIndex(ped, 6, drawable, texture, true)
            ESX.ShowNotification(('✅ Đã đeo Đồng Hồ ID %s'):format(id))
            currentWatch = id
            SaveCurrentClothesToServer()
        end

    elseif name == 'glasses' then
        drawable, texture = GetGlassesDrawable(id)
        if drawable == -1 then return ESX.ShowNotification('❌ Không tìm thấy Kính trong config.') end

        if currentGlasses == id then
            ClearPedProp(ped, 1)
            ESX.ShowNotification(('🕶️ Đã tháo Kính ID %s'):format(id))
            currentGlasses = nil
            SaveCurrentClothesToServer()
        else
            SetPedPropIndex(ped, 1, drawable, texture, true)
            ESX.ShowNotification(('✅ Đã đeo Kính ID %s'):format(id))
            currentGlasses = id
            SaveCurrentClothesToServer()
        end

    elseif name == 'bracelet' then
        drawable, texture = GetBraceletDrawable(id)
        if drawable == -1 then return ESX.ShowNotification('❌ Không tìm thấy Vòng Tay trong config.') end

        if currentBracelet == id then
            ClearPedProp(ped, 7)
            ESX.ShowNotification(('🧿 Đã tháo Vòng Tay ID %s'):format(id))
            currentBracelet = nil
            SaveCurrentClothesToServer()
        else
            SetPedPropIndex(ped, 7, drawable, texture, true)
            ESX.ShowNotification(('✅ Đã đeo Vòng Tay ID %s'):format(id))
            currentBracelet = id
            SaveCurrentClothesToServer()
        end

    elseif name == 'mask' then
        drawable, texture = GetMaskDrawable(id)
        if drawable == -1 then return ESX.ShowNotification('❌ Không tìm thấy Khẩu Trang trong config.') end

        if currentMask == id then
            SetPedComponentVariation(ped, 1, 0, 0, 2)
            ESX.ShowNotification(('😷 Đã tháo Khẩu Trang ID %s'):format(id))
            currentMask = nil
            SaveCurrentClothesToServer()
        else
            SetPedComponentVariation(ped, 1, drawable, texture, 2)
            ESX.ShowNotification(('✅ Đã đeo Khẩu Trang ID %s'):format(id))
            currentMask = id
            SaveCurrentClothesToServer()
        end

    else
        ESX.ShowNotification('❌ Không hỗ trợ item này.')
    end
end)



-- Tự động cởi nếu không còn áo trong túi
CreateThread(function()
    while true do
        Wait(2000)

        local ped = PlayerPedId()

        -- Kiểm tra Áo
        if currentJacket then
            local found = exports.ox_inventory:Search('count', 'jacket', { id = currentJacket, texture = currentTexture })
            if found == 0 then
                SetPedComponentVariation(ped, 11, 15, 0, 2)
                ESX.ShowNotification('👕 Đã cởi áo vì không còn trong túi đồ.')
                print('[DEBUG] Auto remove jacket ID', currentJacket)
                currentJacket = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Kiểm tra Quần
        if currentPants then
            local found = exports.ox_inventory:Search('count', 'pants', { id = currentPants })
            if found == 0 then
                SetPedComponentVariation(ped, 4, 21, 0, 2)
                ESX.ShowNotification('👖 Đã cởi quần vì không còn trong túi đồ.')
                print('[DEBUG] Auto remove pants ID', currentPants)
                currentPants = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Kiểm tra Giày
        if currentShoes then
            local found = exports.ox_inventory:Search('count', 'shoes', { id = currentShoes })
            if found == 0 then
                SetPedComponentVariation(ped, 6, 34, 0, 2)
                ESX.ShowNotification('👟 Đã tháo giày vì không còn trong túi đồ.')
                print('[DEBUG] Auto remove shoes ID', currentShoes)
                currentShoes = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Kiểm tra Nón
        if currentHat then
            local found = exports.ox_inventory:Search('count', 'hat', { id = currentHat })
            if found == 0 then
                ClearPedProp(ped, 0)
                ESX.ShowNotification('🧢 Đã tháo nón vì không còn trong túi đồ.')
                print('[DEBUG] Auto remove hat ID', currentHat)
                currentHat = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Găng tay
        if currentGloves then
            if exports.ox_inventory:Search('count', 'gloves', { id = currentGloves }) == 0 then
                SetPedComponentVariation(ped, 3, 15, 0, 2)
                ESX.ShowNotification('🧤 Đã tháo Găng Tay vì không còn trong túi đồ.')
                currentGloves = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Bông tai
        if currentEarring then
            if exports.ox_inventory:Search('count', 'earring', { id = currentEarring }) == 0 then
                ClearPedProp(ped, 2)
                ESX.ShowNotification('✨ Đã tháo Bông Tai vì không còn trong túi đồ.')
                currentEarring = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Túi
        if currentBag then
            if exports.ox_inventory:Search('count', 'bag', { id = currentBag }) == 0 then
                SetPedComponentVariation(ped, 5, 0, 0, 2)
                ESX.ShowNotification('🎒 Đã tháo Túi vì không còn trong túi đồ.')
                currentBag = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Dây chuyền
        if currentChain then
            if exports.ox_inventory:Search('count', 'chain', { id = currentChain }) == 0 then
                SetPedComponentVariation(ped, 7, 0, 0, 2)
                ESX.ShowNotification('📿 Đã tháo Dây Chuyền vì không còn trong túi đồ.')
                currentChain = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Đồng hồ
        if currentWatch then
            if exports.ox_inventory:Search('count', 'watch', { id = currentWatch }) == 0 then
                ClearPedProp(ped, 6)
                ESX.ShowNotification('⌚ Đã tháo Đồng Hồ vì không còn trong túi đồ.')
                currentWatch = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Kính
        if currentGlasses then
            if exports.ox_inventory:Search('count', 'glasses', { id = currentGlasses }) == 0 then
                ClearPedProp(ped, 1)
                ESX.ShowNotification('🕶️ Đã tháo Kính vì không còn trong túi đồ.')
                currentGlasses = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Vòng tay
        if currentBracelet then
            if exports.ox_inventory:Search('count', 'bracelet', { id = currentBracelet }) == 0 then
                ClearPedProp(ped, 7)
                ESX.ShowNotification('🧿 Đã tháo Vòng Tay vì không còn trong túi đồ.')
                currentBracelet = nil
                SaveCurrentClothesToServer()
            end
        end

        -- Khẩu trang
        if currentMask then
            if exports.ox_inventory:Search('count', 'mask', { id = currentMask }) == 0 then
                SetPedComponentVariation(ped, 1, 0, 0, 2)
                ESX.ShowNotification('😷 Đã tháo Khẩu Trang vì không còn trong túi đồ.')
                currentMask = nil
                SaveCurrentClothesToServer()
            end
        end

    end
end)

function PlayClothingAnim()
    local ped = PlayerPedId()
    local dict = "clothingtie"
    local anim = "try_tie_positive_a"

    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(10) end

    TaskPlayAnim(ped, dict, anim, 3.0, -8.0, 1200, 49, 0, false, false, false)
end




function IsPedMale(ped)
    return GetEntityModel(ped) == GetHashKey("mp_m_freemode_01")
end

function SaveCurrentClothesToServer()
    local ped = PlayerPedId()

    local clothesData = {
        components = {},
        props = {}
    }

    for i = 0, 11 do
        table.insert(clothesData.components, {
            component_id = i,
            drawable = GetPedDrawableVariation(ped, i),
            texture = GetPedTextureVariation(ped, i)
        })
    end

    for i = 0, 7 do
        local drawable = GetPedPropIndex(ped, i)
        if drawable ~= -1 then
            table.insert(clothesData.props, {
                prop_id = i,
                drawable = drawable,
                texture = GetPedPropTextureIndex(ped, i)
            })
        end
    end

    local jsonString = json.encode(clothesData)

    -- ✅ Thêm log để debug
    print("[DEBUG] SaveCurrentClothesToServer triggered!")
    print("[DEBUG] Sending clothes data to server:", jsonString)

    TriggerServerEvent("tom_clothes:saveClothes", jsonString)
end




-- Debug: xem nón hiện tại
RegisterCommand("debughat", function()
    local ped = PlayerPedId()
    local prop = GetPedPropIndex(ped, 0)
    local texture = GetPedPropTextureIndex(ped, 0)
    print("[DEBUG] Nón hiện tại: prop = " .. prop .. ", texture = " .. texture)
    ESX.ShowNotification("Đang đội: prop = " .. prop .. ", tex = " .. texture)
end)


------------------ SHOP QUAN AO -----------------------------

local maleShop = vec3(-163.5, -303.1, 39.7)     -- toạ độ Shop Nam
local femaleShop = vec3(-160.0, -300.0, 39.7)   -- toạ độ Shop Nữ -- đổi theo map
local luxuryShopMale = vec3(-140.0, -260.0, 43.5)     -- Shop Nam Luxury
local luxuryShopFemale = vec3(-138.0, -258.0, 43.5)   -- Shop Nữ Luxury


CreateThread(function()
    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)

        if #(coords - maleShop) < 2.0 then
            sleep = 0
            ESX.ShowHelpNotification("🧍 Nhấn ~INPUT_CONTEXT~ để mở Shop Đồ Nam")
            if IsControlJustReleased(0, 38) then
                openSellClothesUI("male", false)
            end
        elseif #(coords - femaleShop) < 2.0 then
            sleep = 0
            ESX.ShowHelpNotification("👩 Nhấn ~INPUT_CONTEXT~ để mở Shop Đồ Nữ")
            if IsControlJustReleased(0, 38) then
                openSellClothesUI("female", false)
            end
        end

        if #(coords - luxuryShopMale) < 2.0 then
            sleep = 0
            ESX.ShowHelpNotification("💎 Nhấn ~INPUT_CONTEXT~ để mở Shop Luxury Nam")
            if IsControlJustReleased(0, 38) then
                TriggerEvent("tom_clothes:openLuxuryShop", "male")
            end
        elseif #(coords - luxuryShopFemale) < 2.0 then
            sleep = 0
            ESX.ShowHelpNotification("💎 Nhấn ~INPUT_CONTEXT~ để mở Shop Luxury Nữ")
            if IsControlJustReleased(0, 38) then
                TriggerEvent("tom_clothes:openLuxuryShop", "female")
            end
        end
        Wait(sleep)
    end
end)

-- Tạo function hỗ trợ chọn ảnh theo danh mục
local function getClothesImage(type)
    if type == 'pants' then
        return 'https://i.ibb.co/8SrnGg5/pants.png'
    elseif type == 'jacket' then
        return 'https://i.ibb.co/F4BqjZbL/jacket.png'
    elseif type == 'hat' then
        return 'https://i.ibb.co/zcmY5zj/hat.png'
    elseif type == 'shoes' then
        return 'https://i.ibb.co/NgFrjpKx/shoes.png'
    elseif type == 'gloves' then
        return 'https://i.ibb.co/3WjBqFS/gloves.png'
    elseif type == 'earring' then
        return 'https://i.ibb.co/f01t6cs/earring.png'
    elseif type == 'bag' then
        return 'https://i.ibb.co/Kz8Dtmy/bag.png'
    elseif type == 'chain' then
        return 'https://i.ibb.co/vY1GvhC/chain.png'
    elseif type == 'watch' then
        return 'https://i.ibb.co/Br6fGHr/watch.png'
    elseif type == 'glasses' then
        return 'https://i.ibb.co/YW9BcWp/glasses.png'
    elseif type == 'bracelet' then
        return 'https://i.ibb.co/BCzSRWN/bracelet.png'
    elseif type == 'mask' then
        return 'https://i.ibb.co/z7cDPFb/mask.png'
    end
    return 'https://i.ibb.co/Yc0TzM4/default.png'
end




local uiOpen = false

function openSellClothesUI(gender, isLuxury)
    if uiOpen then return end
    uiOpen = true

    selectedGender = gender
    isLuxury = isLuxury or false -- 👈 đảm bảo luôn có giá trị boolean

    local items = {}
    local inventory = exports.ox_inventory:Items()

    SetEntityHeading(PlayerPedId(), 180.0)

    -- Preload hình ảnh item để bán (nếu có)
    for _, item in pairs(inventory) do
        local id = item.metadata and item.metadata.id
        local type = item.name
        if id and Config.ClothesSellPrices[type] and Config.ClothesSellPrices[type][id] then
            local image = item.metadata.image or getClothesImage(type)
            SendNUIMessage({ action = 'preloadImage', url = image })
            table.insert(items, {
                label = item.metadata.label,
                name = type,
                slot = item.slot,
                price = Config.ClothesSellPrices[type][id],
                image = image,
                gender = item.metadata.gender
            })
        end
    end

    -- Lưu lại outfit hiện tại
    local ped = PlayerPedId()
    originalOutfit = {
        jacket    = { d = GetPedDrawableVariation(ped, 11), t = GetPedTextureVariation(ped, 11) },
        pants     = { d = GetPedDrawableVariation(ped, 4),  t = GetPedTextureVariation(ped, 4) },
        shoes     = { d = GetPedDrawableVariation(ped, 6),  t = GetPedTextureVariation(ped, 6) },
        gloves    = { d = GetPedDrawableVariation(ped, 3),  t = GetPedTextureVariation(ped, 3) },
        mask      = { d = GetPedDrawableVariation(ped, 1),  t = GetPedTextureVariation(ped, 1) },
        bag       = { d = GetPedDrawableVariation(ped, 5),  t = GetPedTextureVariation(ped, 5) },
        chain     = { d = GetPedDrawableVariation(ped, 7),  t = GetPedTextureVariation(ped, 7) },
        hat       = { d = GetPedPropIndex(ped, 0), t = GetPedPropTextureIndex(ped, 0) },
        glasses   = { d = GetPedPropIndex(ped, 1), t = GetPedPropTextureIndex(ped, 1) },
        earring   = { d = GetPedPropIndex(ped, 2), t = GetPedPropTextureIndex(ped, 2) },
        watch     = { d = GetPedPropIndex(ped, 6), t = GetPedPropTextureIndex(ped, 6) },
        bracelet  = { d = GetPedPropIndex(ped, 7), t = GetPedPropTextureIndex(ped, 7) }
    }

    -- Gửi dữ liệu lên UI
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'showItems',
        gender = gender,
        isLuxury = isLuxury or false -- 👈 rất quan trọng để phân biệt
    })

    CreateClothingCam()
end



function CreateClothingCam()
    if clothingCam then return end

    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local heading = GetEntityHeading(ped)

    -- Tính toán vị trí camera lùi ra phía sau một chút
    local offset = GetOffsetFromEntityInWorldCoords(ped, 0.0, 2.0, 0.5)

    clothingCam = CreateCam("DEFAULT_SCRIPTED_CAMERA", true)
    SetCamCoord(clothingCam, offset.x, offset.y, offset.z)
    PointCamAtEntity(clothingCam, ped)
    SetCamActive(clothingCam, true)
    RenderScriptCams(true, true, 500, true, true)
end

function DestroyClothingCam()
    if clothingCam then
        RenderScriptCams(false, true, 500, true, true)
        DestroyCam(clothingCam, false)
        clothingCam = nil
    end
end


RegisterNUICallback('close', function(_, cb)
    SetNuiFocus(false, false)
    uiOpen = false

    if originalOutfit then
        local ped = PlayerPedId()

        -- Quần áo
        SetPedComponentVariation(ped, 11, originalOutfit.jacket.d, originalOutfit.jacket.t, 2)
        SetPedComponentVariation(ped, 4, originalOutfit.pants.d, originalOutfit.pants.t, 2)
        SetPedComponentVariation(ped, 6, originalOutfit.shoes.d, originalOutfit.shoes.t, 2)
        SetPedComponentVariation(ped, 3, originalOutfit.gloves.d, originalOutfit.gloves.t, 2)
        SetPedComponentVariation(ped, 1, originalOutfit.mask.d, originalOutfit.mask.t, 2)
        SetPedComponentVariation(ped, 5, originalOutfit.bag.d, originalOutfit.bag.t, 2)
        SetPedComponentVariation(ped, 7, originalOutfit.chain.d, originalOutfit.chain.t, 2)

        -- Phụ kiện (xoá trước rồi set lại)
        for i = 0, 7 do ClearPedProp(ped, i) end
        SetPedPropIndex(ped, 0, originalOutfit.hat.d, originalOutfit.hat.t, true)
        SetPedPropIndex(ped, 1, originalOutfit.glasses.d, originalOutfit.glasses.t, true)
        SetPedPropIndex(ped, 2, originalOutfit.earring.d, originalOutfit.earring.t, true)
        SetPedPropIndex(ped, 6, originalOutfit.watch.d, originalOutfit.watch.t, true)
        SetPedPropIndex(ped, 7, originalOutfit.bracelet.d, originalOutfit.bracelet.t, true)
    end

    DestroyClothingCam()
    cb('ok')
end)


RegisterNUICallback('sellItem', function(data, cb)
    TriggerServerEvent('tom_clothes:sellItem', data.name, data.slot)
    cb('ok')
end)

RegisterNUICallback("getClothesFromServer", function(data, cb)
    local gender = data.gender or "male"
    local isLuxury = data.isLuxury or false
    ESX.TriggerServerCallback("tom_clothes:getRandomClothes", function(items)
        cb({ items = items })
    end, gender, isLuxury) -- 👈 Gửi isLuxury vào server
end)



RegisterNUICallback("tryClothesOnPed", function(data, cb)
    local ped = PlayerPedId()
    local name = data.name
    local meta = data.metadata
    local actualGender = GetEntityModel(PlayerPedId()) == GetHashKey("mp_m_freemode_01") and 'male' or 'female'
    if data.metadata.gender and data.metadata.gender ~= actualGender then
        ESX.ShowNotification('🚫 Đây là trang phục dành cho giới tính khác, không thể thử.')
        cb("gender_mismatch")
        return
    end

    if name == "jacket" then
        SetPedComponentVariation(ped, 11, meta.drawable, meta.texture, 2)
    elseif name == "pants" then
        SetPedComponentVariation(ped, 4, meta.drawable, meta.texture, 2)
    elseif name == "shoes" then
        SetPedComponentVariation(ped, 6, meta.drawable, meta.texture, 2)
    elseif name == "hat" then
        SetPedPropIndex(ped, 0, meta.drawable, meta.texture, true)
    elseif name == "gloves" then
        SetPedComponentVariation(ped, 3, meta.drawable, meta.texture, 2)
    elseif name == "mask" then
        SetPedComponentVariation(ped, 1, meta.drawable, meta.texture, 2)
    elseif name == "watch" then
        SetPedPropIndex(ped, 6, meta.drawable, meta.texture, true)
    elseif name == "glasses" then
        SetPedPropIndex(ped, 1, meta.drawable, meta.texture, true)
    elseif name == "earring" then
        SetPedPropIndex(ped, 2, meta.drawable, meta.texture, true)
    elseif name == "bag" then
        SetPedComponentVariation(ped, 5, meta.drawable, meta.texture, 2)
    elseif name == "bracelet" then
        SetPedPropIndex(ped, 7, meta.drawable, meta.texture, true)
    elseif name == "chain" then
        SetPedComponentVariation(ped, 7, meta.drawable, meta.texture, 2)
    end

    cb("ok")
end)


RegisterNUICallback("checkoutCart", function(data, cb)
    TriggerServerEvent("tom_clothes:handleCheckout", data.cart)
    cb("ok")
end)

CreateThread(function()
    Wait(1000)

    -- Shop Nam
    pcall(function()
        exports.vNPCInteract:RegisterNpcAction("shop_clothing_male", function()
            openSellClothesUI("male")
        end)
    end)

    -- Shop Nữ
    pcall(function()
        exports.vNPCInteract:RegisterNpcAction("shop_clothing_female", function()
            openSellClothesUI("female")
        end)
    end)
end)

RegisterNUICallback("updateRotation", function(data, cb)
    local ped = PlayerPedId()
    local heading = tonumber(data.heading)
    if heading then
        SetEntityHeading(ped, heading % 360.0) -- 🔥 Đảm bảo luôn nằm trong 0–359°
    end
    cb("ok")
end)



