fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Kakarot'
description 'EmyG/Syntax Bunun Ayarları İle Oynadı...'
version '1.2.0'

ui_page 'html/index.html'

shared_scripts {
    'config.lua', -- Paylaşılan config dosyası
    '@qb-core/shared/locale.lua', -- QBCore tarafından paylaşılan dil dosyası
    'locales/en.lua', -- İngilizce dil dosyası
    'locales/*.lua' -- Diğer dil dosyaları
}

client_scripts {
    'client/main.lua', -- Ana istemci tarafı işlem dosyası
    'client/clothing.lua', -- Kıyafet işlem dosyası
    'client/trunk.lua', -- Bagaj işlem dosyası
    'client/stretcher.lua', -- Sedye işlem dosyası
    'client/blips.lua' -- Blip işlem dosyası
}

server_scripts {
    'server/trunk.lua', -- Sunucu tarafı bagaj işlem dosyası
    'server/stretcher.lua' -- Sunucu tarafı sedye işlem dosyası
}

files {
    'html/index.html', -- UI sayfası
    'html/css/main.css', -- UI için CSS dosyası
    'html/js/main.js', -- UI için ana JavaScript dosyası
    'html/js/RadialMenu.js', -- UI için radial menü JavaScript dosyası
}
