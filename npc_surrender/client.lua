local robbedPeds = {}
local controlledPeds = {}
local following = {}

-- Ustawienie NPC do poddania się
function surrenderNPC(ped)
    if IsPedAPlayer(ped) or IsPedDeadOrDying(ped, true) then return end

    local netId = NetworkGetNetworkIdFromEntity(ped)

    -- Jeśli już kontrolujemy tego ped'a, nie rób nic
    if controlledPeds[netId] then return end
    controlledPeds[netId] = true

    -- Przerywamy wszystko i ustawiamy NPC w pozycji rąk w górze
    ClearPedTasksImmediately(ped)
    SetEntityAsMissionEntity(ped, true, true)
    FreezeEntityPosition(ped, true)
    TaskHandsUp(ped, -1, PlayerPedId(), -1, true)

    -- Dodanie interakcji do ox_target JEDEN raz
    exports.ox_target:addLocalEntity(ped, {
        {
            label = 'Stój',
            icon = 'fas fa-hand-paper',
            onSelect = function()
                FreezeEntityPosition(ped, true)
                ClearPedTasksImmediately(ped)
                TaskHandsUp(ped, -1, PlayerPedId(), -1, true)
                following[ped] = false
                ESX.ShowNotification("~y~NPC stoi w miejscu.")
            end,
        },
        {
            label = 'Podążaj',
            icon = 'fas fa-walking',
            onSelect = function()
                local playerPed = PlayerPedId()
                FreezeEntityPosition(ped, false)
                ClearPedTasksImmediately(ped)
                makePedFollowPlayer(ped)
                ESX.ShowNotification("~g~NPC podąża za tobą.")
            end,
        },
        {
            label = 'Zostaw',
            icon = 'fas fa-running',
            onSelect = function()
                FreezeEntityPosition(ped, false)
                ClearPedTasksImmediately(ped)
                TaskSmartFleePed(ped, PlayerPedId(), 100.0, -1)
                following[ped] = false
                ESX.ShowNotification("~r~NPC ucieka.")
            end,
        },
        {
            label = 'Obrabuj',
            icon = 'fas fa-money-bill',
            onSelect = function()
                if robbedPeds[netId] then
                    ESX.ShowNotification("~r~Tego NPC już obrabowałeś.")
                    return
                end

                robbedPeds[netId] = true
                ESX.ShowNotification("~y~Obrabiasz NPC...")
                TaskPlayAnim(PlayerPedId(), 'random@shop_robbery', 'robbery_action_b', 8.0, -8.0, 5000, 0, 0, false, false, false)
                Wait(5000)

                TriggerServerEvent("npc_surrender:rewardPlayer", netId)
            end,
        },
    })
end

-- NPC podąża za graczem i wsiada do pojazdu gdy trzeba
function makePedFollowPlayer(ped)
    local playerPed = PlayerPedId()
    following[ped] = true

    CreateThread(function()
        while following[ped] do
            Wait(1000)
            if not DoesEntityExist(ped) or IsPedDeadOrDying(ped, true) then
                following[ped] = false
                break
            end

            if IsPedInAnyVehicle(playerPed, false) then
                local vehicle = GetVehiclePedIsIn(playerPed, false)
                if not IsPedInAnyVehicle(ped, false) then
                    local seat = getFreePassengerSeat(vehicle)
                    if seat then
                        TaskEnterVehicle(ped, vehicle, -1, seat, 1.0, 1, 0)
                    end
                end
            else
                if IsPedInAnyVehicle(ped, false) then
                    TaskLeaveVehicle(ped, GetVehiclePedIsIn(ped, false), 0)
                    Wait(2000)
                end

                TaskFollowToOffsetOfEntity(ped, playerPed, 0.0, 0.5, 0.0, 2.0, -1, 1.0, true)
            end
        end
    end)
end

-- Znajdź wolne miejsce pasażera
function getFreePassengerSeat(vehicle)
    local maxSeats = GetVehicleMaxNumberOfPassengers(vehicle)
    for i = 0, maxSeats - 1 do
        if IsVehicleSeatFree(vehicle, i) then
            return i
        end
    end
    return nil
end

-- Główna pętla wykrywania celowania do NPC
CreateThread(function()
    while true do
        Wait(500)
        local playerPed = PlayerPedId()
        local _, aimedPed = GetEntityPlayerIsFreeAimingAt(PlayerId())

        if IsPlayerFreeAiming(PlayerId()) and DoesEntityExist(aimedPed) and not IsPedAPlayer(aimedPed) then
            local weapon = GetSelectedPedWeapon(playerPed)
            if weapon ~= GetHashKey("WEAPON_UNARMED") then
                surrenderNPC(aimedPed)
            end
        end
    end
end)

-- Wczytywanie animacji (raz)
CreateThread(function()
    RequestAnimDict('random@shop_robbery')
    while not HasAnimDictLoaded('random@shop_robbery') do
        Wait(100)
    end
end)
