lib.locale()
utils = {}

function utils.OffSeyNotify(title, msg, type)
    lib.notify({
        title = title,
        description = msg,
        type = type,
        position = 'top-right',
    })
end

RegisterNetEvent('OffSey:showNotification', utils.OffSeyNotify)

    RegisterNetEvent('OffSey:Client:PoliceAlert')
    AddEventHandler('OffSey:Client:PoliceAlert', function(coords)
    utils.OffSeyNotify(locale('notification_title'), locale('police_alert'), 'info')

    local coords = GetEntityCoords(PlayerPedId())

    local alphatengo = 250
    local BlipsPolice = AddBlipForRadius(coords.x, coords.y, coords.z, 50.0)

    SetBlipHighDetail(BlipsPolice, true)
    SetBlipColour(BlipsPolice, 1)
    SetBlipAlpha(BlipsPolice, alphatengo)
    SetBlipAsShortRange(BlipsPolice, true)

    while alphatengo ~= 0 do
        Citizen.Wait(500)
        alphatengo = alphatengo - 1
        SetBlipAlpha(BlipsPolice, alphatengo)

        if alphatengo == 0 then
            RemoveBlip(BlipsPolice)
            return
        end
    end
end)


function utils.OffSeyPoliceAlert(coords)
    if Config.Dispatch == "default" then
        TriggerServerEvent('OffSey:Server:PoliceAlert', coords)
    elseif Config.Dispatch == "cd_dispatch" then
        local data = exports['cd_dispatch']:GetPlayerInfo()
        TriggerServerEvent('cd_dispatch:AddNotification', {
            job_table = Config.PoliceJob,
            coords = coords,
            title = locale('police_alert_title'),
            message = locale('police_alert') .. data.street_1 .. ", " .. data.street_2,
            flash = 0,
            unique_id = data.unique_id,
            sound = 1,
            blip = {
                sprite = 161,
                scale = 1.5,
                colour = 3,
                flashes = false,
                text = locale('blips_alert_police'),
                time = 5,
                radius = 0,
            }
        })
    elseif Config.Dispatch == "qs-dispatch" then
        local data = exports['qs-dispatch']:GetPlayerInfo()
        TriggerServerEvent('qs-dispatch:server:CreateDispatchCall', {
            job = Config.PoliceJob,
            callLocation = data.coords,
            callCode = { code = 'Robbery ATM', snippet = '10-50' },
            message = locale('police_alert') .. data.street_1 .. ", " .. data.street_2,
            flashes = false,
            blip = {
                sprite = 161,
                scale = 1.5,
                colour = 3,
                flashes = true,
                text = locale('blips_alert_police'),
                time = 5 * 60 * 1000,
            }
        })
    elseif Config.Dispatch == "rcore_dispatch" then
        local data = {
            code = '10-50',
            default_priority = 'medium',
            coords = coords,
            job = Config.PoliceJob,
            text = locale('police_alert'),
            type = 'alerts',
            blip_time = 5,
            blip = {
                sprite = 161,
                colour = 3,
                scale = 1.5,
                text = locale('blips_alert_police'),
                flashes = false,
                radius = 0,
            }
        }
        TriggerServerEvent('rcore_dispatch:server:sendAlert', data)
    elseif Config.Dispatch == "ps-dispatch" then
        local coords = GetEntityCoords(PlayerPedId())
        TriggerServerEvent("atmrobbery:notifyDispatch", coords)
        print("Join the discord for Snippets Code in ps-dispatch! : https://discord.gg/b8jpP82MqJ")
    end
end




function utils.StartAnimation(dict, anim)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        Wait(100)
    end
    TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, 8.0, -1, 49, 0, false, false, false)
end

function utils.StopAnimation()
    ClearPedTasks(PlayerPedId())
end

local atmProps = {
    "prop_atm_01",
    "prop_atm_02",
    "prop_atm_03",
    "prop_fleeca_atm",
    "v_5_b_atm1",
    "v_5_b_atm2",
    "amb_prop_pine_atm"
}

local function isNearATMClient()
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local isNear = false

    for _, atmProp in ipairs(atmProps) do
        local atmObject = GetClosestObjectOfType(playerCoords.x, playerCoords.y, playerCoords.z, 1.5, GetHashKey(atmProp), false, false, false)
        if atmObject ~= 0 then
            isNear = true
            break
        end
    end

    return isNear
end

function utils.OnSuccess()
    if isNearATMClient() then
        utils.OffSeyNotify(locale('notification_title'), locale('notification_success_rob'), 'info')
        local progressbar = lib.progressCircle({
            duration = 5000,
            label = locale('progress_money_recovery'),
            position = 'bottom',
            disable = {
                car = true,
                combat = true,
                move = true,
            },
            anim = {
                dict = 'anim@amb@prop_human_atm@interior@male@enter',
                clip = 'enter'
            }
        })

        if progressbar then
            local playerPed = PlayerPedId()
            local playerCoords = GetEntityCoords(playerPed)
            TriggerServerEvent("OffSeyATM:Recompense", playerCoords)
            print("sucess robbery")
        else
            print("robbery stopped")
        end
    else
        print("cheat client")
    end
end


function utils.OnFailure(reason)
    Wait(4000)
    print("no success, reason : "..reason)
    utils.OffSeyNotify(locale('notification_title'), locale('notification_not_completed_atm_message'), 'error')
end

RegisterCommand("testnapad", function()
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)

    -- Wywołanie funkcji z ps-dispatch, która tworzy alert o napadzie na bankomat
    exports['ps-dispatch']:ATMRobbery({
        coords = coords
    })

    print("Wysłano alert o napadzie na bankomat pod koordynatami: ", coords.x, coords.y, coords.z)
end)
