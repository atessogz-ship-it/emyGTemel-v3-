Config = {}
Config.locale = 'en'

Config.vehicleList = {
    { name = "Tekne", model = "jetmax", price = 5000, needLicense = false},
}

Config.locations = {
    {
        id = 1,
        spawnPed = vector4(-1519.13, -1271.94, 3.46, 185.82),
        spawns = {
            vector4(-1546.83, -1314.56, 0.19, 118.35),
        }
    },
}
Config.translations = {
    en = {
        rent = 'Araç Kirala',
        back = 'Aracı iade et (Kiralama ücretinin %50sini geri al)',
        success_back = 'Aracı iade ettiniz ve $ geri aldınız',
        info_back = 'Aracı iade etmeyi unutmayın, araç fiyatının %50\'sini geri alırsınız.',
        error_no_license = 'Bu aracı kiralayabilmek için gerekli lisansa sahip değilsiniz',
        error_no_money = 'Yeterli paranız yok.',
        error_no_papers = 'Belgeleri olmayan bir aracı alamam.',
        error_not_a_rent = 'Bu kiralanmış bir araç değil.',
        error_to_far = 'Yakınlarda kiralanmış bir araç göremiyorum, lütfen araçların yakında olduğundan emin olun',
        error_all_emplacement_used = 'Tüm doğma noktaları kullanılıyor',
    },
    fr = {
        rent = 'Louer un véhicule',
        back = 'Rendre le véhicule (Récupérer 50% du prix de la location)',
        success_back = 'Vous avez rendu le véhicule, et vous avez récupéré $',
        info_back = 'Pensez à rendre ce véhicule pour récupérer 50% du prix du véhicule.',
        error_no_license = 'Vous n\'avez pas la license nécéssaire pour pouvoir louer ce véhicule',
        error_no_money = 'Vous n\'avez pas assez d\'argent.',
        error_no_papers = 'Je ne peux pas prendre un véhicule sans ses papiers.',
        error_not_a_rent = 'Ce n\'est pas un véhicule loué.',
        error_to_far = 'Je ne vois aucun véhicule loué, assurez-vous qu\'il se trouve à proximité',
        error_all_emplacement_used = 'Tous les emplacements de spawn sont en cours d\'utilisation',
    }

    -- add more languages
}