-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local ActiveObjects = {}
local WaitResponse = {}
ESX = exports["es_extended"]:getSharedObject()

-----------------------------------------------------------------------------------------------------------------------------------------
-- ONRESOURCESTART
-----------------------------------------------------------------------------------------------------------------------------------------
-- AddEventHandler("onResourceStart",function(Resource)
-- 	if (GetCurrentResourceName() == Resource) then
--         local LoadFile = LoadResourceFile(GetCurrentResourceName(),"./objects.json")
--         if LoadFile then
--             local Objects = json.decode(LoadFile)
--             if type(Objects) == "table" then
--                 ActiveObjects = Objects
--             end
--         end

--         Wait(1000)
--         TriggerClientEvent("placeobj:client:SyncObjects",-1,ActiveObjects)
-- 	end 
-- end)


AddEventHandler("onResourceStart", function(resource)
    if resource == GetCurrentResourceName() then
        SaveResourceFile(GetCurrentResourceName(), "objects.json", "[]", -1)
        print("[PlaceObj] objects.json cleared (server).")
    end
end)

AddEventHandler("onResourceStop", function(resource)
    if resource == GetCurrentResourceName() then
        SaveResourceFile(GetCurrentResourceName(), "objects.json", "[]", -1)
        print("[PlaceObj] objects.json cleared (server).")
    end
end)


-----------------------------------------------------------------------------------------------------------------------------------------
-- PlaceObjMenu
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("placeobj:server:PlaceObjMenu", function(data)
    local src = source
    local itemName, model

    if type(data) == "table" then
        -- coming from client with a selected variant
        itemName = data.name
        model = data.model
    else
        -- fallback to old behavior
        itemName = data
        model = Config.PropList[data] and Config.PropList[data].prop
    end

    PlaceObj(src, itemName, model)
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- PLACEOBJ
-----------------------------------------------------------------------------------------------------------------------------------------
function PlaceObj(source, itemName, model)
    if not source or not itemName then return end

    -- if no explicit model is passed, fallback to Config.PropList
    local Prop = model or (Config.PropList[itemName] and Config.PropList[itemName].prop)
    if not Prop then return end

    local Number = (#WaitResponse + 1)
    WaitResponse[Number] = true

    -- send to client with chosen prop
    TriggerClientEvent("placeobj:client:AddObject", source, itemName, Prop, Number)

    while (not ActiveObjects[Number] and WaitResponse[Number]) do
        Wait(10)
    end

    return ActiveObjects[Number]
end
exports("PlaceObj", PlaceObj)

RegisterNetEvent("placeobj:server:PlaceObj",PlaceObj)

RegisterNetEvent("placeobj:server:PlaceObjMenu",function(Item)
    local src = source
    PlaceObj(src,Item)
end)

RegisterCommand(Config.Command,function(source,Message)
    local src = source
    local pSource = Player(src)
    if not Config.Perm or Functions.Permission(src, Config.Perm) then
        local xPlayer = ESX.GetPlayerFromId(src)
            
        if Player(src).state.factionCategory == 'police' then
		    TriggerClientEvent("placeobj:client:Open", src)
        end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLACEOBJ:SERVER:ADDOBJECT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("placeobj:server:AddObject", function(Object)
    local src = source
    local Identifier = exports.identifier:GetIdentifier(src, "license")
    if not Identifier then
        TriggerEvent("placeobj:server:Cancel", Object.id)
        return
    end

    if Config.RemoveItem then
        if not Functions.RemoveItem(src, Object.name, 1) then
            TriggerEvent("placeobj:server:Cancel", Object.id)
            return
        end
    end

    ActiveObjects[Object.id] = {
        id = Object.id,
        name = Object.name,
        model = Object.model,
        label = Object.label,
        PlaceBy = Object.PlaceBy,
        coords = { x = Object.x, y = Object.y, z = Object.z, rx = Object.rx, ry = Object.ry, rz = Object.rz}, 
        heading = Object.h,
        owner = Identifier
    }

    SaveResourceFile(GetCurrentResourceName(), "objects.json", json.encode(ActiveObjects, { indent = true }), -1)

    TriggerClientEvent("placeobj:client:UpdateObject", -1, ActiveObjects[Object.id])
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLACEOBJ:SERVER:CANCEL
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("placeobj:server:Cancel",function(Number)
    if not WaitResponse[Number] then return end
    WaitResponse[Number] = nil
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLACEOBJ:SERVER:REMOVEOBJECT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("placeobj:server:RemoveObject", function(Number)
    local src = source
    if not Player(src).state.factionCategory == 'police' then
        return
    end
    local Object = ActiveObjects[Number]
	if not Object then return end

	local Item = Object.name
    if not Item then return end

    if Config.RemoveItem then
        Functions.AddItem(src,Item,1)
    end

    ActiveObjects[Number] = nil
    SaveResourceFile(GetCurrentResourceName(),"objects.json",json.encode(ActiveObjects,{ indent = true }),-1)
    TriggerClientEvent("placeobj:client:RemoveObject",-1,Number)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLACEOBJ:SERVER:CONNECT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("placeobj:server:Connect",function(source)
	TriggerClientEvent("placeobj:client:SyncObjects",source,ActiveObjects)
end)

Functions.Connect()

lib.versionCheck("jesusbgk/placeobj")









RegisterCommand("objclearall", function(src)
    ActiveObjects = {}
    WaitResponse = {}

    TriggerClientEvent("placeobj:client:ClearAll", -1)
    TriggerEvent("PlaceObj:server:RemoveBlipAll")
    TriggerEvent("PlaceObj:server:removePed:removeAll")

    SaveResourceFile(GetCurrentResourceName(), "objects.json", "[]", -1)
    print("^3[PlaceObj]^7 All objects deleted.")
end)
