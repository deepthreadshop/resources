fx_version 'cerulean'
game 'gta5'

description 'ESX Medikit Use via ox_target'
author 'TwojaNazwa'
version '1.0.0'

shared_script '@es_extended/imports.lua'
shared_script '@ox_lib/init.lua'


client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

dependencies {
    'ox_target',
    'es_extended'
}
