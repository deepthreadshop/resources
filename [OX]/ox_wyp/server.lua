ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

ESX.RegisterServerCallback('car_rental:checkMoney', function(source, cb, price)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer and xPlayer.getMoney() >= price then
        xPlayer.removeMoney(price)
        cb(true) -- zwracamy klientowi 'prawda' czyli powodzenie
    else
        cb(false) -- brak pieniędzy
    end
end)


RegisterServerEvent('car_rental:refundMoney')
AddEventHandler('car_rental:refundMoney', function(amount)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    if xPlayer then
        xPlayer.addMoney(amount)
    end
end)
