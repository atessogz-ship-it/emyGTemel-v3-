local Translations = {
    error = {
        lockpick_fail = "Maymuncuk Başarısız",
        door_not_found = "Bir model karma almadınız, kapı şeffafsa, kapının çerçevesini hedeflediğinizden emin olun",
        same_entity = "Her iki kapı da aynı obje olamaz",
        door_registered = "Bu kapı zaten kayıtlı",
        door_identifier_exists = "Yapılandırmada bu tanımlayıcıya sahip bir kapı zaten var. (%s)",
    },
    success = {
        lockpick_success = "Maymuncuk başarılı"
    },
    general = {
        locked = "Kilitli",
        unlocked = "Açık",
        locked_button = "[E] - Kilitli",
        unlocked_button = "[E] - Açık",
        keymapping_description = "Kapı kilitleriyle etkileşim",
        keymapping_remotetriggerdoor = "Bir kapıyı uzaktan tetikleme",
        locked_menu = "Kilitli",
        pickable_menu = "Takılabilir",
        cantunlock_menu = 'Kilidi açamıyorum',
        hidelabel_menu = 'Kapı Etiketini Gizle',
        distance_menu = "Maks. Mesafe",
        item_authorisation_menu = "Öğe Yetkilendirme",
        citizenid_authorisation_menu = "CitizenID Yetkilendirmesi",
        gang_authorisation_menu = "Çete Yetkilendirmesi",
        job_authorisation_menu = "Meslek Yetkilendirmesi",
        doortype_title = "Kapı Tipi",
        doortype_door = "Tek Kapı",
        doortype_double = "Çift Kapı",
        doortype_sliding = "Tek Sürgülü kapı",
        doortype_doublesliding = "Çift Sürgülü kapı",
        doortype_garage = "Garaj",
        dooridentifier_title = "benzersiz tanımlayıcı",
        doorlabel_title = "Kapı Etiketi",
        configfile_title = "Yapılandırma Dosyası Adı",
        submit_text = "Gönderin",
        newdoor_menu_title = "Yeni bir kapı ekle",
        newdoor_command_description = "Kapı kilit sistemine yeni bir kapı ekleyin",
        doordebug_command_description = "Hata ayıklama modunu değiştir",
        warning = "Uyarı",
        created_by = "tarafından yapıldı",
        warn_no_permission_newdoor = "%{player} (%{license}) izinsiz yeni bir kapı eklemeye çalıştı (source: %{source})",
        warn_no_authorisation = "%{player} (%{license}) yetkisiz bir kapıyı açmaya çalıştı (Sent: %{doorID})",
        warn_wrong_doorid = "%{player} (%{license}) geçersiz kapıyı güncellemeye çalıştı (Sent: %{doorID})",
        warn_wrong_state = "%{player} (%{license}) geçersiz bir duruma güncelleme girişiminde bulunuldu (Sent: %{state})",
        warn_wrong_doorid_type = "%{player} (%{license}) uygun bir kapı id göndermedi (Sent: %{doorID})",
        warn_admin_privilege_used = "%{player} (%{license}) yönetici ayrıcalıklarını kullanarak bir kapı açtı."
    }
}

Lang = Locale:new({
    phrases = Translations,
    warnOnMissing = true
})