local QBCore = exports['qb-core']:GetCoreObject()


QBCore.Commands.Add("911", "Polise ihbar gönderir.", {{name="message", help="Mesaj"}}, true, function(source, args)
    local message = table.concat(args, " ")
    local Player = QBCore.Functions.GetPlayer(source)
    if Player ~= nil then
        TriggerClientEvent("alert:client:SendPolice", source, message)
        --TriggerClientEvent("QBCore:Notify", source, "Mesajınız başarıyla gönderildi.")
    end
end)

QBCore.Commands.Add("911r", "İhbara geri mesaj atın", {{name="id", help="Mesajı atanın IDsi"}, {name="mesaj", help="Mesaj"}}, true, function(source, args)
    local Player = QBCore.Functions.GetPlayer(source)
    local OtherPlayer = QBCore.Functions.GetPlayer(tonumber(args[1]))
    table.remove(args, 1)
    local msg = table.concat(args, " ")
    local a = string.upper(Player.PlayerData.job.name)
    if a == "POLICE" or a == "BCSO" or a == "PALETO" or a == "DAVIS" then
        if OtherPlayer ~= nil then 
            TriggerClientEvent("alert:client:SendPolicer", source, msg)
            TriggerEvent("InteractSound_SV:PlayWithinDistance", 10,  "emergency", 0.8)
            TriggerClientEvent('chatMessage', OtherPlayer.PlayerData.source, "911r | "..Player.PlayerData.charinfo.firstname.." "..Player.PlayerData.charinfo.lastname, "np911", msg)
        end
    end
end)

QBCore.Commands.Add("311", "Ambulansa ihbar gönderir.", {{name="message", help="Mesaj"}}, true, function(source, args)
    local message = table.concat(args, " ")
    local Player = QBCore.Functions.GetPlayer(source)
    if Player ~= nil then
        TriggerClientEvent("alert:client:SendAmbulancer", source, message)
        TriggerClientEvent("QBCore:Notify", source, "Mesajınız başarıyla gönderildi.")
    end
end)

QBCore.Commands.Add("311r", "İhbara geri mesaj atın", {{name="id", help="Mesajı atanın IDsi"}, {name="mesaj", help="Mesaj"}}, true, function(source, args)
    local Player = QBCore.Functions.GetPlayer(source)
    local OtherPlayer = QBCore.Functions.GetPlayer(tonumber(args[1]))
    table.remove(args, 1)
    local msg = table.concat(args, " ")
    local a = string.upper(Player.PlayerData.job.name)
    if a == "AMBULANCE" then
        if OtherPlayer ~= nil then
            TriggerClientEvent("alert:client:SendAmbulance", source, msg)
            TriggerEvent("InteractSound_SV:PlayWithinDistance", 10,  "emergency", 0.8)
            TriggerClientEvent('chatMessage', OtherPlayer.PlayerData.source, "311r | "..Player.PlayerData.charinfo.firstname.." "..Player.PlayerData.charinfo.lastname, "np311", msg)
        end
    end
end)

QBCore.Commands.Add("polis", "Polis Meslek Dispatch.", {{name="message", help="Mesaj"}}, true, function(source, args)
    local message = table.concat(args, " ")
    local Player = QBCore.Functions.GetPlayer(source)
    if Player ~= nil then
        TriggerClientEvent("alert:client:SendPoliced", source, message)
        TriggerClientEvent("QBCore:Notify", source, "Mesajınız başarıyla gönderildi.")
    end
end)

RegisterServerEvent('alert:server:SendEmergencyMessage')
AddEventHandler('alert:server:SendEmergencyMessage', function(coords, message, job)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    coords = {x = coords.x, y = coords.y, z = coords.z}
    TriggerClientEvent('alert:client:addAlert', -1, src, Player.PlayerData.charinfo.firstname.." "..Player.PlayerData.charinfo.lastname, coords, message, coords, job)
end)

RegisterServerEvent('alert:server:SendEmergencyMessager')
AddEventHandler('alert:server:SendEmergencyMessager', function(coords, message, job)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    coords = {x = coords.x, y = coords.y, z = coords.z}
    TriggerClientEvent('alert:client:addAlertr', -1, src, Player.PlayerData.charinfo.firstname.." "..Player.PlayerData.charinfo.lastname, coords, message, coords, job)
end)

RegisterServerEvent('alert:server:SendEmergencyMessaged')
AddEventHandler('alert:server:SendEmergencyMessaged', function(coords, message, job)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    coords = {x = coords.x, y = coords.y, z = coords.z}
    TriggerClientEvent('alert:client:addAlertd', -1, src, Player.PlayerData.charinfo.firstname.." "..Player.PlayerData.charinfo.lastname, coords, message, coords, job)
end)