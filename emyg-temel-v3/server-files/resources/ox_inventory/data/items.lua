return {
	['testburger'] = {
		label = 'Test Burger',
		weight = 220,
		degrade = 60,
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			export = 'ox_inventory_examples.testburger'
		},
		server = {
			export = 'ox_inventory_examples.testburger',
			test = 'what an amazingly delicious burger, amirite?'
		},
		buttons = {
			{
				label = 'Lick it',
				action = function(slot)
					print('You licked the burger')
				end
			},
			{
				label = 'Squeeze it',
				action = function(slot)
					print('You squeezed the burger :(')
				end
			},
			{
				label = 'What do you call a vegan burger?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('A misteak.')
				end
			},
			{
				label = 'What do frogs like to eat with their hamburgers?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('French flies.')
				end
			},
			{
				label = 'Why were the burger and fries running?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('Because they\'re fast food.')
				end
			}
		},
		consume = 0.3
	},

	['bandage'] = {
		label = 'Bandaj',
		weight = 115,
		client = {
			anim = { dict = 'missheistdockssetup1clipboard@idle_a', clip = 'idle_a', flag = 49 },
			prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
			disable = { move = false, car = false, combat = false },
			usetime = 2500,
		}
	},



	['heavyarmor1'] = {
		label = 'Ağır Zırh',
		weight = 4000,
		client = {
			anim = { dict = 'missheistdockssetup1clipboard@idle_a', clip = 'idle_a', flag = 49 },
			prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
			disable = { move = false, car = false, combat = false },
			usetime = 4000,
		}
	},

	['smallarmor1'] = {
		label = 'Hafif Zırh',
		weight = 2500,
		client = {
			anim = { dict = 'missheistdockssetup1clipboard@idle_a', clip = 'idle_a', flag = 49 },
			prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
			disable = { move = false, car = false, combat = false },
			usetime = 3000,
		}
	},

	['black_money'] = {
		label = 'Kara Para',
	},

	['customizableplate'] = {
		label = 'Admin Plaka İtemi',
	},

	['powerbank'] = {
		label = 'Powerbank',
	},

	['bmkart'] = {
		label = 'Black Market Erişim Kartı',
		weight = 100,
	},

	['cuffkeys'] = {
		label = 'Kelepçe Anahtarı',
		weight = 100,
	},

	['casino_goldchip'] = {
		label = 'Casino Chip',
		weight = 100,
	},

	['casino_member'] = {
		label = 'Casino Üyelik Kartı',
		weight = 100,
	},

	['casino_vip'] = {
		label = 'Casino VİP Üyelik Kartı',
		weight = 100,
	},


	['flush_cutter'] = {
		label = 'Plastik Kelepçe Kesici',
	},


	['burger'] = {
		label = 'Hamburger',
		weight = 800,
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			notification = 'Lezzetli bir burger yedin'
		},
	},

	['ramen'] = {
		label = 'Noodle',
		weight = 800,
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'food',
			usetime = 2500,
			notification = 'Lezzetli bir noodle yedin'
		},
	},

	['bsfries'] = {
		label = 'Patates Kızartması',
		weight = 800,
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'fries',
			usetime = 2500,
			notification = 'Lezzetli bir patates kızartması yedin'
		},
	},
	
	['taco'] = {
		label = 'Taco',
		weight = 800,
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'taco',
			usetime = 2500,
			notification = 'Lezzetli bir taco yedin'
		},
	},

	['candy'] = {
		label = 'Jelibon',
		weight = 800,
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'candy',
			usetime = 2500,
			notification = 'Lezzetli bir jelibon yedin'
		},
	},

	['cola'] = {
		label = 'Cola',
		weight = 800,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			notification = 'Susuzluğunuzu kolayla giderdiniz'
		}
	},

	['pepsi'] = {
		label = 'Pepsi',
		weight = 800,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ecola_can`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			notification = 'Susuzluğunuzu kolayla giderdiniz'
		}
	},

	['parachute'] = {
		label = 'Parachute',
		weight = 8000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 1500
		}
	},

	['garbage'] = {
		label = 'Çöp',
	},

	['paperbag'] = {
		label = 'Paper Bag',
		weight = 1,
		stack = false,
		close = false,
		consume = 0
	},

	['identification'] = {
		label = 'Identification',
	},

	['panties'] = {
		label = 'Knickers',
		weight = 10,
		consume = 0,
		client = {
			status = { thirst = -100000, stress = -25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_cs_panties_02`, pos = vec3(0.03, 0.0, 0.02), rot = vec3(0.0, -13.5, -1.5) },
			usetime = 2500,
		}
	},

	['lockpick'] = {
		label = 'Maymuncuk',
		weight = 1600,
	},

	['fixkit'] = {
		label = 'Tamir Kiti',
		weight = 500,
	},

	['phone'] = {
		label = 'Telefon',
		weight = 190,
		stack = false,
		consume = 0,
		client = {
			add = function(total)
				if total > 0 then
					pcall(function() return exports.npwd:setPhoneDisabled(false) end)
				end
			end,

			remove = function(total)
				if total < 1 then
					pcall(function() return exports.npwd:setPhoneDisabled(true) end)
				end
			end
		}
	},

	['money'] = {
		label = 'Para',
	},

	['mustard'] = {
		label = 'Mustard',
		weight = 500,
		client = {
			status = { hunger = 25000, thirst = 25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_mustard`, pos = vec3(0.01, 0.0, -0.07), rot = vec3(1.0, 1.0, -1.5) },
			usetime = 2500,
			notification = 'You.. drank mustard'
		}
	},

	['water'] = {
		label = 'Su',
		weight = 500,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
			usetime = 2500,
			cancel = true,
			notification = 'You drank some refreshing water'
		}
	},

	['radio'] = {
		label = 'Radio',
		weight = 1000,
		stack = false,
		allowArmed = true
	},

	['armor'] = {
		label = 'Zırh',
		weight = 3000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 3500
		}
	},

	['clothing'] = {
		label = 'Clothing',
		consume = 0,
	},

	['mastercard'] = {
		label = 'Mastercard',
		stack = false,
		weight = 10,
	},

	['scrapmetal'] = {
		label = 'Scrap Metal',
		weight = 80,
	},

	["karpuz"] = {
		label = "Karpuz",
		weight = 500,
		stack = true,
		close = false,
		description = "Tarladan toplanmış taze karpuz",
		client = {
			image = "karpuz.png",
		}
	},

	["uzum"] = {
		label = "Üzüm",
		weight = 500,
		stack = true,
		close = false,
		description = "Tarladan toplanmış taze üzüm",
		client = {
			image = "uzum.png",
		}
	},

	["sarap"] = {
		label = "Şarap",
		weight = 1000,
		stack = true,
		close = false,
		description = "Taze Şarap",
		client = {
			image = "sarap.png",
		}
	},

	["kokain"] = {
		label = "Kokain",
		weight = 500,
		stack = true,
		close = false,
		description = "Kokain",
		client = {
			image = "kokain.png",
		}
	},

	["paketkokain"] = {
		label = "Paketlenmiş Kokain",
		weight = 1000,
		stack = true,
		close = false,
		description = "Kokain",
		client = {
			image = "paketkokain.png",
		}
	},

	["specialbill"] = {
		label = "Özel Fiş",
		weight = 1000,
		stack = true,
		close = false,
		description = "Sanırım Rehin Dükkanı Bunu Satın Alıyor..",
		client = {
			image = "specialbill.png",
		}
	},


	["coke-max-ql"] = {
		label = "Kokain Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "coke-max-ql.png",
		}
	},

	['drone_flyer_1'] = {
		label = 'Drone',
		weight = 1000
	},




	["aluminum"] = {
		label = "Aliminyum",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "aluminum.png",
		}
	},

	["poset"] = {
		label = "Boş Poşet",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "poset.png",
		}
	},

	["coca"] = {
		label = "Kokain",
		weight = 500,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "np_cocaine-baggy.png",
		}
	},

	["hackerphone"] = {
		label = "Hacker Telefonu",
		weight = 700,
		stack = false,
		close = false,
		description = "",
		client = {
			image = "phone.png",
		}
	},

	["10kgoldchain"] = {
		label = "10k Altın Kolye",
		weight = 2000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "10kgoldchain.png",
		}
	},

	["sharktiger"] = {
		label = "Kaplan Köpek balığı",
		weight = 5000,
		stack = false,
		close = false,
		description = "Tigershark",
		client = {
			image = "sharktiger.png",
		}
	},

	["islenmisesrar"] = {
		label = "İşlenmiş Esrar",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "islenmisesrar.png",
		}
	},

	["rfid_disruptor"] = {
		label = "Elektronik Kit",
		weight = 1000,
		stack = true,
		close = true,
		description = "ATM Üzerinde Kullanıldığını Duydum...",
		client = {
			image = "rfid_disruptor.png",
		}
	},


	["sodium_hydroxide"] = {
		label = "Sodium Hydroxide",
		weight = 1500,
		stack = true,
		close = true,
		description = "Chemicals, handle with care!",
		client = {
			image = "sodium_hydroxide.png",
		}
	},

	["cocainekey"] = {
		label = "Key B",
		weight = 200,
		stack = true,
		close = false,
		description = "Random Key, with a \"Razorblade\" Engraved on the Back...",
		client = {
			image = "keyb.png",
		}
	},

	["anchor"] = {
		label = "Bot Çapası",
		weight = 2500,
		stack = true,
		close = true,
		description = "Botu denizde sabitlemek için gereken eşya",
		client = {
			image = "anchor.png",
		}
	},

	["goldchain"] = {
		label = "Altın Kolye",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "goldchain.png",
		}
	},

	["can"] = {
		label = "Boş Teneke",
		weight = 10,
		stack = true,
		close = false,
		description = "Boş bir kutu, geri dönüşüm için iyi bir nesne.",
		client = {
			image = "can.png",
		}
	},

	["farm_leite"] = {
		label = "Fresh Milk",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_leite.png",
		}
	},

	["green_phone"] = {
		label = "Green Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "green_phone.png",
		}
	},

	["leaves-coke-max-ql"] = {
		label = "İşlenmiş Kokain Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "leaves-coke-max-ql.png",
		}
	},

	["rolex"] = {
		label = "Rolex Saat",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "rolex.png",
		}
	},

	["firework1"] = {
		label = "2Brothers",
		weight = 1000,
		stack = true,
		close = true,
		description = "Fireworks",
		client = {
			image = "firework1.png",
		}
	},

	["weedkey"] = {
		label = "Key C",
		weight = 200,
		stack = true,
		close = false,
		description = "Random Key, with a \"Seed\" Engraved on the Back...",
		client = {
			image = "keyc.png",
		}
	},

	["ironoxide"] = {
		label = "Demir Tozu",
		weight = 100,
		stack = true,
		close = false,
		description = "Aliminyumoksit ile birleştirebilirsin.",
		client = {
			image = "ironoxide.png",
		}
	},

	["alivechicken"] = {
		label = "Tavuk",
		weight = 5000,
		stack = true,
		close = false,
		description = "Alive Chicken",
		client = {
			image = "alivechicken.png",
		}
	},

	["pil"] = {
		label = "Pil",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "pil.png",
		}
	},

	["farm_tesoura"] = {
		label = "Farm Scisors",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_tesoura.png",
		}
	},

	["huntingknife"] = {
		label = "Bıçak",
		weight = 750,
		stack = true,
		close = true,
		description = "Avcı Knife",
		client = {
			image = "weapon_knife.png",
		}
	},

	["ruby"] = {
		label = "Yakut",
		weight = 100,
		stack = true,
		close = false,
		description = "Parıldayan bir Yakut",
		client = {
			image = "ruby.png",
		}
	},


	["hydrochloric_acid"] = {
		label = "Hydrochloric Acid",
		weight = 1500,
		stack = true,
		close = true,
		description = "Chemicals, handle with care!",
		client = {
			image = "hydrochloric_acid.png",
		}
	},

	["labkey"] = {
		label = "Anahtar",
		weight = 500,
		stack = false,
		close = true,
		description = "Bir kilit için anahtar...?",
		client = {
			image = "labkey.png",
		}
	},

	["farm_sumo_limao"] = {
		label = "Lemon Juice",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_sumo_limao.png",
		}
	},


	["trojan_usb"] = {
		label = "Trojan USB",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "usb_device.png",
		}
	},

	["milkbucket"] = {
		label = "Süt Kovası",
		weight = 3000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "milkbucket.png",
		}
	},

	["rentalpapers"] = {
		label = "Kira Kontratı",
		weight = 3000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "rentalpapers.png",
		}
	},

	["kazma"] = {
		label = "Kazma",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "kazma.png",
		}
	},

	["sapphire_necklace_silver"] = {
		label = "Pırlanta Safir Kolye",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "sapphire_necklace_silver.png",
		}
	},

	["farm_cove"] = {
		label = "Lahana Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_cove.png",
		}
	},

	["wet_white_phone"] = {
		label = "Wet White Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "wet_white_phone.png",
		}
	},

	["jerry_can"] = {
		label = "20L Özel Yakıt",
		weight = 20000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "jerry_can.png",
		}
	},

	["kovan"] = {
		label = "Kovan",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "kovan.png",
		}
	},

	["samsungphone"] = {
		label = "Samsung S10",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "samsungphone.png",
		}
	},

	["lawyerpass"] = {
		label = "Avukat İzni",
		weight = 0,
		stack = false,
		close = false,
		description = "Bir şüpheliyi temsil edebileceklerini göstermek için avukatlara özel geçiş belgesi",
		client = {
			image = "lawyerpass.png",
		}
	},

	["raw_sausage"] = {
		label = "Çiğ Sosis",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "raw_sausage.png",
		}
	},

	["emerald_earring_silver"] = {
		label = "Pırlanta Zümrüt Küpe",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "emerald_earring_silver.png",
		}
	},

	["vpn"] = {
		label = "vpn",
		weight = 700,
		stack = false,
		close = false,
		description = "vpn for good use",
		client = {
			image = "vpn.png",
		}
	},

	["mininglaser"] = {
		label = "Maden Lazeri",
		weight = 900,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "mininglaser.png",
		}
	},

	["mining_washedstone"] = {
		label = "Yıkanmış Taş",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "mining_washedstone.png",
		}
	},

	["coke-med-ql"] = {
		label = "Kokain Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "coke-med-ql.png",
		}
	},

	["marijuana"] = {
		label = "Marijuana",
		weight = 500,
		stack = true,
		close = true,
		description = "Some fine smelling buds.",
		client = {
			image = "marijuana.png",
		}
	},

	["farm_sumo_tomate"] = {
		label = "Domates Juice",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_sumo_tomate.png",
		}
	},

	["farm_maca"] = {
		label = "Apple",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_maca.png",
		}
	},

	["package-coke-med-ql"] = {
		label = "Paketlenmiş Kokain",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "package-coke-med-ql.png",
		}
	},

	["weed-med-ql"] = {
		label = "Ot Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed-med-ql.png",
		}
	},

	["surguyayi2"] = {
		label = "Sürgü Yayı (lvl 2)",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "surguyayi2.png",
		}
	},

	["farm_pa"] = {
		label = "Shovel",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_pa.png",
		}
	},

	["visa"] = {
		label = "Visa Kart",
		weight = 0,
		stack = false,
		close = false,
		description = "ATM de kullanabileceğiniz kart",
		client = {
			image = "visacard.png",
		}
	},

	["ruby_ring"] = {
		label = "Yakut Yüzük",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "ruby_ring.png",
		}
	},

	["dendrogyra_coral"] = {
		label = "Beyaz Mercan",
		weight = 1000,
		stack = true,
		close = true,
		description = "Sütun mercanı olarak da bilinir",
		client = {
			image = "dendrogyra_coral.png",
		}
	},

	["emerald_ring"] = {
		label = "Zümrüt Yüzük",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "emerald_ring.png",
		}
	},

	["AfyonYaprağı"] = {
		label = "Afyon Yaprağı",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "Afyon.png",
		}
	},

	["sacid"] = {
		label = "Sodyum Benzoat",
		weight = 0,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "weed_nutrition.png",
		}
	},

	["coke_brick"] = {
		label = "Coke Brick",
		weight = 1000,
		stack = false,
		close = true,
		description = "",
		client = {
			image = "coke_brick.png",
		}
	},

	["kaya"] = {
		label = "Kaya",
		weight = 1000,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "tas.png",
		}
	},

	["sapphire_necklace"] = {
		label = "Safir Kolye",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "sapphire_necklace.png",
		}
	},

	["leaves-opium-med-ql"] = {
		label = "İşlenmiş Afyon Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "leaves-opium-med-ql.png",
		}
	},

	["farm_cebola_colhido"] = {
		label = "Soğan",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_cebola_colhido.png",
		}
	},

	["ruby_ring_silver"] = {
		label = "Pırlanta Yakut Yüzük",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "ruby_ring_silver.png",
		}
	},

	["oxy"] = {
		label = "Reçeteli Oxy",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "oxy.png",
		}
	},

	["uncut_emerald"] = {
		label = "Kesilmemiş Zümrüt",
		weight = 100,
		stack = true,
		close = false,
		description = "Kaba bir Zümrüt",
		client = {
			image = "uncut_emerald.png",
		}
	},

	["diamond_earring"] = {
		label = "Elmas Küpe",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "diamond_earring.png",
		}
	},

	["siyahkemer"] = {
		label = "Siyah Kemer",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "siyahkemer.png",
		}
	},


	["weaponlicense"] = {
		label = "Silah Lisansı",
		weight = 0,
		stack = false,
		close = true,
		description = "Silah kullanımı için gereken lisans",
		client = {
			image = "weapon_license.png",
		}
	},

	["mining_copperfragment"] = {
		label = "Bakır Parçası",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "mining_copperfragment.png",
		}
	},

	["farm_alface_colhido"] = {
		label = "Lettuce",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_alface_colhido.png",
		}
	},

	["pickaxe"] = {
		label = "Kazma",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "pickaxe.png",
		}
	},

	["water_bottle"] = {
		label = "Su",
		weight = 500,
		stack = true,
		close = true,
		description = "Susuzluk için birebir",
		client = {
			image = "water_bottle.png",
		}
	},

	["iron"] = {
		label = "Demir",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "iron.png",
		}
	},

	["uncut_ruby"] = {
		label = "kesilmemiş Yakut",
		weight = 100,
		stack = true,
		close = false,
		description = "Kaba bir Yakut",
		client = {
			image = "uncut_ruby.png",
		}
	},

	["apple_juice"] = {
		label = "Elma Suyu",
		weight = 3000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "apple_juice.png",
		}
	},

	["packagedchicken"] = {
		label = "Paketlenmiş Tavuk",
		weight = 5000,
		stack = true,
		close = false,
		description = "Packaged Chicken",
		client = {
			image = "packagedchicken.png",
		}
	},

	["pig_leather"] = {
		label = "Domuz Derisi",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "pig_leather.png",
		}
	},

	["chemicalvapor"] = {
		label = "Chemical Vapors",
		weight = 1500,
		stack = true,
		close = false,
		description = "High Pressure Chemical Vapors, Explosive!",
		client = {
			image = "chemicalvapor.png",
		}
	},

	["cooked_pork"] = {
		label = "Domuz Eti",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "cooked_pork.png",
		}
	},

	["tomato"] = {
		label = "Domates",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "tomato.png",
		}
	},

	["cannabis"] = {
		label = "Cannabis",
		weight = 2500,
		stack = true,
		close = true,
		description = "Uncured cannabis",
		client = {
			image = "cannabis.png",
		}
	},

	["cekirdek"] = {
		label = "Çekirdek",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "cekirdek.png",
		}
	},

	["parcameth"] = {
		label = "Meth Parçaları",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "meth_parca.png",
		}
	},

	["farm_pera"] = {
		label = "Pear",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_pera.png",
		}
	},

	["ifaks"] = {
		label = "Yardım Paketi",
		weight = 200,
		stack = true,
		close = true,
		description = "Hafif yaralar ve oluşan stresler için kullanılan eşya.",
		client = {
			image = "ifaks.png",
		}
	},

	["ammonia"] = {
		label = "Amonyak",
		weight = 0,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "amnesia-lb.png",
		}
	},

	["wine"] = {
		label = "Şarap",
		weight = 300,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "wine.png",
		}
	},

	["bonitosfish"] = {
		label = "Bonitos",
		weight = 50,
		stack = false,
		close = true,
		description = "Key for a lock...?",
		client = {
			image = "bonitosfish.png",
		}
	},

	["emerald"] = {
		label = "Zümrüt",
		weight = 100,
		stack = true,
		close = false,
		description = "Parıldayan bir Zümrüt",
		client = {
			image = "emerald.png",
		}
	},

	["wet_red_phone"] = {
		label = "Wet Red Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "Did you really think that swimming in the ocean with your phone was a good idea?",
		client = {
			image = "wet_red_phone.png",
		}
	},

	["killerwhale"] = {
		label = "Katil Balina",
		weight = 15000,
		stack = false,
		close = false,
		description = "Killer Whale",
		client = {
			image = "killerwhale.png",
		}
	},

	["red_phone"] = {
		label = "Red Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "red_phone.png",
		}
	},

	["meatboar"] = {
		label = "Domuz Dişleri",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "boartusks.png",
		}
	},

	["glass"] = {
		label = "Cam",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "glass.png",
		}
	},

	["fishingrod"] = {
		label = "Olta",
		weight = 1000,
		stack = true,
		close = true,
		description = "Balık tutmak için gereken alet",
		client = {
			image = "fishingrod.png",
		}
	},

	["sopakabzasi"] = {
		label = "Sopa Kabzası",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "sopakabzasi.png",
		}
	},

	["miningdrill"] = {
		label = "Maden Matkabı",
		weight = 1000,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "miningdrill.png",
		}
	},

	["surguyayi1"] = {
		label = "Sürgü Yayı (lvl 1)",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "surguyayi1.png",
		}
	},

	["phone_module"] = {
		label = "Phone Module",
		weight = 300,
		stack = false,
		close = true,
		description = "It seems that we can fix a wet phone with this module, interesting.",
		client = {
			image = "phone_module.png",
		}
	},

	["diamond"] = {
		label = "Elmas",
		weight = 100,
		stack = true,
		close = false,
		description = "Parıldayan bir Elmas",
		client = {
			image = "diamond.png",
		}
	},

	["gold"] = {
		label = "Altın",
		weight = 100,
		stack = true,
		close = false,
		description = "Parıldayan bir Altın",
		client = {
			image = "gold.png",
		}
	},

	["necklace"] = {
		label = "İnci Kolye",
		weight = 100,
		stack = true,
		close = false,
		description = "Parıldayan bir Kolye",
		client = {
			image = "necklace.png",
		}
	},

	["thermite"] = {
		label = "Termit",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "thermite.png",
		}
	},

	["fishingloot"] = {
		label = "Metal Kutu",
		weight = 500,
		stack = true,
		close = true,
		description = "Denizde bayağı aşınmış, açması kolay olacak",
		client = {
			image = "fishingloot.png",
		}
	},

	["drug_scales"] = {
		label = "Hassas Terazi",
		weight = 1000,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "scale.png",
		}
	},

	["laptop"] = {
		label = "Laptop",
		weight = 4000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "laptop.png",
		}
	},

	["farm_farinha"] = {
		label = "Buğday Flour",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_farinha.png",
		}
	},

	["canofcorn"] = {
		label = "Mısır Konservesi",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "canofcorn.png",
		}
	},

	["ironore"] = {
		label = "Demir Cevheri",
		weight = 1000,
		stack = true,
		close = false,
		description = "Demir, bir baz cevheri.",
		client = {
			image = "ironore.png",
		}
	},

	["acetone"] = {
		label = "Aseton",
		weight = 1000,
		stack = true,
		close = false,
		description = "It is a colourless, highly volatile and flammable liquid with a characteristic pungent odour.",
		client = {
			image = "acetone.png",
		}
	},

	["emerald_necklace_silver"] = {
		label = "Pırlanta Zümrüt Kolye",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "emerald_necklace_silver.png",
		}
	},

	["empty_weed_bag"] = {
		label = "Poşet",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "drug_baggies.png",
		}
	},

	["illegalFishBait"] = {
		label = "Illegal Fish Bait",
		weight = 50,
		stack = false,
		close = true,
		description = "A nice document",
		client = {
			image = "illegalFishBait.png",
		}
	},

	["tosti"] = {
		label = "Kızarmış Peynirli Sandviç",
		weight = 200,
		stack = true,
		close = true,
		description = "Yemesi güzel mi güzel",
		client = {
			image = "tosti.png",
		}
	},

	["trowel"] = {
		label = "Kürek",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "trowel.png",
		}
	},

	["pearlscard"] = {
		label = "İnci Deniz Ürünleri",
		weight = 100,
		stack = true,
		close = true,
		description = "Balık restoranı için özel bir eşya",
		client = {
			image = "pearlscard.png",
		}
	},

	["bicakucu"] = {
		label = "Bıçak Ucu",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "bicakucu.png",
		}
	},

	["harness"] = {
		label = "Yarış Takımı",
		weight = 1000,
		stack = false,
		close = true,
		description = "",
		client = {
			image = "harness.png",
		}
	},

	["meatdeer"] = {
		label = "Geyik Boynuzları",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "deerhorns.png",
		}
	},

	["petfood"] = {
		label = "Hayvan Yemi",
		weight = 15,
		stack = true,
		close = false,
		description = "Food",
		client = {
			image = "petfood.png",
		}
	},

	["methkey"] = {
		label = "Key A",
		weight = 200,
		stack = true,
		close = false,
		description = "Random Key, with \"Walter\" Engraved on the Back...",
		client = {
			image = "keya.png",
		}
	},

	["diving_fill"] = {
		label = "Dalış Tüpü",
		weight = 3000,
		stack = false,
		close = true,
		client = {
			image = "diving_tube.png",
		}
	},

	["wet_gold_phone"] = {
		label = "Wet Gold Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "Did you really think that swimming in the ocean with your phone was a good idea?",
		client = {
			image = "wet_gold_phone.png",
		}
	},

	["tennisball"] = {
		label = "Tenis Topu",
		weight = 15,
		stack = true,
		close = false,
		description = "Food",
		client = {
			image = "tennisball.png",
		}
	},

	["packagedcoca"] = {
		label = "Paketlenmiş Kokain",
		weight = 500,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "np_cocaine-brick.png",
		}
	},

	["weed-bad-ql"] = {
		label = "Ot Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed-bad-ql.png",
		}
	},

	["farm_nabo_colhido"] = {
		label = "Turnip",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_nabo_colhido.png",
		}
	},

	["wet_pink_phone"] = {
		label = "Wet Pink Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "wet_pink_phone.png",
		}
	},

	["og_kush_bag"] = {
		label = "Paketlenmiş Kenevir",
		weight = 200,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed_islenmis.png",
		}
	},

	["heroin"] = {
		label = "Heroin",
		weight = 500,
		stack = true,
		close = false,
		description = "Really addictive depressant...",
		client = {
			image = "heroin.png",
		}
	},

	["farm_sumo_pessego"] = {
		label = "Peach Juice",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_sumo_pessego.png",
		}
	},

	["kenevir"] = {
		label = "Kenevir",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "kenevir.png",
		}
	},

	["farm_cogumelos_colhido"] = {
		label = "Mushrooms",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_cogumelos_colhido.png",
		}
	},

	["handcuffs"] = {
		label = "Kelepçe",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "handcuffs.png",
		}
	},

	["ziptie"] = {
		label = "Plastik Kelepçe",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "ziptie.png",
		}
	},

	["filled_evidence_bag"] = {
		label = "Kanıt Torbası",
		weight = 200,
		stack = false,
		close = false,
		description = "",
		client = {
			image = "evidence.png",
		}
	},

	["driver_license"] = {
		label = "Ehliyet",
		weight = 0,
		stack = false,
		close = false,
		description = "Araç kullanabileceğinizi gösterme izni",
		client = {
			image = "driver_license.png",
		}
	},

	["raw_beef"] = {
		label = "Çiğ Et",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "raw_beef.png",
		}
	},

	["chemicals"] = {
		label = "Chemicals",
		weight = 1500,
		stack = true,
		close = false,
		description = "Chemicals, handle with care...",
		client = {
			image = "chemicals.png",
		}
	},

	["bicakkabzasi"] = {
		label = "Bıçak Kabzası",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "bicakkabzasi.png",
		}
	},

	["diamond_earring_silver"] = {
		label = "Pırlanta Elmas Küpe",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "diamond_earring_silver.png",
		}
	},

	["xtcbaggy"] = {
		label = "XTC Torbası",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "xtc_baggy.png",
		}
	},

	["opium-max-ql"] = {
		label = "Afyon Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "opium-max-ql.png.png",
		}
	},

	["wet_greenlight_phone"] = {
		label = "Wet Green Light Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "wet_greenlight_phone.png",
		}
	},

	["raw_pork"] = {
		label = "Çiğ Domuz Eti",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "raw_pork.png",
		}
	},

	["wet_black_phone"] = {
		label = "Wet Black Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "Did you really think that swimming in the ocean with your phone was a good idea?",
		client = {
			image = "wet_black_phone.png",
		}
	},

	["farm_cenora_colhido"] = {
		label = "Carrot",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_cenora_colhido.png",
		}
	},

	["whitepearl"] = {
		label = "White Pearl",
		weight = 50,
		stack = true,
		close = true,
		description = "Sneaky Breaky...",
		client = {
			image = "whitepearl.png",
		}
	},

	["diamond_ring"] = {
		label = "Elmas Yüzük",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "diamond_ring.png",
		}
	},

	["security_card_01"] = {
		label = "Güvenlik Kartı A",
		weight = 0,
		stack = true,
		close = true,
		description = "Bir güvenlik kartı... Ne işe yaradığını kimse bilmiyor",
		client = {
			image = "security_card_01.png",
		}
	},

	["package-coke-max-ql"] = {
		label = "Paketlenmiş Kokain",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "package-coke-max-ql.png",
		}
	},

	["weed_white-widow_seed"] = {
		label = "White Widow Seed",
		weight = 0,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "weed_seed.png",
		}
	},

	["copperore"] = {
		label = "Bakır Cevheri",
		weight = 1000,
		stack = true,
		close = false,
		description = "Bakır, bir baz cevheri..",
		client = {
			image = "copperore.png",
		}
	},

	["icramili1"] = {
		label = "İcramili (lvl 1)",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "icramili1.png",
		}
	},

	["package-weed-med-ql"] = {
		label = "Paketlenmiş Ot",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "package-weed-med-ql.png",
		}
	},

	["leaves-weed-med-ql"] = {
		label = "İşlenmiş Ot Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "leaves-weed-med-ql.png",
		}
	},

	["tree_lumber"] = {
		label = "Kereste",
		weight = 3000,
		stack = true,
		close = true,
		description = "Kereste",
		client = {
			image = "lumber.png",
		}
	},

	["sarjoryayi"] = {
		label = "Şarjör Yayı",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "sarjoryayi.png",
		}
	},

	["cooked_sausage"] = {
		label = "Sosis",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "cooked_sausage.png",
		}
	},

	["vodka"] = {
		label = "Vodka",
		weight = 500,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "vodka.png",
		}
	},

	["iphone"] = {
		label = "iPhone",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "iphone.png",
		}
	},

	["soybeans"] = {
		label = "Soya Fasulyesi",
		weight = 500,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "soybeans.png",
		}
	},

	["security_card_02"] = {
		label = "Güvenlik Kartı B",
		weight = 0,
		stack = true,
		close = true,
		description = "Bir güvenlik kartı... Ne işe yaradığını kimse bilmiyor",
		client = {
			image = "security_card_02.png",
		}
	},

	["weed_amnesia_seed"] = {
		label = "Amnesia Seed",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed_seed.png",
		}
	},

	["pumpkinpiebox"] = {
		label = "Balkabağı Pastası",
		weight = 1000,
		stack = true,
		close = true,
		description = "Bıçak ile kesilip dilimlenebilir.",
		client = {
			image = "pumpkinpiebox.png",
		}
	},

	["makas"] = {
		label = "Makas",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "makas.png",
		}
	},

	["fenerkasasi"] = {
		label = "Fener Kasası",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "fenerkasasi.png",
		}
	},

	["package-opium-max-ql"] = {
		label = "Paketlenmiş Afyon",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "package-opium-max-ql.png",
		}
	},

	["drug_cuttingkit"] = {
		label = "Esrar kesme kiti",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "drug_cuttingkit.png",
		}
	},

	["fishinglootbig"] = {
		label = "Hazine Sandığı",
		weight = 2500,
		stack = true,
		close = true,
		description = "İçinden değerli şeyler çıkabilir",
		client = {
			image = "fishinglootbig.png",
		}
	},

	["weed_white-widow"] = {
		label = "White Widow 2g",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "weed_baggy.png",
		}
	},

	["tabletv1"] = {
		label = "Tablet V1",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "hackv1.png",
		}
	},

	["white_phone"] = {
		label = "White Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "white_phone.png",
		}
	},

	["raw_bacon"] = {
		label = "Çiğ Domuz Pastırması",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "raw_bacon.png",
		}
	},

	["wet_blue_phone"] = {
		label = "Wet Blue Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "Did you really think that swimming in the ocean with your phone was a good idea?",
		client = {
			image = "wet_blue_phone.png",
		}
	},

	["rawpumpkin"] = {
		label = "Çiğ Balkabağı",
		weight = 5000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "raw_pumpkin.png",
		}
	},

	["garfish"] = {
		label = "Garfish",
		weight = 50,
		stack = false,
		close = true,
		description = "A nice document",
		client = {
			image = "garfish.png",
		}
	},

	["ruby_earring"] = {
		label = "Yakut Küpe",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "ruby_earring.png",
		}
	},

	["odun"] = {
		label = "Odun",
		weight = 5000,
		stack = true,
		close = false,
		description = "Bir zamanlar yaşayan bir can..",
		client = {
			image = "odun.png",
		}
	},

	["kereste"] = {
		label = "Kereste",
		weight = 2500,
		stack = true,
		close = false,
		description = "İşlenmiş odun.",
		client = {
			image = "kereste.png",
		}
	},

	["og_kush_weed"] = {
		label = "Kenevir",
		weight = 200,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "kenevir.png",
		}
	},

	["islenmiskokain"] = {
		label = "İşlenmiş Kokain",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "islenmiskokain.png",
		}
	},

	["mining_pan"] = {
		label = "Yıkama Tenceresi",
		weight = 1000,
		stack = false,
		close = true,
		description = "",
		client = {
			image = "mining_pan.png",
		}
	},

	["greenlight_phone"] = {
		label = "Green Light Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "greenlight_phone.png",
		}
	},

	["lighter"] = {
		label = "Çakmak",
		weight = 0,
		stack = true,
		close = true,
		description = "Yeni yıl arifesinde yanında durmak için güzel bir ateş",
		client = {
			image = "lighter.png",
		}
	},

	["twerks_candy"] = {
		label = "Twerks",
		weight = 100,
		stack = true,
		close = true,
		description = "Açlığını yatıştır",
		client = {
			image = "twerks_candy.png",
		}
	},

	["screwdriverset"] = {
		label = "Alet Çantası",
		weight = 1000,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "screwdriverset.png",
		}
	},

	["rolling_paper"] = {
		label = "Rulo Kağıdı",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "rolling_paper.png",
		}
	},

	["yellowpearl"] = {
		label = "Yellow Pearl",
		weight = 50,
		stack = false,
		close = true,
		description = "Money?",
		client = {
			image = "yellowpearl.png",
		}
	},

	["drillbit"] = {
		label = "Matkap Ucu",
		weight = 10,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "drillbit.png",
		}
	},

	["liquidmix"] = {
		label = "Liquid Chem Mix",
		weight = 1500,
		stack = true,
		close = false,
		description = "Chemicals, handle with care!",
		client = {
			image = "liquidmix.png",
		}
	},

	["printerdocument"] = {
		label = "Belge",
		weight = 500,
		stack = false,
		close = true,
		description = "Güzel bir döküman",
		client = {
			image = "printerdocument.png",
		}
	},

	["weed_ak47"] = {
		label = "AK47 2g",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "weed_baggy.png",
		}
	},

	["slicedpie"] = {
		label = "Dilimlenmiş Balkabağı Pastası",
		weight = 250,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "slicedpie.png",
		}
	},

	["farm_pepino"] = {
		label = "Salatalık Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_pepino.png",
		}
	},

	["farm_limao"] = {
		label = "Limon",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_limao.png",
		}
	},

	["goldearring"] = {
		label = "Altın Küpe",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "gold_earring.png",
		}
	},

	["bodycam"] = {
		label = "Bodycam",
		weight = 200,
		stack = true,
		close = false,
		description = "BODYCAM >:(",
		client = {
			image = "bodycam.png",
		}
	},

	["steel"] = {
		label = "Çelik",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "steel.png",
		}
	},

	["tomatopaste"] = {
		label = "Salça",
		weight = 3000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "tomatopaste.png",
		}
	},

	["chillypepper"] = {
		label = "Acı Biber",
		weight = 500,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "chillypepper.png",
		}
	},

	["crack_baggy"] = {
		label = "Crack Torbası",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "crack_baggy.png",
		}
	},

	["fishingrod4"] = {
		label = "Fishing Rod (4Lv.)",
		weight = 50,
		stack = false,
		close = true,
		description = "The sky is the limit! Woohoo!",
		client = {
			image = "fishingrod4.png",
		}
	},

	["fishingrod5"] = {
		label = "Fishing Rod (5Lv.)",
		weight = 50,
		stack = true,
		close = true,
		description = "Sneaky Breaky...",
		client = {
			image = "fishingrod5.png",
		}
	},

	["sulfuric_acid"] = {
		label = "Sulfuric Acid",
		weight = 1500,
		stack = true,
		close = false,
		description = "Chemicals, handle with care!",
		client = {
			image = "sulfuric_acid.png",
		}
	},

	["package-opium-med-ql"] = {
		label = "Paketlenmiş Afyon",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "package-opium-med-ql.png",
		}
	},

	["weed"] = {
		label = "Ot",
		weight = 200,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "ground-weed.png",
		}
	},

	["kurkakola"] = {
		label = "Kola",
		weight = 500,
		stack = true,
		close = true,
		description = "Susuzluk için birebir",
		client = {
			image = "cola.png",
		}
	},

	["farm_batatas"] = {
		label = "Patates Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_batatas.png",
		}
	},

	["pinger"] = {
		label = "Pinger",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "pinger.png",
		}
	},

	["sarjorkasasi"] = {
		label = "Şarjör Kasası",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "sarjorkasasi.png",
		}
	},

	["uncut_sapphire"] = {
		label = "Kesilmemiş Safir",
		weight = 100,
		stack = true,
		close = false,
		description = "Kaba bir Safir",
		client = {
			image = "uncut_sapphire.png",
		}
	},

	["advancedrepairkit"] = {
		label = "Gelişmiş Tamir Kiti",
		weight = 4000,
		stack = true,
		close = true,
		description = "Aracınız için gelişmiş tamir kiti",
		client = {
			image = "advancedkit.png",
		}
	},

	["mining_pickaxe"] = {
		label = "Kazma",
		weight = 500,
		stack = false,
		close = true,
		description = "",
		client = {
			image = "mining_pickaxe.png",
		}
	},

	["tetik1"] = {
		label = "Tetik Mekanizması (lvl 1)",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "tetik1.png",
		}
	},

	["markedbills"] = {
		label = "Kara Para",
		weight = 0,
		stack = false,
		close = true,
		description = "Para?",
		client = {
			image = "markedbills.png",
		}
	},

	["dolphin"] = {
		label = "Yunus",
		weight = 5000,
		stack = false,
		close = false,
		description = "Dolphin",
		client = {
			image = "dolphin.png",
		}
	},

	["bass"] = {
		label = "Levrek",
		weight = 2500,
		stack = false,
		close = false,
		description = "A normal fish Tatses pretty good!",
		client = {
			image = "bass.png",
		}
	},

	["action_figure"] = {
		label = "Aksiyon Figürü",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "action_figure.png",
		}
	},

	["coffee"] = {
		label = "Kahve",
		weight = 200,
		stack = true,
		close = true,
		description = "Kafein içerir",
		client = {
			image = "coffee.png",
		}
	},

	["leaves-weed-bad-ql"] = {
		label = "İşlenmiş Ot Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "leaves-weed-bad-ql.png",
		}
	},

	["kabza"] = {
		label = "Kabza",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "kabza.png",
		}
	},

	["farm_batatas_colhido"] = {
		label = "Patates",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_batatas_colhido.png",
		}
	},

	["weed-max-ql"] = {
		label = "Ot Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed-max-ql.png",
		}
	},

	["perch"] = {
		label = "Perch",
		weight = 50,
		stack = true,
		close = false,
		description = "Chips For Casino Gambling",
		client = {
			image = "perch.png",
		}
	},

	["paketlenmisafyon"] = {
		label = "Paketlemiş Afyon",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "paket_afyon.png",
		}
	},

	["coke_small_brick"] = {
		label = "Coke Package",
		weight = 350,
		stack = true,
		close = true,
		description = "Small package of cocaine, mostly used for deals and takes a lot of space",
		client = {
			image = "coke_small_brick.png",
		}
	},

	["stone"] = {
		label = "Taş",
		weight = 2000,
		stack = true,
		close = false,
		description = "Taş?",
		client = {
			image = "stone.png",
		}
	},

	["farm_cove_colhido"] = {
		label = "Lahana",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_cove_colhido.png",
		}
	},

	["mesetahtasi"] = {
		label = "Yontulmuş Meşe Tahtası",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "mesetahtasi.png",
		}
	},

	["apple"] = {
		label = "Elma",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "apple.png",
		}
	},

	["farm_tomate"] = {
		label = "Domates Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_tomate.png",
		}
	},

	["binoculars"] = {
		label = "Dürbün",
		weight = 600,
		stack = true,
		close = true,
		description = "...",
		client = {
			image = "binoculars.png",
		}
	},

	["farm_pessego"] = {
		label = "Peach",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_pessego.png",
		}
	},

	["classic_phone"] = {
		label = "Classic Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "classic_phone.png",
		}
	},

	["nitrous"] = {
		label = "Nitro",
		weight = 1000,
		stack = true,
		close = true,
		description = "Suuuppprrraaaaaaa",
		client = {
			image = "nitrous.png",
		}
	},

	["fitbit"] = {
		label = "Akıllı Saat",
		weight = 500,
		stack = false,
		close = true,
		description = "",
		client = {
			image = "fitbit.png",
		}
	},

	["farm_regador"] = {
		label = "Empty Watering Can",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_regador.png",
		}
	},

	["esrar"] = {
		label = "Esrar",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "esrar.png",
		}
	},

	["paketlenmisesrar"] = {
		label = "Paketlenmiş Esrar",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "paketlenmisesrar.png",
		}
	},

	["armor"] = {
		label = "Zırh",
		weight = 5000,
		stack = true,
		close = true,
		description = "%75 Zırh sağlar.",
		client = {
			image = "smallarmour.png",
		}
	},

	["mining_ironfragment"] = {
		label = "Demir Parçası",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "mining_ironfragment.png",
		}
	},

	["plastic"] = {
		label = "Plastik",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "plastic.png",
		}
	},

	["sapphire"] = {
		label = "Safir",
		weight = 100,
		stack = true,
		close = false,
		description = "Parıldayan bir Safir",
		client = {
			image = "sapphire.png",
		}
	},

	["lens"] = {
		label = "Lens",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "lens.png",
		}
	},

	["mining_ironbar"] = {
		label = "Demir Külçe",
		weight = 4000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "mining_ironbar.png",
		}
	},

	["coke-bad-ql"] = {
		label = "Kokain Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "coke-bad-ql.png",
		}
	},

	["opium-med-ql"] = {
		label = "Afyon Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "opium-med-ql.png.png",
		}
	},

	["radioscanner"] = {
		label = "Sinyal Tarayıcı",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "radioscanner.png",
		}
	},

	["flounder"] = {
		label = "Pisi balığı",
		weight = 2500,
		stack = false,
		close = false,
		description = "Flounder",
		client = {
			image = "flounder.png",
		}
	},

	["methlab"] = {
		label = "Meth Lab.",
		weight = 5000,
		stack = true,
		close = false,
		description = "A portable Meth Lab",
		client = {
			image = "lab.png",
		}
	},

	["darklaptop"] = {
		label = "Laptop",
		weight = 700,
		stack = false,
		close = true,
		description = "this laptop need vpn to make it work",
		client = {
			image = "laptop.png",
		}
	},

	["packagedweed"] = {
		label = "Paketlenmiş Ot",
		weight = 0,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "weed_pooch.png",
		}
	},

	["anchovy"] = {
		label = "Anchovy",
		weight = 50,
		stack = true,
		close = true,
		description = "On new years eve a nice fire to stand next to",
		client = {
			image = "anchovy.png",
		}
	},

	["milk"] = {
		label = "Süt",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "milk.png",
		}
	},

	["kokain"] = {
		label = "Kokain",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "kokain.png",
		}
	},

	["weed_purple-haze_seed"] = {
		label = "Purple Haze Seed",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed_seed.png",
		}
	},

	["fishshark"] = {
		label = "Köpek Balığı",
		weight = 50,
		stack = false,
		close = true,
		description = "The sky is the limit! Woohoo!",
		client = {
			image = "sharkfish.png",
		}
	},

	["pink_phone"] = {
		label = "Pink Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "pink_phone.png",
		}
	},

	["phone_hack"] = {
		label = "Phone Hack",
		weight = 300,
		stack = false,
		close = true,
		description = "With this chip, you can access hidden areas of Discord.",
		client = {
			image = "phone_hack.png",
		}
	},

	["minikled"] = {
		label = "Minik Led",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "minikled.png",
		}
	},

	["ruby_necklace"] = {
		label = "Yakut Kolye",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "ruby_necklace.png",
		}
	},

	["weed_skunk"] = {
		label = "Skunk 2g",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "weed_baggy.png",
		}
	},

	["hotsauce"] = {
		label = "Acı Sos",
		weight = 3000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "hotsauce.png",
		}
	},

	["weed_amnesia"] = {
		label = "Amnesia 2g",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "weed_baggy.png",
		}
	},

	["mining_goldnugget"] = {
		label = "Altın Parçası",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "mining_goldnugget.png",
		}
	},

	["firework2"] = {
		label = "Poppelers",
		weight = 1000,
		stack = true,
		close = true,
		description = "Fireworks",
		client = {
			image = "firework2.png",
		}
	},

	["copper"] = {
		label = "Bakır",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "copper.png",
		}
	},

	["lsa"] = {
		label = "LSA",
		weight = 500,
		stack = true,
		close = false,
		description = "Almost ready to party...",
		client = {
			image = "lsa.png",
		}
	},

	["labcard"] = {
		label = "Laboratuvar Kartı",
		weight = 0,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "vaultkey.png",
		}
	},

	["wet_weed"] = {
		label = "Moist Weed",
		weight = 3000,
		stack = true,
		close = false,
		description = "Wet weed that needs to be treated!",
		client = {
			image = "wet_weed.png",
		}
	},

	["painkillers"] = {
		label = "Ağrı Kesici",
		weight = 0,
		stack = true,
		close = true,
		description = "Kanamayı durdurmanın en hızlı yolu",
		client = {
			image = "painkillers.png",
		}
	},

	["wood_plank"] = {
		label = "Ahşap Tahta",
		weight = 3000,
		stack = true,
		close = true,
		description = "Ahşap Tahta",
		client = {
			image = "woodplank.png",
		}
	},

	["leaves-opium-max-ql"] = {
		label = "İşlenmiş Afyon Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "leaves-opium-max-ql.png",
		}
	},

	["antipatharia_coral"] = {
		label = "Mavi Mercan",
		weight = 1000,
		stack = true,
		close = true,
		description = "Siyah mercanlar veya dikenli mercanlar olarak da bilinir",
		client = {
			image = "antipatharia_coral.png",
		}
	},

	["farm_cogumelos"] = {
		label = "Mushrooms Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_cogumelos.png",
		}
	},

	["weed_purple-haze"] = {
		label = "Purple Haze 2g",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "weed_baggy.png",
		}
	},

	["smallbluefish"] = {
		label = "Small Blue Fish",
		weight = 50,
		stack = true,
		close = true,
		description = "Certificate that proves you own certain stuff",
		client = {
			image = "smallbluefish.png",
		}
	},

	["black_phone"] = {
		label = "Black Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "black_phone.png",
		}
	},

	["leaves-opium-bad-ql"] = {
		label = "İşlenmiş Afyon Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "leaves-opium-bad-ql.png",
		}
	},

	["package-weed-bad-ql"] = {
		label = "Paketlenmiş Ot",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "package-weed-bad-ql.png",
		}
	},

	["towncoin"] = {
		label = "Town Coin",
		weight = 100,
		stack = true,
		close = false,
		description = "Değerli Bir Madeni Para!",
		client = {
			image = "towncoin.png",
		}
	},

	["opium-bad-ql"] = {
		label = "Afyon Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "opium-bad-ql.png.png",
		}
	},

	["purple_phone"] = {
		label = "Purple Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "purple_phone.png",
		}
	},

	["lithium"] = {
		label = "Lityum",
		weight = 1000,
		stack = true,
		close = false,
		client = {
			image = "lithium.png",
		}
	},

	["goldore"] = {
		label = "Altın Cevheri",
		weight = 1000,
		stack = true,
		close = false,
		description = "Altın Cevheri",
		client = {
			image = "goldore.png",
		}
	},

	["namlu"] = {
		label = "Namlu",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "namlu.png",
		}
	},



	["civata"] = {
		label = "Civata",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "civata.png",
		}
	},

	["leaves-weed-max-ql"] = {
		label = "İşlenmiş Ot Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "leaves-weed-max-ql.png",
		}
	},

	["goldbar"] = {
		label = "Altın Bar",
		weight = 2000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "goldbar.png",
		}
	},

	["lsd"] = {
		label = "LSD",
		weight = 500,
		stack = true,
		close = false,
		description = "Lets get this party started!",
		client = {
			image = "lsd.png",
		}
	},

	["tree_bark"] = {
		label = "Ağaç Kabuğu",
		weight = 1000,
		stack = true,
		close = true,
		description = "Ağaç Kabuğu",
		client = {
			image = "treebark.png",
		}
	},

	["fishingkey"] = {
		label = "Paslanmış Anahtar",
		weight = 100,
		stack = true,
		close = true,
		description = "Denizde paslanmış anahtar, dikkat et kırılabilir",
		client = {
			image = "fishingkey.png",
		}
	},

	["rentalpapers"] = {
		label = "Sözleşme kağıdı",
		weight = 0,
		stack = false,
		close = false,
		description = "Araç sözleşmesi",
		client = {
			image = "rentalpapers.png",
		}
	},


	["mining_goldbar"] = {
		label = "Altın Külçe",
		weight = 4000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "mining_goldbar.png",
		}
	},

	["mdntoken"] = {
		label = "Maden Tokeni",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "mdntoken.png",
		}
	},

	["silverchain"] = {
		label = "Gümüş Kolye",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "silverchain.png",
		}
	},

	["meatlion"] = {
		label = "Puma Pençeleri",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "cougarclaw.png",
		}
	},

	["weed_nutrition"] = {
		label = "Plant Fertilizer",
		weight = 2000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed_nutrition.png",
		}
	},

	["cryptostick"] = {
		label = "Kripto Parçası",
		weight = 200,
		stack = false,
		close = true,
		description = "Paranın geçmediği yerde bu geçer...",
		client = {
			image = "cryptostick.png",
		}
	},

	["certificate"] = {
		label = "Sertifika",
		weight = 0,
		stack = true,
		close = true,
		description = "Bazı şeylere sahip olduğunuzu kanıtlayan sertifika",
		client = {
			image = "certificate.png",
		}
	},

	["methtray"] = {
		label = "Meth Tray",
		weight = 200,
		stack = true,
		close = false,
		description = "make some meth",
		client = {
			image = "meth_tray.png",
		}
	},

	["whiskey"] = {
		label = "Viski",
		weight = 500,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "whiskey.png",
		}
	},

	["leaves-coke-med-ql"] = {
		label = "İşlenmiş Kokain Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "leaves-coke-med-ql.png",
		}
	},

	["advancedlockpick"] = {
		label = "Gelişmiş Maymuncuk",
		weight = 500,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "advancedlockpick.png",
		}
	},

	["mackerel"] = {
		label = "Orkinos",
		weight = 2500,
		stack = false,
		close = false,
		description = "Mackerel",
		client = {
			image = "mackerel.png",
		}
	},

	["sapphire_ring_silver"] = {
		label = "Pırlanta Safir Yüzük",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "sapphire_ring_silver.png",
		}
	},

	["weed_skunk_seed"] = {
		label = "Skunk Seed",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed_seed.png",
		}
	},

	["tabletv3"] = {
		label = "Tablet V3",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "hackv3.png",
		}
	},

	["meatpig"] = {
		label = "Domuz eti",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "pigpelt.png",
		}
	},

	["drill"] = {
		label = "Matkap",
		weight = 20000,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "drill.png",
		}
	},

	["leaves-coke-bad-ql"] = {
		label = "İşlenmiş Kokain Yaprağı",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "leaves-coke-bad-ql.png",
		}
	},


	["poppyresin"] = {
		label = "Poppy resin",
		weight = 2000,
		stack = true,
		close = false,
		description = "It sticks to your fingers when you handle it.",
		client = {
			image = "poppyresin.png",
		}
	},

	["empty_evidence_bag"] = {
		label = "Boş Kanıt Torbası",
		weight = 0,
		stack = true,
		close = false,
		description = "DNA, kan ve mermi kovanları için gereken torba.",
		client = {
			image = "evidence.png",
		}
	},

	["weed_ak47_seed"] = {
		label = "AK47 Seed",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed_seed.png",
		}
	},

	["surgu"] = {
		label = "Sürgü",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "surgu.png",
		}
	},

	["kesilmiskarpuz"] = {
		label = "Kesilmiş Karpuz",
		weight = 1000,
		stack = true,
		close = false,
		description = "Kelek değil ustam",
		client = {
			image = "kesilmiskarpuz.png",
		}
	},

	["weed_og-kush_seed"] = {
		label = "OGKush Seed",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed_seed.png",
		}
	},

	["snowball"] = {
		label = "Kar Topu",
		weight = 0,
		stack = true,
		close = true,
		description = "Neden isabet etmiyor :D",
		client = {
			image = "snowball.png",
		}
	},

	["tetik2"] = {
		label = "Tetik Mekanizması (lvl 2)",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "tetik2.png",
		}
	},

	["cooked_ham"] = {
		label = "Jambon",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "cooked_ham.png",
		}
	},

	["farm_cebola"] = {
		label = "Soğan Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_cebola.png",
		}
	},

	["ruby_necklace_silver"] = {
		label = "Pırlanta Yakut Kolye",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "ruby_necklace_silver.png",
		}
	},

	["diamond_necklace"] = {
		label = "Elmas Kolye",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "diamond_necklace.png",
		}
	},

	["sarjorkapagi"] = {
		label = "Şarjör Kapağı",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "sarjorkapagi.png",
		}
	},

	["casinochips"] = {
		label = "Kumar Çipi",
		weight = 0,
		stack = true,
		close = false,
		description = "Gazinoda kullanılan çip",
		client = {
			image = "casinochips.png",
		}
	},

	["blue_phone"] = {
		label = "Blue Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "blue_phone.png",
		}
	},

	["greenpearl"] = {
		label = "Green Pearl",
		weight = 50,
		stack = false,
		close = true,
		description = "Key for a lock...?",
		client = {
			image = "greenpearl.png",
		}
	},

	["paketlenmiskenevir"] = {
		label = "Paketlenmiş Kenevir",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "paketlenmiskenevir.png",
		}
	},

	["farm_sumo_maca"] = {
		label = "Apple Juice",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_sumo_maca.png",
		}
	},

	["gps"] = {
		label = "GPS",
		weight = 200,
		stack = true,
		close = false,
		description = "GPS >:(",
		client = {
			image = "gps.png",
		}
	},

	["meth"] = {
		label = "Meth",
		weight = 500,
		stack = true,
		close = false,
		description = "Değişik Bir Kristala Benziyor",
		client = {
			image = "meth.png",
		}
	},

	["paketmeth"] = {
		label = "Paketlenmiş Meth",
		weight = 1000,
		stack = true,
		close = false,
		description = "Paketlenmiş Meth",
		client = {
			image = "paketmeth.png",
		}
	},

	["walkstick"] = {
		label = "Baston",
		weight = 1000,
		stack = true,
		close = true,
		description = "Yaşlı dedeler için kullanılan bastonlardan",
		client = {
			image = "walkstick.png",
		}
	},

	["silverore"] = {
		label = "Gümüş Cevheri",
		weight = 1000,
		stack = true,
		close = false,
		description = "Gümüş Cevheri",
		client = {
			image = "silverore.png",
		}
	},

	["farm_sumo_pera"] = {
		label = "Pear Juice",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_sumo_pera.png",
		}
	},

	["ruby_earring_silver"] = {
		label = "Pırlanta Yakup Küpe",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "ruby_earring_silver.png",
		}
	},

	["farm_cenora"] = {
		label = "Carrot Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_cenora.png",
		}
	},

	["bottle"] = {
		label = "Boş Şişe",
		weight = 10,
		stack = true,
		close = false,
		description = "Bir cam şişe",
		client = {
			image = "bottle.png",
		}
	},

	["farm_alface"] = {
		label = "Lettuce Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_alface.png",
		}
	},

	["farm_fertilizante"] = {
		label = "Gübre",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_fertilizante.png",
		}
	},

	["bakingsoda"] = {
		label = "Baking Soda",
		weight = 1500,
		stack = true,
		close = false,
		description = "Household Baking Soda!",
		client = {
			image = "bakingsoda.png",
		}
	},

	["emerald_earring"] = {
		label = "Zümrüt Küpe",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "emerald_earring.png",
		}
	},

	["cleankit"] = {
		label = "Temizleme Kiti",
		weight = 500,
		stack = true,
		close = true,
		description = "Aracınız Parlak Olsun Mu?",
		client = {
			image = "cleankit.png",
		}
	},

	["electronickit"] = {
		label = "Elektronik Kit",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "electronickit.png",
		}
	},

	["silverearring"] = {
		label = "Gümüş Küpe",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "silver_earring.png",
		}
	},

	["thionyl_chloride"] = {
		label = "Thionyl Chloride",
		weight = 1500,
		stack = true,
		close = false,
		description = "Chemicals, handle with care!",
		client = {
			image = "thionyl_chloride.png",
		}
	},

	["farm_nabo"] = {
		label = "Turnip Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_nabo.png",
		}
	},

	["emerald_necklace"] = {
		label = "Zümrüt Kolye",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "emerald_necklace.png",
		}
	},

	["slaughteredchicken"] = {
		label = "Kesilmiş Tavuk",
		weight = 5000,
		stack = true,
		close = false,
		description = "Slaughtered Chicken",
		client = {
			image = "slaughteredchicken.png",
		}
	},

	["weed_brick"] = {
		label = "Weed Brick",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "weed_brick.png",
		}
	},

	["sapphire_earring_silver"] = {
		label = "Pırlanta Safir Küpe",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "sapphire_earring_silver.png",
		}
	},

	["wet_green_phone"] = {
		label = "Wet Green Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "wet_green_phone.png",
		}
	},

	["firework4"] = {
		label = "Weeping Willow",
		weight = 1000,
		stack = true,
		close = true,
		description = "Fireworks",
		client = {
			image = "firework4.png",
		}
	},

	["coke"] = {
		label = "Cocaine",
		weight = 1000,
		stack = true,
		close = false,
		description = "Processed cocaine",
		client = {
			image = "coke.png",
		}
	},

	["police_stormram"] = {
		label = "Koçbaşı",
		weight = 5000,
		stack = true,
		close = true,
		description = "Kapıları kırmak için birebir.",
		client = {
			image = "police_stormram.png",
		}
	},

	["carettacaretta"] = {
		label = "Kaplumbağa",
		weight = 50,
		stack = false,
		close = false,
		description = "Sometimes handy to remember something :)",
		client = {
			image = "carettacaretta.png",
		}
	},

	["sorted_money"] = {
		label = "Sıralanmış Para",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "coffee.png",
		}
	},

	["farm_regador_cheio"] = {
		label = "Full Watering Can",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_regador.png",
		}
	},

	['beer'] = {
		label = 'Bira',
		weight = 500,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
			usetime = 4500,
			cancel = true,
			notification = 'You drank some refreshing water'
		}
	},

	["package-opium-bad-ql"] = {
		label = "Paketlenmiş Afyon",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "package-opium-bad-ql.png",
		}
	},

	["silveringot"] = {
		label = "Gümüş Külçe",
		weight = 1000,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "silveringot.png",
		}
	},

	["sapphire_earring"] = {
		label = "Safir Küpe",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "sapphire_earring.png",
		}
	},

	["contract"] = {
		label = "Araç Devir Kağıdı",
		weight = 0,
		stack = true,
		close = false,
		description = "Araç devir",
		client = {
			image = "contract.png",
		}
	},

	["silver_ring"] = {
		label = "Gümüş Yüzük",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "silver_ring.png",
		}
	},

	["greenpepper"] = {
		label = "Yeşil Biber",
		weight = 500,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "greenpepper.png",
		}
	},

	["finescale"] = {
		label = "Fine Scale",
		weight = 200,
		stack = true,
		close = false,
		description = "Scale Used for Fine Powders and Materials.",
		client = {
			image = "finescale.png",
		}
	},

	["cokebaggy"] = {
		label = "Kokain Torbası",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "cocaine_baggy.png",
		}
	},

	["meatcoyote"] = {
		label = "Çakal Postu",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "coyotepelt.png",
		}
	},

	["metalscrap"] = {
		label = "Metal Hurda",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "metalscrap.png",
		}
	},

	["emerald_ring_silver"] = {
		label = "Pırlanta Zümrüt Yüzük",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "emerald_ring_silver.png",
		}
	},

	["paketlenmiskokain"] = {
		label = "Paketlemiş Kokain",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "paketlenmiskokain.png",
		}
	},

	["tunerlaptop"] = {
		label = "Çip",
		weight = 2000,
		stack = false,
		close = true,
		description = "",
		client = {
			image = "tunerchip.png",
		}
	},

	["grapes"] = {
		label = "Üzüm",
		weight = 500,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "grapes.png",
		}
	},

	["cooked_bacon"] = {
		label = "Domuz Pastırması",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "cooked_bacon.png",
		}
	},

	["farm_beterraba"] = {
		label = "Beet Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_beterraba.png",
		}
	},

	["meatcow"] = {
		label = "İnek Postu",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "cowpelt.png",
		}
	},

	["moneybag"] = {
		label = "Para Torbası",
		weight = 0,
		stack = false,
		close = true,
		description = "Para dolu bir torba",
		client = {
			image = "moneybag.png",
		}
	},

	["uncut_diamond"] = {
		label = "Kesilmemiş Elmas",
		weight = 100,
		stack = true,
		close = false,
		description = "Kaba bir Elmas",
		client = {
			image = "uncut_diamond.png",
		}
	},

	["joint"] = {
		label = "Esrar",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "joint.png",
		}
	},

	["tablet"] = {
		label = "Tablet",
		weight = 2000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "tablet.png",
		}
	},

	["redpearl"] = {
		label = "Red Pearl",
		weight = 50,
		stack = true,
		close = true,
		description = "Certificate that proves you own certain stuff",
		client = {
			image = "redpearl.png",
		}
	},

	["fishtacklebox"] = {
		label = "Yem Kutusu",
		weight = 1000,
		stack = true,
		close = true,
		description = "Başka bir balıkçıdan kalan yem kutusu",
		client = {
			image = "fishtacklebox.png",
		}
	},

	["barut"] = {
		label = "Barut",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "barut.png",
		}
	},

	["diamond_necklace_silver"] = {
		label = "Pırlanta Elmas Kolye",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "diamond_necklace_silver.png",
		}
	},

	["gold_phone"] = {
		label = "Gold Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "They say that Quasar Smartphone is the same as an iPhone, what do you think?",
		client = {
			image = "gold_phone.png",
		}
	},

	["snikkel_candy"] = {
		label = "Snikkel",
		weight = 100,
		stack = true,
		close = true,
		description = "Açlığını yatıştır",
		client = {
			image = "snikkel_candy.png",
		}
	},

	["rubber"] = {
		label = "Lastik",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "rubber.png",
		}
	},

	["weed_og-kush"] = {
		label = "OGKush 2g",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "weed_baggy.png",
		}
	},

	["aluminumoxide"] = {
		label = "Aliminyum Tozu",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "aluminumoxide.png",
		}
	},

	["fishingboot"] = {
		label = "Balıkçılık Botu",
		weight = 2500,
		stack = true,
		close = false,
		description = "Balıkçı botu, giymek istersen...",
		client = {
			image = "fishingboot.png",
		}
	},

	["coca_leaf"] = {
		label = "Cocaine leaves",
		weight = 1500,
		stack = true,
		close = false,
		description = "Cocaine leaves that must be processed !",
		client = {
			image = "coca_leaf.png",
		}
	},

	["huntingbait"] = {
		label = "Av Yemi",
		weight = 150,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "huntingbait.png",
		}
	},

	["package-coke-bad-ql"] = {
		label = "Paketlenmiş Kokain",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "package-coke-bad-ql.png",
		}
	},

	["stingray"] = {
		label = "Vatoz",
		weight = 2500,
		stack = false,
		close = false,
		description = "Stingray",
		client = {
			image = "stingray.png",
		}
	},

	["emptycowbucket"] = {
		label = "Boş Kova",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "emptybucket.png",
		}
	},

	["grape"] = {
		label = "Üzüm",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "grape.png",
		}
	},

	["bluepearl"] = {
		label = "Blue Pearl",
		weight = 50,
		stack = true,
		close = true,
		description = "On new years eve a nice fire to stand next to",
		client = {
			image = "bluepearl.png",
		}
	},

	["grapejuice"] = {
		label = "Üzüm Suyu",
		weight = 500,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "grapejuice.png",
		}
	},

	["farm_manga"] = {
		label = "Mango",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_manga.png",
		}
	},

	["gold_ring"] = {
		label = "Altın Yüzük",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "gold_ring.png",
		}
	},

	["cow_leather"] = {
		label = "Inek Derisi",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "cow_leather.png",
		}
	},

	["farm_sumo_manga"] = {
		label = "Mango Juice",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_sumo_manga.png",
		}
	},

	["meth2"] = {
		label = "Meth",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "meth_baggy.png",
		}
	},

	["farm_trigo_colhido"] = {
		label = "Buğday",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_trigo_colhido.png",
		}
	},

	["meatrabbit"] = {
		label = "Tavşan Kürkü",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "rabbitfur.png",
		}
	},

	["meatbird"] = {
		label = "Kuş Tüyü",
		weight = 100,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "birdfeather.png",
		}
	},

	["sharkhammer"] = {
		label = "Çekici Köpek balığı",
		weight = 5000,
		stack = false,
		close = false,
		description = "Hammerhead Shark",
		client = {
			image = "sharkhammer.png",
		}
	},

	["farm_tomate_colhido"] = {
		label = "Domates",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_tomate_colhido.png",
		}
	},

	["id_card"] = {
		label = "Kimlik",
		weight = 0,
		stack = false,
		close = false,
		description = "Kendinizi tanımlamak için tüm bilgilerinizi içeren bir kart",
		client = {
			image = "id_card.png",
		}
	},

	["mining_copperbar"] = {
		label = "Bakır Külçe",
		weight = 4000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "mining_copperbar.png",
		}
	},

	["islenmiskenevir"] = {
		label = "İşlenmiş Kenevir",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "islenmiskenevir.png",
		}
	},

	["farm_laranja"] = {
		label = "Orange",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_laranja.png",
		}
	},

	["package-weed-max-ql"] = {
		label = "Paketlenmiş Ot",
		weight = 25,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "package-weed-max-ql.png",
		}
	},

	["diving_gear"] = {
		label = "Dalış Takımı",
		weight = 5000,
		stack = false,
		close = true,
		description = "Su altında nefes almak istiyorsan takmalısın",
		client = {
			image = "diving_gear.png",
		}
	},

	["tabletv2"] = {
		label = "Tablet V2",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "hackv2.png",
		}
	},

	["farm_trigo"] = {
		label = "Buğday Tohumu",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_trigo.png",
		}
	},

	["torba"] = {
		label = "Boş Torba",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "cocaine_baggy.png",
		}
	},

	["stickynote"] = {
		label = "Yapışkan Not",
		weight = 0,
		stack = false,
		close = false,
		description = "Bir şeyleri hatırlamak için :)",
		client = {
			image = "stickynote.png",
		}
	},

	["goldpan"] = {
		label = "Altın Kaydırma Tepsisi",
		weight = 10,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "goldpan.png",
		}
	},

	["beef"] = {
		label = "Biftek",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "beef.png",
		}
	},

	["firstaid"] = {
		label = "İlk Yardım",
		weight = 2500,
		stack = true,
		close = true,
		description = "Ağır yaralar için kullanılan bir paket",
		client = {
			image = "firstaid.png",
		}
	},

	["sandwich"] = {
		label = "Sandviç",
		weight = 200,
		stack = true,
		close = true,
		description = "Açlığının çözümü olan sandviç",
		client = {
			image = "sandwich.png",
		}
	},

	["gatecrack"] = {
		label = "Geçit",
		weight = 0,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "usb_device.png",
		}
	},

	["raw_ham"] = {
		label = "Çiğ Jambon",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "raw_ham.png",
		}
	},

	["mining_stone"] = {
		label = "Kazılmış Taş",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "mining_stone.png",
		}
	},

	["farm_pepino_colhido"] = {
		label = "Salatalık",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_pepino_colhido.png",
		}
	},

	["icramili2"] = {
		label = "İcramili (lvl 2)",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "icramili2.png",
		}
	},

	["carbon"] = {
		label = "Karbon",
		weight = 1000,
		stack = true,
		close = false,
		description = "Karbon, bir baz cevheri.",
		client = {
			image = "carbon.png",
		}
	},

	["diamond_ring_silver"] = {
		label = "Pırlanta Elmas Yüzük",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "diamond_ring_silver.png",
		}
	},

	["firework3"] = {
		label = "WipeOut",
		weight = 1000,
		stack = true,
		close = true,
		description = "Fireworks",
		client = {
			image = "firework3.png",
		}
	},

	["wet_purple_phone"] = {
		label = "Wet Purple Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "Did you really think that swimming in the ocean with your phone was a good idea?",
		client = {
			image = "wet_purple_phone.png",
		}
	},

	["corncob"] = {
		label = "Mısır Koçanı",
		weight = 1000,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "corncob.png",
		}
	},

	["tas"] = {
		label = "Taş",
		weight = 1000,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "tas.png",
		}
	},

	["goldingot"] = {
		label = "Altın Külçe",
		weight = 1000,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "goldingot.png",
		}
	},

	["trimming_scissors"] = {
		label = "Trimming Scissors",
		weight = 1500,
		stack = true,
		close = false,
		description = "Very Sharp Trimming Scissors",
		client = {
			image = "trimming_scissors.png",
		}
	},

	["siyahkumas"] = {
		label = "Kurşun Geçirmez Kumaş",
		weight = 500,
		stack = true,
		close = false,
		description = "Silah veya parça üretiminde kullanılan temel malzemelerdir.",
		client = {
			image = "siyahkumas.png",
		}
	},

	["fishingtin"] = {
		label = "Balıkçılık Tenekesi",
		weight = 2500,
		stack = true,
		close = false,
		description = "İçi boş teneke",
		client = {
			image = "fishingtin.png",
		}
	},

	["packagedmeth"] = {
		label = "Paketlenmiş Meth",
		weight = 500,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "coke_brick2.png",
		}
	},

	["sapphire_ring"] = {
		label = "Safir Yüzük",
		weight = 200,
		stack = true,
		close = false,
		description = "",
		client = {
			image = "sapphire_ring.png",
		}
	},

	["wet_classic_phone"] = {
		label = "Wet Classic Phone",
		weight = 700,
		stack = false,
		close = true,
		description = "Did you really think that swimming in the ocean with your phone was a good idea?",
		client = {
			image = "wet_classic_phone.png",
		}
	},

	["fixkit"] = {
		label = "Tamir Kiti",
		weight = 2500,
		stack = true,
		close = true,
		description = "Aracınız için tamir kiti",
		client = {
			image = "fixkit.png",
		}
	},

	["farm_sumo_laranja"] = {
		label = "Orange Juice",
		weight = 100,
		stack = true,
		close = true,
		description = "",
		client = {
			image = "farm_sumo_laranja.png",
		}
	},

	["codfish"] = {
		label = "Morina",
		weight = 2500,
		stack = false,
		close = false,
		description = "Cod",
		client = {
			image = "codfish.png",
		}
	},

	["veh_armor"] = {
		label = "Armor",
		weight = 1000,
		stack = true,
		close = true,
		description = "Upgrade vehicle armor",
		client = {
			image = "veh_armor.png",
		}
	},

	["heavy_duty_muzzle_brake"] = {
		label = "HD Muzzle Brake",
		weight = 1000,
		stack = true,
		close = true,
		description = "A muzzle brake for a weapon",
		client = {
			image = "heavy_duty_muzzle_brake.png",
		}
	},

	["smallscope_attachment"] = {
		label = "Small Scope",
		weight = 1000,
		stack = true,
		close = true,
		description = "A small scope for a weapon",
		client = {
			image = "smallscope_attachment.png",
		}
	},

	["veh_brakes"] = {
		label = "Brakes",
		weight = 1000,
		stack = true,
		close = true,
		description = "Upgrade vehicle brakes",
		client = {
			image = "veh_brakes.png",
		}
	},

	["largescope_attachment"] = {
		label = "Large Scope",
		weight = 1000,
		stack = true,
		close = true,
		description = "A large scope for a weapon",
		client = {
			image = "largescope_attachment.png",
		}
	},

	["newsmic"] = {
		label = "News Microphone",
		weight = 100,
		stack = false,
		close = true,
		description = "A microphone for the news",
		client = {
			image = "newsmic.png",
		}
	},

	["tirerepairkit"] = {
		label = "Tire Repair Kit",
		weight = 1000,
		stack = true,
		close = true,
		description = "A kit to repair your tires",
		client = {
			image = "tirerepairkit.png",
		}
	},

	["weed_ogkush_seed"] = {
		label = "OGKush Seed",
		weight = 0,
		stack = true,
		close = true,
		description = "A weed seed of OG Kush",
		client = {
			image = "weed_seed.png",
		}
	},

	["medscope_attachment"] = {
		label = "Medium Scope",
		weight = 1000,
		stack = true,
		close = true,
		description = "A medium scope for a weapon",
		client = {
			image = "medscope_attachment.png",
		}
	},

	["bellend_muzzle_brake"] = {
		label = "Bellend Muzzle Brake",
		weight = 1000,
		stack = true,
		close = true,
		description = "A muzzle brake for a weapon",
		client = {
			image = "bellend_muzzle_brake.png",
		}
	},

	["advscope_attachment"] = {
		label = "Advanced Scope",
		weight = 1000,
		stack = true,
		close = true,
		description = "An advanced scope for a weapon",
		client = {
			image = "advscope_attachment.png",
		}
	},

	["flashlight_attachment"] = {
		label = "Flashlight",
		weight = 1000,
		stack = true,
		close = true,
		description = "A flashlight for a weapon",
		client = {
			image = "flashlight_attachment.png",
		}
	},

	["veh_tint"] = {
		label = "Tints",
		weight = 1000,
		stack = true,
		close = true,
		description = "Install vehicle tint",
		client = {
			image = "veh_tint.png",
		}
	},

	["perseuscamo_attachment"] = {
		label = "Perseus Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A perseus camo for a weapon",
		client = {
			image = "perseuscamo_attachment.png",
		}
	},

	["woodcamo_attachment"] = {
		label = "Woodland Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A woodland camo for a weapon",
		client = {
			image = "woodcamo_attachment.png",
		}
	},

	["newsbmic"] = {
		label = "Boom Microphone",
		weight = 100,
		stack = false,
		close = true,
		description = "A Useable BoomMic",
		client = {
			image = "newsbmic.png",
		}
	},

	["veh_xenons"] = {
		label = "Xenons",
		weight = 1000,
		stack = true,
		close = true,
		description = "Upgrade vehicle xenons",
		client = {
			image = "veh_xenons.png",
		}
	},

	["veh_suspension"] = {
		label = "Suspension",
		weight = 1000,
		stack = true,
		close = true,
		description = "Upgrade vehicle suspension",
		client = {
			image = "veh_suspension.png",
		}
	},

	["weed_ogkush"] = {
		label = "OGKush 2g",
		weight = 200,
		stack = true,
		close = false,
		description = "Köşe Tut Onlar Sana Gelecekler.",
		client = {
			image = "weed_ogkush.png",
		}
	},

	["veh_neons"] = {
		label = "Neons",
		weight = 1000,
		stack = true,
		close = true,
		description = "Upgrade vehicle neons",
		client = {
			image = "veh_neons.png",
		}
	},

	["drum_attachment"] = {
		label = "Drum",
		weight = 1000,
		stack = true,
		close = true,
		description = "A drum for a weapon",
		client = {
			image = "drum_attachment.png",
		}
	},

	["skullcamo_attachment"] = {
		label = "Skull Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A skull camo for a weapon",
		client = {
			image = "skullcamo_attachment.png",
		}
	},

	["veh_engine"] = {
		label = "Engine",
		weight = 1000,
		stack = true,
		close = true,
		description = "Upgrade vehicle engine",
		client = {
			image = "veh_engine.png",
		}
	},

	["comp_attachment"] = {
		label = "Compensator",
		weight = 1000,
		stack = true,
		close = true,
		description = "A compensator for a weapon",
		client = {
			image = "comp_attachment.png",
		}
	},

	["bank_card"] = {
		label = "Bank Card",
		weight = 0,
		stack = false,
		close = true,
		description = "Used to access ATM",
		client = {
			image = "bank_card.png",
		}
	},

	["brushcamo_attachment"] = {
		label = "Brushstroke Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A brushstroke camo for a weapon",
		client = {
			image = "brushcamo_attachment.png",
		}
	},

	["slanted_muzzle_brake"] = {
		label = "Slanted Muzzle Brake",
		weight = 1000,
		stack = true,
		close = true,
		description = "A muzzle brake for a weapon",
		client = {
			image = "slanted_muzzle_brake.png",
		}
	},

	["grip_attachment"] = {
		label = "Grip",
		weight = 1000,
		stack = true,
		close = true,
		description = "A grip for a weapon",
		client = {
			image = "grip_attachment.png",
		}
	},

	["clip_attachment"] = {
		label = "Clip",
		weight = 1000,
		stack = true,
		close = true,
		description = "A clip for a weapon",
		client = {
			image = "clip_attachment.png",
		}
	},

	["patriotcamo_attachment"] = {
		label = "Patriot Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A patriot camo for a weapon",
		client = {
			image = "patriotcamo_attachment.png",
		}
	},

	["sessantacamo_attachment"] = {
		label = "Sessanta Nove Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A sessanta nove camo for a weapon",
		client = {
			image = "sessantacamo_attachment.png",
		}
	},

	["tenkgoldchain"] = {
		label = "10k Gold Chain",
		weight = 2000,
		stack = true,
		close = true,
		description = "10 carat golden chain",
		client = {
			image = "10kgoldchain.png",
		}
	},

	["veh_exterior"] = {
		label = "Exterior",
		weight = 1000,
		stack = true,
		close = true,
		description = "Upgrade vehicle exterior",
		client = {
			image = "veh_exterior.png",
		}
	},

	["holoscope_attachment"] = {
		label = "Holo Scope",
		weight = 1000,
		stack = true,
		close = true,
		description = "A holo scope for a weapon",
		client = {
			image = "holoscope_attachment.png",
		}
	},

	["nvscope_attachment"] = {
		label = "Night Vision Scope",
		weight = 1000,
		stack = true,
		close = true,
		description = "A night vision scope for a weapon",
		client = {
			image = "nvscope_attachment.png",
		}
	},

	["veh_transmission"] = {
		label = "Transmission",
		weight = 1000,
		stack = true,
		close = true,
		description = "Upgrade vehicle transmission",
		client = {
			image = "veh_transmission.png",
		}
	},

	["veh_wheels"] = {
		label = "Wheels",
		weight = 1000,
		stack = true,
		close = true,
		description = "Upgrade vehicle wheels",
		client = {
			image = "veh_wheels.png",
		}
	},

	["veh_interior"] = {
		label = "Interior",
		weight = 1000,
		stack = true,
		close = true,
		description = "Upgrade vehicle interior",
		client = {
			image = "veh_interior.png",
		}
	},

	["fat_end_muzzle_brake"] = {
		label = "Fat End Muzzle Brake",
		weight = 1000,
		stack = true,
		close = true,
		description = "A muzzle brake for a weapon",
		client = {
			image = "fat_end_muzzle_brake.png",
		}
	},

	["geocamo_attachment"] = {
		label = "Geometric Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A geometric camo for a weapon",
		client = {
			image = "geocamo_attachment.png",
		}
	},

	["precision_muzzle_brake"] = {
		label = "Precision Muzzle Brake",
		weight = 1000,
		stack = true,
		close = true,
		description = "A muzzle brake for a weapon",
		client = {
			image = "precision_muzzle_brake.png",
		}
	},

	["weed_purplehaze_seed"] = {
		label = "Purple Haze Seed",
		weight = 0,
		stack = true,
		close = true,
		description = "A weed seed of Purple Haze",
		client = {
			image = "weed_seed.png",
		}
	},

	["veh_plates"] = {
		label = "Plates",
		weight = 1000,
		stack = true,
		close = true,
		description = "Install vehicle plates",
		client = {
			image = "veh_plates.png",
		}
	},

	["newscam"] = {
		label = "News Camera",
		weight = 100,
		stack = false,
		close = true,
		description = "A camera for the news",
		client = {
			image = "newscam.png",
		}
	},

	["veh_turbo"] = {
		label = "Turbo",
		weight = 1000,
		stack = true,
		close = true,
		description = "Install vehicle turbo",
		client = {
			image = "veh_turbo.png",
		}
	},

	["veh_toolbox"] = {
		label = "Toolbox",
		weight = 1000,
		stack = true,
		close = true,
		description = "Check vehicle status",
		client = {
			image = "veh_toolbox.png",
		}
	},

	["leopardcamo_attachment"] = {
		label = "Leopard Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A leopard camo for a weapon",
		client = {
			image = "leopardcamo_attachment.png",
		}
	},

	["weed_whitewidow"] = {
		label = "White Widow 2g",
		weight = 200,
		stack = true,
		close = false,
		description = "A weed bag with 2g White Widow",
		client = {
			image = "weed_baggy.png",
		}
	},

	["suppressor_attachment"] = {
		label = "Suppressor",
		weight = 1000,
		stack = true,
		close = true,
		description = "A suppressor for a weapon",
		client = {
			image = "suppressor_attachment.png",
		}
	},

	["boomcamo_attachment"] = {
		label = "Boom Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A boom camo for a weapon",
		client = {
			image = "boomcamo_attachment.png",
		}
	},

	["barrel_attachment"] = {
		label = "Barrel",
		weight = 1000,
		stack = true,
		close = true,
		description = "A barrel for a weapon",
		client = {
			image = "barrel_attachment.png",
		}
	},

	["thermalscope_attachment"] = {
		label = "Thermal Scope",
		weight = 1000,
		stack = true,
		close = true,
		description = "A thermal scope for a weapon",
		client = {
			image = "thermalscope_attachment.png",
		}
	},

	["zebracamo_attachment"] = {
		label = "Zebra Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A zebra camo for a weapon",
		client = {
			image = "zebracamo_attachment.png",
		}
	},

	["digicamo_attachment"] = {
		label = "Digital Camo",
		weight = 1000,
		stack = true,
		close = true,
		description = "A digital camo for a weapon",
		client = {
			image = "digicamo_attachment.png",
		}
	},

	["flat_muzzle_brake"] = {
		label = "Flat Muzzle Brake",
		weight = 1000,
		stack = true,
		close = true,
		description = "A muzzle brake for a weapon",
		client = {
			image = "flat_muzzle_brake.png",
		}
	},

	["luxuryfinish_attachment"] = {
		label = "Luxury Finish",
		weight = 1000,
		stack = true,
		close = true,
		description = "A luxury finish for a weapon",
		client = {
			image = "luxuryfinish_attachment.png",
		}
	},

	["split_end_muzzle_brake"] = {
		label = "Split End Muzzle Brake",
		weight = 1000,
		stack = true,
		close = true,
		description = "A muzzle brake for a weapon",
		client = {
			image = "split_end_muzzle_brake.png",
		}
	},

	["squared_muzzle_brake"] = {
		label = "Squared Muzzle Brake",
		weight = 1000,
		stack = true,
		close = true,
		description = "A muzzle brake for a weapon",
		client = {
			image = "squared_muzzle_brake.png",
		}
	},

	["weed_whitewidow_seed"] = {
		label = "White Widow Seed",
		weight = 0,
		stack = true,
		close = false,
		description = "A weed seed of White Widow",
		client = {
			image = "weed_seed.png",
		}
	},

	["tactical_muzzle_brake"] = {
		label = "Tactical Muzzle Brake",
		weight = 1000,
		stack = true,
		close = true,
		description = "A muzzle brakee for a weapon",
		client = {
			image = "tactical_muzzle_brake.png",
		}
	},

	["weed_purplehaze"] = {
		label = "Purple Haze 2g",
		weight = 200,
		stack = true,
		close = false,
		description = "A weed bag with 2g Purple Haze",
		client = {
			image = "weed_baggy.png",
		}
	},

	["repairkit"] = {
		label = "Repairkit",
		weight = 2500,
		stack = true,
		close = true,
		description = "A nice toolbox with stuff to repair your vehicle",
		client = {
			image = "repairkit.png",
		}
	},

	["cleaningkit"] = {
		label = "Cleaning Kit",
		weight = 250,
		stack = true,
		close = true,
		description = "A microfiber cloth with some soap will let your car sparkle again!",
		client = {
			image = "cleaningkit.png",
		}
	},

	--BALIK İTEMLERİ

	['anchovy'] = {
		label = 'Anchovy',
		weight = 100,
	},

	['smallbluefish'] = {
		label = 'Smallbluefish',
		weight = 100,
	},

	['bluefish'] = {
		label = 'Bluefish',
		weight = 100,
	},

	['bonitosfish'] = {
		label = 'Bonitosfish',
		weight = 100,
	},

	['garfish'] = {
		label = 'Garfish',
		weight = 100,
	},

	['perch'] = {
		label = 'Perch',
		weight = 100,
	},

	['carettacaretta'] = {
		label = 'Kaplumbağa',
		weight = 700,
	},

	['pantfish'] = {
		label = 'Pantolon Balığı',
		weight = 700,
	},

	['sharkfish'] = {
		label = 'Köpek Balığı',
		weight = 700,
	},

	['whitepearl'] = {
		label = 'Whitepearl',
		weight = 100,
	},

	['bluepearl'] = {
		label = 'Bluepearl',
		weight = 100,
	},

	['redpearl'] = {
		label = 'Redpearl',
		weight = 100,
	},

	['greenpearl'] = {
		label = 'Greenpearl',
		weight = 100,
	},

	['yellowpearl'] = {
		label = 'Yellowpearl',
		weight = 100,
	},

	['fishingrod1'] = {
		label = 'Olta (Level1)',
		weight = 100,
	},

	['fishingrod2'] = {
		label = 'Olta (Level1)',
		weight = 100,
	},

	['fishingrod3'] = {
		label = 'Olta (Level1)',
		weight = 100,
	},

	['fishingrod4'] = {
		label = 'Olta (Level1)',
		weight = 100,
	},

	['fishingrod5'] = {
		label = 'Olta (Level1)',
		weight = 100,
	},

	['fishbait'] = {
		label = 'Balık Yemi',
		weight = 100,
	},

	['illegalfishbait'] = {
		label = 'İllegal Balık Yemi',
		weight = 100,
	},


	["heavyarmor"] = {
		label = "Heavy Armor",
		weight = 5000,
		stack = true,
		close = true,
		description = "Some protection won't hurt... right?",
		client = {
			image = "armor.png",
		}
	},
}