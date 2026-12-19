-- osdf-dump-world: read-only world/weather/fluid ground-truth dumper
-- for staged experiments. One JSON line prefixed OSDF-DUMP.
-- Usage (DFHack console): osdf-dump-world
-- Written for OSDF (MIT). Defensive field access throughout.
-- Field names validated live against DF 0.47.05 + DFHack 0.47.05-r8
-- on 2026-12-19 (staged clean-base fort, year 125 tick 101323):
-- there is no global.frame_counter and no world.current_temp /
-- world.flows; flows live at df.global.flows, jobs are a linked
-- list under world.jobs.list, temperature is per-tile (see
-- osdf-dump-tile).

local json = require('json')

local function safe(fn)
    local ok, v = pcall(fn)
    if ok then return v end
    return nil
end

local out = {
    tick = df.global.cur_year_tick,
    year = df.global.cur_year,
    paused = safe(function() return df.global.pause_state end),
    active_units = #df.global.world.units.active,
    all_units = #df.global.world.units.all,
    items = safe(function() return #df.global.world.items.all end),
    jobs = safe(function()
        local n = 0
        local j = df.global.world.jobs.list.next
        while j do n = n + 1; j = j.next end
        return n
    end),
    map = safe(function()
        local m = df.global.world.map
        return {x_count = m.x_count, y_count = m.y_count,
            z_count = m.z_count}
    end),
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
    flows = safe(function()
        local t = {count = #df.global.flows, by_type = {}}
        for _, f in ipairs(df.global.flows) do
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
