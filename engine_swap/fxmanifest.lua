fx_version 'cerulean'
game 'gta5'

description 'Swap silników — ox_target, ESX, ox_inventory'
author 'karthuss'

shared_script '@es_extended/imports.lua'

client_script 'client.lua'
server_script 'server.lua'

dependencies {
    'ox_target',
    'ox_inventory',
    'es_extended'
}
