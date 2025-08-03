ESX = nil
local rentingVehicle = nil
local rentingVehiclePrice = 0
local rentingLocationIndex = nil

local vehiclesForRent = {
    {label = 'BMX', model = 'bmx', price = 100},
    {label = 'Faggio', model = 'faggio', price = 150}
}

local rentalLocations = {
    -- 1 Wypożyczalnia (pierwsza z Twojego pierwszego posta)
    {
        rentPos = vector3(230.2054, -797.4296, 30.2033),
        spawnPos = vector4(227.8317, -803.8488, 30.5660, 161.3263),
        blipName = "Wypożyczalnia"
    },
    -- 2 Wypożyczalnia (Twoje dwa nowe punkty)
    {
        rentPos = vector3(-1232.8004, -382.2194, 37.2894),
        spawnPos = vector4(-1229.5564, -379.9006, 37.2894, 302.6598), 
        blipName = "Wypożyczalnia"
    },

        {
        rentPos = vector3(1123.5813, 2661.4023, 37.9969),
        spawnPos = vector4(1123.9486, 2655.9604, 37.9969, 183.7528), 
        blipName = "Wypożyczalnia"
    },

            {
        rentPos = vector3(1738.1719, 3717.7532, 34.0643),
        spawnPos = vector4(1738.1719, 3717.7532, 34.0643, 240.9897), 
        blipName = "Wypożyczalnia"
    },

            {
        rentPos = vector3(-212.7174, 6349.5317, 31.5119),
        spawnPos = vector4(-212.7174, 6349.5317, 31.5119, 3.7720), 
        blipName = "Wypożyczalnia" -- -3250.6177, 993.1086, 12.4899, 91.7320
    },

                {
        rentPos = vector3(-3250.7712, 993.0958, 12.4899),
        spawnPos = vector4(-3250.7712, 993.0958, 12.4899, 267.5745), 
        blipName = "Wypożyczalnia"
    },

                {
        rentPos = vector3(34.9542, -1588.4888, 29.3338),
        spawnPos = vector4(34.9542, -1588.4888, 29.3338, 10.1664), 
        blipName = "Wypożyczalnia"
    },

                    {
        rentPos = vector3(294.4521, 69.8824, 94.3594),
        spawnPos = vector4(294.4521, 69.8824, 94.3594, 249.6384), 
        blipName = "Wypożyczalnia"
    },
}

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(10)
    end

    -- Dodaj blipy dla każdego punktu wypożyczenia (rentPos)
    for i=1, #rentalLocations do
        local blip = AddBlipForCoord(rentalLocations[i].rentPos)
        SetBlipSprite(blip, 50)
        SetBlipDisplay(blip, 4)
        SetBlipScale(blip, 0.9)
        SetBlipColour(blip, 2)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(rentalLocations[i].blipName)
        EndTextCommandSetBlipName(blip)
    end
end)

function SpawnVehicle(model, price, spawnPos)
    local modelHash = GetHashKey(model)

    RequestModel(modelHash)
    while not HasModelLoaded(modelHash) do
        Citizen.Wait(10)
    end

    rentingVehicle = CreateVehicle(modelHash, spawnPos.x, spawnPos.y, spawnPos.z, spawnPos.w, true, false)
    SetVehicleNumberPlateText(rentingVehicle, "WYPOZYCZ")
    SetPedIntoVehicle(PlayerPedId(), rentingVehicle, -1)
    SetModelAsNoLongerNeeded(modelHash)

    rentingVehiclePrice = price
end

function OpenRentMenu(locationIndex)
    local location = rentalLocations[locationIndex]

    local elements = {}
    for i=1, #vehiclesForRent, 1 do
        table.insert(elements, {
            label = vehiclesForRent[i].label .. ' - Cena: $' .. vehiclesForRent[i].price,
            model = vehiclesForRent[i].model,
            price = vehiclesForRent[i].price,
            spawnPos = location.spawnPos
        })
    end

    ESX.UI.Menu.CloseAll()

    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'car_rent_menu', {
        title = 'Wypożycz pojazd',
        align = 'top-left',
        elements = elements
    }, function(data, menu)
        ESX.TriggerServerCallback('car_rental:checkMoney', function(hasMoney)
            if hasMoney then
                if rentingVehicle and DoesEntityExist(rentingVehicle) then
                    DeleteEntity(rentingVehicle)
                    rentingVehicle = nil
                    rentingVehiclePrice = 0
                end

                SpawnVehicle(data.current.model, data.current.price, data.current.spawnPos)
                ESX.ShowNotification('Wypożyczyłeś pojazd: ' .. data.current.label)
                menu.close()
            else
                ESX.ShowNotification('~r~Nie masz wystarczająco pieniędzy!')
            end
        end, data.current.price)
    end, function(data, menu)
        menu.close()
    end)
end

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)

        for i=1, #rentalLocations do
            local dist = #(coords - rentalLocations[i].rentPos)
            if dist < 10.0 then
                DrawMarker(1, rentalLocations[i].rentPos.x, rentalLocations[i].rentPos.y, rentalLocations[i].rentPos.z - 1.0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0, 0, 255, 255, 150, false, true, 2, false, nil, nil, false)

                if dist < 1.5 then
                    if IsPedInAnyVehicle(ped, false) then
                        local vehicle = GetVehiclePedIsIn(ped, false)
                        if rentingVehicle and DoesEntityExist(rentingVehicle) and vehicle == rentingVehicle then
                            ESX.ShowHelpNotification('Naciśnij ~INPUT_CONTEXT~ aby oddać wypożyczony pojazd')
                            if IsControlJustReleased(0, 38) then -- E
                                local refund = math.floor(rentingVehiclePrice * 0.75)
                                TriggerServerEvent('car_rental:refundMoney', refund)
                                ESX.ShowNotification('~g~Oddałeś wypożyczony pojazd i otrzymałeś zwrot $' .. refund)
                                DeleteEntity(rentingVehicle)
                                rentingVehicle = nil
                                rentingVehiclePrice = 0
                            end
                        else
                            ESX.ShowHelpNotification('Naciśnij ~INPUT_CONTEXT~ aby wypożyczyć pojazd')
                            if IsControlJustReleased(0, 38) then
                                OpenRentMenu(i)
                            end
                        end
                    else
                        ESX.ShowHelpNotification('Naciśnij ~INPUT_CONTEXT~ aby wypożyczyć pojazd')
                        if IsControlJustReleased(0, 38) then
                            OpenRentMenu(i)
                        end
                    end
                end
            end
        end
    end
end)
