local isRDR = not TerraingridActivate and true or false

local chatInputActive = false
local chatInputActivating = false
local chatLoaded = false

RegisterNetEvent('chatMessage')
RegisterNetEvent('chat:addTemplate')
RegisterNetEvent('chat:addMessage')
RegisterNetEvent('chat:addSuggestion')
RegisterNetEvent('chat:addSuggestions')
RegisterNetEvent('chat:addMode')
RegisterNetEvent('chat:removeMode')
RegisterNetEvent('chat:removeSuggestion')
RegisterNetEvent('chat:clear')

-- internal events
RegisterNetEvent('__cfx_internal:serverPrint')

RegisterNetEvent('_chat:messageEntered')

--deprecated, use chat:addMessage
AddEventHandler('chatMessage', function(author, color, text)
  local args = { text }
  if author ~= "" then
    table.insert(args, 1, author)
  end
  SendNUIMessage({
    type = 'ON_MESSAGE',
    message = {
      color = color,
      multiline = true,
      args = args
    }
  })
end)

AddEventHandler('__cfx_internal:serverPrint', function(msg)
  --print(msg)

  SendNUIMessage({
    type = 'ON_MESSAGE',
    message = {
      templateId = 'print',
      multiline = true,
      args = { msg },
      mode = '_global'
    }
  })
end)

-- addMessage
local addMessage = function(message)
  if type(message) == 'string' then
    message = {
      args = { message }
    }
  end

  SendNUIMessage({
    type = 'ON_MESSAGE',
    message = message
  })
end

exports('addMessage', addMessage)
AddEventHandler('chat:addMessage', addMessage)

-- addSuggestion
local addSuggestion = function(name, help, params)
  SendNUIMessage({
    type = 'ON_SUGGESTION_ADD',
    suggestion = {
      name = name,
      help = help,
      params = params or nil
    }
  })
end

exports('addSuggestion', addSuggestion)
AddEventHandler('chat:addSuggestion', addSuggestion)

AddEventHandler('chat:addSuggestions', function(suggestions)
  for _, suggestion in ipairs(suggestions) do
    SendNUIMessage({
      type = 'ON_SUGGESTION_ADD',
      suggestion = suggestion
    })
  end
end)

AddEventHandler('chat:removeSuggestion', function(name)
  SendNUIMessage({
    type = 'ON_SUGGESTION_REMOVE',
    name = name
  })
end)

AddEventHandler('chat:addMode', function(mode)
  SendNUIMessage({
    type = 'ON_MODE_ADD',
    mode = mode
  })
end)

AddEventHandler('chat:removeMode', function(name)
  SendNUIMessage({
    type = 'ON_MODE_REMOVE',
    name = name
  })
end)

AddEventHandler('chat:addTemplate', function(id, html)
  SendNUIMessage({
    type = 'ON_TEMPLATE_ADD',
    template = {
      id = id,
      html = html
    }
  })
end)

AddEventHandler('chat:clear', function(name)
  SendNUIMessage({
    type = 'ON_CLEAR'
  })
end)

RegisterNUICallback('chatResult', function(data, cb)
  chatInputActive = false
  SetNuiFocus(false)

  if not data.canceled then
    local id = PlayerId()

    --deprecated
    local r, g, b = 0, 0x99, 255

    if data.message:sub(1, 1) == '/' then
      ExecuteCommand(data.message:sub(2))
    else
      TriggerServerEvent('_chat:messageEntered', GetPlayerName(id), { r, g, b }, data.message, data.mode)
    end
  end
  LocalPlayer.state:set('TypingIndicator', false, true)
  cb('ok')
end)

local function refreshCommands()
  if GetRegisteredCommands then
    local registeredCommands = GetRegisteredCommands()

    local suggestions = {}

    for _, command in ipairs(registeredCommands) do
        if IsAceAllowed(('command.%s'):format(command.name)) and command.name ~= 'toggleChat' then
            table.insert(suggestions, {
                name = '/' .. command.name,
                help = ''
            })
        end
    end

    TriggerEvent('chat:addSuggestions', suggestions)
  end
end

local function refreshThemes()
  local themes = {}

  for resIdx = 0, GetNumResources() - 1 do
    local resource = GetResourceByFindIndex(resIdx)

    if GetResourceState(resource) == 'started' then
      local numThemes = GetNumResourceMetadata(resource, 'chat_theme')

      if numThemes > 0 then
        local themeName = GetResourceMetadata(resource, 'chat_theme')
        local themeData = json.decode(GetResourceMetadata(resource, 'chat_theme_extra') or 'null')

        if themeName and themeData then
          themeData.baseUrl = 'nui://' .. resource .. '/'
          themes[themeName] = themeData
        end
      end
    end
  end

  SendNUIMessage({
    type = 'ON_UPDATE_THEMES',
    themes = themes
  })
end

AddEventHandler('onClientResourceStart', function(resName)
  Wait(500)

  refreshCommands()
  refreshThemes()
end)

AddEventHandler('onClientResourceStop', function(resName)
  Wait(500)

  refreshCommands()
  refreshThemes()
end)

RegisterNUICallback('loaded', function(data, cb)
  TriggerServerEvent('chat:init')

  refreshCommands()
  refreshThemes()

  chatLoaded = true

  cb('ok')
end)

local CHAT_HIDE_STATES = {
  SHOW_WHEN_ACTIVE = 0,
  ALWAYS_SHOW = 1,
  ALWAYS_HIDE = 2
}

local kvpEntry = GetResourceKvpString('hideState')
-- local chatHideState = kvpEntry and tonumber(kvpEntry) or CHAT_HIDE_STATES.ALWAYS_SHOW
local chatHideState = CHAT_HIDE_STATES.ALWAYS_SHOW

local isFirstHide = true

if not isRDR then
  -- if RegisterKeyMapping then
  --   RegisterKeyMapping('toggleChat', 'Toggle chat', 'keyboard', 'l')
  -- end

RegisterCommand('chatbox', function(source, args)
    chatHideState = CHAT_HIDE_STATES.ALWAYS_SHOW
    if args[1] == 'hide' then
      chatHideState = CHAT_HIDE_STATES.ALWAYS_HIDE   
    end

    isFirstHide = false

    SetResourceKvp('hideState', tostring(chatHideState))
  end, false)
end

RegisterCommand('togchatbox', function()
    if chatHideState == CHAT_HIDE_STATES.SHOW_WHEN_ACTIVE then
      chatHideState = CHAT_HIDE_STATES.ALWAYS_SHOW
    elseif chatHideState == CHAT_HIDE_STATES.ALWAYS_SHOW then
      chatHideState = CHAT_HIDE_STATES.ALWAYS_HIDE
    elseif chatHideState == CHAT_HIDE_STATES.ALWAYS_HIDE then
      chatHideState = CHAT_HIDE_STATES.SHOW_WHEN_ACTIVE
    end

    isFirstHide = false

    SetResourceKvp('hideState', tostring(chatHideState))
end, false)

Citizen.CreateThread(function()
  SetTextChatEnabled(false)
  SetNuiFocus(false)

  local lastChatHideState = -1
  local origChatHideState = -1

  while true do
    Wait(0)

    if not chatInputActive then
      if IsControlPressed(0, isRDR and `INPUT_MP_TEXT_CHAT_ALL` or 245) --[[ INPUT_MP_TEXT_CHAT_ALL ]] then
        LocalPlayer.state:set('TypingIndicator', true, true)
        chatInputActive = true
        chatInputActivating = true
        SetNuiFocus(true, false)
        SendNUIMessage({
          type = 'ON_OPEN'
        })
      end
    end

    if chatInputActivating then
      if not IsControlPressed(0, isRDR and `INPUT_MP_TEXT_CHAT_ALL` or 245) then
        SetNuiFocus(true, true)
        LocalPlayer.state:set('TypingIndicator', true, true)
        chatInputActivating = false
      end
    end

    if chatLoaded then
      local forceHide = IsScreenFadedOut() or IsPauseMenuActive()
      local wasForceHide = false

      if chatHideState ~= CHAT_HIDE_STATES.ALWAYS_HIDE then
        if forceHide then
          origChatHideState = chatHideState
          chatHideState = CHAT_HIDE_STATES.ALWAYS_HIDE
        end
      elseif not forceHide and origChatHideState ~= -1 then
        chatHideState = origChatHideState
        origChatHideState = -1
        wasForceHide = true
      end

      if chatHideState ~= lastChatHideState then
        lastChatHideState = chatHideState
        SendNUIMessage({
          type = 'ON_SCREEN_STATE_CHANGE',
          hideState = chatHideState,
          fromUserInteraction = not forceHide and not isFirstHide and not wasForceHide
        })

        isFirstHide = false
      end
    end
  end
end)

RegisterNetEvent('ShowTyping', function(obj, bool)
  isTyping = bool
  while isTyping do
      onShareDisplay('[...]', obj, 51, 126, 245, 1.08, 8, 0.35, 1)
      Wait(1)
  end
end)

local function draw3dText(coords, text, r, b, g, font, scale)
  SetTextColour(r, b, g, 255)
  SetTextScale(0.0, scale)
  SetTextFont(font)
  SetTextDropshadow(0, 0, 0, 0, 255)
  SetTextDropShadow()
  SetTextOutline()
  SetTextCentre(true)

  BeginTextCommandDisplayText("STRING")
  AddTextComponentSubstringPlayerName(text)
  SetDrawOrigin(coords.x, coords.y, coords.z, 0)
  EndTextCommandDisplayText(0.0, 0.0)
  ClearDrawOrigin()

end

-- local peds = {}

-- function displayText(ped, text, r, b, g, z, font, scale, timer)
--   local playerPed = PlayerPedId()
--   local playerPos = GetEntityCoords(playerPed)
--   local targetPos = GetEntityCoords(ped)
--   local dist = #(playerPos - targetPos)
--   local los = HasEntityClearLosToEntity(playerPed, ped, 17)

--   if dist <= 20 and los then
--       local exists = peds[ped] ~= nil

--       peds[ped] = {
--           time = GetGameTimer() + timer,
--           text = text
--       }

--       if not exists then
--           local display = true

--           while display do
--               Wait(0)
--               local pos = GetOffsetFromEntityInWorldCoords(ped, 0.0, 0.0, 0.0)
--               draw3dText(pos, text, r, b, g, z, font, scale)
--               display = GetGameTimer() <= peds[ped].time
--           end

--           peds[ped] = nil
--       end

--   end
-- end


Citizen.CreateThread(function()
    while true do
        local Sleep = 100
        for i, v in pairs(ESX.Game.GetPlayers()) do
            local coords = GetEntityCoords(GetPlayerPed(v))
            local playerCoords = GetEntityCoords(PlayerPedId())
            
            if #(coords - playerCoords) < 10 then
                if Player(GetPlayerServerId(v)).state.TypingIndicator and not Player(GetPlayerServerId(v)).state.Flying then
                    coords = GetOffsetFromEntityInWorldCoords(GetPlayerPed(v), 0.0, 0.0, 1.05)
                    draw3dText(coords, '[...]', 28, 159, 252, 8, 0.3)
                    Sleep = 3
                end
            end
        end
        Citizen.Wait(Sleep)
    end
end)

local pos = GetOffsetFromEntityInWorldCoords(ped, 0.0, 0.0, 0.0)
              draw3dText(pos, text, r, b, g, z, font, scale)


function onShareDisplay(text, target, r, b, g, z, font, scale, timer)
  local player = GetPlayerFromServerId(target)
  if player ~= -1 or target == GetPlayerServerId(PlayerId()) then
      local ped = GetPlayerPed(player)
      displayText(ped, text, r, b, g, z, font, scale, timer)
  end
end
