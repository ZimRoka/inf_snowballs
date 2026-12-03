local lastPickup = {}
local snowy = {}
for _, weather in ipairs(Config.WeatherTypes) do snowy[weather] = true end

RegisterNetEvent('inf_snowballs:collect', function()
    local src = source
    local now = GetGameTimer()
    if lastPickup[src] and now - lastPickup[src] < Config.PickupCooldown + Config.PickupDuration - 200 then return end
    lastPickup[src] = now
    local ped = GetPlayerPed(src)
    if ped == 0 or GetEntityHealth(ped) <= 0 or GetVehiclePedIsIn(ped, false) ~= 0 then return end
    if Config.RequireSnowWeather and Config.ServerWeatherStateKey then
        local weather = GlobalState[Config.ServerWeatherStateKey]
        if type(weather) ~= 'string' or not snowy[weather:upper()] then return end
    end
    local inventory = exports.ox_inventory
    local count = inventory:GetItemCount(src, Config.Item) or 0
    local amount = math.min(Config.SnowballsPerPickup, Config.MaxSnowballs - count)
    if amount <= 0 then return end
    if not inventory:CanCarryItem(src, Config.Item, amount) then return end
    inventory:AddItem(src, Config.Item, amount)
end)

AddEventHandler('playerDropped', function() lastPickup[source] = nil end)
