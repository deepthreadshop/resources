fx_version 'cerulean'
game 'gta5'

description 'NPC Surrender and Robbery System for ESX with ox_target'
author 'ChatGPT'

shared_script '@es_extended/imports.lua'

client_script 'client.lua'
server_script 'server.lua'

dependencies {
    'ox_target',
    'es_extended'
}
