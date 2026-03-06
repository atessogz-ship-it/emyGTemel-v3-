local Translations = {
    error = {
        not_online                  = 'Oyuncu çevrimiçi değil',
        wrong_format                = 'Yanlış format',
        missing_args                = 'Tüm argümanlar girilmedi (x, y, z)',
        missing_args2               = 'Tüm argümanlar doldurulmalıdır!',
        no_access                   = 'Bu komut için erişiminiz yok',
        company_too_poor            = 'İşvereniniz iflas etmiş',
        item_not_exist              = 'Öğe mevcut değil',
        too_heavy                   = 'Envanter çok dolu',
        location_not_exist          = 'Konum mevcut değil',
        duplicate_license           = '[QBCORE] - Çift Rockstar Lisansı Bulundu',
        no_valid_license            = '[QBCORE] - Geçerli Rockstar Lisansı Bulunamadı',
        not_whitelisted             = '[QBCORE] - Bu sunucu için beyaz listede değilsiniz',
        server_already_open         = 'Sunucu zaten açık',
        server_already_closed       = 'Sunucu zaten kapalı',
        no_permission               = 'Bu işlem için yetkiniz yok',
        no_waypoint                 = 'Belirtilen bir yol noktası yok.',
        tp_error                    = 'Işınlanma sırasında hata oluştu.',
        connecting_database_error   = '[QBCORE] - Sunucuya bağlanırken veritabanı hatası oluştu. (SQL sunucusu açık mı?)',
        connecting_database_timeout = '[QBCORE] - Veritabanı bağlantısı zaman aşımına uğradı. (SQL sunucusu açık mı?)',
    },
    success = {
        server_opened = 'Sunucu açıldı',
        server_closed = 'Sunucu kapandı',
        teleported_waypoint = 'Belirtilen yol noktasına ışınlandınız.',
    },
    info = {
        received_paycheck = 'Maaşınızı aldınız: $%{value}',
        job_info = 'İş: %{value} | Derece: %{value2} | Görev: %{value3}',
        gang_info = 'Çete: %{value} | Derece: %{value2}',
        on_duty = 'Görevdesiniz!',
        off_duty = 'Görevden ayrıldınız!',
        checking_ban = 'Merhaba %s. Yasaklı olup olmadığınızı kontrol ediyoruz.',
        join_server = 'Hoş geldiniz %s, {Server Name} sunucusuna.',
        checking_whitelisted = 'Merhaba %s. İzin durumunuzu kontrol ediyoruz.',
        exploit_banned = 'Hile yaptığınız için yasaklandınız. Daha fazla bilgi için Discord’umuzu kontrol edin: %{discord}',
        exploit_dropped = 'Hile nedeniyle atıldınız',
    },
    
    command = {
        tp = {
            help = 'TP To Player or Coords (Admin Only)',
            params = {
                x = { name = 'id/x', help = 'ID of player or X position' },
                y = { name = 'y', help = 'Y position' },
                z = { name = 'z', help = 'Z position' },
            },
        },
        tpm = { help = 'TP To Marker (Admin Only)' },
        togglepvp = { help = 'Toggle PVP on the server (Admin Only)' },
        addpermission = {
            help = 'Give Player Permissions (God Only)',
            params = {
                id = { name = 'id', help = 'ID of player' },
                permission = { name = 'permission', help = 'Permission level' },
            },
        },
        removepermission = {
            help = 'Remove Player Permissions (God Only)',
            params = {
                id = { name = 'id', help = 'ID of player' },
                permission = { name = 'permission', help = 'Permission level' },
            },
        },
        openserver = { help = 'Open the server for everyone (Admin Only)' },
        closeserver = {
            help = 'Close the server for people without permissions (Admin Only)',
            params = {
                reason = { name = 'reason', help = 'Reason for closing (optional)' },
            },
        },
        car = {
            help = 'Spawn Vehicle (Admin Only)',
            params = {
                model = { name = 'model', help = 'Model name of the vehicle' },
            },
        },
        dv = { help = 'Delete Vehicle (Admin Only)' },
        dvall = { help = 'Delete All Vehicles (Admin Only)' },
        dvp = { help = 'Delete All Peds (Admin Only)' },
        dvo = { help = 'Delete All Objects (Admin Only)' },
        givemoney = {
            help = 'Give A Player Money (Admin Only)',
            params = {
                id = { name = 'id', help = 'Player ID' },
                moneytype = { name = 'moneytype', help = 'Type of money (cash, bank, crypto)' },
                amount = { name = 'amount', help = 'Amount of money' },
            },
        },
        setmoney = {
            help = 'Set Players Money Amount (Admin Only)',
            params = {
                id = { name = 'id', help = 'Player ID' },
                moneytype = { name = 'moneytype', help = 'Type of money (cash, bank, crypto)' },
                amount = { name = 'amount', help = 'Amount of money' },
            },
        },
        job = { help = 'Check Your Job' },
        setjob = {
            help = 'Set A Players Job (Admin Only)',
            params = {
                id = { name = 'id', help = 'Player ID' },
                job = { name = 'job', help = 'Job name' },
                grade = { name = 'grade', help = 'Job grade' },
            },
        },
        gang = { help = 'Check Your Gang' },
        setgang = {
            help = 'Set A Players Gang (Admin Only)',
            params = {
                id = { name = 'id', help = 'Player ID' },
                gang = { name = 'gang', help = 'Gang name' },
                grade = { name = 'grade', help = 'Gang grade' },
            },
        },
        ooc = { help = 'OOC Chat Message' },
        me = {
            help = 'Show local message',
            params = {
                message = { name = 'message', help = 'Message to send' }
            },
        },
    },
}

Lang = Lang or Locale:new({
    phrases = Translations,
    warnOnMissing = true
})
