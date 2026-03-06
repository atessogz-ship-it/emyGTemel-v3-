TwoNa = exports["2na_core"]:getSharedObject()

RegisterServerEvent('chat:init')
RegisterServerEvent('chat:addTemplate')
RegisterServerEvent('chat:addMessage')
RegisterServerEvent('chat:addSuggestion')
RegisterServerEvent('chat:removeSuggestion')
RegisterServerEvent('_chat:messageEntered')
RegisterServerEvent('chat:clear')
RegisterServerEvent('__cfx_internal:commandFallback')

TwoNa.RegisterServerCallback("2na_chat:getCommands", function(source, data, cb) 
    local commandList = {}

    for _,command in ipairs(GetRegisteredCommands()) do 
        if IsPlayerAceAllowed(source, ('command.%s'):format(command.name)) then
            table.insert(commandList, command.name)
        end
    end

    cb(commandList)
end)

TwoNa.RegisterServerCallback("2na_chat:registerRPText", function(source, data, cb) 
    local xPlayer = TwoNa.GetPlayer(source)

    if data.haveMask then 
        xPlayer.name = "*** ***"
    end

    for _, player in ipairs(GetPlayers()) do 
        if #(GetEntityCoords(GetPlayerPed(source)) - GetEntityCoords(GetPlayerPed(player))) < 10 then 
            TriggerClientEvent("2na_chat:registerRPText", player, {
                source = source,
                type = data.type,
                text = data.text,
                message = {
                    type = data.type,
                    typeColor = data.typeColor,
                    header = xPlayer.name,
                    args = { data.text }
                },
                timeout = 7000
            })    
        end
    end
end)

TwoNa.RegisterServerCallback("2na_chat:registerRPTextme", function(source, data, cb) 
    local xPlayer = TwoNa.GetPlayer(source)

    if data.haveMask then 
        xPlayer.name = "*** ***"
    end

    for _, player in ipairs(GetPlayers()) do 
        if #(GetEntityCoords(GetPlayerPed(source)) - GetEntityCoords(GetPlayerPed(player))) < 10 then 
            TriggerClientEvent("2na_chat:registerRPTextme", player, {
                source = source,
                type = data.type,
                text = data.text,
                message = {
                    type = data.type,
                    typeColor = data.typeColor,
                    header = xPlayer.name,
                    args = { data.text }
                },
                timeout = 7000
            })    
        end
    end
end)


TwoNa.RegisterServerCallback("2na_chat:sendWhisperMessage", function(source, data, cb) 
    local xPlayer = TwoNa.GetPlayer(source)
    local targetPlayer = TwoNa.GetPlayer(tonumber(data.target))

    if xPlayer and targetPlayer then 
        if #(GetEntityCoords(GetPlayerPed(source)) - GetEntityCoords(GetPlayerPed(tonumber(data.target)))) < 3 then
            TriggerClientEvent("chat:addMessage", source, {
                type = data.message.type,
                typeColor = data.message.typeColor,
                header = xPlayer.name,
                args = { data.message.text }
            })
             
            TriggerClientEvent("chat:addMessage", data.target, {
                type = data.message.type,
                typeColor = data.message.typeColor,
                header = xPlayer.name,
                args = { data.message.text }
            })
        end
    else
        TriggerClientEvent("chat:addMessage", source, {
            type = "ERROR",
            typeColor = Config.TypeColors["error"],
            header = "SYSTEM ERROR",
            args = { "Hatalı Oyuncu Eşleşmesi" }
        })
    end
end)


TwoNa.RegisterServerCallback("2na_chat:sendAdminAnnounce", function(source, data, cb) 
    if IsPlayerAceAllowed(source, "command") then 
        for _,player in ipairs(GetPlayers()) do 
            TriggerClientEvent("chat:addMessage", player, {
                type = data.type,
                typeColor = Config.TypeColors["announcement"],
                header = data.header,
                args = { data.text }
            })
        end
    end
end)


RegisterNetEvent('chat:typingStatus')
AddEventHandler('chat:typingStatus', function(playerId, isTyping, x, y, z)
    TriggerClientEvent('chat:updateTypingStatus', -1, playerId, isTyping, x, y, z)
end)
