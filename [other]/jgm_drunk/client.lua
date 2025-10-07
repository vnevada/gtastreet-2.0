function FirstToUpper(str)
    return (str:gsub("^%l", string.upper))
end

function Draw2DText(content, font, x, y, align)
    SetTextJustification(align)
    SetTextFont(font)
    SetTextScale(0.4, 0.4)
    SetTextColour(255, 255, 255, 255)
    SetTextEntry("STRING")
    SetTextDropShadow(0, 0, 0, 0,255)
    SetTextDropShadow()
    SetTextEdge(4, 0, 0, 0, 255)
    SetTextOutline()
    AddTextComponentString(content)
    DrawText(x, y)
end

function Notify(title, content)
    lib.notify({
        id = 'drunk.'..math.random(1,100),
        title = title,
        description = content,
        showDuration = true,
        duration = 5000,
        position = 'bottom-right',
        style = {
            backgroundColor = '#141517',
            color = '#6fbdab',
            ['.description'] = {
              color = '#909296'
            }
        },
        icon = 'champagne-glasses',
        iconColor = '#6fbdab'
    })
end

local EffectTime = {
    ['vodka']              = { thirst =  30, sips = 5 },
    ['whiskey']            = { thirst =  40, sips = 1, starving = { time = 900 } },
    ['b52-cocktail']       = { thirst =  40, sips = 1, starving = { time = 900 } },
    ['jagerbomb-cocktail'] = { thirst =  40, sips = 1, starving = { time = 900 } },
    ['knockout-cocktail']  = { thirst =  40, sips = 1, starving = { time = 900 } },
    ['jagermeister']       = { thirst =  50, sips = 3, infinity = { time =  35 } },
    ['macallan-1926']      = { thirst = 100, sips = 3, starving = { time = 900 } },
    
    ['vodkanga']           = { thirst =  20, sips = 5 },
    ['rum']                = { thirst =  20, sips = 5 },
}

function GetDrunkEffect(drinkName)
    local data = {}
    for name, v in pairs(EffectTime) do
        if name == drinkName then
            data.sips = v.sips

            if v.thirst then
                data.thirst = v.thirst
            end

            if v.starving then
                data.starving = v.starving
            end

            if v.infinity then
                data.infinity = v.infinity
            end
        end 
    end
    return data
end

AddEventHandler("rcore_drunk:PlayerSippedDrink", function(drinkName)    
    local data = GetDrunkEffect(drinkName)

    local thirst = LocalPlayer.state.Thirst + math.floor(data.thirst/data.sips)
    if thirst > 100 then
        LocalPlayer.state:set('Thirst', 100, true)
    else LocalPlayer.state:set('Thirst', thirst, true)
    end

    Notify('Tăng trạng thái khát', ('Bạn đã được +%s trạng thái nước vì đã uống 1 ngụm rượu %s.'):format(math.floor(data.thirst/data.sips), FirstToUpper(drinkName)))
end)

AddEventHandler("rcore_drunk:OnBottleFinish", function(drinkName)
    local data = GetDrunkEffect(drinkName)

    if data.starving then
        LocalPlayer.state:set('Starving', tonumber(data.starving.time), true)
    end

    if data.infinity then
        LocalPlayer.state:set('Infinity', tonumber(data.infinity.time), true)
    end
end)

Citizen.CreateThread(function()
    while true do
        local Sleep = 1000

        if LocalPlayer.state.Starving then
            if LocalPlayer.state.Starving > 0 then
                LocalPlayer.state:set('Starving', LocalPlayer.state.Starving-1, true)
            else
                LocalPlayer.state:set('Starving', nil, true)
            end
        end

        if LocalPlayer.state.Infinity then
            if LocalPlayer.state.Infinity > 0 then
                LocalPlayer.state:set('Infinity', LocalPlayer.state.Infinity-1, true)
            else
                LocalPlayer.state:set('Infinity', nil, true)
            end
        end
        Citizen.Wait(Sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        if LocalPlayer.state.Infinity then
            if LocalPlayer.state.Infinity > 0 then
                sleep = 5
                ResetPlayerStamina(PlayerId())
                SetRunSprintMultiplierForPlayer(PlayerId(), 1.05)
            end
        end
        Wait(sleep)
    end
end)

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        if LocalPlayer.state.DrunkSips then
            if LocalPlayer.state.DrunkSips > 0 then
                sleep = 5
                Draw2DText(('~w~Hien tai con: ~y~%s sips.'):format(LocalPlayer.state.DrunkSips), 4, 0.020, 0.750, 1)
                Draw2DText('~y~[G]~w~ de uong ruou - ~y~[H]~w~ de ngung uong', 4, 0.020, 0.775, 1)
            end
        end 
        Wait(sleep)
    end
end)
