local isSprunkEffectActive = false

RegisterNetEvent('sprunk:use', function()
    if isSprunkEffectActive then return end

    local ped = PlayerPedId()
    local player = PlayerId()

    -- Animacja + prop + pasek
    lib.progressCircle({
        duration = 2500,
        position = 'bottom',
        label = 'Pijesz Sprunk...',
        useWhileDead = false,
        canCancel = false,
        anim = {
            dict = 'mp_player_intdrink',
            clip = 'loop_bottle'
        },
        prop = {
            model = `prop_ld_can_01`,
            pos = vec3(0.01, 0.01, 0.06),
            rot = vec3(5.0, 5.0, -180.5)
        }
    })

    -- Po zakończeniu picia
    isSprunkEffectActive = true

    -- Powiadomienie start
    lib.notify({
        title = 'Sprunk',
        description = 'Adrenalina! Przez 30 sekund masz turbo sprint!',
        type = 'success'
    })

    -- Efekt adrenaliny
    SetRunSprintMultiplierForPlayer(player, 1.20)
    StartScreenEffect("RaceTurbo", 0, false)
    ShakeGameplayCam("SMALL_EXPLOSION_SHAKE", 1.0)
    PlaySoundFrontend(-1, "Race_Turbo", "GTAO_FM_Events_Soundset", false)

    -- Nieskończona stamina przez 30 sekund
    CreateThread(function()
        local endTime = GetGameTimer() + 30000
        while GetGameTimer() < endTime do
            RestorePlayerStamina(player, 1.0)
            ShakeGameplayCam("SMALL_EXPLOSION_SHAKE", 0.001) -- lekkie drżenie cały czas
            Wait(100)
        end

        -- Reset efektów
        SetRunSprintMultiplierForPlayer(player, 1.0)
        StopScreenEffect("RaceTurbo")
        isSprunkEffectActive = false

        -- Powiadomienie koniec
        lib.notify({
            title = 'Sprunk',
            description = 'Efekt adrenaliny minął.',
            type = 'inform'
        })
    end)
end)
