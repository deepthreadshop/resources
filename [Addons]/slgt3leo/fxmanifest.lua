fx_version 'cerulean'
game 'gta5'

author 'Northern Modifications'
version '1.0'

files {
    'data/*.meta',
    'data/audioconfig/gallardov10_game.dat151.rel',
	'data/audioconfig/gallardov10_sounds.dat54.rel',
	'data/sfx/dlc_gallardov10/gallardov10.awc',
	'data/sfx/dlc_gallardov10/gallardov10_npc.awc'
}

data_file 'HANDLING_FILE'           'data/handling.meta'
data_file 'AUDIO_GAMEDATA'          'data/audioconfig/gallardov10_game.dat'
data_file 'AUDIO_SOUNDDATA'         'data/audioconfig/gallardov10_sounds.dat'
data_file 'AUDIO_WAVEPACK'          'data/sfx/dlc_gallardov10'
data_file 'VEHICLE_METADATA_FILE'   'data/vehicles.meta'
data_file 'CARCOLS_FILE'            'data/carcols.meta'
data_file 'VEHICLE_VARIATION_FILE'  'data/carvariations.meta'
client_script 'vehicle_names.lua'