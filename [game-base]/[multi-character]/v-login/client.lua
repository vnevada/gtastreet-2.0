local Client = {}

local playerLogin = false
local showMenu = false

local Keys = {
	["ESC"] = 322, ["F1"] = 288, ["F2"] = 289, ["F3"] = 170, ["F5"] = 166, ["F6"] = 167, ["F7"] = 168, ["F8"] = 169, ["F9"] = 56, ["F10"] = 57,
	["~"] = 243, ["1"] = 157, ["2"] = 158, ["3"] = 160, ["4"] = 164, ["5"] = 165, ["6"] = 159, ["7"] = 161, ["8"] = 162, ["9"] = 163, ["-"] = 84, ["="] = 83, ["BACKSPACE"] = 177,
	["TAB"] = 37, ["Q"] = 44, ["W"] = 32, ["E"] = 38, ["R"] = 45, ["T"] = 245, ["Y"] = 246, ["U"] = 303, ["P"] = 199, ["["] = 39, ["]"] = 40, ["ENTER"] = 18,
	["CAPS"] = 137, ["A"] = 34, ["S"] = 8, ["D"] = 9, ["F"] = 23, ["G"] = 47, ["H"] = 74, ["K"] = 311, ["L"] = 182,
	["LEFTSHIFT"] = 21, ["Z"] = 20, ["X"] = 73, ["C"] = 26, ["V"] = 0, ["B"] = 29, ["N"] = 249, ["M"] = 244, [","] = 82, ["."] = 81,
	["LEFTCTRL"] = 36, ["LEFTALT"] = 19, ["SPACE"] = 22, ["RIGHTCTRL"] = 70,
	["HOME"] = 213, ["PAGEUP"] = 10, ["PAGEDOWN"] = 11, ["DELETE"] = 178,
	["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
	["NENTER"] = 201, ["N4"] = 108, ["N5"] = 60, ["N6"] = 107, ["N+"] = 96, ["N-"] = 97, ["N7"] = 117, ["N8"] = 61, ["N9"] = 118
}


local canRelog = true

Citizen.CreateThread(function()
    while not playerLogin and not showMenu do
        Citizen.Wait(500)
        if not playerLogin and not showMenu then
            local IsLoaded = ESX.IsPlayerLoaded()
            if canRelog then
                if IsLoaded then
                    TriggerServerEvent('esx_multicharacter:relog')
                    exports.spawnmanager:setAutoSpawn(false)
                    Client.SelectCharacter()
                else
                    exports.spawnmanager:setAutoSpawn(false)
                    Client.SelectCharacter()
                end
            else
                if not IsLoaded then
                    exports.spawnmanager:setAutoSpawn(false)
                    Client.SelectCharacter()
                else
                    SetNuiFocus(false, false)
                    SendNUIMessage({
                        clearHint = true,
                    })
                end
            end
        end
    end
end)

RegisterCommand('switchchar', function(source)
    local playerId = GetPlayerServerId(PlayerId())

    if exports.core_function:GetPlayerAdmin() < 1 then return exports.core_function:Notify(playerId, 6000, 'error', 'Bạn không phải là Admin.') end
    TriggerServerEvent('vLogin:server:PlayerRelog')
    DoScreenFadeOut(1800)
    Client.SelectCharacter()
    while not IsScreenFadedOut() do Wait(100) end
    DoScreenFadeIn(5000)
end)

function Client.SelectCharacter()
    playerLogin = true
    showMenu = true
    local playerId = GetPlayerServerId(PlayerId())
    ESX.TriggerServerCallback('vLogin:server:GetPlayerCharacter', function(cb)
        Wait(1000)
        if cb.status then
            ESX.PlayerLoaded = false
		    ESX.PlayerData = {}
            -- TriggerServerEvent('esx_multicharacter:relog')
            if #cb.data == 0 then
                return TriggerServerEvent('vLogin:server:KickPlayer', GetPlayerServerId(PlayerId()), 'Bạn chưa có nhân vật, hãy đăng ký tại ucp.gtastreet.com.')
            else
                SendNUIMessage({
                    display = true,
                    clear = true,
                    type    = 'selectChar',
                })
            end 
            -- DoScreenFadeIn(300)
            SetNuiFocus(true, true)

            for i = 1, #cb.data do
                Client.ShowSelectCharacter(cb.data[i])
            end
            showMenu = true
            local playerPed = PlayerPedId()
            SetPedAoBlobRendering(playerPed, false)
            SetEntityAlpha(playerPed, 0)
            SetNuiFocus(true, true)
        end
    end, playerId)
end

function Client.ShowSelectCharacter(data)
    SendNUIMessage({
        display = true,
        type    = 'selectChar',
        firstName       = data.firstname,
        lastName        = data.lastname,
        identifier      = data.identifier
    })
end

local cam

RegisterNUICallback('SelectCharacter', function(data, cb)
    SetNuiFocus(false, false)
    ESX.TriggerServerCallback('vLogin:server:GetSexData', function(cb)
        local model = 'mp_m_freemode_01'
        if cb[1].gender == 'Nữ' then
            model = 'mp_f_freemode_01'
        end
        local pData = json.decode(cb[1].appearance)
        if pData ~= nil then
            model = pData.model
        end
        exports.spawnmanager:forceRespawn()
        exports.spawnmanager:spawnPlayer({
            x = -17.572,
            y = -984.587,
            z = 83.379,
            heading = 177.48,
            model = model,
            skipFade = true
        }, function()             
            local playerPed = PlayerPedId()
            SetPedAoBlobRendering(playerPed, false)
            SetEntityAlpha(playerPed, 0)
            SetNuiFocus(true, true)
            SetEntityMaxHealth(playerPed, 200)

            cam = CreateCamWithParams("DEFAULT_SCRIPTED_CAMERA", -18.448, -984.797, 186.192, 0.00, 0.00, 0.00, 80.00, 0, 0)
            SetCamActive(cam, true)
            RenderScriptCams(true, false, 1, true, true)
            SetEntityCoords(PlayerPedId(), -17.572, -984.587, 83.379)
            FreezeEntityPosition(PlayerPedId(), true)
            SetEntityInvincible(PlayerPedId(), true)
        end)
    end, data.identifier)

end)

RegisterNUICallback('SelectedCharacter', function(data, cb)
    local lastSplit = string.find(data.identifier, ':')
    local charId = string.sub(data.identifier, 0, lastSplit-1)
    -- local charId = string.gsub(charId, 'char', '')
    TriggerServerEvent('esx:server:loadPlayer', data.identifier, GetPlayerServerId(PlayerId()))

    playerLogin = true
    showMenu = true

    ESX.TriggerServerCallback('vLogin:server:GetPlayerData', function(cb)
        if cb.appearance then
            Wait(2000)
            TriggerEvent('v-appearance:client:OpenCharacterCreation', GetPlayerServerId(PlayerId()))
        else
            TriggerEvent('v-appearance:client:LoadPlayerSkinFromServerId', GetPlayerServerId(PlayerId()))
        end
        SetNuiFocus(false, false)
        SendNUIMessage({
            display = false,
            clearHint = true,
            clear = true,
        })
        playerLogin = true
        showMenu = true

        RenderScriptCams(false, false, 0, true, true)
        SetCamActive(cam, false)
        DestroyCam(cam, true)

        FreezeEntityPosition(PlayerPedId(), true)
        SetEntityInvincible(PlayerPedId(), true)
        local alert = lib.alertDialog({
            header = 'Xác nhận tham gia',
            content = 'Để tránh trường hợp Bug Map khi đăng nhập, bạn hãy bấm Spawn khi xung quanh bạn đã tải xong Map.',
            centered = true,
            cancel = false,
            labels = {
                confirm = 'Spawn'
            }
        })
    
        if alert then
            FreezeEntityPosition(PlayerPedId(), false)
            SetEntityInvincible(PlayerPedId(), false)
        end
        
    end, data.identifier)
    SetNuiFocus(false, false)
    cb('ok')
end)

RegisterNUICallback('RestartPanel', function(data, cb)
    SendNUIMessage({
        display = false,
        clear = true,
    })
    Client.SelectCharacter()
    cb('ok')
end)

RegisterCommand('reloadskin', function()
    local playerId = GetPlayerServerId(PlayerId())
    TriggerEvent('v-appearance:client:LoadPlayerSkinFromServerId', playerId)
    for _, v in pairs(GetGamePool("CObject")) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
    Wait(2000)
    if LocalPlayer.state.InPrison then
        TriggerEvent('vPrison:client:ReupdateClothing')
    end
end)

RegisterCommand('fixprop', function()
    for _, v in pairs(GetGamePool("CObject")) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
end)

RegisterCommand('fixprops', function()
    for _, v in pairs(GetGamePool("CObject")) do
        if IsEntityAttachedToEntity(PlayerPedId(), v) then
            SetEntityAsMissionEntity(v, true, true)
            DeleteObject(v)
            DeleteEntity(v)
        end
    end
end)