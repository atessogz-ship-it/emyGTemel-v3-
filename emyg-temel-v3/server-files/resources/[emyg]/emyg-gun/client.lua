CreateThread(function()
    while true do
        Wait(1000)
        local playerPed = PlayerPedId()
        local weaponHash = GetSelectedPedWeapon(playerPed)

        if Config.WeaponDamages[weaponHash] then
            SetWeaponDamageModifier(weaponHash, Config.WeaponDamages[weaponHash])
        else
            SetWeaponDamageModifier(weaponHash, 1.0) -- Varsayılan hasar
        end
    end
end)


