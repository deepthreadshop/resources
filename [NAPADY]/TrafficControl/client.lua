-- Ustawienia gęstości ruchu
-- Wartości od 0.0 (brak ruchu) do 1.0 (maksymalna gęstość)
local vehicleDensity = 0.5   -- Gęstość pojazdów (ruch samochodów)
local pedDensity = 0.5       -- Gęstość pieszych
local scenarioPedDensity = 0.5 -- Gęstość pieszych w scenariuszach (np. siedzący na ławkach, rozmawiający)

Citizen.CreateThread(function()
    while true do
        Wait(0) -- Ustawienie Wait(0) jest ważne dla natychmiastowego zastosowania zmian

        -- Ustawienia dla pojazdów
        SetVehicleDensityMultiplierThisFrame(vehicleDensity)
        SetRandomVehicleDensityMultiplierThisFrame(vehicleDensity)
        SetParkedVehicleDensityMultiplierThisFrame(vehicleDensity)

        -- Ustawienia dla pieszych
        SetPedDensityMultiplierThisFrame(pedDensity)
        SetScenarioPedDensityMultiplierThisFrame(scenarioPedDensity, scenarioPedDensity)

        -- Opcjonalne: Wyłączenie losowych policjantów i śmieciarek (jeśli nie chcesz ich mieć)
        -- Odkomentuj poniższe linie, jeśli chcesz wyłączyć te elementy
        -- SetGarbageTrucks(false)
        -- SetCreateRandomCopsNotOnScenarios(false)
        -- SetCreateRandomCopsOnScenarios(false)
    end
end)

-- Komendy (opcjonalne) - Pozwalają zmieniać gęstość w grze
-- Możesz nadać do nich dostęp tylko dla administratorów
RegisterCommand('setvehicledensity', function(source, args, rawCommand)
    local newDensity = tonumber(args[1])
    if newDensity and newDensity >= 0.0 and newDensity <= 1.0 then
        vehicleDensity = newDensity
        TriggerEvent('chatMessage', '^2[Density]^0 Gęstość pojazdów ustawiona na: ' .. newDensity)
    else
        TriggerEvent('chatMessage', '^1[Density]^0 Użycie: /setvehicledensity [0.0-1.0]')
    end
end, false) -- Zmień na true, jeśli chcesz, aby tylko admini mogli używać komendy

RegisterCommand('setpeddensity', function(source, args, rawCommand)
    local newDensity = tonumber(args[1])
    if newDensity and newDensity >= 0.0 and newDensity <= 1.0 then
        pedDensity = newDensity
        scenarioPedDensity = newDensity -- Aktualizujemy również gęstość scenariuszową
        TriggerEvent('chatMessage', '^2[Density]^0 Gęstość pieszych ustawiona na: ' .. newDensity)
    else
        TriggerEvent('chatMessage', '^1[Density]^0 Użycie: /setpeddensity [0.0-1.0]')
    end
end, false) -- Zmień na true, jeśli chcesz, aby tylko admini mogli używać komendy

-- Komenda do sprawdzenia obecnych ustawień
RegisterCommand('getdensity', function(source, args, rawCommand)
    TriggerEvent('chatMessage', '^2[Density]^0 Aktualna gęstość pojazdów: ' .. vehicleDensity .. ', Pieszych: ' .. pedDensity)
end, false)