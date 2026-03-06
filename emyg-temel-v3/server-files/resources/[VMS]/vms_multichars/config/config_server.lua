Config.Slots = 1

Config.EnableStarterItems = true
Config.StarterItems = {
    {name = 'phone', count = 1},
    {name = 'water_bottle', count = 4},
    {name = 'sandwich', count = 4},
}

Config.EnableStarterMoney = false
Config.StarterMoney = {
    {account = 'cash', amount = 1000},
    {account = 'bank', amount = 10000},
}

openSpawnSelector = function(src, cData)
    if Config.UseCustomSpawnSelector then
        TriggerClientEvent('vms_spawnselector:open', src)
    else
        TriggerClientEvent('apartments:client:setupSpawnUI', src, cData)
    end
end
