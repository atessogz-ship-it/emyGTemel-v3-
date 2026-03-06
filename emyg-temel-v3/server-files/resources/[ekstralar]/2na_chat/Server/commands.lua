RegisterCommand("announce", function(source, args, rawCommand) 
    local text = ""
    for _,v in ipairs(args) do 
        text = text .. " " .. v
    end

    if text:len() == 0 then 
        return
    end
    
    if IsPlayerAceAllowed(source, "command") then 
        TwoNa.TriggerCallback("2na_chat:sendAdminAnnounce", source, { type = "VLS", typeColor = '#ff1493', header = "BİLGİLENDİRME", text = text  })
    else
        TriggerClientEvent("chat:addMessage", source, {
            type = "HATA",
            typeColor = Config.TypeColors["error"],
            header = "SYSTEM ERROR",
            args = { "Bir Hata Oluştu" }
        })
    end
end)

RegisterCommand("whisper", function(source, args, rawCommand) 
    local targetId = args[1]
    local text = ""

    for k, v in ipairs(args) do
        if k == 1 then 
        else
            text = text .. " " .. v
        end 
    end

    if tostring(source) == tostring(targetId) then 
        TriggerClientEvent("chat:addMessage", source, {
            type = "HATA",
            typeColor = '#de4949',
            header = "SYSTEM ERROR",
            args = { "Kendine Fısıldayamazsın" }
        })

        return
    end

    TwoNa.TriggerCallback("2na_chat:sendWhisperMessage", source, { target = targetId, message = { type = 'WHISPER', typeColor = Config.TypeColors["whisper"], text = text } } )
end)