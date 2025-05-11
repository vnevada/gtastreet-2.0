local self = GetSelf()

function TriggerNetEvent(event, ...)
    if GetConvar('fiveguard_enable', 'true') == 'true' then
        exports["fiveguard"]:ExecuteServerEvent(event, ...)
    else TriggerServerEvent(event, ...)
    end
end

function Draw2DText(x, y, string)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextScale(0.3, 0.3)
	SetTextColour(136, 175, 128, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextEdge(1, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextOutline()
    SetTextJustification(0)

	BeginTextCommandDisplayText("STRING")
	
    AddTextComponentSubstringPlayerName('<font face="Roboto">' .. string .. '</font>')
    EndTextCommandDisplayText(x, y)
end

function Draw3DText(coords, string)
    SetTextColour(255, 255, 255, 255)
    SetTextScale(0.4, 0.3)
    SetTextFont(8)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextCentre(true)

    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName('<font face="Roboto">' .. string .. '</font>')
    SetDrawOrigin(coords.x, coords.y, coords.z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

function cObject(hash, x, y, z, rot, isNetwork)
    RequestModel(hash)
    
    while not HasModelLoaded(hash) do
        Wait(5)
    end

    local Object = CreateObject(hash, x, y, z, isNetwork, true, false)

    while not DoesEntityExist(Object) do
        Wait(5)
    end

    SetModelAsNoLongerNeeded(hash)
    FreezeEntityPosition(Object, true)
    SetEntityInvincible(Object, true)

    if rot then
        SetEntityRotation(Object, rot.p, rot.r, rot.y)
    end
    
    return Object
end