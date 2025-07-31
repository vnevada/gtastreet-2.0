function Draw3DText(coords, text)
    SetTextColour(255,255,255,255)
    SetTextScale(0.2, 0.2)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentString('<font face="Roboto">'..text..'</font>')
    SetDrawOrigin(coords.x, coords.y, coords.z+0.4, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

function AttachEntityToPed(prop,bone_ID,x,y,z,RotX,RotY,RotZ)
	BoneID = GetPedBoneIndex(PlayerPedId(), bone_ID)
	obj = CreateObject(GetHashKey(prop),  1729.73,  6403.90,  34.56,  true,  true,  true)
	vX,vY,vZ = table.unpack(GetEntityCoords(PlayerPedId()))
	xRot, yRot, zRot = table.unpack(GetEntityRotation(PlayerPedId(),2))
	AttachEntityToEntity(obj,  PlayerPedId(),  BoneID, x,y,z, RotX,RotY,RotZ,  false, false, false, false, 2, true)
	return obj
end

function IsPlayerInVehicle()
    local results = false
    local v = GetVehiclePedIsIn(PlayerPedId(), false)
    if v ~= 0 then results = true end
    return results, GetVehiclePedIsIn(PlayerPedId(), false)
end