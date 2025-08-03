fx_version 'cerulean'
game 'gta5'

description 'Crafting Table System - wooden_table'

shared_script 'config.lua'

client_scripts {
    '@ox_lib/init.lua',
    'client.lua'
}

server_scripts {
    '@ox_lib/init.lua',
    'server.lua'
}

dependencies {
    'ox_inventory',
    'ox_target',
    'ox_lib'
}
