-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
ObjectList = {}
InitObjects = {}

local ESX = exports["es_extended"]:getSharedObject()

local Target = not Config.ForceKeyRemoval and GetResourceState("ox_target"):find("start")

local Points = {}
local Selected
local Placing = false

local CallbackRegistry = {}

function RegisterPlaceObjCallback(name, fn)
    --print("RegisterPlaceObjCallback:", name, fn) -- comma-separated
    CallbackRegistry[name] = fn
    --print("Current registry:", json.encode(CallbackRegistry)) -- encode table so you can see keys
end
exports("RegisterPlaceObjCallback", RegisterPlaceObjCallback)

function GetPlaceObjCallback(name)
    return CallbackRegistry[name]
end
exports("GetPlaceObjCallback", GetPlaceObjCallback)



-- UI Command
-- show helper
-- RegisterCommand("showhelper", function()
--     SendNUIMessage({
--         action = "show"
--     })
--     SetNuiFocus(false, false) -- no input lock
-- end)

-- -- hide helper
-- RegisterCommand("hidehelper", function()
--     SendNUIMessage({
--         action = "hide"
--     })
-- end)


-----------------------------------------------------------------------------------------------------------------------------------------
-- EDITOBJECT
-----------------------------------------------------------------------------------------------------------------------------------------
function EditObject(Object)
    TriggerServerEvent("placeobj:server:PlaceObjectWithPos", Object)
end
exports("EditObject", EditObject)


-----------------------------------------------------------------------------------------------------------------------------------------
-- ADDOBJECT
-----------------------------------------------------------------------------------------------------------------------------------------
local function AddObject(Name, Prop, Number, x, y, z, rx, ry, rz)
	-- print("AddObject", Name, Prop, Number, x, y, z, rx, ry, rz)
	if Placing == true then return end
	
	local Ped = cache.ped
	local Object
	Placing = true

	ShowPlacementHelp()
	Wait(100)

	CreateThread(function()
		local boneIndex = GetPedBoneIndex(Ped, 0x2e28)
		local PlayerCoords = GetWorldPositionOfEntityBone(Ped, boneIndex)
		local Forward
		local PlacePos
		local rotX, rotY, rotZ

		lib.requestModel(Prop)

		if x ~= nil and y ~= nil and z ~= nil then
			Object = CreateObjectNoOffset(Prop, x, y, z, false, false, false)
			PlacePos = vector3(x, y, z) -- start editing from actual pos
			rotX, rotY, rotZ = rx or 0.0, ry or 0.0, rz or 0.0
			-- print("Using provided position and rotation:", x, y, z, rotX, rotY, rotZ)
		else
			local boneIndex = GetPedBoneIndex(Ped, 0x2e28)
			local PlayerCoords = GetWorldPositionOfEntityBone(Ped, boneIndex)
			local Forward = GetEntityForwardVector(Ped)
			PlacePos = PlayerCoords + Forward * 2.0 + vector3(0, 0, 0.5)

			Object = CreateObjectNoOffset(Prop, PlacePos.x, PlacePos.y, PlacePos.z, false, false, false)
			rotX, rotY, rotZ = 0.0, 0.0, GetEntityHeading(Ped)
			-- print("Using default position and rotation:", PlacePos.x, PlacePos.y, PlacePos.z, rotX, rotY, rotZ)
		end
		
		SetEntityAlpha(Object, 160, true)
		SetEntityCollision(Object, false, false)
		SetEntityCompletelyDisableCollision(Object, true, true)
		FreezeEntityPosition(Object, true)

		while Placing do
			DisablePlayerFiring(Ped, true)
			DisableControlAction(0, 24, true)
			DisableControlAction(0, 25, true)
			DisableControlAction(0, 257, true)
			DisableControlAction(0, 44, true)
			DisableControlAction(0, 38, true)
			DisableControlAction(0, 14, true)
			DisableControlAction(0, 15, true)
            DisableControlAction(0, 37, true)
            DisableControlAction(0, 20, true)
			DisableControlAction(0, 26, true)

			local step = Config.Sensitive
			Forward = GetEntityForwardVector(Ped)
            local Right = vector3(-Forward.y, Forward.x, 0.0)
			local key = Config.EditKey

			if IsControlPressed(0, key.IncreaseX) then PlacePos = PlacePos + Forward * step.x end
			if IsControlPressed(0, key.DecreaseX) then PlacePos = PlacePos - Forward * step.x end
			if IsControlPressed(0, key.IncreaseY) then PlacePos = PlacePos + Right   * step.y end
            if IsControlPressed(0, key.DecreaseY) then PlacePos = PlacePos - Right * step.y end
			
			if IsDisabledControlPressed(0, key.IncreaseZ) then PlacePos = PlacePos + vector3(0,0, step.z) end
			if IsDisabledControlPressed(0, key.DecreaseZ) then PlacePos = PlacePos - vector3(0,0, step.z) end

			-- if IsControlPressed(0, key.IncreaseZ)  then PlacePos = PlacePos + vector3(0,0, step.z) end
			-- if IsControlPressed(0, key.DecreaseZ)  then PlacePos = PlacePos - vector3(0,0, step.z) end

			if IsDisabledControlPressed(0, key.IncreaseRotZ) then rotZ = rotZ + step.rz end
			if IsDisabledControlPressed(0, key.DecreaseRotZ) then rotZ = rotZ - step.rz end
			if IsDisabledControlPressed(0, key.IncreaseRotX) then rotX = rotX + step.rx end
			if IsDisabledControlPressed(0, key.DecreaseRotX) then rotX = rotX - step.rx end

			SetEntityCoords(Object, PlacePos.x, PlacePos.y, PlacePos.z, false, false, false, true)
			SetEntityRotation(Object, rotX, rotY, rotZ, 2, true)

			if IsDisabledControlJustPressed(0, 24) or IsDisabledControlJustPressed(0, 257) then
				Placing = false
				local x, y, z   = table.unpack(GetEntityCoords(Object))
				local rx, ry, rz = table.unpack(GetEntityRotation(Object, 2))
				local playerData = ESX.GetPlayerData()
				local charName = ("%s %s"):format(playerData.firstName, playerData.lastName)

				local ObjectData = {
					id = Number,
                    name = Name,
					PlaceBy = charName,
					label = Config.PropList[Name].label,
					model = Prop,
					x = tonumber(string.format("%.3f", x)),
					y = tonumber(string.format("%.3f", y)),
					z = tonumber(string.format("%.3f", z)),
					rx = tonumber(string.format("%.3f", rx)),
					ry = tonumber(string.format("%.3f", ry)),
					rz = tonumber(string.format("%.3f", rz)),
				}

				if Object and DoesEntityExist(Object) then
					DeleteEntity(Object)
					Object = nil
				end
                HidePlacementHelp()

				lib.notify({ title = 'Place ' .. Config.PropList[Name].label, description = 'Successfully', type = 'success'})
				TriggerServerEvent("placeobj:server:AddObject", ObjectData)



				  -- run onPlace callback if defined
                local cbName = Config.PropList[Name].onPlace
				-- print(cbName)
				if cbName then
                    local cb = GetPlaceObjCallback(cbName)
					-- print(cb)
					if cb then
						cb(ObjectData) -- call with object info
					else
						-- print(("[placeobj] Warning: onPlace callback '%s' not found"):format(cbName))
					end
				end
			end

			if IsDisabledControlJustPressed(0, 25) then
				Placing = false
				if Object and DoesEntityExist(Object) then
					DeleteEntity(Object)
					Object = nil
				end
				HidePlacementHelp()
				TriggerServerEvent("placeobj:server:Cancel", Number)
			end

			Wait(10)
		end
	end)
end
exports("AddObject", AddObject)
RegisterNetEvent("placeobj:client:AddObject", AddObject)



-----------------------------------------------------------------------------------------------------------------------------------------
-- REMOVEOBJECT
-----------------------------------------------------------------------------------------------------------------------------------------
local function RemoveObject(Number)
    local Object = ObjectList[Number]
    if Object and Object.entity and DoesEntityExist(Object.entity) then
        if Target then
            exports.ox_target:removeLocalEntity(Object.entity)
        else
            RemovePoint(Object.id)
        end

        DeleteEntity(Object.entity)
        InitObjects[Number] = nil
    end

	TriggerServerEvent("PlaceObj:server:RemoveBlip", Object)

    if Object and Config.PropList[Object.name] and Config.PropList[Object.name].onRemove then
        local cbName = Config.PropList[Object.name].onRemove
        local cb = GetPlaceObjCallback(cbName)
        if cb then
            cb(Object) -- pass the object being removed
        else
            print(("[placeobj] Warning: onRemove callback '%s' not found"):format(cbName))
        end
    end

    ObjectList[Number] = nil
end


exports("RemoveObject",RemoveObject)

RegisterNetEvent("placeobj:client:RemoveObject",RemoveObject)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLACEOBJ:CLIENT:UPDATEOBJECT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("placeobj:client:UpdateObject",function(Object)
	ObjectList[Object.id] = Object
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLACEOBJ:CLIENT:SYNCOBJECTS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("placeobj:client:SyncObjects",function(Objects)
	ObjectList = Objects
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- TARGETOPTIONS
-----------------------------------------------------------------------------------------------------------------------------------------
local function TargetOptions(Object)
	local Options = {
		{
			label = "Remove",
			icon = "fa-solid fa-hand",
			distance = 1.0,
			onSelect = function(data)
				TriggerServerEvent("placeobj:server:RemoveObject",Object.id)
			end
		},
		-- {
		-- 	label = "Edit Object",
		-- 	icon = "fa-solid fa-hand",
		-- 	distance = 1.0,
		-- 	onSelect = function(data)

		-- 		TriggerServerEvent("placeobj:server:RemoveObject",Object.id)

		-- 	end
		-- },
	}

	local Prop = Config.PropList[Object.name]
	if Prop.options then
		for k,v in pairs(Prop.options) do
			if v.event then
				v.onSelect = function(data)
					TriggerEvent(v.event,Object)
				end
			elseif v.serverEvent then
				v.onSelect = function(data)
					TriggerServerEvent(v.serverEvent,Object)
				end
			end

			Options[#Options + 1] = v
		end
	end

	return Options
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- REGISTERCONTEXTMENU
-----------------------------------------------------------------------------------------------------------------------------------------
local function RegisterContextMenu(Object)
	local Options = {
		{
			title = "Remove",
			description = "Remove " .. Object.label,
			icon = "fa-solid fa-hand",
			iconAnimation = "beat",
			onSelect = function(data)
				TriggerServerEvent("placeobj:server:RemoveObject",Object.id)
			end
		},
		{
			title = "Edit Object",
			description = "Move or rotate " .. Object.label,
			icon = "fa-solid fa-arrows-rotate",
			iconAnimation = "beat",
			onSelect = function(data)
				local data = Object
				TriggerServerEvent("placeobj:server:RemoveObject", data.id)
				EditObject(data)
			end
		},
	}

	local Prop = Config.PropList[Object.name]
	if Prop.options then
		for k,v in pairs(Prop.options) do
			if v.event then
				v.onSelect = function(data)
					TriggerEvent(v.event,Object)
				end
			elseif v.serverEvent then
				v.onSelect = function(data)
					TriggerServerEvent(v.serverEvent,Object)
				end
			end

			Options[#Options + 1] = {
				title = v.label,
				description = v.label.." " .. Prop.label,
				icon = v.icon,
				iconAnimation = "beat",
				onSelect = v.onSelect
			}
		end
	end

	

	lib.registerContext({
		id = Object.name.."_"..Object.id.."_menu",
		title = "Interact Object Placed by "..Object.PlaceBy,
		options = Options
	})
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- ADDPOINT
-----------------------------------------------------------------------------------------------------------------------------------------
local function AddPoint(Object)
	Points[Object.id] = lib.points.new({
		coords = vec3(Object.coords.x,Object.coords.y,Object.coords.z),
		distance = 2.0
	})

	local Point = Points[Object.id]

	function Point:onEnter()
		Selected = Object
	end
	 
	function Point:onExit()
		Selected = nil
	end

	RegisterContextMenu(Object)
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- REMOVEPOINT
-----------------------------------------------------------------------------------------------------------------------------------------
function RemovePoint(Id)
	local Point = Points[Id]
	Point:remove()
	Points[Id] = nil
	Selected = nil
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- INTERACT
-----------------------------------------------------------------------------------------------------------------------------------------
local Interact = lib.addKeybind({
	name = "PlaceObj",
	description = "Interact with objects when prompted",
	defaultKey = "E",
	onReleased = function(self)
		if not Selected then return end
		
		if LocalPlayer.state.factionCategory == 'police' then
            lib.showContext(Selected.name.."_"..Selected.id.."_menu")
        else
            lib.notify({
                title = "Access Denied",
                description = "Only police can use this menu.",
                type = "error"
            })
			return
        end
		lib.showContext(Selected.name.."_"..Selected.id.."_menu")
	end
})
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREAD OBJECTS
-----------------------------------------------------------------------------------------------------------------------------------------
CreateThread(function()
	while true do
		local TimeDistance = 999
		local Coords = GetEntityCoords(cache.ped)
		for k,v in pairs(ObjectList) do
			local Object = v
			local Distance = #(Coords - vec3(Object.coords.x,Object.coords.y,Object.coords.z))
			if Distance <= 100 then
				if not InitObjects[k] then
					lib.requestModel(Object.model)

					InitObjects[k] = CreateObjectNoOffset(Object.model,Object.coords.x,Object.coords.y,Object.coords.z,false,false,false)

					while not DoesEntityExist(InitObjects[k]) do
						Wait(40)
					end

					local propConfig = Config.PropList[Object.name]
					if propConfig and propConfig.SnapToGround then
						PlaceObjectOnGroundProperly(InitObjects[k])
					end

                    if propConfig and propConfig.Invincible then
                        SetEntityInvincible(InitObjects[k], true)
                    end
					
					if propConfig and propConfig.proof then
						SetEntityProofs(InitObjects[k],
							propConfig.proof.bulletProof or false,
							propConfig.proof.fireProof or false,
							propConfig.proof.explosionProof or false,
							propConfig.proof.collisionProof or false,
							propConfig.proof.meleeProof or false,
							propConfig.proof.steamProof or false,
							propConfig.proof.p7 or false,
							propConfig.proof.drownProof or false
						)
					end

					FreezeEntityPosition(InitObjects[k], true)
					SetEntityRotation(InitObjects[k], Object.coords.rx, Object.coords.ry, Object.coords.rz, 2, true)

					Object.entity = InitObjects[k]

					if Target then
						exports.ox_target:addLocalEntity(Object.entity,TargetOptions(Object))
					else
						AddPoint(Object)
					end
				end
			else
				if InitObjects[k] then
					if Object.entity and DoesEntityExist(Object.entity) then
						if Target then
							exports.ox_target:removeLocalEntity(Object.entity)
						else
							RemovePoint(Object.id)
						end

						DeleteEntity(Object.entity)
					end
					
					InitObjects[k] = nil
				end
			end
		end

		Wait(TimeDistance)
	end
end)


-----------------------------------------------------------------------------------------------------------------------------------------
-- THREAD START (menu builder)
-----------------------------------------------------------------------------------------------------------------------------------------
CreateThread(function()
	local MainOptions = {}

	for k,v in pairs(Config.PropList) do
		local Icon = v.icon or "table"

		if v.propPattern then
			local max = v.maxVariants or 20
			local usePadding = v.padding or false  -- add "padding = true" in config if you want zero-padded (_01)
			local VariantOptions = {}

			for i = 1, max do
				local variantModel

				if usePadding then
					variantModel = string.format(v.propPattern:gsub("%%d","%%02d"), i)
				else
					variantModel = string.format(v.propPattern, i)
				end

				-- image fallback
				local defaultImg = v.default or "default"
				local imgPath = "nui://placeobj/images/"..variantModel..".png"
				local image = imgPath
				if not LoadResourceFile(GetCurrentResourceName(), "web/build/images/"..variantModel..".png") then
					image = "nui://placeobj/images/"..defaultImg..".png"
				end

				VariantOptions[#VariantOptions + 1] = {
					title = ("%s #%d"):format(v.label, i),
					description = "Model: "..variantModel,
					icon = Icon,
					iconAnimation = "beat",
					image = image,
					onSelect = function()
						-- print("[PlaceObj] Selected model:" .. k .. ' ' .. variantModel)
						TriggerServerEvent("placeobj:server:PlaceObjMenu", {
							name = k,
							model = variantModel
						})
					end
				}
			end

			lib.registerContext({
				id = k.."_variants_menu",
				title = v.label.." Variants",
				options = VariantOptions
			})

			MainOptions[#MainOptions + 1] = {
				title = v.label,
				description = ("Variants: 1-%d"):format(max),
				icon = Icon,
				iconAnimation = "beat",
				image = "nui://placeobj/images/"..(v.default or string.format(v.propPattern,1))..".png",
				onSelect = function()
					lib.showContext(k.."_variants_menu")
				end
			}

		else
			local imgPath = "nui://placeobj/images/"..v.prop..".png"
			local image = imgPath
			local defaultImg = v.default or "default"

			if not LoadResourceFile(GetCurrentResourceName(), "web/build/images/"..v.prop..".png") then
				image = "nui://placeobj/images/"..defaultImg..".png"
			end

			MainOptions[#MainOptions + 1] = {
				title = v.label,
				description = "Prop: "..v.prop,
				icon = Icon,
				iconAnimation = "beat",
				image = image,
				onSelect = function()
					--print("[PlaceObj] Selected model:" .. k .. ' ' .. v.prop)
					TriggerServerEvent("placeobj:server:PlaceObjMenu", {
						name = k,
						model = v.prop
					})
				end
			}
		end
	end

	lib.registerContext({
		id = "placeobj_menu",
		title = "Place Objects",
		options = MainOptions
	})
end)


--------
-- Clear All
--------
RegisterNetEvent("placeobj:client:ClearAll", function()
	for k,v in pairs(ObjectList) do
		local Object = v
		if Object.entity and DoesEntityExist(Object.entity) then
			if Target then
				exports.ox_target:removeLocalEntity(Object.entity)
			else
				RemovePoint(Object.id)
			end
			DeleteEntity(Object.entity)
		end
	end

	ObjectList = {}
	InitObjects = {}
	Points = {}
	Selected = nil
	print("[PlaceObj] Cleared all objects.")
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- ON RESOURCE STOP
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("onResourceStop", function(resource)
	if resource == GetCurrentResourceName() then
		for k, v in pairs(ObjectList) do
			local Object = v
			if Object.entity and DoesEntityExist(Object.entity) then
				if Target then
					exports.ox_target:removeLocalEntity(Object.entity)
				else
					RemovePoint(Object.id)
				end
				DeleteEntity(Object.entity)
			end
		end

		ObjectList = {}
		InitObjects = {}
		Points = {}
		Selected = nil
		print("[PlaceObj] Cleared all objects (client).")
	end
end)


-----------------------------------------------------------------------------------------------------------------------------------------
-- OPEN
-----------------------------------------------------------------------------------------------------------------------------------------
local function Open()
	lib.showContext("placeobj_menu")
end

exports("Open",Open)

RegisterNetEvent("placeobj:client:Open", Open)


function ShowPlacementHelp()
	SendNUIMessage({
		action = "show"
	})
	SetNuiFocus(false, false)
end


function HidePlacementHelp()
	SendNUIMessage({
		action = "hide"
	})
end

