TwoNa = {}
TwoNa.Callbacks = {}
TwoNa.Framework = nil
TwoNa.Game = {}
TwoNa.Functions = TwoNa_Functions

TwoNa.TriggerServerCallback = function(name, payload, func) 
    if not func then 
        func = function() end
    end

    TwoNa.Callbacks[name] = func

    TriggerServerEvent("2na_core:Server:HandleCallback", name, payload)
end

TwoNa.Game.GetVehicleProperties = function(vehicle) 
    if Config.Framework == 'ESX' then
        return TwoNa.Framework.Game.GetVehicleProperties(vehicle)
    elseif Config.Framework == 'QB' then
        return TwoNa.Framework.Functions.GetVehicleProperties(vehicle)
    end
end

TwoNa.Game.SetVehicleProperties = function(vehicle, props) 
    if Config.Framework == 'ESX' then
        return TwoNa.Framework.Game.SetVehicleProperties(vehicle, props)
    elseif Config.Framework == 'QB' then
        return TwoNa.Framework.Functions.SetVehicleProperties(vehicle, props)
    end
end

TwoNa.Draw3DText = function(x, y, z, scale, text, hideBox) 
    local onScreen,_x,_y=World3dToScreen2d(x,y,z)
    local px,py,pz=table.unpack(GetGameplayCamCoords())

    SetTextScale(0.40, 0.40)
    SetTextFont(0)
    SetTextProportional(1)
    SetTextColour(102, 189, 151, 150)
    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString(text)
    SetTextDropshadow(0, 0, 0, 0, 55)
    SetTextDropShadow()
    DrawText(_x,_y)

    if not hideBox then 
        local factor = (string.len(text)) / 350

        DrawRect(_x,_y+0.0140, 0.025+ factor, 0.03, 0, 0, 0, 105)
    end
end

TwoNa.Draw3DTextme = function(x, y, z, scale, text, hideBox) 
    local onScreen,_x,_y=World3dToScreen2d(x,y,z)
    local px,py,pz=table.unpack(GetGameplayCamCoords())

    SetTextScale(0.40, 0.40)
    SetTextFont(0)
    SetTextProportional(1)
    SetTextColour(150, 89, 150, 150)
    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString(text)
    SetTextDropshadow(0, 0, 0, 0, 55)
    SetTextDropShadow()
    DrawText(_x,_y)

    if not hideBox then 
        local factor = (string.len(text)) / 350

        DrawRect(_x,_y+0.0140, 0.025+ factor, 0.03, 0, 0, 0, 105)
    end
end


exports("getSharedObject", function() 
    return TwoNa
end)
