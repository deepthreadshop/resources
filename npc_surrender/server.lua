local robbedPeds = {}

RegisterServerEvent("npc_surrender:rewardPlayer")
AddEventHandler("npc_surrender:rewardPlayer", function(netId)
    local src = source
    local ped = NetworkGetEntityFromNetworkId(netId)

    if robbedPeds[netId] then
        TriggerClientEvent("esx:showNotification", src, "~r~Tego NPC już obrabowałeś.")
        return
    end

    robbedPeds[netId] = true

    local money = math.random(10, 2000)
    local chance = math.random(1, 100)
    local xPlayer = ESX.GetPlayerFromId(src)

    xPlayer.addAccountMoney('money', money)
    TriggerClientEvent("esx:showNotification", src, "~g~Zabrałeś NPC: $" .. money)

    if chance <= 10 then
        xPlayer.addInventoryItem('knife', 1)
        TriggerClientEvent("esx:showNotification", src, "~r~Znalazłeś nóż przy NPC!")
    elseif chance <= 15 then
        xPlayer.addInventoryItem('weapon_pistol', 1)
        TriggerClientEvent("esx:showNotification", src, "~r~Znalazłeś pistolet przy NPC!")
    end
end)
