local function GetMenuPosition()
    local resX, resY = GetActiveScreenResolution()
    local x = resX - 400 
    local y = 10         
    return { x = x, y = y }
end

local menuPosition = GetMenuPosition()
local menuHeader = "shopui_title_sm_hangar"

if Config.CustomMenuEnabled then
    local txd = CreateRuntimeTxd('Custom_Menu_Head')
    CreateRuntimeTextureFromImage(txd, 'Custom_Menu_Head', 'header.png')
    menuHeader = "Custom_Menu_Head"
end

local menuPool = NativeUI.CreatePool()
local mainMenu = NativeUI.CreateMenu("animation", "~b~ANIM", menuPosition.x, menuPosition.y, menuHeader, menuHeader)
menuPool:Add(mainMenu)

local animOptions = Config.AnimOptions or {}
local subMenus = {}

function ShowNotification(text)
    SetNotificationTextEntry("STRING")
    AddTextComponentString(text)
    DrawNotification(false, false)
end

local options = {"gangsign", "nygang", "normal"}

for _, option in ipairs(options) do
    local sub = menuPool:AddSubMenu(mainMenu, "Anim: " .. option, "", true, true)
    sub.X = menuPosition.x
    sub.Y = menuPosition.y
    sub:SetMenuWidthOffset(-100)
    local animList = animOptions[option]
    local animItems = {}

    if animList then
        for _, anim in ipairs(animList) do
            if anim.label and anim.dict and anim.name then
                local item = NativeUI.CreateItem(anim.label, "thuc hien")
                sub:AddItem(item)
                table.insert(animItems, anim)
            end
        end

        sub.OnItemSelect = function(_, selectedItem, index)
            local ok, err = pcall(function()
                local animData = animItems[index]
                if animData and animData.dict and animData.name then
                    RequestAnimDict(animData.dict)
                    local time = 0
                    while not HasAnimDictLoaded(animData.dict) and time < 1000 do
                        Wait(10)
                        time = time + 10
                    end

                    if HasAnimDictLoaded(animData.dict) then
                        TaskPlayAnim(PlayerPedId(), animData.dict, animData.name, 8.0, -8.0, -1, 49, 0, false, false, false)
                    else
                        ShowNotification("khong tai duoc: " .. animData.dict)
                    end
                else
                    ShowNotification("anim khong hop le.")
                end
            end)
            if not ok then
                ShowNotification("loi xay ra: " .. tostring(err))
            end
        end
    else
        ShowNotification("khong tim thay danh sach: " .. option)
    end

    table.insert(subMenus, sub)
end

menuPool:RefreshIndex()

RegisterCommand("animlist", function()
    mainMenu:Visible(not mainMenu:Visible())
end, false)

RegisterCommand("e", function(_, args)
    if args[1] == "c" then
        ClearPedTasksImmediately(PlayerPedId())
        mainMenu:Visible(false)
        for _, sub in ipairs(subMenus) do
            sub:Visible(false)
        end
    end
end, false)

Citizen.CreateThread(function()
    while true do
        Wait(0)
        menuPool:ProcessMenus()
    end
end)
