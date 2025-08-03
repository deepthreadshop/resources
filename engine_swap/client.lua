-- client.lua

local engineStatus = {}

function ApplyHandlingFromModel(vehicle, model)
    local handlingName = GetDisplayNameFromVehicleModel(GetEntityModel(vehicle))
    local handlingModel = GetHandlingFloat(GetHashKey(model), 'CHandlingData', 'fInitialDriveForce')

    if handlingModel then
        SetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fInitialDriveForce', handlingModel)
    end
end

-- ox_target interakcje
CreateThread(function()
    while true do
        Wait(1000)

        for vehicle in EnumerateVehicles() do
            local netId = NetworkGetNetworkIdFromEntity(vehicle)

            exports.ox_target:addLocalEntity(vehicle, {
                {
                    label = engineStatus[netId] and ('Silnik: %s'):format(engineStatus[netId].model) or 'Silnik: Brak',
                    icon = 'fas fa-car-engine',
                    distance = 2.5,
                    bone = 'bonnet',
                    onSelect = function()
                        local model = engineStatus[netId] and engineStatus[netId].model or 'Brak'
                        ESX.ShowNotification('~b~Silnik: ~s~' .. model)
                    end
                },
                {
                    label = 'Wyjmij silnik',
                    icon = 'fas fa-tools',
                    distance = 2.5,
                    bone = 'bonnet',
                    canInteract = function()
                        return engineStatus[netId] ~= nil
                    end,
                    onSelect = function()
                        local model = engineStatus[netId].model
                        engineStatus[netId] = nil
                        TriggerServerEvent('engine_swap:removeEngine', model)
                        ESX.ShowNotification('~y~Wyjąłeś silnik z: ~s~' .. model)
                    end
                },
                {
                    label = 'Wsadź silnik',
                    icon = 'fas fa-plus',
                    distance = 2.5,
                    bone = 'bonnet',
                    canInteract = function()
                        return engineStatus[netId] == nil
                    end,
                    onSelect = function()
                        ESX.TriggerServerCallback('engine_swap:getEngineItem', function(success, engineModel)
                            if success then
                                ESX.ShowNotification('~g~Zamontowano silnik z: ~s~' .. engineModel)
                                engineStatus[netId] = { model = engineModel }
                                ApplyHandlingFromModel(vehicle, engineModel)
                            else
                                ESX.ShowNotification('~r~Nie masz silnika w ekwipunku.')
                            end
                        end)
                    end
                }
            })
        end
    end
end)

-- Enumerator pojazdów
function EnumerateVehicles()
    return coroutine.wrap(function()
        local handle, vehicle = FindFirstVehicle()
        if not handle or handle == -1 then return end

        local success
        repeat
            coroutine.yield(vehicle)
            success, vehicle = FindNextVehicle(handle)
        until not success

        EndFindVehicle(handle)
    end)
end


-- Resetuj handling do domyślnego
function ResetVehicleHandling(vehicle)
    local model = GetEntityModel(vehicle)
    ApplyHandlingFromModel(vehicle, model)
end

-- Ustaw handling pojazdu na bazie innego modelu
function ApplyHandlingFromModel(targetVeh, sourceModelName)
    local tempVeh = CreateVehicle(GetHashKey(sourceModelName), 0.0, 0.0, 0.0, 0.0, false, true)
    Wait(100)

    local properties = {
        fInitialDriveForce = GetVehicleHandlingFloat(tempVeh, 'CHandlingData', 'fInitialDriveForce'),
        fDriveInertia = GetVehicleHandlingFloat(tempVeh, 'CHandlingData', 'fDriveInertia'),
        fClutchChangeRateScaleUpShift = GetVehicleHandlingFloat(tempVeh, 'CHandlingData', 'fClutchChangeRateScaleUpShift'),
        fInitialDriveMaxFlatVel = GetVehicleHandlingFloat(tempVeh, 'CHandlingData', 'fInitialDriveMaxFlatVel'),
        fMass = GetVehicleHandlingFloat(tempVeh, 'CHandlingData', 'fMass')
    }

    DeleteEntity(tempVeh)

    SetVehicleHandlingFloat(targetVeh, 'CHandlingData', 'fInitialDriveForce', properties.fInitialDriveForce)
    SetVehicleHandlingFloat(targetVeh, 'CHandlingData', 'fDriveInertia', properties.fDriveInertia)
    SetVehicleHandlingFloat(targetVeh, 'CHandlingData', 'fClutchChangeRateScaleUpShift', properties.fClutchChangeRateScaleUpShift)
    SetVehicleHandlingFloat(targetVeh, 'CHandlingData', 'fInitialDriveMaxFlatVel', properties.fInitialDriveMaxFlatVel)
    -- Nie zmieniamy masy, zostaje taka jak pojazdu docelowego
end
