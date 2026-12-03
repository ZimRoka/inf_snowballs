Config = {}
Config.PickupKey = 'E'
Config.SnowballsPerPickup = 3
Config.MaxSnowballs = 15
Config.PickupCooldown = 2000
Config.PickupDuration = 1800
Config.RequireSnowWeather = true
Config.Item = 'WEAPON_SNOWBALL'
Config.WeatherTypes = { 'XMAS', 'SNOW', 'SNOWLIGHT', 'BLIZZARD' }
-- Set this to your weather resource's server-side GlobalState key if available.
-- Otherwise weather is checked locally; server still enforces limits and cooldown.
Config.ServerWeatherStateKey = nil
