local Translations = {
        afk = {
            will_kick = 'AFK durumundasınız ve ',
            time_seconds = ' saniye içinde atılacaksınız!',
            time_minutes = ' dakika içinde atılacaksınız!',
            kick_message = 'AFK olduğunuz için atıldınız'
        },
        wash = {
            in_progress = "Araç yıkanıyor...",
            wash_vehicle = "[E] Aracı Yıka",
            wash_vehicle_target = "Aracı Yıka",
            dirty = "Araç kirli değil",
            cancel = "Yıkama iptal edildi..."
        },
        consumables = {
            eat_progress = "Yemek yeniliyor...",
            drink_progress = "İçiliyor...",
            liqour_progress = "Likör içiliyor...",
            coke_progress = "Hızlıca burun çekiliyor...",
            crack_progress = "Crack içiliyor...",
            ecstasy_progress = "Hap yutuluyor",
            healing_progress = "İyileştiriliyor",
            meth_progress = "Ass Meth içiliyor",
            joint_progress = "Joint yakılıyor...",
            use_parachute_progress = "Paraşüt takılıyor...",
            pack_parachute_progress = "Paraşüt paketleniyor...",
            no_parachute = "Paraşütün yok!",
            armor_full = "Zaten yeterince zırhın var!",
            armor_empty = "Zırh giymiyorsun...",
            armor_progress = "Vücut zırhı giyiliyor...",
            heavy_armor_progress = "Vücut zırhı giyiliyor...",
            remove_armor_progress = "Vücut zırhı çıkarılıyor...",
            canceled = "İptal edildi..."
        },
        cruise = {
            unavailable = "Cruise kontrol kullanılamaz",
            activated = "Cruise kontrol etkinleştirildi",
            deactivated = "Cruise kontrol devre dışı bırakıldı"
        },
        editor = {
            started = "Kayda başlandı!",
            save = "Kayıt kaydedildi!",
            delete = "Kayıt silindi!",
            editor = "Görüşürüz timsah!"
        },
        firework = {
            place_progress = "Havai fişek yerleştiriliyor...",
            canceled = "İptal edildi...",
            time_left = "Havai fişek fırlatma ~r~"
        },
        seatbelt = {
            use_harness_progress = "Yarış Kemerini Takma",
            remove_harness_progress = "Yarış Kemerini Çıkarma",
            no_car = "Araba içinde değilsin."
        },
        teleport = {
            teleport_default = 'Asansörü Kullan'
        },
        pushcar = {
            stop_push = "[E] İtmeyi Durdur"
        }
    }
    

Lang = Lang or Locale:new({
    phrases = Translations,
    warnOnMissing = true
})