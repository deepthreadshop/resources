ESX = exports['es_extended']:getSharedObject()

-- /time [hour]
RegisterCommand('time', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer or xPlayer.getGroup() ~= 'admin' then
        TriggerClientEvent('chat:addMessage', source, { args = {'System', 'Brak uprawnień!'} })
        return
    end

    local hour = tonumber(args[1])
    if not hour or hour < 0 or hour > 23 then
        TriggerClientEvent('chat:addMessage', source, { args = {'System', 'Użycie: /time [0-23]'} })
        return
    end

    TriggerClientEvent('admin_env_control:setTime', -1, hour)
    print(('Admin %s ustawił czas na %s:00'):format(xPlayer.getName(), hour))
end)

-- /weather [type]
RegisterCommand('weather', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer or xPlayer.getGroup() ~= 'admin' then
        TriggerClientEvent('chat:addMessage', source, { args = {'System', 'Brak uprawnień!'} })
        return
    end

    local weatherType = args[1] and args[1]:lower()
    local validTypes = {
        clear = true, extrasunny = true, cloudy = true, overcast = true,
        rain = true, thunder = true, foggy = true, smog = true,
        xmas = true, snowlight = true, blizzard = true
    }

    if not validTypes[weatherType] then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'System', 'Użycie: /weather [clear/rain/xmas/etc]'}
        })
        return
    end

    TriggerClientEvent('admin_env_control:setWeather', -1, weatherType)
    print(('Admin %s ustawił pogodę na %s'):format(xPlayer.getName(), weatherType))
end)
