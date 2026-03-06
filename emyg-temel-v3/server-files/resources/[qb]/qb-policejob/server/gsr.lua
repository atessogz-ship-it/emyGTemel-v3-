gsrData = {}
local QBCore = exports['qb-core']:GetCoreObject()

QBCore.Commands.Add("gsr", "GSR Test'i Yap", {}, true, function(source, args)
    local src = source
    local xPlayer = QBCore.Functions.GetPlayer(src)
    
    if xPlayer.PlayerData.job.name == 'police' or xPlayer.PlayerData.job.name == 'bcso' or xPlayer.PlayerData.job.name == 'paleto' or xPlayer.PlayerData.job.name == 'davis' then
        CancelEvent()
        
        local players = QBCore.Functions.GetPlayers()
        local closestPlayer = nil
        local closestDistance = -1
        local srcCoords = GetEntityCoords(GetPlayerPed(src))

        for _, player in pairs(players) do
            if player ~= src then
                local playerPed = GetPlayerPed(player)
                local playerCoords = GetEntityCoords(playerPed)
                local distance = #(srcCoords - playerCoords)

                if closestDistance == -1 or distance < closestDistance then
                    closestPlayer = player
                    closestDistance = distance
                end
            end
        end

        if closestPlayer ~= nil and closestDistance <= 2.0 then
            local identifier = GetPlayerIdentifiers(closestPlayer)[1]
            if identifier ~= nil then
                gsrcheck(source, identifier)
            else
                TriggerClientEvent("QBCore:Notify", src, 'Yakınınızda geçerli bir oyuncu bulunamadı', "error", 5000)
            end
        else
            TriggerClientEvent("QBCore:Notify", src, '2 metre içinde geçerli bir oyuncu bulunamadı', "error", 5000)
        end
    else
        TriggerClientEvent("QBCore:Notify", src, 'Barut testi için polis olmalısın', "error", 5000)
    end
end)




AddEventHandler('playerDropped', function()
    local src = source
    local identifier = GetPlayerIdentifiers(src)[1]
    if gsrData[identifier] ~= nil then
        gsrData[identifier] = nil
    end
end)

RegisterNetEvent("GSR:Remove")
AddEventHandler("GSR:Remove", function()
    local src = source
    local identifier = GetPlayerIdentifiers(src)[1]
    if gsrData[identifier] ~= nil then
        gsrData[identifier] = nil
    end
end)

RegisterServerEvent('GSR:SetGSR')
AddEventHandler('GSR:SetGSR', function()
    local src = source
    local identifier = GetPlayerIdentifiers(src)[1]
    gsrData[identifier] = os.time(os.date("!*t")) + Config.gsrTime
end)



function gsrcheck(source, identifier)
    local src = source
    local identifier = identifier
    local Player = QBCore.Functions.GetPlayer(identifier)
    local nameData = Player.PlayerData.charinfo
	Wait(100)
    local fullName = string.format("%s %s", nameData.firstname, nameData.lastname)
    if gsrData[identifier] ~= nil then
        TriggerClientEvent("QBCore:Notify", src, fullName..' için test yapıldı ve sonuç POZITIF (Ateş Etti)', "success", 8000)
    else
        TriggerClientEvent("QBCore:Notify", src, fullName..' için test yapıldı ve sonuç NEGATIF (Ateş Etmedi)', "error", 8000)
    end
end



QBCore.Functions.CreateCallback('GSR:Status', function(source, cb)
    local src = source
    local identifier = GetPlayerIdentifiers(src)[1]
    if gsrData[identifier] ~= nil then
        cb(true)
    else
        cb(false)
    end
end)

function removeGSR()
    for k, v in pairs(gsrData) do
        if v <= os.time(os.date("!*t")) then
            gsrData[k] = nil
        end
    end
end

function gsrTimer()
    removeGSR()
    SetTimeout(Config.gsrAutoRemove, gsrTimer)
end