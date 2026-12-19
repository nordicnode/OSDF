-- osdf-dump-unit: read-only ground-truth dumper for staged experiments.
-- Usage (DFHack console): osdf-dump-unit [unit_id]
-- No id: dumps every active unit. Output is one JSON object per line
-- prefixed OSDF-DUMP so harness logs can grep it. Never writes state.
-- Written for OSDF (MIT). Field access is defensive: a missing field
-- in a future structure revision yields null, not a crash mid-run.

local json = require('json')

local function safe(fn)
    local ok, v = pcall(fn)
    if ok then return v end
    return nil
end

local function dump_unit(unit)
    local soul = safe(function() return unit.status.current_soul end)
    local pers = soul and safe(function() return soul.personality end)
    local out = {
        tick = df.global.cur_year_tick,
        year = df.global.cur_year,
        id = unit.id,
        race = unit.race,
        caste = unit.caste,
        pos = {x = unit.pos.x, y = unit.pos.y, z = unit.pos.z},
        name = safe(function() return dfhack.units.getReadableName(unit) end),
        profession = safe(function() return unit.profession end),
        job = safe(function()
            return unit.job.current_job and unit.job.current_job.job_type
        end),
        stress = pers and safe(function() return pers.stress end),
        longterm_stress = pers and safe(function()
            return pers.longterm_stress end),
        facets = pers and safe(function()
            local t = {}
            for k, v in pairs(pers.traits) do t[tostring(k)] = v end
            return t
        end),
        values = pers and safe(function()
            local t = {}
            for _, v in ipairs(pers.values) do
                t[tostring(v.type)] = v.strength
            end
            return t
        end),
        needs = pers and safe(function()
            local t = {}
            for _, n in ipairs(pers.needs) do
                table.insert(t, {id = n.id, focus_level = n.focus_level,
                    need_level = n.need_level})
            end
            return t
        end),
        emotions = pers and safe(function()
            local t = {}
            for _, e in ipairs(pers.emotions) do
                table.insert(t, {type = e.type, strength = e.strength,
                    thought = e.thought, year = e.year,
                    year_tick = e.year_tick})
            end
            return t
        end),
        wounds = safe(function()
            local t = {}
            for _, w in ipairs(unit.body.wounds) do
                local parts = {}
                for _, p in ipairs(w.parts) do
                    table.insert(parts, {
                        body_part_id = p.body_part_id,
                        layer_idx = p.layer_idx,
                        flags = tostring(p.flags),
                    })
                end
                table.insert(t, {id = w.id, parts = parts,
                    pain = w.pain, nausea = w.nausea, dizziness = w.dizziness,
                    paralysis = w.paralysis, numbness = w.numbness,
                    fever = w.fever, infection_level = w.infection_level,
                    age = w.age})
            end
            return t
        end),
        blood = safe(function() return unit.body.blood_count end),
        counters = safe(function()
            local c = unit.counters
            return {pain = c.pain, nausea = c.nausea,
                dizziness = c.dizziness, winded = c.winded,
                stunned = c.stunned, unconscious = c.unconscious,
                hunger_timer = c.hunger_timer,
                thirst_timer = c.thirst_timer,
                sleepiness_timer = c.sleepiness_timer}
        end),
    }
    print('OSDF-DUMP ' .. json.encode(out))
end

local args = {...}
if args[1] then
    local id = tonumber(args[1])
    for _, unit in ipairs(df.global.world.units.all) do
        if unit.id == id then dump_unit(unit) return end
    end
    qerror('no unit with id ' .. tostring(id))
else
    for _, unit in ipairs(df.global.world.units.active) do
        dump_unit(unit)
    end
end
