local QBCore = exports['qb-core']:GetCoreObject()

-- NPC Spawn Fonksiyonu
function SpawnNPC(model, coords, heading)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(1)
    end

    local npc = CreatePed(4, model, coords.x, coords.y, coords.z - 1, heading, false, true) -- Z koordinatına -1 ekleyerek NPC'nin yere düzgün şekilde oturmasını sağlıyoruz
    SetEntityInvincible(npc, true)
    FreezeEntityPosition(npc, true)
    SetBlockingOfNonTemporaryEvents(npc, true)
    return npc
end

CreateThread(function()
    for _, rental in pairs(Config.RentalLocations) do
        -- NPC Modeli ayarlama
        local npcModel = GetHashKey("a_m_m_business_01") -- İstediğin NPC modelini buradan değiştirebilirsin
        SpawnNPC(npcModel, rental.npcCoords, rental.npcHeading)

        -- Blip sadece bir kez eklenecek
        if rental.blip then
            local blip = AddBlipForCoord(rental.npcCoords.x, rental.npcCoords.y, rental.npcCoords.z)
            SetBlipSprite(blip, rental.blip.sprite)
            SetBlipColour(blip, rental.blip.color)
            SetBlipScale(blip, rental.blip.scale)
            SetBlipAsShortRange(blip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(rental.locationName)
            EndTextCommandSetBlipName(blip)
        end

        -- NPC ile qb-target etkileşimi
        exports['qb-target']:AddBoxZone("rentalnpc_" .. _, rental.npcCoords, 1.0, 1.0, {
            name = "rentalnpc_" .. _,
            heading = rental.npcHeading,
            debugPoly = false,
        }, {
            options = {
                {
                    label = "Araç Kirala",
                    icon = "fas fa-car",
                    action = function()
                        OpenRentalMenu(rental)
                    end
                }
            },
            distance = 2.5
        })
    end
end)

-- Araç Kiralama Menü Fonksiyonu
function OpenRentalMenu(rental)
    local menuOptions = {
        {
            header = rental.menuHeader, -- Config dosyasından başlığı alıyoruz
            isMenuHeader = true -- Bu seçenek menüde sadece başlık olarak gözükecek
        }
    }

    for _, vehicle in pairs(rental.vehicles) do
        table.insert(menuOptions, {
            header = vehicle.menuName, -- Menüde gözükecek isim
            txt = "Fiyat: $"..vehicle.price,
            params = {
                event = "emyg:client:rentVehicle",
                args = {
                    vehicleModel = vehicle.model,
                    price = vehicle.price,
                    spawnCoords = rental.vehicleSpawnCoords,
                    spawnHeading = rental.vehicleSpawnHeading -- Aracın çıkacağı heading
                }
            }
        })
    end

    exports['qb-menu']:openMenu(menuOptions)
end

-- Araç Kiralama İşlemi
RegisterNetEvent('emyg:client:rentVehicle', function(data)
    local playerPed = PlayerPedId()
    local coords = data.spawnCoords
    local heading = data.spawnHeading
    local model = data.vehicleModel
    local price = data.price

    QBCore.Functions.TriggerCallback('emyg:server:payForVehicle', function(success)
        if success then
            -- Aracı oluşturma
            QBCore.Functions.SpawnVehicle(model, function(veh)
                SetEntityCoords(veh, coords.x, coords.y, coords.z)
                SetEntityHeading(veh, heading) -- Aracın heading ayarını burada uyguluyoruz
                TaskWarpPedIntoVehicle(playerPed, veh, -1)
                TriggerEvent("vehiclekeys:client:SetOwner", QBCore.Functions.GetPlate(veh))
                TriggerEvent("QBCore:Notify", "Araç kiraladın!", "success")
            end)
        else
            TriggerEvent("QBCore:Notify", "Yeterli paran yok!", "error")
        end
    end, price)
end)
