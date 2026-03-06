-- Add translations by MC
local Translations = {
    headers = {
        ['bsm'] = 'Patron Menüsü - ',
    },
    body = {
        ['manage'] = 'Çalışanları Yönet',
        ['managed'] = 'Çalışan Listeni Kontrol Et',
        ['hire'] = 'Çalışanları İşe Al',
        ['hired'] = 'Yakındaki Vatandaşları İşe Al',
        ['storage'] = 'Depo Erişimi',
        ['storaged'] = 'Depoyu Aç',
        ['outfits'] = 'Kıyafetler',
        ['outfitsd'] = 'Kaydedilen Kıyafetleri Gör',
        ['money'] = 'Para Yönetimi',
        ['moneyd'] = 'Şirket Bakiyeni Kontrol Et',
        ['mempl'] = 'Çalışanları Yönet - ',
        ['mngpl'] = 'Yönet ',
        ['grade'] = 'Derece: ',
        ['fireemp'] = 'Çalışanı Kov',
        ['hireemp'] = 'Çalışanları İşe Al - ',
        ['cid'] = 'Vatandaş Kimliği: ',
        ['balance'] = 'Bakiye: $',
        ['deposit'] = 'Para Yatır',
        ['depositd'] = 'Hesaba Para Yatır',
        ['withdraw'] = 'Para Çek',
        ['withdrawd'] = 'Hesaptan Para Çek',
        ['depositm'] = 'Para Yatır <br> Mevcut Bakiye: $',
        ['withdrawm'] = 'Para Çek <br> Mevcut Bakiye: $',
        ['submit'] = 'Onayla',
        ['amount'] = 'Miktar',
        ['return'] = 'Geri Dön',
        ['exit'] = 'Geri Dön',
    },
    drawtext = {
        ['label'] = '[E] İş Yönetimini Aç',
    },
    target = {
        ['label'] = 'Patron Menüsü',
    },
    headersgang = {
        ['bsm'] = 'Çete Yönetimi - ',
    },
    bodygang = {
        ['manage'] = 'Çete Üyelerini Yönet',
        ['managed'] = 'Çete Üyelerini İşe Al veya Kov',
        ['hire'] = 'Üyeleri İşe Al',
        ['hired'] = 'Çete Üyelerini İşe Al',
        ['storage'] = 'Depo Erişimi',
        ['storaged'] = 'Çete Deposu Aç',
        ['outfits'] = 'Kıyafetler',
        ['outfitsd'] = 'Kıyafet Değiştir',
        ['money'] = 'Para Yönetimi',
        ['moneyd'] = 'Çete Bakiyeni Kontrol Et',
        ['mempl'] = 'Çete Üyelerini Yönet - ',
        ['mngpl'] = 'Yönet ',
        ['grade'] = 'Derece: ',
        ['fireemp'] = 'Kov',
        ['hireemp'] = 'Çete Üyelerini İşe Al - ',
        ['cid'] = 'Vatandaş Kimliği: ',
        ['balance'] = 'Bakiye: $',
        ['deposit'] = 'Para Yatır',
        ['depositd'] = 'Hesaba Para Yatır',
        ['withdraw'] = 'Para Çek',
        ['withdrawd'] = 'Hesaptan Para Çek',
        ['depositm'] = 'Para Yatır <br> Mevcut Bakiye: $',
        ['withdrawm'] = 'Para Çek <br> Mevcut Bakiye: $',
        ['submit'] = 'Onayla',
        ['amount'] = 'Miktar',
        ['return'] = 'Geri Dön',
        ['exit'] = 'Çık',
    },
    drawtextgang = {
        ['label'] = '[E] Çete Yönetimini Aç',
    },
    targetgang = {
        ['label'] = 'Çete Menüsü',
    }
    
}

Lang = Lang or Locale:new({
    phrases = Translations,
    warnOnMissing = true
})
