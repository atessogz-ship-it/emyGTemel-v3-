---@diagnostic disable: lowercase-global, undefined-global
local QBCore = exports["qb-core"]:GetCoreObject()

local Webhook = ''

RegisterServerEvent('qb-contract:changeVehicleOwner')
AddEventHandler('qb-contract:changeVehicleOwner', function(data)
	_source = data.sourceIDSeller
	target = data.targetIDSeller
	plate = data.plateNumberSeller
	model = data.modelSeller
	source_name = data.sourceNameSeller
	target_name = data.targetNameSeller
	vehicle_price = tonumber(data.vehicle_price)

	local xPlayer = QBCore.Functions.GetPlayer(_source)
	local tPlayer = QBCore.Functions.GetPlayer(target)
	local webhookData = {
		model = model,
		plate = plate,
		target_name = target_name,
		source_name = source_name,
		vehicle_price = vehicle_price
	}

	exports.oxmysql:execute('SELECT * FROM player_vehicles WHERE citizenid = @citizenid AND plate = @plate', {
		['@citizenid'] = xPlayer.PlayerData.citizenid,
		['@plate'] = plate
	}, function(result)
		if Config.RemoveMoneyOnSign then
			local bankMoney = tPlayer.PlayerData.money.bank

			if result[1] ~= nil  then
				if bankMoney >= vehicle_price then
					exports.oxmysql:execute('UPDATE player_vehicles SET citizenid = @target WHERE citizenid = @citizenid AND plate = @plate', {
						['@citizenid'] = xPlayer.PlayerData.citizenid,
						['@target'] = tPlayer.PlayerData.citizenid,
						['@plate'] = plate
					}, function (result2)
						if result2 ~= 0 then	
							tPlayer.Functions.RemoveMoney('bank', vehicle_price)
							xPlayer.Functions.AddMoney('bank', vehicle_price)

							TriggerClientEvent('okokNotify:Alert', _source, "Araç", "Aracı başarıyla sattınız <b>"..model.."</b> plaka numarası ile <b>"..plate.."</b>", 10000, 'success')
							TriggerClientEvent('okokNotify:Alert', target, "Araç", "Aracı başarıyla satın aldınız <b>"..model.."</b> plaka numarası ile <b>"..plate.."</b>", 10000, 'success')

							if Webhook ~= '' then
								sellVehicleWebhook(webhookData)
							end
						end
					end)
				else
					TriggerClientEvent('okokNotify:Alert', _source, "Araç", target_name.." aracınızı satın almak için yeterli paranız yok", 10000, 'error')
					TriggerClientEvent('okokNotify:Alert', target, "Araç", "Satın almak için yeterli paran yok "..source_name.."' araç", 10000, 'error')
				end
			else
				TriggerClientEvent('okokNotify:Alert', _source, "Araç", "Plaka numarası olan araç <b>"..plate.."</b> isn't yours", 10000, 'error')
				TriggerClientEvent('okokNotify:Alert', target, "Araç", source_name.." sana sahip olmadığı bir aracı satmaya çalıştı.", 10000, 'error')
			end
		else
			if result[1] ~= nil then
				exports.oxmysql:execute('UPDATE player_vehicles SET citizenid = @target WHERE citizenid = @citizenid AND plate = @plate', {
					['@citizenid'] = xPlayer.PlayerData.citizenid,
					['@target'] = tPlayer.PlayerData.citizenid,
					['@plate'] = plate
				}, function (result2)
					if result2 ~= 0 then
						TriggerClientEvent('okokNotify:Alert', _source, "Araç", "Aracı başarıyla sattınız <b>"..model.."</b> plaka numarası ile <b>"..plate.."</b>", 10000, 'success')
						TriggerClientEvent('okokNotify:Alert', target, "Araç", "Aracı başarıyla satın aldınız <b>"..model.."</b> plaka numarası ile <b>"..plate.."</b>", 10000, 'success')

						if Webhook ~= '' then
							sellVehicleWebhook(webhookData)
						end
					end
				end)
			else
				TriggerClientEvent('okokNotify:Alert', _source, "Araç", "Plaka numarası olan araç <b>"..plate.."</b> senin değil mi", 10000, 'error')
				TriggerClientEvent('okokNotify:Alert', target, "Araç", source_name.." sana sahip olmadığı bir aracı satmaya çalıştı.", 10000, 'error')
			end
		end
	end)
end)

QBCore.Functions.CreateCallback('qb-contract:GetTargetName', function(source, cb, targetid)
	local target = QBCore.Functions.GetPlayer(targetid)
	local targetname = target.PlayerData.name

	cb(targetname)
end)

RegisterServerEvent('qb-contract:SendVehicleInfo')
AddEventHandler('qb-contract:SendVehicleInfo', function(description, price)
	local _source = source
	local xPlayer = QBCore.Functions.GetPlayer(_source)

	TriggerClientEvent('qb-contract:GetVehicleInfo', _source, xPlayer.PlayerData.name, os.date(Config.DateFormat), description, price, _source)
end)

RegisterServerEvent('qb-contract:SendContractToBuyer')
AddEventHandler('qb-contract:SendContractToBuyer', function(data)
	local _source = source
	local xPlayer = QBCore.Functions.GetPlayer(_source)

	TriggerClientEvent("qb-contract:OpenContractOnBuyer", data.targetID, data)
	TriggerClientEvent('qb-contract:startContractAnimation', data.targetID)

	if Config.RemoveContractAfterUse then
		xPlayer.Functions.RemoveItem('contract', 1)
	end
end)

QBCore.Functions.CreateUseableItem('contract', function(source)
	local _source = source
	local xPlayer = QBCore.Functions.GetPlayer(_source)

	TriggerClientEvent('qb-contract:OpenContractInfo', _source)
	TriggerClientEvent('qb-contract:startContractAnimation', _source)
end)

-------------------------- SELL VEHICLE WEBHOOK

function sellVehicleWebhook(data)
	local information = {
		{
			["color"] = Config.sellVehicleWebhookColor,
			["author"] = {
				["icon_url"] = Config.IconURL,
				["name"] = Config.ServerName..' - Günlükler',
			},
			["title"] = 'ARAÇ SATIŞI',
			["description"] = '**Vehicle: **'..data.model..'**\nPlaka: **'..data.plate..'**\nAlıcı adı: **'..data.target_name..'**\nSatıcı adı: **'..data.source_name..'**\nFiyat: **'..data.vehicle_price..'€',

			["footer"] = {
				["text"] = os.date(Config.WebhookDateFormat),
			}
		}
	}
	PerformHttpRequest(Webhook, function(err, text, headers) end, 'POST', json.encode({username = Config.BotName, embeds = information}), {['Content-Type'] = 'application/json'})
end