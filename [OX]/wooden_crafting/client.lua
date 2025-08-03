local placing = false
local object = nil
local heading = 0

print('[wooden_crafting] client.lua załadowany!')

local function notify(text)
    lib.notify({title = 'Wooden Crafting', description = text, type = 'inform'})
end

local function addTargetToObject(obj, netId)
    exports.ox_target:addLocalEntity(obj, {
        {
            name = 'wooden_table_craft',
            icon = 'fas fa-flask',
            label = 'Przepal',
            onSelect = function()
                TriggerEvent('wooden_table:doCraft', netId)
            end
        },
        {
            name = 'wooden_table_pickup',
            icon = 'fas fa-box',
            label = 'Zabierz',
            onSelect = function()
                TriggerServerEvent('wooden_table:pickupTable', netId)
            end
        }
    })
end

RegisterNetEvent('wooden_table:place', function()
    if placing then return end
    placing = true

    local model = Config.TableModel
    lib.requestModel(model)

    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)

    object = CreateObject(model, coords.x, coords.y, coords.z - 1.0, true, true, true)
    SetEntityAlpha(object, 150, false)
    SetEntityCollision(object, false, false)
    FreezeEntityPosition(object, true)

    CreateThread(function()
        while placing do
            Wait(0)

            local forwardPos = GetOffsetFromEntityInWorldCoords(playerPed, 0.0, 2.0, 0.0)
            SetEntityCoords(object, forwardPos.x, forwardPos.y, forwardPos.z - 1.0, false, false, false, false)
            SetEntityHeading(object, heading)

            -- Q (rotate left)
            if IsControlPressed(0, 44) then
                heading = heading - 2
            end

            -- E (rotate right)
            if IsControlPressed(0, 38) then
                heading = heading + 2
            end

            -- Enter (confirm placement)
            if IsControlJustPressed(0, 191) then
                placing = false

                SetEntityAlpha(object, 255, false)
                SetEntityCollision(object, true, true)
                FreezeEntityPosition(object, true)

                local netId = NetworkGetNetworkIdFromEntity(object)
                SetNetworkIdCanMigrate(netId, false)
                SetEntityAsMissionEntity(object, true, true)

                addTargetToObject(object, netId)
                notify('Stół postawiony!')

                TriggerServerEvent('wooden_table:register', netId, GetEntityCoords(object), GetEntityHeading(object))
            end
        end
    end)
end)

RegisterNetEvent('wooden_table:removeObject', function(netId)
    local obj = NetworkGetEntityFromNetworkId(netId)
    if DoesEntityExist(obj) then
        DeleteEntity(obj)
        notify('Stół został zabrany.')
    end
end)

RegisterNetEvent('wooden_table:doCraft', function(netId)
    local crafts = lib.callback.await('wooden_table:getCrafts', false)

    local hasMaterials = false

    for _, craft in pairs(crafts) do
        if exports.ox_inventory:Search('count', craft.input) >= 1 then
            hasMaterials = true

            lib.progressBar({
                duration = Config.CraftingTime,
                label = 'Przepalanie...',
                useWhileDead = false,
                canCancel = false,
                disable = {
                    move = true,
                    car = true,
                    combat = true
                }
            })

            TriggerServerEvent('wooden_table:craftItem', craft.input, craft.output, craft.amount)
            break
        end
    end

    if not hasMaterials then
        notify('Nie masz nic do przepalenia.')
    end
end)


local spawnedTables = {}

RegisterNetEvent('wooden_table:register', function(netId, coords, heading)
    -- zapamiętujemy wszystkie stoły, żeby potem móc je usunąć
    local entity = NetworkGetEntityFromNetworkId(netId)
    if DoesEntityExist(entity) then
        table.insert(spawnedTables, entity)
        addTargetToObject(entity, netId)
    end
end)

RegisterNetEvent('wooden_table:removeAllObjects', function()
    for _, entity in pairs(spawnedTables) do
        if DoesEntityExist(entity) then
            DeleteEntity(entity)
        end
    end
    spawnedTables = {}
end)


RegisterCommand('usunstoly', function()
    for _, entity in pairs(spawnedTables) do
        if DoesEntityExist(entity) then
            DeleteEntity(entity)
        end
    end
    spawnedTables = {}
    print('Usunięto wszystkie stoły.')
end)


RegisterCommand('usunstoly', function()
    local modelHash = GetHashKey(Config.TableModel or 'prop_wooden_table') -- dopasuj model
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local radius = 50.0

    local handle, object = FindFirstObject()
    local found = false
    repeat
        if DoesEntityExist(object) then
            local objCoords = GetEntityCoords(object)
            if GetEntityModel(object) == modelHash and #(playerCoords - objCoords) < radius then
                SetEntityAsMissionEntity(object, true, true)
                DeleteObject(object)
                found = true
            end
        end
        success, object = FindNextObject(handle)
    until not success
    EndFindObject(handle)

    if found then
        lib.notify({
            title = 'Usunięto stoły',
            description = 'Wszystkie stoły w okolicy zostały usunięte.',
            type = 'success'
        })
    else
        lib.notify({
            title = 'Brak stołów',
            description = 'Nie znaleziono stołów do usunięcia.',
            type = 'error'
        })
    end
end)