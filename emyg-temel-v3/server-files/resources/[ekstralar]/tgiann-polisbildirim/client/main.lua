local bildirimgeldi = false
local bildirimnoktasix = nil
local bildirimnoktasiy = nil
local sonBildirimId = nil
local PlayerData  = {}
local uiOpened = false
local active = false
local gpsName = ""
local huntingAreData = {}
local bildirimAktif = true

local Renkler = {
    ['0'] = "Siyah",
    ['1'] = "Siyah",
    ['2'] = "Siyah",
    ['3'] = "Koyu Gümüş",
    ['4'] = "Metalik Gümüş",
    ['5'] = "Metalik Mavi Gümüş",
    ['6'] = "Metalik Çelik Gray",
    ['7'] = "Metalik Gümüş",
    ['8'] = "Metalik Gümüş",
    ['9'] = "Metalik Gece Gümüşü",
    ['10'] = "Metal",
    ['11'] = "Metalik Gri",
    ['12'] = "Mat Siyah",
    ['13'] = "Mat Gray",
    ['14'] = "Mat Açık Gri",
    ['15'] = "Siyah",
    ['16'] = "Siyah ",
    ['17'] = "Koyu Gümüş",
    ['18'] = "Gümüş",
    ['19'] = "Gun Metal",
    ['20'] = "Gümüş",
    ['21'] = "Siyah",
    ['22'] = "Graphite",
    ['23'] = "Gümüş Gri",
    ['24'] = "Gümüş",
    ['25'] = "Gümüş Mavi",
    ['26'] = "Gümüş",
    ['27'] = "Metalik Kırmızı",
    ['28'] = "Metalik Torino Kırmızısı",
    ['29'] = "Metalik Formula Kırmızısı",
    ['30'] = "Metalik Blaze Kırmızısı",
    ['31'] = "Metalik Graceful Kırmızısı",
    ['32'] = "Metalik Garnet Kırmızısı",
    ['33'] = "Metalik Çöl Kırmızısı",
    ['34'] = "Metalik Cabernet Kırmızısı",
    ['35'] = "Metalik Şeker Kırmızısı",
    ['36'] = "Metalik Sunrise Turuncu",
    ['37'] = "Metalik Klasik Gold",
    ['38'] = "Metalik Turuncu",
    ['39'] = "Mat Kırmızı",
    ['40'] = "Mat Koyu Kırmızı",
    ['41'] = "Mat Turuncu",
    ['42'] = "Mat Sarı",
    ['43'] = "Kırmızı",
    ['44'] = "Parlak Kırmızı",
    ['45'] = "Garnet Kırmızısı",
    ['46'] = "Kırmızı",
    ['47'] = "Altın Kırmızısı",
    ['48'] = "Koyu Kırmızı",
    ['49'] = "Metalik Koyu Yeşil",
    ['50'] = "Metalik Racing Yeşil",
    ['51'] = "Metalik Sea Yeşil",
    ['52'] = "Metalik Olive Yeşil",
    ['53'] = "Metalik Yeşil",
    ['54'] = "Metalik Gasoline Mavi Yeşil",
    ['55'] = "Mat Lime Yeşil",
    ['56'] = "Koyu Yeşil",
    ['57'] = "Yeşil",
    ['58'] = "Koyu Yeşil",
    ['59'] = "Yeşil",
    ['60'] = "Deniz Mavisi",
    ['61'] = "Metalik Gece Mavisi",
    ['62'] = "Metalik Koyu Mavi",
    ['63'] = "Metalik Saxony Mavi",
    ['64'] = "Metalik Mavi",
    ['65'] = "Metalik Mariner Mavisi",
    ['66'] = "Metalik Harbor Mavisi",
    ['67'] = "Metalik Elmas Mavisi",
    ['68'] = "Metalik Surf Mavisi",
    ['69'] = "Metalik Nautical Mavisi",
    ['70'] = "Metalik Parlak Mavisi",
    ['71'] = "Metalik Mor Mavisi",
    ['72'] = "Metalik Spinnaker Mavi",
    ['73'] = "Metalik Ultra Mavi",
    ['74'] = "Metalik Açık Mavi",
    ['75'] = "Koyu Mavi",
    ['76'] = "Gece Mavi",
    ['77'] = "Mavi",
    ['78'] = "Sea Foam Mavi",
    ['79'] = "Uil Açık Mavi",
    ['80'] = "Maui Mavisi",
    ['81'] = "Açık Mavi",
    ['82'] = "Mat Koyu Mavi",
    ['83'] = "Mat Mavi",
    ['84'] = "Mat Gece Mavisi",
    ['85'] = "Koyu Mavi",
    ['86'] = "Mavi",
    ['87'] = "Açık Mavi",
    ['88'] = "Metalik Sarıs",
    ['89'] = "Metalik Sarıs",
    ['90'] = "Metalik Bronz",
    ['91'] = "Metalik Sarı",
    ['92'] = "Metalik Lime",
    ['93'] = "Metalik Champagne",
    ['94'] = "Metalik Pueblo Bej",
    ['95'] = "Metalik Koyu Ivory",
    ['96'] = "Metalik Kahverengi",
    ['97'] = "Metalik Altın Kahverengi",
    ['98'] = "Metalik Açık Kahverengi",
    ['99'] = "Metalik Saman Beji",
    ['100'] = "Metalik Moss Kahverengi",
    ['101'] = "Metalik Biston Kahverengi",
    ['102'] = "Metalik Beechwood",
    ['103'] = "Metalik Koyu Beechwood",
    ['104'] = "Metalik Turuncu",
    ['105'] = "Metalik Kum",
    ['106'] = "Metalik Kum",
    ['107'] = "Metalik Cream",
    ['108'] = "Kahverengi",
    ['109'] = "Kahverengi",
    ['110'] = "Açık Kahverengi",
    ['111'] = "Metalik Beyaz",
    ['112'] = "Metalik Buz Beyazı",
    ['113'] = "Bal Beji",
    ['114'] = "Kahverengi",
    ['115'] = "Koyu Kahverengi",
    ['116'] = "Saman Beji",
    ['117'] = "Çelik",
    ['118'] = "Siyah Çelik",
    ['119'] = "Alüminyum",
    ['120'] = "Krom",
    ['121'] = "Kapalı Beyaz",
    ['122'] = "Kapalı Beyaz",
    ['123'] = "Turuncu",
    ['124'] = "Açık Turuncu",
    ['125'] = "Metalik Securicor Yeşil",
    ['126'] = "Taksi Sarı",
    ['127'] = "Polis Mavisi",
    ['128'] = "Mat Yeşil",
    ['129'] = "Mat Kahverengi",
    ['130'] = "Turuncu",
    ['131'] = "Mat Beyaz",
    ['132'] = "Beyaz",
    ['133'] = "Olive Asker Yeşil",
    ['134'] = "Pure Beyaz",
    ['135'] = "Sıcak Pembe",
    ['136'] = "Salmon Pembe",
    ['137'] = "Metalik Vermillion Pembe",
    ['138'] = "Turuncu",
    ['139'] = "Yeşil",
    ['140'] = "Mavi",
    ['141'] = "Mettalic Siyah Mavi",
    ['142'] = "Metalik Siyah Mor",
    ['143'] = "Metalik Siyah Kırmızı",
    ['144'] = "Avcı Yeşili",
    ['145'] = "Metalik Mor",
    ['146'] = "Metaillic Koyu Mavi",
    ['147'] = "MODSHOP Siyahı",
    ['148'] = "Mat Mor",
    ['149'] = "Mat Koyu Mor",
    ['150'] = "Metalik Lav Kırmızısı",
    ['151'] = "Mat Forest Yeşil",
    ['152'] = "Mat Olive Drab",
    ['153'] = "Mat Çöl Kahverengisi",
    ['154'] = "Mat Çöl Tan",
    ['155'] = "Mat Foilage Yeşil",
    ['156'] = "Metal Renk",
    ['157'] = "Epsilon Mavi",
}

local QBCore = exports['qb-core']:GetCoreObject()

 --ihbaradi, plaka, kordinat, vehicle
local test = 0
RegisterCommand("bildirTest1", function()
    PlayerData = QBCore.Functions.GetPlayerData()
    test = test + 1
	TriggerEvent("tgiann-PolisBildirim:BildirimGonder", "[308] Market / Yazarkasa Soygunu", false)
end)

RegisterCommand("bildirTest2", function()
    PlayerData = QBCore.Functions.GetPlayerData()
    test = test + 1
	TriggerEvent("tgiann-PolisBildirim:BildirimGonder", "[303] Yaralı Sivil", false, false, false, "ambulance")
end) 

RegisterNetEvent('QBCore:Client:OnPlayerLoaded')
AddEventHandler('QBCore:Client:OnPlayerLoaded', function()
    PlayerData = QBCore.Functions.GetPlayerData()
end)

-- Meslek Update
RegisterNetEvent('QBCore:Client:OnJobUpdate')
AddEventHandler('QBCore:Client:OnJobUpdate', function(job)
    PlayerData.job = job
end)

RegisterNetEvent("tgiann-Polisbildirim:Normal")
AddEventHandler("tgiann-Polisbildirim:Normal", function(bildirimId, suc, sokakadi, cinsiyet, x, y, date, job, icon)
    local rJob = "police"
    if job then rJob = job end
    if PlayerData.job and PlayerData.job.name == rJob and PlayerData.job.onduty then
        mapblip(x, y, icon, suc)
        normal(bildirimId, suc, sokakadi, cinsiyet, x, y, date, icon)  
    end
end)

RegisterNetEvent("tgiann-Polisbildirim:Full")
AddEventHandler("tgiann-Polisbildirim:Full", function(bildirimId, suc, sokakadi, arac, plaka, renk, cinsiyet, x, y, date, job, icon)
    local rJob = "police"
    if job then rJob = job end
    if PlayerData.job and PlayerData.job.name == rJob and PlayerData.job.onduty then
        mapblip(x, y, icon, suc)
        full(bildirimId, suc, sokakadi, arac, plaka, renk, cinsiyet, x, y, date, icon)  
    end
end)

Citizen.CreateThread(function()
    RegisterKeyMapping('+dispatch', 'Dispatch(PD-EMS)', 'keyboard', 'OEM_3')
end)

RegisterCommand('+dispatch', function()
    if not uiOpened then
        if PlayerData.job and PlayerData.job.onduty and (PlayerData.job.name == "police" or PlayerData.job.name == "ambulance") then
            uiOpened = true
            TriggerEvent("tgiann-hud:big-map", true)
            SendNUIMessage({action = 'showOld'})
            SetNuiFocus(true, true)
            Citizen.Wait(1000)
        end
    end
end, false)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(30000)
        local playerPed = PlayerPedId()
        if PlayerData.job and PlayerData.job.name ~= "police" and PlayerData.job.name ~= "ambulance" then
            local inVeh = IsPedInAnyVehicle(playerPed)
            if inVeh then
                local playerVehicle = GetVehiclePedIsIn(playerPed)
                if GetPedInVehicleSeat(playerVehicle, -1) == playerPed then
                    if GetVehicleClass(playerVehicle) == 18 then
                        TriggerEvent("tgiann-PolisBildirim:BildirimGonder", "[107] Çalıntı Devlet Aracı", false)
                    end
                end
            end
        end
    end
end)

Citizen.CreateThread(function()
	while true do
        local time = 250
        if bildirimgeldi then
            time = 1
			if IsControlJustPressed(0, 38) then
				SetNewWaypoint(bildirimnoktasix, bildirimnoktasiy)
				bildirimgeldi = false
				bildirimnoktasix = nil
				bildirimnoktasiy = nil
            end
        end
        Citizen.Wait(time)
    end
end)
local bildirimGeldiR = false
Citizen.CreateThread(function()
	while true do
        local time = 250
        if bildirimgeldi then
            time = 1
            if IsControlJustPressed(0, 56) then
                if sonBildirimId and bildirimGeldiR then
                    TriggerServerEvent("tgiann-polisbildirim:server:yonel", sonBildirimId, gpsName)
                    sonBildirimId = nil
                    bildirimGeldiR = false
                end
            end
        end
        Citizen.Wait(time)
    end
end)

RegisterNUICallback('setCoords', function(coords, cb)
    QBCore.Functions.Notify("Konum GPS'de İşaretlendi") 
    SetNewWaypoint(coords.x, coords.y)
end)

RegisterNUICallback('yonel', function(data, cb)
    TriggerServerEvent("tgiann-polisbildirim:server:yonel", data.bildirimId, gpsName)
end)

RegisterNetEvent('tgiann-polisbildirim:client:yonel')
AddEventHandler('tgiann-polisbildirim:client:yonel', function(bildirimId, name)
    if PlayerData.job and PlayerData.job.onduty and (PlayerData.job.name == "police" or PlayerData.job.name == "ambulance") then
        SendNUIMessage({ 
            action = "yonel",
            bildirimId = bildirimId,
            name = name
        })
    end
end)

RegisterNetEvent('tgiann-polisbildirim:setGpsName')
AddEventHandler('tgiann-polisbildirim:setGpsName', function(newGpsName)
    gpsName = newGpsName
end)

RegisterNUICallback('closeui', function()
	uiOpened = false
    SetNuiFocus(false, false)
    TriggerEvent("tgiann-hud:big-map", false)
end)

function normal(bildirimId, suc, sokakadi, cinsiyet, x, y, date, icon)
    PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
	SendNUIMessage({
		action = 'normal',
		suc = suc,
		sokakadi = sokakadi,
		arac = "yok",
		plaka = "yok",
		renk = "yok",
        cinsiyet = cinsiyet,
        coords = {x, y},
        date = date,
        bildirimId = bildirimId,
        yonel = false,
        icon = icon,
    })
	suresifirla(x, y, bildirimId)
end

function full(bildirimId, suc, sokakadi, arac, plaka, renk, cinsiyet, x, y, date, icon)
    PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", false)
	SendNUIMessage({
		action = 'normal',
		suc = suc,
		sokakadi = sokakadi,
		arac = arac,
		plaka = plaka,
		renk = renk,
        cinsiyet = cinsiyet,
        coords = {x, y},
        date = date,
        bildirimId = bildirimId, 
        yonel = false,
        icon = icon,
    })
	suresifirla(x, y, bildirimId)
end

function suresifirla(x, y, bildirimId)
    PlaySoundFrontend(-1, "Event_Start_Text", "GTAO_FM_Events_Soundset", 0)
	bildirimgeldi = true
    bildirimGeldiE = true
    bildirimGeldiR = true
	bildirimnoktasix = x
	bildirimnoktasiy = y
    sonBildirimId = bildirimId
	Citizen.Wait(10000)
	if bildirimgeldi then
		bildirimgeldi = false
	end
end

function mapblip(x, y, icon, sucAdi)
    if sucAdi == "[209] Yasadışı Silah Kullanımı" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 433, sucAdi)
    elseif sucAdi == "[303] Yaralı Sivil" or sucAdi == "Polis "..PlayerData.charinfo.firstname .. " " .. PlayerData.charinfo.lastname .." Yardım İstiyor Kod / 1" or sucAdi == "Polis "..PlayerData.charinfo.firstname .. " " .. PlayerData.charinfo.lastname .." Yardım İstiyor Kod / 2" or sucAdi == "Polis "..PlayerData.charinfo.firstname .. " " .. PlayerData.charinfo.lastname .." Yardım İstiyor Kod / 3" or sucAdi == "Polis "..PlayerData.charinfo.firstname .. " " .. PlayerData.charinfo.lastname .." Yardım İstiyor Kod / 99" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 274, sucAdi)
    elseif sucAdi == "[308] Casino Soygunu" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 108, sucAdi)
    elseif sucAdi == "[308] Humane Labs Soygunu" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 108, sucAdi)
    elseif sucAdi == "[308] Tren Soygunu" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 108, sucAdi)
    elseif sucAdi == "[308] Bobcat Security Soygunu" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 176, sucAdi)
    elseif sucAdi == "[308] Fleeca Bank Soygunu" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 108, sucAdi)
    elseif sucAdi == "[308] Ev Soygunu" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 40, sucAdi)
    elseif sucAdi == "[308] Market Soygunu" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 255, sucAdi)
    elseif sucAdi == "[308] Yazarkasa Soygunu" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 255, sucAdi)
    elseif sucAdi == "[308] Levha Soygunu" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 176, sucAdi)
    elseif sucAdi == "[107] Çalıntı Devlet Aracı" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 56, sucAdi)
    elseif sucAdi == "[107] Araç Çalma Girişimi" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 225, sucAdi)
    elseif sucAdi == "Madde Satışı İhbarı" then
        TriggerEvent("tgiann-PolisBildirim:gunshotInProgress", x, y, 51, sucAdi)
    end
end

--    TriggerEvent("tgiann-PolisBildirim:BildirimGonder", "Madde Satışı İhbarı", false)

RegisterNetEvent('tgiann-PolisBildirim:gunshotInProgress')
AddEventHandler('tgiann-PolisBildirim:gunshotInProgress', function(x, y, icon, sucAdi)
    local alpha = 200
    local gunshotBlip = AddBlipForCoord(x, y, 5.0)
	SetBlipSprite(gunshotBlip, icon)
    SetBlipDisplay(gunshotBlip, 2)
    SetBlipScale(gunshotBlip, 1.2)
    SetBlipColour(gunshotBlip, 75)
    SetBlipAsShortRange(gunshotBlip, false)
    SetBlipAlpha(gunshotBlip, alpha)

    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(sucAdi)
    EndTextCommandSetBlipName(gunshotBlip)

    while alpha ~= 0 do
        Citizen.Wait(60 * 6)
        alpha = alpha - 1
        SetBlipAlpha(gunshotBlip, alpha)

        if alpha == 0 then
            RemoveBlip(gunshotBlip)
            return
        end
    end
end)

RegisterNetEvent('tgiann-PolisBildirim:BildirimGonder')
AddEventHandler('tgiann-PolisBildirim:BildirimGonder', function(ihbaradi, plaka, kordinat, vehicle, job, icon)
    if bildirimAktif then
        local vehActive = true
        if vehicle ~= nil then vehActive = vehicle end
        local plakagizle = false
        if plaka ~= nil then plakagizle = plaka end

        local playerPed = PlayerPedId()	
        local padCoords = GetEntityCoords(playerPed)
        local konum = vector3(padCoords.x, padCoords.y, padCoords.z)

        if kordinat then konum = vector3(kordinat.x, kordinat.y, kordinat.z) end

        local var1, var2 = GetStreetNameAtCoord(konum.x, konum.y, konum.z, Citizen.ResultAsInteger(), Citizen.ResultAsInteger())
        local sokakadi = GetStreetNameFromHashKey(var1)
        local sokak2 = GetStreetNameFromHashKey(var2)
        if sokak2 ~= nil and sokak2 ~= '' then
            sokakadi = sokakadi .. ', ' .. sokak2
        end

        local cinsiyet = "Kadın"
        if IsPedMale(playerPed) then cinsiyet = "Erkek" end

        if IsPedInAnyVehicle(playerPed, false) and vehActive then
            local plakasans = math.random(1, 5)
            local vehicle = GetVehiclePedIsIn(playerPed)
            local renk1 = Renkler[tostring(GetVehicleCustomPrimaryColour(vehicle))]
            local renk2 = Renkler[tostring(GetVehicleCustomSecondaryColour(vehicle))]
            local plaka = "Bilinmiyor"

            if plakasans < 10 and not plakagizle then plaka = GetVehicleNumberPlateText(vehicle) end

            if renk2 == renk1 then
                fullrenk = renk1
            else
                fullrenk = renk1 ..', '.. renk2
            end
            TriggerServerEvent("tgiann-Polisbildirim:serverFull", ihbaradi, sokakadi, GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)), plaka, fullrenk, cinsiyet, konum.x, konum.y, job, icon)
        else
            TriggerServerEvent("tgiann-Polisbildirim:serverNormal", ihbaradi, sokakadi, cinsiyet, konum.x, konum.y, false, job, icon)
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        local time = 2000
        local ped = PlayerPedId()
        if IsPedArmed(ped, 7) and not mahzenZoneActive then
            time = 1
            if IsPedShooting(ped) then
                if math.random(1,2) == 1 then
                    local weaponSlec = GetSelectedPedWeapon(ped)
                    if weaponSlec ~= `WEAPON_SNOWBALL` then
                        local isStungun = weaponSlec == `weapon_stungun`
                        if PlayerData.job == nil then PlayerData = QBCore.Functions.GetPlayerData() end
                        local duty = false
                        local police = false
                        if PlayerData.job.name == "police" then duty = PlayerData.job.onduty end
                        if not police and not duty then
                            if weaponSlec == `weapon_sniperrifle` then
                                HuntingArea = huntingAreData[GetLabelText(GetNameOfZone(GetEntityCoords(PlayerPedId())))] == true
                                if not HuntingArea then
                                    TriggerEvent("tgiann-PolisBildirim:BildirimGonder", "Avcılık Alanı Dışında Avcı Tüfeği Kullanımı", false)
                                end
                            else
                                if isStungun then
                                    if PlayerData.job.name ~= 'ambulance' then
                                        TriggerEvent("tgiann-PolisBildirim:BildirimGonder", "Stinger S-200(Taser) Kullanımı", false)
                                    end
                                else
                                    TriggerEvent("tgiann-PolisBildirim:BildirimGonder", "[209] Yasadışı Silah Kullanımı", false)
                                end
                            end
                            Citizen.Wait(2000)
                        end 
                    end
                else
                    Citizen.Wait(2000)
                end
            end
        end
        Citizen.Wait(time)
    end
end)

--[[RegisterCommand("kod", function(source, args)
    local kdlvl = args[1]

    if kdlvl == nil then
        kdlvl = 0
    end

	TriggerEvent("tgiann-polisbidirim:kod-gonder", kdlvl)
end)]]

RegisterNetEvent('tgiann-polisbidirim:kod-gonder')
AddEventHandler('tgiann-polisbidirim:kod-gonder', function(kodlvl)
    local KodSvy = kodlvl
    if not active then
        if PlayerData.job and (PlayerData.job.name == "police" or PlayerData.job.name == "ambulance") then
                    local suc = "Polis "..PlayerData.charinfo.firstname .. " " .. PlayerData.charinfo.lastname .." Yardım İstiyor Kod / " .. KodSvy
                    if PlayerData.job.name == "ambulance" then
                        local suc = "Doktor "..PlayerData.charinfo.firstname .. " " .. PlayerData.charinfo.lastname .." Yardım İstiyor Kod / " .. KodSvy
                    end
                    if not KodSvy then
                        QBCore.Functions.Notify('Lütfen kod seviyesini belirtin 1, 2, 3, 99')
                    else
                        TriggerEvent("tgiann-PolisBildirim:BildirimGonder", suc, false, false, false)
                        TriggerServerEvent("tgiann-polis-yardim:Server", KodSvy, x, y)
                        QBCore.Functions.Notify('Kod' .. KodSvy ..' Gönderildi!', 'success', 10000)
                    end

                    if KodSvy == "99" or KodSvy == "0" then
                        TriggerServerEvent('InteractSound_SV:PlayWithinDistance', 3.0, '99', 0.3)
                    end
        end
    else
        QBCore.Functions.Notify('Kod Gönderilemedi!', 'error')
    end
end)

RegisterNetEvent('tgiann-polis-yardim:bildirim')
AddEventHandler('tgiann-polis-yardim:bildirim', function(KodSvy)
    if PlayerData.job and PlayerData.job.name == "police" and PlayerData.job.onduty then
        if KodSvy == "99" or KodSvy == "0" then
            TriggerEvent('InteractSound_CL:PlayOnOne', '99', 0.2)
        else
            playCode(false)
        end
    end
end)

function playCode(code99)
    PlaySoundFrontend(-1, "TIMER_STOP", "HUD_MINI_GAME_SOUNDSET", 1)
    if code99 then
        Wait(900)
        PlaySoundFrontend(-1, "TIMER_STOP", "HUD_MINI_GAME_SOUNDSET", 1)
        Wait(900)
        PlaySoundFrontend(-1, "TIMER_STOP", "HUD_MINI_GAME_SOUNDSET", 1)
    end
end