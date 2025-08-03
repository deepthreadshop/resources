ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterServerEvent('test_dispatch:sendAlert')
AddEventHandler('test_dispatch:sendAlert', function(locationInfo, playerCoords)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local playerName = xPlayer.getName() -- Pobranie nazwy gracza

    print("DEBUG SERVER: Otrzymano event test_dispatch:sendAlert od gracza: " .. playerName)
    print("DEBUG SERVER: Lokalizacja z klienta: " .. locationInfo)
    print("DEBUG SERVER: Koordynaty z klienta: " .. playerCoords.x .. ", " .. playerCoords.y .. ", " .. playerCoords.z)

    -- ZMIENIONO TriggerClientEvent NA TriggerEvent!
    TriggerEvent('dispatch:server:notify', {
        dispatchcodename = "shooting",
        dispatchCode = "10-13",
        firstStreet = locationInfo,
        gender = 0,
        model = nil,
        plate = nil,
        priority = 1,
        firstColor = nil,
        automaticGunfire = false,
        origin = {
            x = playerCoords.x,
            y = playerCoords.y,
            z = playerCoords.z
        },
        dispatchMessage = "Testowe powiadomienie dispatch od: " .. playerName .. " (Test)",
        job = {"police"}
    })

    print("DEBUG SERVER: Wysyłam testowy alert dispatch...")
end)