-- ak4y dev.

-- IF YOU HAVE ANY PROBLEM OR DO YOU NEED HELP PLS COME TO MY DISCORD SERVER AND CREATE A TICKET
-- IF YOU DONT HAVE ANY PROBLEM YET AGAIN COME TO MY DISCORD :)
-- https://discord.gg/kWwM3Bx

AK4Y = {}

AK4Y.Framework = "qb" -- qb / oldqb | qb = export system | oldqb = triggerevent system
AK4Y.Mysql = "oxmysql" -- Check fxmanifest.lua when you change it! | ghmattimysql / oxmysql / mysql-async
AK4Y.StandartTaskDay = 1 -- ALL TASKS ARE ONE DAY
AK4Y.MenuCommand = "dailyTask" -- open menu command

AK4Y.Language = {
    title1 = "EMY/SHOP",
    title2 = "GÜNLÜK GÖREV",
    description = "Bizi tercih ettiğiniz için teşekkür ederiz...",
    cancelMission = "GÖREVİ İPTAL ET",
    remaining = "KALAN SÜRE",
    received = "Ödül Alındı.",
    error = "Görev satın alma sırasında bir hata oluştu",
    reward = "ÖDÜL :",
    lock = "KİLİT",
    taskStartPrice = "GÖREV BAŞLANGIÇ FİYATI",
    getReward = "ÖDÜLÜ AL",

}

AK4Y.Tasks = {
    {
        taskId = 1,
        name = "1 saat oyunda kal",
        description = "Görevi satın aldıktan sonra, 1 gün içinde toplam 1 saat oyunda kalmanız gerekiyor. Başarısız olursanız, yatırdığınız para kaybolacaktır.",
        reward = 30000,
        taskPrice = 15000,
        neededPlayTime = 60, -- DAKİKA
        image = "./images/Group10.png",
    },
    {
        taskId = 2,
        name = "2 saat oyunda kal",
        description = "Görevi satın aldıktan sonra, 1 gün içinde toplam 2 saat oyunda kalmanız gerekiyor. Başarısız olursanız, yatırdığınız para kaybolacaktır.",
        reward = 40000,
        taskPrice = 20000,
        neededPlayTime = 120, -- DAKİKA
        image = "./images/Group11.png",
    },
    {
        taskId = 3,
        name = "3 saat oyunda kal",
        description = "Görevi satın aldıktan sonra, 1 gün içinde toplam 3 saat oyunda kalmanız gerekiyor. Başarısız olursanız, yatırdığınız para kaybolacaktır.",
        reward = 50000,
        taskPrice = 25000,
        neededPlayTime = 180, -- DAKİKA
        image = "./images/Group12.png",
    },
    {
        taskId = 4,
        name = "4 saat oyunda kal",
        description = "Görevi satın aldıktan sonra, 1 gün içinde toplam 4 saat oyunda kalmanız gerekiyor. Başarısız olursanız, yatırdığınız para kaybolacaktır.",
        reward = 60000,
        taskPrice = 30000,
        neededPlayTime = 240, -- DAKİKA
        image = "./images/Group13.png",
    },
    {
        taskId = 5,
        name = "5 saat oyunda kal",
        description = "Görevi satın aldıktan sonra, 1 gün içinde toplam 5 saat oyunda kalmanız gerekiyor. Başarısız olursanız, yatırdığınız para kaybolacaktır.",
        reward = 70000,
        taskPrice = 35000,
        neededPlayTime = 300, -- DAKİKA
        image = "./images/Group14.png",
    },
    {
        taskId = 6,
        name = "6 saat oyunda kal",
        description = "Görevi satın aldıktan sonra, 1 gün içinde toplam 6 saat oyunda kalmanız gerekiyor. Başarısız olursanız, yatırdığınız para kaybolacaktır.",
        reward = 80000,
        taskPrice = 40000,
        neededPlayTime = 360, -- DAKİKA
        image = "./images/Group16.png",
    },
    {
        taskId = 7,
        name = "7 saat oyunda kal",
        description = "Görevi satın aldıktan sonra, 1 gün içinde toplam 7 saat oyunda kalmanız gerekiyor. Başarısız olursanız, yatırdığınız para kaybolacaktır.",
        reward = 90000,
        taskPrice = 45000,
        neededPlayTime = 420, -- DAKİKA
        image = "./images/Group17.png",
    },
    {
        taskId = 8,
        name = "8 saat oyunda kal",
        description = "Görevi satın aldıktan sonra, 1 gün içinde toplam 8 saat oyunda kalmanız gerekiyor. Başarısız olursanız, yatırdığınız para kaybolacaktır.",
        reward = 100000,
        taskPrice = 50000,
        neededPlayTime = 480, -- DAKİKA
        image = "./images/Group18.png",
    },
    {
        taskId = 9,
        name = "9 saat oyunda kal",
        description = "Görevi satın aldıktan sonra, 1 gün içinde toplam 9 saat oyunda kalmanız gerekiyor. Başarısız olursanız, yatırdığınız para kaybolacaktır.",
        reward = 150000,
        taskPrice = 75000,
        neededPlayTime = 540, -- DAKİKA
        image = "./images/Group19.png",
    },
    
}