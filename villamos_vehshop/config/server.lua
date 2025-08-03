Config.fivemanageAPI = "" -- https://fivemanage.com/
Config.imgbbAPI = "c1b2c32ab9f5252dba7b568422b68e96" -- https://api.imgbb.com/
Config.LogWebhook = ""

Config.UnknowImage = "http://clipart-library.com/images/8TGb9bdzc.png"

Config.AdminGroups = {'owner','admin'}

Config.SharedJobVehicles = false

Config.Notify = function(src, msg)
    TriggerClientEvent("esx:showNotification", src, msg)
end 
