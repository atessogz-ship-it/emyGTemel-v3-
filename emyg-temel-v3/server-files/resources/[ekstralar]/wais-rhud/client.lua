wFramework = nil

if Config.Framework.Framework == "esx" then
    if Config.Framework.NewCore then
        wFramework = exports[Config.Framework.ResourceName]:getSharedObject()
    else
        CreateThread(function()
            while wFramework == nil do
                TriggerEvent(Config.Framework.SharedEvent, function(obj) wFramework = obj end)
                Wait(100)
            end
        end)
    end
elseif Config.Framework.Framework == "qbcore" then
    wFramework = exports[Config.Framework.ResourceName]:GetCoreObject()
end

local p = PlayerId()
local PlayerData = {}
local nuiloaded, pauseMenuActive, radarHideForTrigger, hudHideForTrigger, playerLoaded, blackList, blackListControl, inCar, inRadioTalking, cinematicMode, jumped = false, false, false, false, false, false, false, false, false, false, false
local hunger, thirst, stamina, stress = 0, 0, 0, 0
local lightState
seatbeltOn = false
beltIgnore = false
local deadState = false
local updateOldType = true
local secondMapFunction = false

local screen = {x = 0,y = 0}

-----------------------------------------------------------------------------------------
-- EVENT'S --
-----------------------------------------------------------------------------------------

RegisterNetEvent('wais:pload:v5', function()
    PlayerDataLoaded()
end)

RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
    PlayerData = {}
end)

RegisterNetEvent('esx:onPlayerLogout', function()
    PlayerData = {}
end)

RegisterNetEvent('esx_status:onTick', function(status)
	for k,v in pairs(status) do
		if v.name == "hunger" then
			hunger = v.percent
		end
		if v.name == "thirst" then
			thirst = v.percent
		end
		if v.name == "stress" then
			stress = v.percent
		end
	end
end)

RegisterNetEvent('hud:client:UpdateNeeds', function(newHunger, newThirst)
	hunger = newHunger
	thirst = newThirst
end)

RegisterNetEvent('hud:client:UpdateStress', function(newStress)
    stress = newStress
end)

RegisterNetEvent('wais:change:deadstate', function(state)
	deadState = state
end)

RegisterNetEvent('pma-voice:setTalkingMode', function(ranges)
	SendNUIMessage({
		type  = "UPDATE_MIC_DISTANCE",
		distance = Config.VoiceSettings.pma[ranges].meter
	})
end)

RegisterNetEvent('pma-voice:radioActive', function(talking)
	inRadioTalking = talking
end)

RegisterNetEvent('SaltyChat_TalkStateChanged', function(status)
    SendNUIMessage({
		type  = 'UPDATE_MIC',
		state = status,
		radio = inRadioTalking
	})
end)

RegisterNetEvent('SaltyChat_RadioTrafficStateChanged', function(x, isSending)
	inRadioTalking = isSending
end)

RegisterNetEvent('SaltyChat_VoiceRangeChanged', function(range)
	SendNUIMessage({
		type  = "UPDATE_MIC_DISTANCE",
		distance = Config.VoiceSettings.saltychat.ranges[tostring(range)].meter,
	})
end)

RegisterNetEvent('wais:hideHud', function(boolean)
	if type(boolean) == "string" then
		if boolean == "true" then
			boolean = true
		else
			boolean = false
		end
	end

	hudHideForTrigger = boolean
	SendNUIMessage({
		type = "HIDE_BODY",
		state = boolean,
	})
end)

RegisterNetEvent('wais:hideRadar', function(boolean)
	if type(boolean) == "string" then
		if boolean == "true" then
			boolean = true
		else
			boolean = false
		end
	end

	radarHideForTrigger = boolean
end)

AddEventHandler('onClientResourceStart', function(resName)
    if (GetCurrentResourceName() == resName) then
        while true do
            if nuiloaded and wFramework ~= nil then
                PlayerDataLoaded()
                break
            end
            Wait(1)
        end
    end
end)

-- UPDATE 1.0.2 CASH AND BANK SYSTEM

RegisterNetEvent('esx:setAccountMoney', function()
	Wait(500)
    PlayerData = Config.Framework.Framework == "esx" and wFramework.GetPlayerData() or wFramework.Functions.GetPlayerData()
	
	if not Config.MoneySettings.moneyItem then
		SendNUIMessage({
			type = "UPDATE_CASH",
			cash = getPlayerCash(),
		})
	end

    SendNUIMessage({
        type = "UPDATE_BANK",
        bank = getBankMoney(),
    })
end)

RegisterNetEvent('wais:checkInventory', function(items)
    local moneyCount = 0
    for k,v in pairs(items) do
        if v.name == Config.MoneySettings.moneyItemName then
            moneyCount = moneyCount + v.count
        end
    end

    SendNUIMessage({
        type = "UPDATE_CASH",
        cash = moneyCount,
    })
end)

if not Config.MoneySettings.ox_inventory and Config.Framework.Framework ~= "qbcore" then
    RegisterNetEvent('esx:addInventoryItem', function(item, count, showNotification)
        Wait(500)
		updateESXItems()
    end)

    RegisterNetEvent('esx:removeInventoryItem', function(item, count, showNotification)
        Wait(500)
		updateESXItems()
    end)
end

RegisterNetEvent("QBCore:Player:SetPlayerData", function(val)
    PlayerData = val
	if Config.MoneySettings.moneyItem then
		if not Config.MoneySettings.qs_inventory then
			for k, v in pairs(PlayerData.items) do
				if v.name == Config.MoneySettings.moneyItemName then
					SendNUIMessage({
						type = "UPDATE_CASH",
						cash = v.amount,
					})
					break
				end
			end
		else
			local inventory = exports['qs-inventory']:getUserInventory()
			for k,v in pairs(inventory) do
				if v.name == Config.MoneySettings.moneyItemName then
					SendNUIMessage({
						type = "UPDATE_CASH",
						cash = v.amount,
					})
					break
				end
			end
		end
	else
		SendNUIMessage({
            type = "UPDATE_CASH",
            cash = PlayerData.money['cash'],
        })
	end

	SendNUIMessage({
        type = "UPDATE_BANK",
        bank = PlayerData.money['bank'],
    })
end)

RegisterNetEvent('wais:updateOldMoney', function(money)
	SendNUIMessage({
		type = "UPDATE_CASH",
		cash = money,
	})
end)

-- UPDATE 1.0.2 - JOB SYSTEM

RegisterNetEvent('esx:setJob', function()
	Wait(1000)
    PlayerData = Config.Framework.Framework == "esx" and wFramework.GetPlayerData() or wFramework.Functions.GetPlayerData()
	SendNUIMessage({
		type  = "UPDATE_JOB",
		job = ('%s - %s'):format(PlayerData.job.label, PlayerData.job.grade_label)
	})
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function(JobInfo)
    PlayerJob = JobInfo
	Wait(500)
	SendNUIMessage({
		type  = "UPDATE_JOB",
        job = ('%s - %s'):format(PlayerData.job.label, PlayerData.job.grade.name)
	})
end)

-----------------------------------------------------------------------------------------
-- NUI CALLBACK'S --
-----------------------------------------------------------------------------------------

RegisterNUICallback('ready', function(data, cb)
    nuiloaded = true

    SendNUIMessage({
        type = "DEFAULT_VERIABLES",
        clock = Config.ClockType,
        useStress = Config.StressSystem,
        showOnlyInCar = Config.ShowMapOnlyInTheCar,
		speedtype = Config.SpeedType,
		dateFormat = Config.DateFormat,
		showmoney = Config.MoneySettings.showMoneys,
    })

	SendNUIMessage({
		type  = "UPDATE_MIC_DISTANCE",
		distance = Config.VoiceSettings.saltychat.use and Config.VoiceSettings.saltychat.ranges[Config.VoiceSettings.saltychat.default].meter or Config.VoiceSettings.pma[1].meter
	})

    cb('ok')
end)

RegisterNUICallback('closeSettings', function(data, cb)
	SendNUIMessage({
		type = "SETTINGS_MENU",
		state = false
	})
	SetNuiFocus(false, false)
	cb('ok')
end)

-----------------------------------------------------------------------------------------
-- FUNCTION'S --
-----------------------------------------------------------------------------------------

function PlayerDataLoaded()
    local pr = promise:new()
    p = PlayerId()
	screen.x, screen.y = GetActiveScreenResolution()
    PlayerData = Config.Framework.Framework == "esx" and wFramework.GetPlayerData() or wFramework.Functions.GetPlayerData()

    while PlayerData.job == nil do
        PlayerData = Config.Framework.Framework == "esx" and wFramework.GetPlayerData() or wFramework.Functions.GetPlayerData()
        Wait(500)
    end

	while not nuiloaded do
		Wait(750)
	end

	if Config.Framework.Framework == "qbcore" then
		thirst = PlayerData.metadata["thirst"] ~= nil and PlayerData.metadata["thirst"] or 0
		hunger = PlayerData.metadata["hunger"] ~= nil and PlayerData.metadata["hunger"] or 0
		stress = PlayerData.metadata["stress"] ~= nil and PlayerData.metadata["stress"] or 0
	end

    SendNUIMessage({
        type = "PLAYER_LOADED",
        playerId = GetPlayerServerId(PlayerId()),
    })

	SendNUIMessage({
        type = "UPDATE_CASH",
        cash = getPlayerCash(),
    })
    
    SendNUIMessage({
        type = "UPDATE_BANK",
        bank = getBankMoney(),
    })

    SendNUIMessage({
		type  = "UPDATE_JOB",
		job = Config.Framework.Framework == "esx" and ('%s - %s'):format(PlayerData.job.label, PlayerData.job.grade_label) or ('%s - %s'):format(PlayerData.job.label, PlayerData.job.grade.name)
	})

    playerLoaded = true
	buildmap()
    pr:resolve(true)
    return Citizen.Await(pr)
end

function hasBlackListVehicle(model, blacklistType)
	local class = GetVehicleClass(GetVehiclePedIsUsing(PlayerPedId()))
    if class == 8 or class == 13 or class == 14 then 
		beltIgnore = true
	end
	for k, v in pairs(Config.BlackListVehicle) do
		if GetHashKey(k) == model then
			blackList = v[blacklistType]
			beltIgnore = v.belt
			break
		end
	end
	blackListControl = true
	return false
end

function SettingsMenu()
	if Config.DisableSettingsMenu then return end
	SetNuiFocus(true, true)
	SendNUIMessage({
		type = "SETTINGS_MENU",
		state = true
	})
end

function CinematicMode()
	cinematicMode = not cinematicMode
	SendNUIMessage({
		type = "CINEMATIC_MODE",
		state = cinematicMode
	})
end

function buildmap()
	RequestStreamedTextureDict("squaremap", false)
	if not HasStreamedTextureDictLoaded("squaremap") then
		Wait(150)
	end
	SetMinimapClipType(0)
	AddReplaceTexture("platform:/textures/graphics", "radarmasksm", "squaremap", "radarmasksm")
	AddReplaceTexture("platform:/textures/graphics", "radarmask1g", "squaremap", "radarmasksm")

	if screen.y == 1080 and screen.x == 2560 then 
		SetMinimapComponentPosition("minimap", "L", "B", 0.0, -0.007, 0.140, 0.183)
		SetMinimapComponentPosition("minimap_mask", "L", "B", 0.0, 0.0, 0.128, 0.50)
		SetMinimapComponentPosition('minimap_blur', 'L', 'B', 0.0, 0.0, 0.220, 0.270)
	elseif screen.y == 1440 and screen.x == 3440 then
		SetMinimapComponentPosition("minimap", "L", "B", 0.0, -0.007, 0.140, 0.183)
		SetMinimapComponentPosition("minimap_mask", "L", "B", 0.0, 0.0, 0.128, 0.50)
		SetMinimapComponentPosition('minimap_blur', 'L', 'B', 0.0, 0.0, 0.220, 0.270)
	else
		SetMinimapComponentPosition("minimap", "L", "B", 0.0, -0.007, 0.140, 0.183)
		SetMinimapComponentPosition("minimap_mask", "L", "B", 0.0, 0.0, 0.128, 0.50)
		SetMinimapComponentPosition('minimap_blur', 'L', 'B', 0.0, 0.0, 0.220, 0.270)
	end

	SetBlipAlpha(GetNorthRadarBlip(), 0)
	SetRadarBigmapEnabled(true, false)
	SetMinimapClipType(0)
	Wait(50)
	SetRadarBigmapEnabled(false, false)
	Wait(1200)

	Wait(2500)

	if IsBigmapActive() then
		SetRadarBigmapEnabled(false, false)
		SetBigmapActive(false, false)
	end

	if not secondMapFunction then
		Wait(5 * 1000)
		secondMapFunction = true
		buildmap()
	end
end


function getPlayerCash()
    local pr = promise:new()

    if Config.MoneySettings.moneyItem then
		if Config.Framework.Framework == "esx" then
			for k, v in pairs(PlayerData.inventory) do
				if v.name == Config.MoneySettings.moneyItemName then
					pr:resolve(Config.MoneySettings.qs_inventory and v.amount or v.count)
					break
				end
			end
			pr:resolve(0)
		elseif Config.Framework.Framework == "qbcore" then
			for k, v in pairs(PlayerData.items) do
				if v.name == Config.MoneySettings.moneyItemName then
					pr:resolve(v.amount)
					break
				end
			end
			pr:resolve(0)
		end
    else
        if Config.Framework.Framework == "esx" then
			if Config.MoneySettings.oldMoney then
				TriggerServerEvent('wais:getOldMoney')
			else
				for k,v in pairs(PlayerData.accounts) do
					if v.name == 'money' then
						pr:resolve(v.money)
						break
					end
				end
			end
			pr:resolve(0)
        elseif Config.Framework.Framework == "qbcore" then
            pr:resolve(PlayerData.money["cash"])
        end
	end

    return Citizen.Await(pr)
end

function getBankMoney()
    local pr = promise:new()
	if Config.Framework.Framework == "esx" then
		for k,v in pairs(PlayerData.accounts) do
			if v.name == 'bank' then
				pr:resolve(v.money)
				break
			end
		end
	elseif Config.Framework.Framework == "qbcore" then
		pr:resolve(PlayerData.money["bank"])
	end
    return Citizen.Await(pr)
end

function updateESXItems()
	PlayerData = Config.Framework.Framework == "esx" and wFramework.GetPlayerData() or wFramework.Functions.GetPlayerData()
	for k, v in pairs(PlayerData.inventory) do
		if v.name == Config.MoneySettings.moneyItemName then
			SendNUIMessage({
				type = "UPDATE_CASH",
				cash = Config.MoneySettings.qs_inventory and v.amount or v.count,
			})
			break
		end
	end
end

-----------------------------------------------------------------------------------------
-- COMMAND'S --
-----------------------------------------------------------------------------------------

RegisterCommand(Config.Commands.menu, SettingsMenu)
RegisterCommand(Config.Commands.belt, ToggleSeatbelt)
RegisterCommand(Config.Commands.cinematic, CinematicMode)

-----------------------------------------------------------------------------------------
-- THREAD'S --
-----------------------------------------------------------------------------------------

CreateThread(function()
	while true do
		local ped = PlayerPedId()
		local vhc = IsPedInAnyVehicle(ped, false)
		local maxHealth = GetEntityMaxHealth(ped)
		local heal = maxHealth == 175 and (GetEntityHealth(ped) + 25) - 100 or GetEntityHealth(ped) - 100
		local armour = GetPedArmour(ped)
        local sleep = Config.RefreshTimes.hud
        local pos = GetEntityCoords(ped)

		if playerLoaded then
			if not IsPauseMenuActive() then
				SetPedConfigFlag(ped, 35, false)

				if vhc then
					sleep = Config.RefreshTimes.carhud
					local door = false
					local veh = GetVehiclePedIsIn(ped, false)
					model = GetEntityModel(veh)
					if not blackList and not blackListControl then
						hasBlackListVehicle(GetEntityModel(veh), "carhud")
					end
					if not blackList then
						local bodydamage
						local rpm = 0
						local gear
						local maxgear
						local speed = GetEntitySpeed(veh)
						local fuel = Config.GetVehicleFuelLevel(veh)
						local _,lightson,highbeams = GetVehicleLightsState(veh)
						if GetVehicleDoorAngleRatio(veh, 0) ~= 0 or GetVehicleDoorAngleRatio(veh, 1) ~= 0 or GetVehicleDoorAngleRatio(veh, 2) ~= 0 or GetVehicleDoorAngleRatio(veh, 3) ~= 0 or GetVehicleDoorAngleRatio(veh, 4) ~= 0 or GetVehicleDoorAngleRatio(veh, 5) ~= 0 then
							door = true
						end
						if lightson == 1 or highbeams == 1 then
							lightState = true
						else
							lightState = false
						end

						SendNUIMessage({
							type = "VEHICLE_STATUS",
							speed = math.floor(speed),
							fuel = math.floor(fuel) > 100 and 100 or math.floor(fuel),
							rpm = math.floor(GetVehicleCurrentRpm(veh) * 9),
							gear = GetVehicleCurrentGear(veh),
							maxgear = GetVehicleHighGear(veh),
							
							door = door,
							seatbelt = seatbeltOn,
							light = lightState,
							engine = GetIsVehicleEngineRunning(veh),
							handbrake = GetVehicleHandbrake(veh),
						})

						if not inCar then
							inCar = true
							TriggerEvent('EnteredVehicle')
							SendNUIMessage({
								type = "PLAYER_INCAR"
							})
						end
					end
				else
					sleep = Config.RefreshTimes.hud
					model = nil
					blackList = false
					beltIgnore = false
					if inCar then
						lastFrameVehiclespeed2 = 0
						lastFrameVehiclespeed = 0
						newvehicleBodyHealth = 0
						currentvehicleBodyHealth = 0
						frameBodyChange = 0
						seatbeltOn = false
						inCar = false
						blackListControl = false
						SendNUIMessage({
							type = "PLAYER_OUTCAR"
						})
					end
				end
				
				if not IsEntityInWater(ped) then
					stamina = 100 - GetPlayerSprintStaminaRemaining(p)
				end

				if IsEntityInWater(ped) then
					stamina = GetPlayerUnderwaterTimeRemaining(p) * 10
				end

				SendNUIMessage({
					type 	= "UPDATE_STATUS",
					health  = deadState and 0 or heal > 100 and 100 or heal < 0 and 0 or heal,
					armour  = armour,
					hunger  = math.floor(hunger) > 100 and 100 or math.floor(hunger) < 0 and 0 or math.floor(hunger),
					thirst  = math.floor(thirst) > 100 and 100 or math.floor(thirst) < 0 and 0 or math.floor(thirst),
                    stamina = math.floor(stamina) > 100 and 100 or math.floor(stamina) < 0 and 0 or math.floor(stamina),
                    inwater = IsEntityInWater(ped),
					stress = math.floor(stress)
				})

				if not pauseMenuActive then
					pauseMenuActive = true
					if not hudHideForTrigger then
						SendNUIMessage({
							type = "PAUSEMENU_STATE",
							state = false
						})
					end
				end
			else
				if not hudHideForTrigger then
					pauseMenuActive = false
					SendNUIMessage({
						type = "PAUSEMENU_STATE",
						state = true
					})
				end
			end

			if not Config.VoiceSettings.saltychat.use then
				SendNUIMessage({
					type  = 'UPDATE_MIC',
					state = NetworkIsPlayerTalking(p),
					radio = inRadioTalking
				})
			end

		end

		Wait(sleep)
	end
end)

-- Kemer işlemi için hızlı tepki döngüsü
CreateThread(function()
	while true do
		-- Kemer tuşuna basıldığında kemeri aç/kapat
		if IsControlJustPressed(0, Config.Keybind.belt) then
			ToggleSeatbelt() -- Kemer açma/kapama işlemi
		end
		
		Wait(1) -- Daha hızlı kontrol için düşük bir bekleme süresi
	end
end)

-- Diğer işlemler (HUD, radar, atlama gibi) için optimize döngü
CreateThread(function()
	while true do
		-- HUD ve diğer işlemler
		HideHudComponentThisFrame(1)
		HideHudComponentThisFrame(6)
		HideHudComponentThisFrame(7)
		HideHudComponentThisFrame(8)
		HideHudComponentThisFrame(9)

		if IsPedJumping(PlayerPedId()) then
			if not jumped then
				jumped = true
				SendNUIMessage({
					type = "PLAYER_JUMPED"
				})
			end
		else
			if jumped then
				jumped = false
			end
		end

		if inCar and seatbeltOn then
			DisableControlAction(0, 75, true) -- Araçtan çıkmayı engeller
		end
		
		if cinematicMode then
			DisplayRadar(false)
		else
			if not radarHideForTrigger then
				if Config.ShowMapOnlyInTheCar then
					if inCar then
						if Config.PostalMap then
							SetRadarZoom(1100)
						end
						DisplayRadar(true)
					else
						DisplayRadar(false)
					end
				else
					if Config.PostalMap then
						SetRadarZoom(1100)
					end
					DisplayRadar(true)
				end
			else
				DisplayRadar(false)
			end
		end

		Wait(100) -- Performans için daha uzun bir Wait süresi
	end
end)



if not Config.DisableBeltSystem then
	CreateThread(function()
		while true do
			local sleep = 7500
			if (inCar) and not seatbeltOn and not beltIgnore then
				TriggerEvent('InteractSound_CL:PlayOnOne', 'beltalarm', 0.25)
			end
			Wait(sleep)
		end
	end)
end

CreateThread(function()
	while true do
		if playerLoaded then
			x,_ = GetActiveScreenResolution()
			if screen.x < x then
				screen.x = x
				--buildmap()
			end
		end
		Wait(5000)
	end
end)