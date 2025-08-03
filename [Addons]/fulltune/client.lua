--[[

    Skrypt na komendę /fulltune
    Autor: Gemini
    Wersja: 2.0 (Poprawiona i rozszerzona)
    Funkcja: Daje darmowe, maksymalne ulepszenia osiągów (silnik, hamulce, skrzynia, zawieszenie, pancerz, turbo)
             dla pojazdu, w którym siedzi gracz.

]]--

RegisterCommand('fulltune', function(source, args, rawCommand)
    -- Pobierz ID gracza i jego postaci (peda)
    local playerPed = PlayerPedId()
    
    -- Sprawdź, czy gracz jest w pojeździe
    if IsPedInAnyVehicle(playerPed, false) then
        -- Pobierz pojazd, w którym siedzi gracz
        local vehicle = GetVehiclePedIsIn(playerPed, false)

        -- Sprawdź, czy gracz jest kierowcą tego pojazdu
        if GetPedInVehicleSeat(vehicle, -1) == playerPed then
            
            -- Informacja w konsoli po stronie klienta (F8)
            print('INFO: Gracz użył komendy /fulltune. Rozpoczynanie tuningu...')

            -- WAŻNE: Inicjalizacja zestawu tuningowego. To jest kluczowa poprawka.
            SetVehicleModKit(vehicle, 0)

            -- Zastosuj maksymalne ulepszenia
            -- ModType 11: Silnik (Engine)
            -- ModType 12: Hamulce (Brakes)
            -- ModType 13: Skrzynia biegów (Transmission)
            -- ModType 15: Zawieszenie (Suspension)
            -- ModType 16: Pancerz (Armor)
            -- ModType 18: Turbo

            SetVehicleMod(vehicle, 11, GetNumVehicleMods(vehicle, 11) - 1, false) -- Ustawia maksymalny poziom silnika
            SetVehicleMod(vehicle, 12, GetNumVehicleMods(vehicle, 12) - 1, false) -- Ustawia maksymalny poziom hamulców
            SetVehicleMod(vehicle, 13, GetNumVehicleMods(vehicle, 13) - 1, false) -- Ustawia maksymalny poziom skrzyni biegów
            SetVehicleMod(vehicle, 15, GetNumVehicleMods(vehicle, 15) - 1, false) -- Ustawia maksymalny poziom zawieszenia
            SetVehicleMod(vehicle, 16, GetNumVehicleMods(vehicle, 16) - 1, false) -- Ustawia maksymalny poziom pancerza
            ToggleVehicleMod(vehicle, 18, true)                                   -- Włącza Turbo

            -- Opcjonalnie: Naprawia pojazd
            SetVehicleFixed(vehicle)

            -- Wyświetl powiadomienie na ekranie
            ShowNotification("~g~Pojazd został w pełni ulepszony!")

        else
            ShowNotification("~r~Musisz być kierowcą, aby użyć tej komendy.")
        end
    else
        ShowNotification("~r~Musisz znajdować się w pojeździe.")
    end
end, false) -- false oznacza, że komenda jest dostępna dla wszystkich, bez restrykcji ACE


-- Prosta funkcja do wyświetlania powiadomień na ekranie
function ShowNotification(text)
    SetNotificationTextEntry("STRING")
    AddTextComponentString(text)
    DrawNotification(false, false)
end