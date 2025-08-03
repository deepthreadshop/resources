ESX = exports["es_extended"]:getSharedObject()




CreateThread(function()
    for k,v in pairs(ESX.GetPlayers()) do
        local xPlayer = ESX.GetPlayerFromId(v)
        if Player(v).state.klamer_PlayerIsCuffed then
            Player(v).state.klamer_PlayerIsCuffed = false
        end
        if Player(v).state.klamer_HaveOpenedInventory then
            Player(v).state.klamer_HaveOpenedInventory = false
        end
        if Player(v).state.klamer_PlayerIsDragged then
            Player(v).state.klamer_PlayerIsDragged = false
        end
        if Player(v).state.klamer_PlayerDraggingSomeone then
            Player(v).state.klamer_PlayerDraggingSomeone = false
        end
    end
end)


RegisterNetEvent("klamer_rope:cuffPlayer", function(target, playerheading, coords, playerlocation)
    local player = source
    local xPlayer = ESX.GetPlayerFromId(player)
    local targetPed = GetPlayerPed(target)

    if not DoesEntityExist(targetPed) then
        TriggerClientEvent('klamer_notify_rope',"you can't rope")
        return
    end

    local targetCoords = GetEntityCoords(targetPed)
    local localCoords = GetEntityCoords(GetPlayerPed(player))
    local distance = #(targetCoords-localCoords)

    if distance > 3.0 then
        TriggerClientEvent('klamer_notify_rope', "you are too far away")
        return
    end

    if Player(player).state.klamer_PlayerIsCuffed then
        TriggerClientEvent('klamer_notify_rope', "You can't cuff while cuffed")
        return
    end

    if Player(target).state.klamer_PlayerIsCuffed then
        TriggerClientEvent('klamer_notify_rope', "This person is already ropeed")
        return
    end

    Player(target).state.klamer_PlayerIsCuffed = true

    if playerheading then
        TriggerClientEvent("klamer_rope:cuffMe", target, playerheading, coords, playerlocation)
        TriggerClientEvent("klamer_rope:cuffHim", player, true)
    else
        TriggerClientEvent("klamer_rope:cuffMe", target)
        TriggerClientEvent("klamer_rope:cuffHim", player, false)
    end

    TriggerClientEvent('klamer_notify_rope',"You ropeed ID: ["..target.."]")
    local xTarget = ESX.GetPlayerFromId(target)
    xTarget.showNotification("You have been ropeed by the ID: ["..player.."]")

    local targetLicense = string.gsub(GetPlayerIdentifier(player,1),"license:","")
end)

RegisterNetEvent("klamer_rope:uncuffPlayer", function(target, playerheading, coords, playerlocation)
    local player = source
    local xPlayer = ESX.GetPlayerFromId(player)

    if Player(player).state.klamer_PlayerIsCuffed then
        TriggerClientEvent('klamer_notify_rope',"You can't uncuff while ropeed.")
        return
    end

    if not Player(target).state.klamer_PlayerIsCuffed then
        TriggerClientEvent('klamer_notify_rope',"This person is not ropeed")
        return
    end

    Player(target).state.klamer_PlayerIsCuffed = false

    TriggerClientEvent("klamer_rope:uncuffMe", target, playerheading, coords, playerlocation)
    TriggerClientEvent("klamer_rope:uncuffHim", player)

    TriggerClientEvent('klamer_notify_rope',"you forged rope ID: ["..target.."]")
    local xTarget = ESX.GetPlayerFromId(target)
    xTarget.showNotification("you have been ropeed: ["..player.."]")

    local targetLicense = string.gsub(GetPlayerIdentifier(player,1),"license:","")
end)

RegisterNetEvent("klamer_rope:searchInventory", function(target)
    local player = source
    local xPlayer = ESX.GetPlayerFromId(player)
    local targetLicense = string.gsub(GetPlayerIdentifier(player,1),"license:","")
    if Player(player).state.klamer_PlayerIsCuffed then
        TriggerClientEvent('klamer_notify_rope',"You can't search while you're ropeed")
        return
    end

    local targetCoords = GetEntityCoords(GetPlayerPed(target))
    local localCoords = GetEntityCoords(GetPlayerPed(player))
    local distance = #(targetCoords-localCoords)

    if distance > 6.0 then
        TriggerClientEvent('klamer_notify_rope',"This person is too far away!")
        return
    end

    --if Player(target).state.klamer_HaveOpenedInventory then
    --    TriggerClientEvent('klamer_notify_rope',("Juz ktoś przeszukuje tą osobę")
    --    return
    --end

    Player(target).state.klamer_HaveOpenedInventory = true
    Player(source).state.klamer_IsPlayerSearchingInventory = target
    TriggerClientEvent("klamer_rope:getInventory", player, target)

    TriggerClientEvent('klamer_notify_rope',"You search ID: ["..target.."]")
    local xTarget = ESX.GetPlayerFromId(target)
    xTarget.showNotification("You have been searched by ID: ["..player.."]")
end)

RegisterNetEvent("klamer_rope:uncuffed", function()
    local player = source
    local xPlayer = ESX.GetPlayerFromId(player)

    if Player(player).state.klamer_PlayerIsCuffed then
        Player(player).state.klamer_PlayerIsCuffed = false
        return
    end
end)

RegisterNetEvent("klamer_rope:dragPlayer", function(target)
    local player = source
    local xPlayer = ESX.GetPlayerFromId(player)

    if not target then
        return
    end

    local targetCoords = GetEntityCoords(GetPlayerPed(target))
    if not targetCoords then
        return
    end
    local localCoords = GetEntityCoords(GetPlayerPed(player))
    local dist = #(targetCoords-localCoords)

    if dist > 10.0 then
        TriggerClientEvent('klamer_notify_rope',"You are too far away!")
    
        return
    end
    
    if Player(target).state.klamer_PlayerIsDragged then
        TriggerClientEvent('klamer_notify_rope',"The player is already being transferred!")
        return
    end

    Player(target).state.klamer_PlayerIsDragged = true
    Player(player).state.klamer_PlayerDraggingSomeone = true

    TriggerClientEvent("klamer_rope:dragMe", target, player)
end)

RegisterNetEvent("klamer_rope:unDragPlayer", function(target)
    local player = source
    local xPlayer = ESX.GetPlayerFromId(player)

    if not target then
        if Player(player).state.klamer_PlayerDraggingSomeone then
            Player(player).state.klamer_PlayerDraggingSomeone = false
        end
        return
    end

    local targetCoords = GetEntityCoords(GetPlayerPed(target))
    if not targetCoords then
        return
    end
    local localCoords = GetEntityCoords(GetPlayerPed(player))
    local dist = #(targetCoords-localCoords)

    if dist > 10.0 then
        TriggerClientEvent('klamer_notify_rope',"You are too far away!")
        return
    end
    
    if not Player(target).state.klamer_PlayerIsDragged then
        TriggerClientEvent('klamer_notify_rope',"The player is not transferred")
        return
    end

    Player(target).state.klamer_PlayerIsDragged = false
    Player(player).state.klamer_PlayerDraggingSomeone = false

    TriggerClientEvent("klamer_rope:unDrag", target)
end)

RegisterNetEvent("klamer_rope:closeInventory", function()
    local player = source
    local xPlayer = ESX.GetPlayerFromId(player)

    if not Player(player).state.klamer_IsPlayerSearchingInventory then
        return
    end

    if Player(player).state.klamer_IsPlayerSearchingInventory ~= 0 then
        local target = Player(player).state.klamer_IsPlayerSearchingInventory
        Player(target).state.klamer_HaveOpenedInventory = false
        Player(player).state.klamer_IsPlayerSearchingInventory = 0
    end
end)

RegisterNetEvent("klamer_rope:setPedIntoVehicle", function(target,vehicle,seat)
    local player = source
    local xPlayer = ESX.GetPlayerFromId(player)
    local coords = GetEntityCoords(GetPlayerPed(player))

    local targetPed = GetPlayerPed(target)
    local targetCoords = GetEntityCoords(targetPed)

    local dist = #(coords - targetCoords)

    if dist > 10.0 then
        TriggerClientEvent('klamer_notify_rope',"The player is too far away")
    
        return
    end

    TriggerClientEvent("klamer_rope:setMeInVehicle",target,vehicle,seat)
end)

RegisterNetEvent("klamer_rope:lockpickDelete", function()
    local player = source
    local xPlayer = ESX.GetPlayerFromId(player)
    local item = xPlayer.getInventoryItem(Config.req_items['lockpick'])
    if item.count > 0 then
        TriggerClientEvent('klamer_notify_rope',"You broke the lockpick")
        xPlayer.removeInventoryItem(Config.req_items['lockpick'],1)
    end
end)

RegisterNetEvent("klamer_rope:getPedFromVehicle", function(target)
    local player = source
    local xPlayer = ESX.GetPlayerFromId(player)
    local coords = GetEntityCoords(GetPlayerPed(player))

    local targetPed = GetPlayerPed(target)
    local targetCoords = GetEntityCoords(targetPed)

    local dist = #(coords - targetCoords)

    if dist > 10.0 then
        TriggerClientEvent('klamer_notify_rope',"The player is too far away")
        return
    end

    TriggerClientEvent("klamer_rope:leaveVehicle",target)
end)
