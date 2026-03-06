local Translations = {
        error = {
            ["missing_something"] = "Görünüşe göre bir şey eksik...",
            ["not_enough_police"] = "Yeterli Polis yok...",
            ["door_open"] = "Kapı zaten açık...",
            ["cancelled"] = "İşlem iptal edildi...",
            ["didnt_work"] = "İşe yaramadı...",
            ["emty_box"] = "Kutu boş...",
            ["injail"] = "%{Time} ay boyunca hapistesiniz...",
            ["item_missing"] = "Bir eşyanız eksik...",
            ["escaped"] = "Kaçtınız... Buradan hemen gidin!",
            ["do_some_work"] = "Cezanızın azaltılması için biraz iş yapın, mevcut iş: %{currentjob}",
            ["security_activated"] = "En yüksek güvenlik seviyesi aktif, hücre bloklarında kalın!"
        },
        success = {
            ["found_phone"] = "Bir telefon buldunuz...",
            ["time_cut"] = "Cezanızdan biraz zaman kazandınız.",
            ["free_"] = "Özgürsünüz! Keyfini çıkarın! :)",
            ["timesup"] = "Süreniz doldu! Ziyaretçi merkezinde kendinizi kontrol edin"
        },
        info = {
            ["timeleft"] = "Hala... %{JAILTIME} ay kalmanız gerekiyor",
            ["lost_job"] = "İşsizsiniz",
            ["job_interaction"] = "[E] Elektrik İşleri",
            ["job_interaction_target"] = "%{job} İşini Yap",
            ["received_property"] = "Mülkünüzü geri aldınız...",
            ["seized_property"] = "Mülkünüze el konuldu, süreniz dolduğunda her şeyi geri alacaksınız...",
            ["cells_blip"] = "Hücreler",
            ["freedom_blip"] = "Cezaevi Ön Masası",
            ["canteen_blip"] = "Kantin",
            ["work_blip"] = "Cezaevi İşi",
            ["target_freedom_option"] = "Zamanı Kontrol Et",
            ["target_canteen_option"] = "Yemek Al",
            ["police_alert_title"] = "Yeni Çağrı",
            ["police_alert_description"] = "Cezaevi Kaçışı",
            ["connecting_device"] = "Cihaz Bağlanıyor",
            ["working_electricity"] = "Kablolar Bağlanıyor"
        }
    }

Lang = Lang or Locale:new({
    phrases = Translations,
    warnOnMissing = true
})
