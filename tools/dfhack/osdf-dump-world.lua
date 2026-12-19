-- osdf-dump-world: read-only world/weather/fluid ground-truth dumper
-- for staged experiments. One JSON line prefixed OSDF-DUMP.
-- Usage (DFHack console): osdf-dump-world
-- Written for OSDF (MIT). Defensive field access throughout.

local json = require('json')

local function safe(fn)
    local ok, v = pcall(fn)
    if ok then return v end
    return nil
end

local out = {
    tick = df.global.cur_year_tick,
    year = df.global.cur_year,
    frame_counter = safe(function() return df.global.frame_counter end),
    paused = safe(function() return df.global.pause_state end),
    active_units = #df.global.world.units.active,
    all_units = #df.global.world.units.all,
    items = safe(function() return #df.global.world.items.all end),
    jobs = safe(function() return #df.global.world.jobs.list end),
    weather = safe(function()
        -- current_weather is a per-region grid of weather_type values.
        local counts = {}
        local w = df.global.current_weather
        for x = 0, 4 do
            for y = 0, 4 do
                local v = tostring(w[x][y])
                counts[v] = (counts[v] or 0) + 1
            end
        end
        return counts
    end),
    temperature = safe(function()
        return {
            current = df.global.world.current_temp,
            -- outdoor temp is in degrees Urist; 10000 = freezing point
            -- of water in DF's scale is 10000, magma 12000.
        }
    end),
    flows = safe(function()
        local t = {count = #df.global.world.flows, by_type = {}}
        for _, f in ipairs(df.global.world.flows) do
            local k = tostring(f.type)
            t.by_type[k] = (t.by_type[k] or 0) + 1
        end
        return t
    end),
    announcements = safe(function()
        local t = {}
        local ann = df.global.world.status.announcements
        for i = math.max(0, #ann - 10), #ann - 1 do
            table.insert(t, {type = ann[i].type, text = ann[i].text,
                year = ann[i].year, time = ann[i].time})
        end
        return t
    end),
}

print('OSDF-DUMP ' .. json.encode(out))
