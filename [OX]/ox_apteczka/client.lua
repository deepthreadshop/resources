local ESX = exports.es_extended:getSharedObject()

CreateThread(function()
    exports.ox_target:addGlobalPlayer({
        {
            label = 'Użyj (apteczka)',
            icon = 'fa-solid fa-kit-medical',
            distance = 2.0,
            canInteract = function(entity)
                local hasItem = false
                local items = exports.ox_inventory:GetPlayerItems() or {}

                for _, item in pairs(items) do
                    if item.name == 'apteczka' and item.count > 0 then
                        hasItem = true
                        break
                    end
                end

                return hasItem
            end,
            onSelect = function(data)
                local target = data.entity
                if not target then return end

                local playerPed = PlayerPedId()

                -- Zamrożenie i animacja
                FreezeEntityPosition(playerPed, true)

                RequestAnimDict("amb@medic@standing@kneel@enter")
                while not HasAnimDictLoaded("amb@medic@standing@kneel@enter") do
                    Wait(10)
                end
                TaskPlayAnim(playerPed, "amb@medic@standing@kneel@enter", "enter", 8.0, -8.0, -1, 1, 0, false, false, false)

                -- Pasek postępu (5 sekund)
                lib.progressBar({
                    duration = 5000,
                    label = 'Reanimacja...',
                    useWhileDead = false,
                    canCancel = false,
                    disable = {
                        move = true,
                        car = true,
                        combat = true,
                    }
                })

                -- Zatrzymaj animację i odblokuj ruch
                ClearPedTasks(playerPed)
                FreezeEntityPosition(playerPed, false)

                -- Wyślij do servera informację o reanimacji
                TriggerServerEvent('esx_medikit:useMedikitOnPlayer', GetPlayerServerId(NetworkGetPlayerIndexFromPed(target)))
            end
        }
    })
end)

RegisterNetEvent('esx_medikit:revivePartial', function()
    local ped = PlayerPedId()

    if IsEntityDead(ped) or GetEntityHealth(ped) <= 0 then
        DoScreenFadeOut(500)
        Wait(1000)

        local coords = GetEntityCoords(ped)
        NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, GetEntityHeading(ped), true, false)

        ClearPedTasksImmediately(ped)
        RemoveAllPedWeapons(ped, true)

        SetEntityHealth(ped, 200)

        Wait(1000)
        DoScreenFadeIn(500)
    end

    -- Wyjście z BW
    TriggerEvent('esx_ambulancejob:revive')

    Wait(100)
    SetEntityHealth(ped, 100)
end)
