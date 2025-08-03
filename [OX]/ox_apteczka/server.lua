ESX = exports['es_extended']:getSharedObject()

RegisterServerEvent('esx_medikit:useMedikitOnPlayer')
AddEventHandler('esx_medikit:useMedikitOnPlayer', function(targetId)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local targetPlayer = ESX.GetPlayerFromId(targetId)

    if not xPlayer or not targetPlayer then return end

    local item = xPlayer.getInventoryItem('apteczka')

    if item and item.count > 0 then
        xPlayer.removeInventoryItem('apteczka', 1)

        SetTimeout(10, function()
            TriggerClientEvent('esx_medikit:revivePartial', targetId)
        end)
    end
end)
