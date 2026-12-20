class_name ReclaimUnretire
extends RefCounted

## Vertical slice Step 6 sole owner: persistent sites, retire/abandon/
## death endings, R reclaim/unretire list, two-week advance and the
## lump transforms on unretire/reclaim. Research:
## research-20261220-embark-step6.md (DF2014 reclaim page oldid
## 216920 + R1 offscreen §6).
##
## Genuine pins: retire=inhabited/unretire, abandon+fall=ruin/reclaim;
## R list + Tab history; reclaim prepare identical same points, fresh
## party/wagon on the OLD map, old items forbidden+strewn, buildings
## stand reclaim-needed, stockpiles gone, barrel food/alcohol gone,
## livestock dead; unretire no prepare, positions/labours/settings
## conserved, pasture assignments cleared, pending constructions and
## designations removed, dwarves scattered, caged uncaged; advance
## exactly 16,800 ticks (two weeks) each entry.
## Interim (VERIFY row this step): list layout/strings, scatter and
## dwarf-scatter distributions, raw-food scope, retired drift while
## away, conquest-while-retired, ghost/enemy detail, worldgen-ruin
## local generation.

const ADVANCE_TICKS := 14 * 1200
const GENUINE := {
	"retire_unretire_abandon_reclaim_evidenced": true,
	"r_list_tab_history_evidenced": true,
	"reclaim_prepare_same_points_evidenced": true,
	"unretire_no_prepare_evidenced": true,
	"advance_two_weeks_evidenced": true,
	"reclaim_losses_evidenced": true,
	"unretire_transforms_evidenced": true,
	"list_layout_evidenced": false,
	"scatter_distribution_evidenced": false,
	"retired_drift_evidenced": false,
	"conquest_while_retired_evidenced": false,
}

static func _hash(n: int) -> int:
	var x: int = (n * 2654435761) & 0x7fffffff
	x = (x ^ (x >> 13)) * 1274126177 & 0x7fffffff
	return x ^ (x >> 16)

## All persistent ended sites in a world record, incl. legacy
## fortress_sim+fortress_retired saves synthesised as one site.
static func sites(record: Dictionary) -> Array:
	var out: Array = []
	var seen := {}
	for s in record.get("persistent_sites", []):
		if s is Dictionary and not (s.get("sim", {}) as Dictionary).is_empty():
			out.append((s as Dictionary).duplicate(true))
			seen[str(s.get("id", ""))] = true
	var legacy: Variant = record.get("fortress_sim", {})
	if legacy is Dictionary and not (legacy as Dictionary).is_empty() \
			and str(record.get("active_mode", "")) != "fortress" \
			and not seen.has("legacy"):
		out.append({
			"id": "legacy",
			"name": str(record.get("fortress_name", "Fortress")),
			"group": str(record.get("group_name", "")),
			"kind": "retired" if bool(record.get("fortress_retired", false)) else "ruin",
			"reg_x": -1, "reg_y": -1,
			"year": int(record.get("start_year", 251)),
			"tick": int((legacy as Dictionary).get("tick", 0)),
			"history": "Retired fortress." if bool(record.get("fortress_retired", false)) else "Ruined fortress.",
			"sim": (legacy as Dictionary).duplicate(true),
		})
	out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return str(a["name"]) < str(b["name"]))
	return out

static func site_by_id(record: Dictionary, site_id: String) -> Dictionary:
	for s in sites(record):
		if str(s["id"]) == site_id:
			return s
	return {}

## Record an ending. kind: retired | ruin. Fortress persists in the
## world record; active fortress_sim clears (site holds the state).
static func end_site(record: Dictionary, sim_dict: Dictionary,
		kind: String, reg_x: int = -1, reg_y: int = -1,
		history: String = "") -> Dictionary:
	var rec: Dictionary = record.duplicate(true)
	var name: String = str(sim_dict.get("fortress_name",
		rec.get("fortress_name", "Fortress")))
	var site_id: String = "site_%s_%d" % [name.to_lower().replace(" ", "_"),
		int(sim_dict.get("tick", 0))]
	var kept: Array = []
	for s in rec.get("persistent_sites", []):
		if s is Dictionary and str(s.get("name", "")) != name:
			kept.append(s)
	kept.append({
		"id": site_id, "name": name,
		"group": str(sim_dict.get("group_name", rec.get("group_name", ""))),
		"kind": kind, "reg_x": reg_x, "reg_y": reg_y,
		"year": int(sim_dict.get("start_year", rec.get("start_year", 251))),
		"tick": int(sim_dict.get("tick", 0)),
		"history": history if history != "" else (
			"Retired in year %d." % int(sim_dict.get("start_year", 251))
			if kind == "retired" else
			"Fell to ruin in year %d." % int(sim_dict.get("start_year", 251))),
		"sim": sim_dict.duplicate(true),
	})
	rec["persistent_sites"] = kept
	rec["fortress_sim"] = {}
	rec["fortress_retired"] = kind == "retired"
	rec["active_mode"] = ""
	return rec

## Remove a site (it becomes the active fortress again).
static func take_site(record: Dictionary, site_id: String) -> Dictionary:
	var rec: Dictionary = record.duplicate(true)
	var kept: Array = []
	for s in rec.get("persistent_sites", []):
		if s is Dictionary and str(s.get("id", "")) != site_id:
			kept.append(s)
	rec["persistent_sites"] = kept
	rec["fortress_retired"] = false
	return rec

static func _is_raw_food(it: Dictionary) -> bool:
	var k: String = str(it.get("kind", "")).to_lower()
	var n: String = str(it.get("name", "")).to_lower()
	if k in ["drink", "seeds"]:
		return true
	if k == "food" and not n.contains("prepared"):
		return true
	return false

## Unretire lump transforms on a serialized sim. Returns new dict.
static func apply_unretire(sim_dict: Dictionary) -> Dictionary:
	var d: Dictionary = sim_dict.duplicate(true)
	d["tick"] = int(d.get("tick", 0)) + ADVANCE_TICKS
	# Raw food gone; prepared meals and seeds-in-buildings interim:
	# seeds kept (R1: seeds preserved), drink/raw food removed.
	var items: Array = []
	for it in d.get("items", []):
		if it is Dictionary:
			var k: String = str(it.get("kind", "")).to_lower()
			if k == "drink":
				continue
			if k == "food" and not str(it.get("name", "")).to_lower().contains("prepared"):
				continue
			items.append(it)
	d["items"] = items
	# Pasture assignments cleared, pastures remain.
	for z in d.get("zones", []):
		if z is Dictionary and str(z.get("type", z.get("kind", ""))).to_lower().contains("pasture"):
			z["assigned"] = []
			z["assigned_ids"] = []
			z["animals"] = []
	# Pending constructions removed; designations/jobs not conserved.
	var blds: Array = []
	for b in d.get("buildings", []):
		if b is Dictionary and str(b.get("status", "")).to_lower() in ["pending", "planned", "designated"]:
			continue
		blds.append(b)
	d["buildings"] = blds
	d["jobs"] = []
	# Dwarves scattered deterministically around their old position;
	# caged creatures uncaged in place. Labours conserved untouched.
	for c in d.get("creatures", []):
		if c is Dictionary:
			if bool(c.get("caged", false)):
				c["caged"] = false
			if str(c.get("species", "")) == "dwarf" \
					and str(c.get("faction", "")) == "fortress":
				var h: int = _hash(int(c.get("id", 0)) * 31 + int(d["tick"]))
				c["x"] = maxi(1, int(c.get("x", 1)) + (h % 21) - 10)
				c["y"] = maxi(1, int(c.get("y", 1)) + ((h >> 8) % 21) - 10)
				c["job_id"] = 0
				c["path"] = []
	d["reclaim_state"] = {"kind": "unretired", "advance_ticks": ADVANCE_TICKS}
	return d

## Reclaim lump transforms: old map kept, losses applied, then the
## fresh party (creatures/items/buildings from a fresh embark sim
## dict) transplanted with fresh ids. Returns new dict.
static func apply_reclaim(sim_dict: Dictionary, party: Dictionary) -> Dictionary:
	var d: Dictionary = sim_dict.duplicate(true)
	d["tick"] = int(d.get("tick", 0)) + ADVANCE_TICKS
	# Old living fortress creatures gone (emigrated/dead); corpses and
	# non-fortress occupants remain (enemies may lurk).
	var creatures: Array = []
	for c in d.get("creatures", []):
		if c is Dictionary and str(c.get("faction", "")) == "fortress" \
				and int(c.get("hp", 100)) > 0 \
				and str(c.get("state", "")).to_lower() != "dead":
			continue
		creatures.append(c)
	# Old items: barrel food/alcohol gone, rest forbidden + strewn.
	var items: Array = []
	for it in d.get("items", []):
		if it is Dictionary:
			if _is_raw_food(it) and str(it.get("kind", "")).to_lower() != "seeds":
				continue
			var h: int = _hash(int(it.get("id", 0)) * 17 + int(d["tick"]))
			it["forbidden"] = true
			it["in_wagon"] = false
			it["x"] = maxi(1, int(it.get("x", 1)) + (h % 41) - 20)
			it["y"] = maxi(1, int(it.get("y", 1)) + ((h >> 8) % 41) - 20)
			items.append(it)
	# Buildings stand, reclaim-needed; stockpiles gone; jobs gone.
	for b in d.get("buildings", []):
		if b is Dictionary:
			b["forbidden"] = true
			b["reclaim_needed"] = true
	d["stockpile_defs"] = []
	d["jobs"] = []
	# Transplant fresh party with ids above every existing id.
	var next_c: int = int(d.get("next_creature_id", 1))
	var next_i: int = int(d.get("next_item_id", 1))
	var next_b: int = int(d.get("next_building_id", 1))
	for c in creatures:
		next_c = maxi(next_c, int(c.get("id", 0)) + 1)
	for it in items:
		next_i = maxi(next_i, int(it.get("id", 0)) + 1)
	for b in d.get("buildings", []):
		next_b = maxi(next_b, int(b.get("id", 0)) + 1)
	var party_dwarves := 0
	for c in party.get("creatures", []):
		if c is Dictionary:
			var nc: Dictionary = (c as Dictionary).duplicate(true)
			nc["id"] = next_c; next_c += 1
			nc["forbidden"] = false
			creatures.append(nc)
			if str(nc.get("species", "")) == "dwarf":
				party_dwarves += 1
	var buildings: Array = (d.get("buildings", []) as Array).duplicate(true)
	for b in party.get("buildings", []):
		if b is Dictionary and str(b.get("kind", "")) == "embark_wagon":
			var nb: Dictionary = (b as Dictionary).duplicate(true)
			nb["id"] = next_b; next_b += 1
			nb["forbidden"] = false
			nb["reclaim_needed"] = false
			buildings.append(nb)
	for it in party.get("items", []):
		if it is Dictionary:
			var ni: Dictionary = (it as Dictionary).duplicate(true)
			ni["id"] = next_i; next_i += 1
			ni["forbidden"] = false
			items.append(ni)
	d["creatures"] = creatures
	d["items"] = items
	d["buildings"] = buildings
	d["next_creature_id"] = next_c
	d["next_item_id"] = next_i
	d["next_building_id"] = next_b
	d["reclaim_state"] = {"kind": "reclaimed",
		"advance_ticks": ADVANCE_TICKS, "party_dwarves": party_dwarves}
	return d

static func census(record: Dictionary) -> Dictionary:
	var ss: Array = sites(record)
	var retired := 0
	for s in ss:
		if str(s["kind"]) == "retired":
			retired += 1
	return {"sites": ss.size(), "retired": retired,
		"ruins": ss.size() - retired, "advance_ticks": ADVANCE_TICKS}
