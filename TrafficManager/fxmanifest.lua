fx_version "adamant"
games { "gta5" }

file "NativeUI.dll"

client_script "Client.net.dll"
server_script "Server.net.dll"

-- [[ *** CONFIGURATION *** ]]

-- Speed to use in speed zones (MPH / KPH)
speed_type "MPH"

-- Default keymapping. This can still be changed in Settings -> Keybindings -> FiveM.
default_menu_button "F5"

-- Whether speed zones can be created. (true / false)
use_speed_zones "true"

-- Whether secure zones can be created. (true / false)
use_secure_zones "true"

-- Whether traffic nodes can be edited. (true / false)
edit_traffic_nodes "true"

-- Add or remove jobs here.
job "police"
job "offpolice"
job "admin"
job "moderator"
job "fire"
job "offfire"
job "security"
job "ambulance"
job "offambulance"