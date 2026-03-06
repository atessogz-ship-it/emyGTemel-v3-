local bildirimId = 5
local QBCore = exports['qb-core']:GetCoreObject()

RegisterServerEvent('tgiann-Polisbildirim:serverNormal')
AddEventHandler('tgiann-Polisbildirim:serverNormal', function(suc, sokakadi, cinsiyet, x, y, job, icon)
    bildirimId = bildirimId + 1
    TriggerClientEvent("tgiann-Polisbildirim:Normal", -1, bildirimId, suc, sokakadi, cinsiyet, x, y, os.date("%H:%M"), job, icon)
end)

RegisterServerEvent('tgiann-Polisbildirim:serverFull')
AddEventHandler('tgiann-Polisbildirim:serverFull', function(suc, sokakadi, arac, plaka, renk, cinsiyet, x, y, job, icon)
    bildirimId = bildirimId + 1
    TriggerClientEvent("tgiann-Polisbildirim:Full", -1, bildirimId, suc, sokakadi, arac, plaka, renk, cinsiyet, x, y, os.date("%H:%M"), job, icon)
end)

RegisterServerEvent('tgiann-polis-yardim:Server')
AddEventHandler('tgiann-polis-yardim:Server', function(kod, x, y)
    TriggerClientEvent("tgiann-polis-yardim:bildirim", -1, kod, x, y)
end)

RegisterServerEvent('tgiann-polisbildirim:server:yonel')
AddEventHandler('tgiann-polisbildirim:server:yonel', function(bildirimId, gpsName)
    local src = source
    local xPlayer = QBCore.Functions.GetPlayer(src) 
    TriggerClientEvent("tgiann-polisbildirim:client:yonel", -1, bildirimId, gpsName.." "..xPlayer.PlayerData.charinfo.firstname.. " " ..xPlayer.PlayerData.charinfo.lastname)
end)

QBCore.Commands.Add("kod", "Polis Birimleri Kod Gönder", {{name="kod", help="Kod Seviyesi"}}, false, function(source, args) -- name, help, arguments, argsrequired,  end sonuna persmission
    TriggerClientEvent("tgiann-polisbidirim:kod-gonder", source, args[1])
end)