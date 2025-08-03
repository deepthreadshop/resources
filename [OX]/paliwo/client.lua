local fuelStations = {
    vector3(265.5, -1261.3, 29.3),
    vector3(-724.6, -935.5, 19.0),
    vector3(1180.1, -330.3, 69.3)
}

local ESX = exports['es_extended']:getSharedObject()

CreateThread(function()
    while true do
        Wait(1)
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        for _, station in pairs(fuelStations) do
            if #(coords - station) < 2.0 then
                DrawText3D(station.x, station.y, station.z + 1.0, "[E] Zatankuj za $50")
                if IsControlJustReleased(0, 38) then
                    TriggerServerEvent('simplefuel:refuel')
                end
            end
        end
    end
end)

RegisterNetEvent('simplefuel:setFuel')
AddEventHandler('simplefuel:setFuel', function()
    local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
    if vehicle ~= 0 then
        SetVehicleFuelLevel(vehicle, 100.0)
        ESX.ShowNotification("🔋 Pojazd zatankowany!")
    end
end)

function DrawText3D(x, y, z, text)
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextEntry("STRING")
    SetTextCentre(true)
    AddTextComponentString(text)
    DrawText(_x, _y)
    local factor = (string.len(text)) / 370
    DrawRect(x, y + 0.0125, 0.015 + factor, 0.03, 41, 11, 41, 68)
end
