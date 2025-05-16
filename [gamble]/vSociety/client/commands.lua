local vlib = exports.core_function
local ox   = exports.ox_inventory
local playerId = GetPlayerServerId(PlayerId())

function GetPlayerSociety(id)
    local response = lib.callback.await('vSociety:callback:GetPlayerSociety', id)
    local selection = {}
    for i, v in pairs(response) do
        table.insert(selection, i, { value = v.tag, label = ('%s - %s (%s)'):format(i, v.name, v.tag)})
    end

    local input = lib.inputDialog('Faction Society', {
        { type = 'select',   label = 'Lựa chọn Society',  options = selection, required = true },
    })

    if not input then return end
    return input[1]
end

if Config.Commands then

    RegisterCommand(Config.Commands.CMD, function(source, args)
        local option = args[1]:lower()

        if option == 'view' then
            local society = GetPlayerSociety(source)
            local res = lib.callback.await('vSociety:callback:GetSocietyFromTag', source, society)

            vlib:SendClientMessage(playerId, 255, 255, 255, ('~y~[~s~%s - Society~y~]'):format(society))
            for item, count in pairs(json.decode(res[1].asset)) do
                if count > 0 then
                    vlib:SendClientMessage(playerId, 255, 255, 255, ('~s~[>]~y~ x%s %s'):format(count, Until.Function.FirstToUpper(item)))
                end
            end
        elseif option == 'deposit' then
            local society = GetPlayerSociety(source)

            if society then
                local itemNames = {}
                for item, data in pairs(ox:GetPlayerItems()) do
                    table.insert(itemNames, { value = data.slot, label = ('[%s] %s (Số lượng: %s)'):format(data.slot, data.label, Until.Function.FormatNumber(data.count))})
                end

                local input = lib.inputDialog('Deposit to Society', {
                    { type = 'select',   label = 'Lựa chọn vật phẩm',  options = itemNames, required = true },
                    { type = 'number',   label = 'Số lượng', required = true },
                })
                if not input then return end
                local results = lib.callback.await('vSociety:callback:DepositToSociety', source, input, society)

                if results then
                    Notify(6000, results.type, results.title, results.content)
                end
            end
        elseif option == 'withdraw' then
            local society = GetPlayerSociety(source)

            if society then

                local res = lib.callback.await('vSociety:callback:GetSocietyFromTag', source, society)

                local itemNames = {}
                for item, count in pairs(json.decode(res[1].asset)) do
                    table.insert(itemNames, { value = item, label = ('%s (Số lượng: %s)'):format(Until.Function.FirstToUpper(item), Until.Function.FormatNumber(count))})
                end

                local input = lib.inputDialog('Withdraw from Society', {
                    { type = 'select',   label = 'Lựa chọn vật phẩm',  options = itemNames, required = true },
                    { type = 'number',   label = 'Số lượng', required = true },
                })
                if not input then return end
                local results = lib.callback.await('vSociety:callback:WithdrawFromSociety', source, input, society)

                if results then
                    Notify(6000, results.type, results.title, results.content)
                end
            end
        end
    end)
    
end