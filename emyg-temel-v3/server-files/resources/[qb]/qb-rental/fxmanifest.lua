fx_version 'cerulean'
games { 'gta5' }

version '1.0.0'

client_scripts {
  'config.lua',
  'client/client.lua',
}

server_scripts {
  'config.lua',
  'server/server.lua',
}
server_scripts { '@mysql-async/lib/MySQL.lua' }server_scripts { '@mysql-async/lib/MySQL.lua' }