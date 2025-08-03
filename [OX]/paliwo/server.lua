ESX = exports['es_extended']:getSharedObject()

RegisterServerEvent('simplefuel:refuel')
AddEventHandler('simplefuel:refuel', function()
    local xPlayer = ESX.GetPlayerFromId(source)
    local price = 50

    if xPlayer.getMoney() >= price then
        xPlayer.removeMoney(price)
        TriggerClientEvent('simplefuel:setFuel', source)
    else
        TriggerClientEvent('esx:showNotification', source, '❌ Nie masz wystarczająco gotówki!')
    end
end)
