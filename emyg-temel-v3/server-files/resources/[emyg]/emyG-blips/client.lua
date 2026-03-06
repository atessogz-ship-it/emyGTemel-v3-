-- Eger ki configdeki blip gösterilsinmi yerini true yaptiysan blip olusturulacaktir
if Config.blipsShow then
    CreateThread(function()
        -- Locations içerisindeki buldugu bliplere harita üzerinde girilen diger ayarlar ile blip ekler
        for _,v in pairs(Config.Locations) do
            local blip = AddBlipForCoord(v.vector)
            SetBlipSprite(blip, v.sprite)
            SetBlipScale(blip, v.scale)
            SetBlipColour(blip, v.color)
            SetBlipAsShortRange(blip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(v.text)
            EndTextCommandSetBlipName(blip)
        end
    end)
end