lib.callback.register('wooden_table:getCrafts', function()
    return Config.Crafts
end)


AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        TriggerClientEvent('wooden_table:removeAllObjects', -1)
    end
end)


RegisterServerEvent('wooden_table:register', function(netId, coords, heading)
    local src = source

    -- Dodaj target po stronie serwera
    TriggerClientEvent('ox_target:addEntity', -1, netId, {
        {
            name = 'wooden_table_craft',
            icon = 'fas fa-flask',
            label = 'Przepal',
            onSelect = function()
                TriggerClientEvent('wooden_table:doCraft', src, netId)
            end
        },
        {
            name = 'wooden_table_pickup',
            icon = 'fas fa-box',
            label = 'Zabierz',
            onSelect = function()
                TriggerClientEvent('wooden_table:removeObject', -1, netId)
                exports.ox_inventory:AddItem(src, 'wooden_table', 1)
            end
        }
    })

    -- Usuń przedmiot z ekwipunku gracza
    exports.ox_inventory:RemoveItem(src, 'wooden_table', 1)
end)

RegisterServerEvent('wooden_table:craftItem', function(input, output, amount)
    local src = source
    local xPlayer = src

    exports.ox_inventory:RemoveItem(xPlayer, input, 1)
    exports.ox_inventory:AddItem(xPlayer, output, amount or 1)
end)


lib.callback.register('wooden_table:getCrafts', function()
    return Config.Crafts
end)

RegisterServerEvent('wooden_table:register', function(netId, coords, heading)
    local src = source

    -- Usuń przedmiot z ekwipunku gracza (po postawieniu stołu)
    exports.ox_inventory:RemoveItem(src, 'wooden_table', 1)
end)

RegisterServerEvent('wooden_table:pickupTable', function(netId)
    local src = source
    -- Usuń obiekt na wszystkich klientach
    TriggerClientEvent('wooden_table:removeObject', -1, netId)
    -- Dodaj stół z powrotem do ekwipunku
    exports.ox_inventory:AddItem(src, 'wooden_table', 1)
end)

RegisterServerEvent('wooden_table:craftItem', function(input, output, amount)
    local src = source

    -- Sprawdzenie czy gracz ma przedmiot i crafting
    if exports.ox_inventory:Search(src, 'count', input) >= 1 then
        exports.ox_inventory:RemoveItem(src, input, 1)
        exports.ox_inventory:AddItem(src, output, amount or 1)
    end
end)