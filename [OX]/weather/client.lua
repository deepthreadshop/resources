-- Ustawianie czasu
RegisterNetEvent('admin_env_control:setTime', function(hour)
    ClearOverrideWeather()
    ClearWeatherTypePersist()
    NetworkOverrideClockTime(hour, 0, 0)
end)

-- Ustawianie pogody
RegisterNetEvent('admin_env_control:setWeather', function(weather)
    ClearOverrideWeather()
    ClearWeatherTypePersist()
    SetWeatherTypePersist(weather)
    SetWeatherTypeNowPersist(weather)
    SetWeatherTypeNow(weather)
    SetOverrideWeather(weather)
end)
