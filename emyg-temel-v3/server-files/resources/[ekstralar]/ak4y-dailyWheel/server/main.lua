if AK4Y.Framework == "qb" then
    QBCore = exports['qb-core']:GetCoreObject()
elseif AK4Y.Framework == "oldqb" then
    QBCore = nil
    TriggerEvent('QBCore:GetObject', function(obj) QBCore = obj end)
end

QBCore.Functions.CreateCallback('ak4y-dailyWheel:getPlayerDetails', function(source, cb)
    local src = source
    local identifier = GetPlayerIdentifiers(src)[1]
    local steamid = tonumber(identifier:gsub("steam:",""), 16)
    local xPlayer = QBCore.Functions.GetPlayer(src)
    local citizenId = xPlayer.PlayerData.citizenid
    local osTime = os.time()
    local callbackData = {}
    local result = ExecuteSql("SELECT * FROM ak4y_dailywheel WHERE citizenid = '"..citizenId.."'")
    if result[1] == nil then
        callbackData = {
            coinAmount = 0,
            nextRoll = 0,
            apiKey = steamApiKey,
            steamid = steamid,
            ostime = osTime,
        }
    else
        callbackData = {
            coinAmount = result[1].coinAmount,
            nextRoll = tonumber(tostring(result[1].nextRoll):sub(1, 10)),
            apiKey = steamApiKey,
            steamid = steamid,
            ostime = osTime,
        }
    end
    cb(callbackData)
end)

QBCore.Functions.CreateCallback('ak4y-dailyWheel:spinWheel', function(source, cb, spinType, itemInfo)
    local src = source
    local xPlayer = QBCore.Functions.GetPlayer(src)
    local citizenId = xPlayer.PlayerData.citizenid
    local callbackData = {}
    local nextTime = os.time() + (AK4Y.SpinPeriod * 3600)
    local osTime = os.time()
    local result = ExecuteSql("SELECT * FROM ak4y_dailywheel WHERE citizenid = '"..citizenId.."'")
    if result[1] == nil then
        ExecuteSql("INSERT INTO ak4y_dailywheel SET citizenid = '"..citizenId.."', nextRoll = '"..nextTime.."'")
        callbackData = {
            nextRoll = nextTime,
            osTime = osTime,
        }
    else
        if spinType == "free" then
            ExecuteSql("UPDATE ak4y_dailywheel SET nextRoll = '"..nextTime.."' WHERE citizenid = '"..citizenId.."'")
            callbackData = {
                nextRoll = nextTime,
                osTime = osTime,
            }
        else
            if result[1].coinAmount >= AK4Y.SpinCost then
                ExecuteSql("UPDATE ak4y_dailywheel SET coinAmount = coinAmount - '"..AK4Y.SpinCost.."' WHERE citizenid = '"..citizenId.."'")
                callbackData = {
                    coinAmount = result[1].coinAmount - AK4Y.SpinCost,
                }
            else
                callbackData = nil
            end
        end
    end


    cb(callbackData)
end)

RegisterNetEvent('ak4y-dailyWheel:giveItem')
AddEventHandler('ak4y-dailyWheel:giveItem', function(itemInfo, vehInfo)
    local src = source
    local xPlayer = QBCore.Functions.GetPlayer(src)
    local citizenId = xPlayer.PlayerData.citizenid

    local itemType = itemInfo.giveItemType
    local itemUnique = itemInfo.unique
    local itemName = itemInfo.itemName
    local itemCount = itemInfo.itemCount

    if itemType == "item" then
        xPlayer.Functions.AddItem(itemName, itemCount)
    elseif itemType == "weapon" then
        for i = 1, itemCount, 1 do
            xPlayer.Functions.AddItem(itemName, 1)
        end
    elseif itemType == "vehicle" then
        for i = 1, itemCount do
            local plate = GeneratePlate()
            local vehData = vehInfo
            vehData.plate = plate
            ExecuteSql("INSERT INTO player_vehicles (license, citizenid, vehicle, hash, mods, plate, garage, state) VALUES ('"..xPlayer.PlayerData.license.."', '"..citizenId.."', '"..itemName.."', '"..GetHashKey(itemName).."', '"..json.encode(vehData).."', '"..plate.."', '"..AK4Y.DefaultGarage.."' ,1)")
        end
    elseif itemType == "money" then
        xPlayer.Functions.AddMoney('cash', itemCount)
    end
end)

RegisterCommand('purchase_dailywheel_coin', function(source, args)
	local src = source
    if src == 0 then
        local dec = json.decode(args[1])
        local tbxid = dec.transid
        local coinAmount = dec.coinAmount
        while inProgress do
            Wait(1000)
        end
        inProgress = true
        local result = ExecuteSql("SELECT * FROM ak4y_dailywheel_codes WHERE code = '"..tbxid.."'")
        if result[1] == nil then
            ExecuteSql("INSERT INTO ak4y_dailywheel_codes (code, coinAmount) VALUES ('"..tbxid.."', '"..coinAmount.."')")
        end
        inProgress = false
    end
end)

QBCore.Functions.CreateCallback('ak4y-dailyWheel:sendInput', function(source, cb, data)
    local _source = source
    local xPlayer = QBCore.Functions.GetPlayer(_source)
    local citizenId = xPlayer.PlayerData.citizenid
    local inputData = data.input
    local result = ExecuteSql("SELECT * FROM ak4y_dailywheel_codes WHERE code = '"..inputData.."'")
    if result[1] ~= nil then
        ExecuteSql("DELETE FROM ak4y_dailywheel_codes WHERE code = '"..inputData.."'")
        ExecuteSql("UPDATE ak4y_dailywheel SET coinAmount = coinAmount + '"..result[1].coinAmount.."' WHERE citizenid = '"..citizenId.."'")
        cb(result[1].coinAmount)
    else
        cb(false)
    end
end)

function GeneratePlate()
    local plate = QBCore.Shared.RandomInt(1) .. QBCore.Shared.RandomStr(2) .. QBCore.Shared.RandomInt(3) .. QBCore.Shared.RandomStr(2)
    local send = false
    local result = ExecuteSql("SELECT plate FROM player_vehicles WHERE plate = '"..plate.."'")
    if result[1] then
        return GeneratePlate()
    else
        return plate:upper()
    end
end

function ExecuteSql(query)
    local IsBusy = true
    local result = nil
    if AK4Y.Mysql == "oxmysql" then
        if MySQL == nil then
            exports.oxmysql:execute(query, function(data)
                result = data
                IsBusy = false
            end)
        else
            MySQL.query(query, {}, function(data)
                result = data
                IsBusy = false
            end)
        end
    elseif AK4Y.Mysql == "ghmattimysql" then
        exports.ghmattimysql:execute(query, {}, function(data)
            result = data
            IsBusy = false
        end)
    elseif AK4Y.Mysql == "mysql-async" then
        MySQL.Async.fetchAll(query, {}, function(data)
            result = data
            IsBusy = false
        end)
    end
    while IsBusy do
        Citizen.Wait(0)
    end
    return result
end