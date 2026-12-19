-- osdf-dump-tile: read-only tile ground-truth dumper for staged
-- experiments. One JSON line prefixed OSDF-DUMP.
-- Usage (DFHack console): osdf-dump-tile x y z
-- Written for OSDF (MIT). Defensive field access throughout.
-- Validated live 2026-12-19 (DF 0.47.05 + DFHack 0.47.05-r8):
-- tile (97,95,175) in the staged clean-base fort read back as
-- tiletype 394 "light grass", flow_size 0,
-- temperature_1 = temperature_2 = 10041 (degrees Urist).

local json = require('json')

local function safe(fn)
    local ok, v = pcall(fn)
    if ok then return v end
    return nil
end

local args = {...}
local x, y, z = tonumber(args[1]), tonumber(args[2]), tonumber(args[3])
if not (x and y and z) then
    qerror('usage: osdf-dump-tile x y z')
end

local pos = xyz2pos(x, y, z)
local block = dfhack.maps.getTileBlock(pos)
if not block then
    qerror('no map block at ' .. x .. ',' .. y .. ',' .. z)
end
local lx, ly = x % 16, y % 16
local tt = block.tiletype[lx][ly]
local des = block.designation[lx][ly]
local occ = safe(function() return block.occupancy[lx][ly] end)

local out = {
    tick = df.global.cur_year_tick,
    year = df.global.cur_year,
    pos = {x = x, y = y, z = z},
    block_pos = {x = block.map_pos.x, y = block.map_pos.y,
        z = block.map_pos.z},
    tiletype = tt,
    tiletype_caption = safe(function()
        return df.tiletype.attrs[tt].caption end),
    flow_size = safe(function() return des.flow_size end),
    flow_forbid = safe(function() return des.flow_forbid end),
    liquid_type = safe(function() return des.liquid_type end),
    hidden = safe(function() return des.hidden end),
    light = safe(function() return des.light end),
    subterranean = safe(function() return des.subterranean end),
    outside = safe(function() return des.outside end),
    temperature_1 = safe(function()
        return block.temperature_1[lx][ly] end),
    temperature_2 = safe(function()
        return block.temperature_2[lx][ly] end),
    unit_present = occ and safe(function() return occ.unit end),
    item_present = occ and safe(function() return occ.item end),
}

print('OSDF-DUMP ' .. json.encode(out))
