
Config = {
    Core = 'QBCORE',  -- ESX / QBCORE | Other core setting on the 'core' folder and the client and server utils.lua
    BankLabel = {'BRUTAL', 'BANKING'},
    Target = 'qb-target', -- 'marker' / 'oxtarget' / 'qb-target'
    BrutalNotify = false, -- Buy here: (4€+VAT) https://store.brutalscripts.com | Or set up your own notify >> cl_utils.lua
    SteamName = false, -- true = Steam name | false = character name
    
    IBAN = {prefix = 'BS', numbers = 6}, -- The prefix of the IBAN and the iban number
    PINChangeCost = 1000, -- Change PINCODE price
    IBANChangeCost = 5000, -- Change IBAN price
    NewSubAccountCost = 25000, -- New Sub account create price

    DailyLimit = 9999999, -- Maximum withdraw limit that the player can set in the permission section of the sub account.
    DateFormat = '%d/%m/%Y', -- Date format
    Distances = {marker = 10.0, open = 2.0}, -- Distances
    AtmModels = {'prop_fleeca_atm', 'prop_atm_01', 'prop_atm_02', 'prop_atm_03'}, -- Atm models
    BankBlips = {color = 69, sprite = 108, size = 0.7}, -- Bank Blips
    MenuOpenKey = 38, -- Menu open key, more key: https://docs.fivem.net/docs/game-references/controls
    MenuReopenLimit = false, -- 10 = 10 sec | false = turn off
    
    Banks = {
        [1] = {
            bankName = 'Banka', -- Bank Name
            blipEnabled = true, -- Enable blip? true / false
            pedEnabled = true, -- Enable Assistant NPC? true / false
            assistantModel = 'ig_bankman', -- Enable Assistant model, more models: https://docs.fivem.net/docs/game-references/ped-models/
            assistantCoords = vector4(149.5513, -1042.1570, 29.3680, 341.6520), -- Assistant NPC coords
            markerCoords = vector3(149.91, -1040.74, 29.374) -- marker coords (if the Target = 'marker')
        },
        [2] = {
            bankName = 'Banka',
            blipEnabled = true,
            pedEnabled = true,
            assistantModel = 'ig_bankman',
            assistantCoords = vector4(-1211.8585, -331.9854, 37.7809, 28.5983),
            markerCoords = vector3(-1212.63, -330.78, 37.59)
        },
        [3] = {
            bankName = 'Banka',
            blipEnabled = true,
            pedEnabled = true,
            assistantModel = 'ig_bankman',
            assistantCoords = vector4(-2961.0720, 483.1107, 15.6970, 88.1986),
            markerCoords = vector3(-2962.47, 482.93, 15.5)
        },
        [4] = {
            bankName = 'Banka',
            blipEnabled = true,
            pedEnabled = true,
            assistantModel = 'ig_bankman',
            assistantCoords = vector4(-112.2223, 6471.1128, 31.6267, 132.7517),
            markerCoords = vector3(-113.01, 6470.24, 31.43)
        },
        [5] = {
            bankName = 'Banka',
            blipEnabled = true,
            pedEnabled = true,
            assistantModel = 'ig_bankman',
            assistantCoords = vector4(313.8176, -280.5338, 54.1647, 339.1609),
            markerCoords = vector3(314.16, -279.09, 53.97)
        },
        [6] = {
            bankName = 'Banka',
            blipEnabled = true,
            pedEnabled = true,
            assistantModel = 'ig_bankman',
            assistantCoords = vector4(-351.3247, -51.3466, 49.0365, 339.3305),
            markerCoords = vector3(-350.99, -49.99, 48.84)
        },
        [7] = {
            bankName = 'Banka',
            blipEnabled = true,
            pedEnabled = true,
            assistantModel = 'ig_bankman',
            assistantCoords = vector4(1174.9718, 2708.2034, 38.0879, 178.2974),
            markerCoords = vector3(1175.02, 2706.87, 37.89)
        },
        [8] = {
            bankName = 'Banka',
            blipEnabled = true,
            pedEnabled = true,
            assistantModel = 'ig_bankman',
            assistantCoords = vector4(247.0348, 225.1851, 106.2875, 158.7528),
            markerCoords = vector3(246.63, 223.62, 106.0)
        },
        -- You can add more bank...
    },

    -----------------------------------------------------------
    -----------------------| TRANSLATE |-----------------------
    -----------------------------------------------------------

    MoneyForm = '$', -- Money form
    MainAccountDefaultLabel = 'Ana Hesap', -- Default main account name (This will be the default name of the player's main account)

    Texts = {
        [1] = {'Bankayı Aç, press ~w~[~g~E~w~]', 'Bankayı Aç', 'fa-solid fa-building-columns'},
        [2] = {'Press ~INPUT_PICKUP~ ATM Kullan', 'ATM Kullan', 'fa-solid fa-building-columns'},
    },

    Transactions = {
        Deposit = 'Para Yatır',
        Withdraw = 'Para Çek',
        Transfer = 'Para Gönder',
        Correction = 'İşlem Ücreti',
        NewSubAccount = 'Yeni Ek Hesap',
        ChangePincode = 'PIN Değiştir',
        ChangeIban = 'Iban Değiştir'
    },
    
    -- Notify function EDITABLE >> cl_utils.lua
    Notify = { 
        [1] = {"BANKING", "Bu IBAN zaten veritabanında mevcut!", 6000, "error"},
        [2] = {"BANKING", "Hesabın IBAN'ını başarıyla değiştirdiniz!", 6000, "success"},
        [3] = {"BANKING", "PIN KODU'nu başarıyla değiştirdiniz!", 6000, "success"},
        [4] = {"BANKING", "Hesabın ADI'nı başarıyla değiştirdiniz!", 6000, "success"},
        [5] = {"BANKING", "Başarıyla kaydedildi!", 6000, "success"},
        [6] = {"BANKING", "Hesabınızda yeterli para yok.", 6000, "error"},
        [7] = {"BANKING", "Geçersiz Oyuncu ID!", 6000, "error"},
        [8] = {"BANKING", "Yeterli paran yok!", 6000, "success"},
        [9] = {"BANKING", "You don't have enough money!", 6000, "error"},
        [10] = {"BANKING", "Geçersiz IBAN!", 6000, "error"},
        [11] = {"BANKING", "Kendine transfer edemezsin.", 6000, "error"},
        [12] = {"BANKING", "Şunları aktardınız:", 6000, "info"},
        [13] = {"BANKING", "Günlük limitinizi aşacaksınız. Kullanılabilir sınırınız:", 6000, "error"},
        [14] = {"BANKING", "Oyuncu zaten eklendi!", 6000, "error"},
        [15] = {"BANKING", "ATM menüsünü açmak için lütfen bankadan pin kodunu ayarlayın!", 6000, "error"},
        [16] = {"BANKING", "Lütfen banka açılışını spamlamayın!", 6000, "error"},
        [17] = {"BANKING", "Menüyü araçta açamazsınız!", 6000, "error"},
    },
    
    Webhooks = {
        Use = true, -- Use webhooks? true / false
        PermissionChangeLog = true, -- You want to log the sub accounts permission edit? true / false
        Locale = {
            ['SubAccountCreated'] = 'Alt Hesap Oluşturuldu ✅',
            ['SubAccountDeleted'] = 'Alt Hesap Kaldırıldı ❌',
            ['PermissionTableRefreshed'] = 'İzin Tablosu Yenilendi 🔑',

            ['PlayerName'] = 'Oyuncu ismi',
            ['Identifier'] = 'Tanımlayıcı',
            ['AccountID'] = 'Hesap ID',
            ['IBAN'] = 'IBAN',
            ['Limit'] = 'Limit',
            ['Permissions'] = 'İzinler',
            ['Permission'] = 'İzin',

            ['Time'] = 'Zaman ⏲️'
        },

        -- To change a webhook color you need to set the decimal value of a color, you can use this website to do that - https://www.mathsisfun.com/hexadecimal-decimal-colors.html
        Colors = {
            ['SubAccountCreated'] = 3145631, 
            ['SubAccountDeleted'] = 16711680,
            ['PermissionTableRefreshed'] = 10155240
        }
    }
}