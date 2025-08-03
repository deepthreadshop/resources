-- =================================================================
-- WERSJA FINALNA - POPRAWIONA ANIMACJA
-- =================================================================

local isEffectActive = false

RegisterNetEvent('meth:use', function()
    print('[meth:use] Skrypt został uruchomiony.')

    if isEffectActive then
        print('[meth:use] Efekt jest już aktywny, przerywam.')
        return
    end

    local ped = PlayerPedId()
    local player = PlayerId()

    -- Animacja + prop + pasek (z nową, pewną animacją)
    lib.progressCircle({
        duration = 2000,
        position = 'bottom',
        label = 'WOOO KURWAAAA',
        useWhileDead = false,
        canCancel = false,
        anim = {
            -- Nowa, zawsze dostępna animacja. Wygląda jak zastrzyk.
            dict = 'amb@medic@standing@tendtodead@base',
            clip = 'base'
        },
        prop = {} -- Puste, ponieważ ta animacja nie wymaga przedmiotu
    })

    -- Po zakończeniu animacji
    isEffectActive = true
    print('[meth:use] Flaga isEffectActive ustawiona na: true.')

    -- Powiadomienie start
    lib.notify({
        title = 'META',
        description = 'META META I PO MECIE!',
        type = 'success'
    })

    -- Efekt adrenaliny (z wartością 1.30, która na pewno działa)
    SetRunSprintMultiplierForPlayer(player, 1.30)
    print('[meth:use] Mnożnik sprintu ustawiony na 1.30.')

    StartScreenEffect("RaceTurbo", 0, false)
    ShakeGameplayCam("SMALL_EXPLOSION_SHAKE", 1.0)
    PlaySoundFrontend(-1, "Race_Turbo", "GTAO_FM_Events_Soundset", false)

    -- Nieskończona stamina przez 30 sekund
    CreateThread(function()
        local endTime = GetGameTimer() + 30000
        while GetGameTimer() < endTime do
            RestorePlayerStamina(player, 1.0)
            ShakeGameplayCam("SMALL_EXPLOSION_SHAKE", 0.01)
            Wait(100)
        end

        -- Reset efektów po zakończeniu
        print('[meth:use] Czas efektu minął. Resetowanie wartości.')
        SetRunSprintMultiplierForPlayer(player, 1.0)
        StopScreenEffect("RaceTurbo")
        isEffectActive = false
        print('[meth:use] Flaga isEffectActive ustawiona na: false.')

        -- Powiadomienie koniec
        lib.notify({
            title = 'META',
            description = 'Bad Trip',
            type = 'inform'
        })
    end)
end)