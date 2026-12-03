local busy = false
local nextPickup = 0
local snowy = {}
for _, weather in ipairs(Config.WeatherTypes) do snowy[joaat(weather)] = true end

local function canPickup(ped)
    if IsEntityDead(ped) or IsPedInAnyVehicle(ped, false) or IsPedSwimming(ped)
        or IsPedFalling(ped) or IsPedRagdoll(ped) or IsPedInParachuteFreeFall(ped)
        or GetInteriorFromEntity(ped) ~= 0 or not IsPedOnFoot(ped) then return false end
    if Config.RequireSnowWeather and not snowy[GetPrevWeatherTypeHashName()] then return false end
    return true
end

RegisterCommand('+inf_snowpickup', function()
    local ped = PlayerPedId()
    if busy or GetGameTimer() < nextPickup or not canPickup(ped) or IsPauseMenuActive()
        or IsNuiFocused() or LocalPlayer.state.invBusy or LocalPlayer.state.invOpen then return end
    busy = true
    local dict = 'anim@mp_snowball'
    RequestAnimDict(dict)
    local deadline = GetGameTimer() + 3000
    while not HasAnimDictLoaded(dict) and GetGameTimer() < deadline do Wait(20) end
    if HasAnimDictLoaded(dict) and canPickup(ped) then
        TaskPlayAnim(ped, dict, 'pickup_snowball', 8.0, -8.0, Config.PickupDuration, 0, 0.0, false, false, false)
        local finish = GetGameTimer() + Config.PickupDuration
        local valid = true
        while GetGameTimer() < finish do
            Wait(50)
            if not canPickup(ped) or PlayerPedId() ~= ped then valid = false break end
        end
        StopAnimTask(ped, dict, 'pickup_snowball', 2.0)
        if valid then TriggerServerEvent('inf_snowballs:collect') end
    end
    RemoveAnimDict(dict)
    nextPickup = GetGameTimer() + Config.PickupCooldown
    busy = false
end, false)
RegisterCommand('-inf_snowpickup', function() end, false)
RegisterKeyMapping('+inf_snowpickup', 'Pick up snowballs', 'keyboard', Config.PickupKey)
