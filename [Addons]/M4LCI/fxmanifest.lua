fx_version 'cerulean'
game 'gta5'
 
files {
    'vehicles.meta',
    'carvariations.meta',
    'carcols.meta',
    'handling.meta',
    'vehiclelayouts.meta',
	"audioconfig/*.dat151.rel",
	"audioconfig/*.dat54.rel",
	"audioconfig/*.dat10.rel",
	"sfx/**/*.awc"
}

data_file 'HANDLING_FILE' 'handling.meta'
data_file 'VEHICLE_METADATA_FILE' 'vehicles.meta'
data_file 'CARCOLS_FILE' 'carcols.meta'
data_file 'VEHICLE_VARIATION_FILE' 'carvariations.meta'
data_file 'VEHICLE_LAYOUTS_FILE' 'vehiclelayouts.meta'

client_script 'names.lua'

data_file "AUDIO_SYNTHDATA" "audioconfig/lg18bmwm4_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/lg18bmwm4_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/lg18bmwm4_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_lg18bmwm4"