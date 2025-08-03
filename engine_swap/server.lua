ESX.RegisterServerCallback('engine_swap:getEngineItem', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local inventory = exports.ox_inventory:GetInventory(source)

    for _, item in pairs(inventory.items or {}) do
        if item.name == 'engine1' and item.metadata and item.metadata.model then
            exports.ox_inventory:RemoveItem(source, 'engine1', 1, item.slot)
            cb(true, item.metadata.model)
            return
        end
    end

    cb(false)
end)

RegisterServerEvent('engine_swap:giveEngineItem', function(model)
    local xPlayer = ESX.GetPlayerFromId(source)
    exports.ox_inventory:AddItem(source, 'engine1', 1, { model = model })
end)
