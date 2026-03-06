TwoNa = exports["2na_core"]:getSharedObject()
RPTexts = {}
RPTextsme = {}
CommandList = nil

RegisterNetEvent('chat:addMode')
RegisterNetEvent('chat:removeMode')
RegisterNetEvent('chat:removeSuggestion')
RegisterNetEvent('__cfx_internal:serverPrint')
RegisterNetEvent('_chat:messageEntered')

RegisterNetEvent("chat:show")
AddEventHandler("chat:show", function()
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = "showChat",
        commandList = CommandList or {},
        defaultSuggestions = Config.DefaultSuggestions,
        enableEmojiMenu = Config.EnableEmojiMenu,
        oocMessageWithoutCommand = Config.OOCMessageWithoutCommand
    })
    local playerId = GetPlayerServerId(PlayerId())
    local playerCoords = GetEntityCoords(PlayerPedId())
    TriggerServerEvent('chat:typingStatus', playerId, true, playerCoords.x, playerCoords.y, playerCoords.z)
end)

function Draw3DText(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    local p = GetGameplayCamCoords()
    local distance = GetDistanceBetweenCoords(p.x, p.y, p.z, x, y, z, true)
    local scale = (1 / distance) * 2
    local fov = (1 / GetGameplayCamFov()) * 100
    scale = scale * fov

    if onScreen then
        SetTextScale(0.50, 0.50)
        SetTextFont(4)
        SetTextProportional(1)
        SetTextColour(255, 255, 255, 215)
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x, _y)
    end
end


local typingPlayers = {}

RegisterNetEvent('chat:updateTypingStatus')
AddEventHandler('chat:updateTypingStatus', function(playerServerId, isTyping, x, y, z)
    typingPlayers[playerServerId] = { isTyping = isTyping, coords = vector3(x, y, z) }
end)

Citizen.CreateThread(function()
    local dotCounts = {}
    local lastUpdates = {}
    local maxDistance = 8.0

    while true do
        Citizen.Wait(500)
        local localPlayerPed = PlayerPedId()
        local localPlayerCoords = GetEntityCoords(localPlayerPed)

        for playerId, data in pairs(typingPlayers) do
            local isTyping = data.isTyping
            local playerCoords = data.coords
            local distance = #(localPlayerCoords - playerCoords)

            if distance <= maxDistance and isTyping then
                if not lastUpdates[playerId] then
                    lastUpdates[playerId] = GetGameTimer()
                    dotCounts[playerId] = 1
                elseif GetGameTimer() - lastUpdates[playerId] >= 500 then
                    dotCounts[playerId] = (dotCounts[playerId] % 3) + 1
                    lastUpdates[playerId] = GetGameTimer()
                end
                local dots = string.rep(".", dotCounts[playerId])
                Draw3DText(playerCoords.x, playerCoords.y, playerCoords.z + 1, dots)
            else
                lastUpdates[playerId] = nil
                dotCounts[playerId] = nil
            end
        end
    end
end)


RegisterNetEvent("chat:hide")
AddEventHandler("chat:hide", function() 
    SendNUIMessage({
        action  = "hideChat"
    })
    SetNuiFocus(false, false)
    local playerId = GetPlayerServerId(PlayerId())
    local playerCoords = GetEntityCoords(PlayerPedId())
    TriggerServerEvent('chat:typingStatus', playerId, false, playerCoords.x, playerCoords.y, playerCoords.z)
end)

RegisterNetEvent('chat:addMessage')
AddEventHandler("chat:addMessage", function(data) 
    SendNUIMessage({
        action  = "addMessage",
        message = data
    })
end)

RegisterNetEvent('chat:addMessagedo')
AddEventHandler("chat:addMessagedo", function(data) 
    SendNUIMessage({
        action  = "addMessagedo",
        message = data
    })
end)

RegisterNetEvent('chat:addMessageme')
AddEventHandler("chat:addMessageme", function(data) 
    SendNUIMessage({
        action  = "addMessageme",
        message = data
    })
end)

RegisterNetEvent('chat:addSuggestion')
AddEventHandler("chat:addSuggestion", function(command, help, params)
    SendNUIMessage({
        action  = "addSuggestion",
        command = string.gsub(command, '/', ''),
        description = help,
        args = params
    })
end)

RegisterNetEvent('chat:addSuggestions')
AddEventHandler("chat:addSuggestions", function(suggestions) 
    for k,v in ipairs(suggestions) do 
        SendNUIMessage({
            action  = "addSuggestion",
            command = string.gsub(v.name, '/', ''),
            description = v.help,
            args = v.params
        })
    end
end)

RegisterNetEvent('chat:addTemplate')
AddEventHandler("chat:addTemplate", function(data) 
    SendNUIMessage({

    })
end)

RegisterNetEvent('chat:clear')
AddEventHandler("chat:clear", function(data) 
    SendNUIMessage({
        action = "clear"
    })
end)

RegisterNetEvent('chatMessage')
AddEventHandler('chatMessage', function(author, color, text)
  local args = { text }

  if author ~= "" then
    table.insert(args, 1, author)
  end

  SendNUIMessage({
    type = 'ON_MESSAGE',
    message = {
      color = color,
      multiline = true,
      args = args
    }
  })
end)

AddEventHandler('__cfx_internal:serverPrint', function(msg)
  SendNUIMessage({
    action = 'addMessage',
    message = {
      templateId = 'print',
      multiline = true,
      args = { msg },
      mode = '_global'
    }
  })
end)

RegisterNetEvent("2na_chat:registerRPText")
AddEventHandler("2na_chat:registerRPText", function(data) 
    TriggerEvent("chat:addMessagedo", data.message)
    
    table.insert(RPTexts, data)

    Citizen.Wait(data.timeout)

    for k,v in ipairs(RPTexts) do 
        if v.text == data.text and v.source == data.source then 
            table.remove(RPTexts, k)
        end
    end
end)

RegisterNetEvent("2na_chat:registerRPTextme")
AddEventHandler("2na_chat:registerRPTextme", function(data) 
    TriggerEvent("chat:addMessageme", data.message)
    
    table.insert(RPTextsme, data)

    Citizen.Wait(data.timeout)

    for k,v in ipairs(RPTextsme) do 
        if v.text == data.text and v.source == data.source then 
            table.remove(RPTextsme, k)
        end
    end
end)