-- ak4y dev.

-- IF YOU HAVE ANY PROBLEM OR DO YOU NEED HELP PLS COME TO MY DISCORD SERVER AND CREATE A TICKET
-- IF YOU DONT HAVE ANY PROBLEM YET AGAIN COME TO MY DISCORD :)
-- https://discord.gg/kWwM3Bx

AK4Y = {}

AK4Y.Framework = "qb" -- qb / oldqb | qb = export system | oldqb = triggerevent system
AK4Y.Mysql = "oxmysql" -- Check fxmanifest.lua when you change it! | ghmattimysql / oxmysql / mysql-async

AK4Y.SpinCost = 2 -- CR
AK4Y.SpinPeriod = 24 -- HOURS 
AK4Y.TebexPageLink = "https://ak4y.tebex.io/package/5952791/"

AK4Y.DefaultGarage = "pillboxgarage" -- purchased vehicles will be sent to this garage

AK4Y.CommandUse = true
AK4Y.OpenCommandMenu = "dailywheel"

AK4Y.SpawnOpenMenu = false -- SHOULD THE MENU OPEN AUTOMATICALLY WHEN THE CHARACTER SPAWNS?

-------

-- OPEN MENU EVENT :  '    ak4y-dailyWheel:openMenu    ' (client side event) 
-- TriggerEvent('ak4y-dailyWheel:openMenu')

-------

--------------------------------------------------------------------------

-- MAX 8 ITEM IN TABLE
-- MAX 8 ITEM IN TABLE
-- MAX 8 ITEM IN TABLE

-- items in the table should have a chance total of 100 !! IMPORTANT !! IMPORTANT !! IMPORTANT !!
-- items in the table should have a chance total of 100 !! IMPORTANT !! IMPORTANT !! IMPORTANT !!
-- items in the table should have a chance total of 100 !! IMPORTANT !! IMPORTANT !! IMPORTANT !!

--- GiveItemTypes: "item" , "weapon", "vehicle", "money"
AK4Y.WheelItems = {
    { itemName = "heavyarmor", label = "3x Zırh", chance = 5, itemCount = 3, giveItemType = "item", image = "./img/itemImages/armor.png" },
    { itemName = "cash", label = "$10.000", chance = 15, itemCount = 10000, giveItemType = "item", image = "./img/itemImages/money.png" },
    { itemName = "cash", label = "$5.000", chance = 20, itemCount = 5000, giveItemType = "item", image = "./img/itemImages/money.png" },
    { itemName = "bandage", label = "25x Bandaj", chance = 15, itemCount = 25, giveItemType = "item", image = "./img/itemImages/bandage.png" },
    { itemName = "WEAPON_BAT", label = "Sopa", chance = 5, itemCount = 1, giveItemType = "weapon", image = "./img/itemImages/WEAPON_BAT.png" },
    { itemName = "WEAPON_KNIFE", label = "Bıçak", chance = 5, itemCount = 1, giveItemType = "weapon", image = "./img/itemImages/WEAPON_KNIFE.png" },
    { itemName = "phone", label = "iPhone", chance = 30, itemCount = 1, giveItemType = "item", image = "./img/itemImages/iphone.png" },
    { itemName = "baller", label = "Baller Araç", chance = 5, itemCount = 1, giveItemType = "vehicle", image = "./img/itemImages/zentorno.png" },
}

---------------------------------------------------------------------------

AK4Y.Translate = {
    title1 = "EMY/SHOP",
    title2 = "DEVELOPMENT",
    lwTxt = "Şanslı Çark",
    ttlDesc = "Bizi Tercih Ettiğiniz İçin Teşekkür Ederiz.",
    spin = "ÇEVİR",
    dlySpin = "Günlük Çevirme",
    gtSpin = "ÇEVİRME AL", 
    redeemCode = "KODU KULLAN",
    enterCode = "KODU GİR",
    ecButton = "Kodu Gir",
    noRedeemCd = "Kullanılacak kod yok mu?",
    byCodeButton = "KOD SATIN AL",
    infoTitle = "UYARI!",
    infoWrongCodeDesc = "Kod yanlış!",
    infoYouDontHaveCoin = "Yeterli miktarda paranız yok!",

}

