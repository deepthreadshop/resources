Citizen.CreateThread(function()
    RegisterCommand('testdispatch', function(source, args, rawCommand)
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)
        local streetName, crossingRoad = GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z)
        local zone = GetLabelText(GetNameOfZone(playerCoords.x, playerCoords.y, playerCoords.z))
        local locationInfo = GetStreetNameFromHashKey(streetName) .. ", " .. zone

        print("DEBUG CLIENT: Wywołano /testdispatch")
        print("DEBUG CLIENT: Lokalizacja: " .. locationInfo)
        print("DEBUG CLIENT: Koordynaty: " .. playerCoords.x .. ", " .. playerCoords.y .. ", " .. playerCoords.z)

        TriggerServerEvent('test_dispatch:sendAlert', locationInfo, playerCoords)
    end, false) -- false oznacza, że komenda może być użyta przez wszystkich
end)