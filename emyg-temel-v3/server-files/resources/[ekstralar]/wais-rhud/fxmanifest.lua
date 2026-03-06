fx_version 'bodacious'
lua54 'yes'
game 'gta5'

--[[ Resource Information ]]--

Author 'Ayazwai#3900'
version '1.0.2'
scriptname 'wais-rhud'

--[[ Resource Information ]]--

client_scripts {
    'config.lua',
    'belt.lua',
    'client.lua',
}

server_scripts {
    'config.lua',
    'server.lua',
}

escrow_ignore {
    'config.lua',
    'client.lua',
    'server.lua',
    'belt.lua',
}

ui_page "html/dist/index.html"
files {
    'html/dist/*.js',
    'html/dist/index.html',

    'html/public/*.png',
    'html/public/*.json',
    'html/public/css/*.*',
    'html/public/images/*.*',
}

dependency '/assetpacks'