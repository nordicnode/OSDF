class_name TileFeatureDistribution
extends RefCounted

## Prompt 2.10 sole owner: per-tile random features,
## distribution, spatial correlation and streak extremes.
## Host Prompt 2 cited by label only, restated none;
## randomness template Prompt 70.30 and notation Prompt
## 1.3 cited, never redefined; registers 140.18/444.15
## cited by label only. Every row is candidate, interim,
## project-chosen and non-classic while
## VERIFY-38.16-tile-feature-distribution is open.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only [WALKING_SPREADS_SPATTER_DWF:NO]
## and [WALKING_SPREADS_SPATTER_ADV:YES] in d_init,
## arena clear-spatter and seed-cap tokens; no per-tile
## feature distribution, per-tick probability form,
## spatial correlation, streak bound, seed-continuity or
## reroll rule is named in announcements/d_init/init/
## interface/world_gen text, so no classic distribution
## rule is claimed and those tokens are not generalised.

const VERIFY_ID := "VERIFY-38.16-tile-feature-distribution"
const TEMPLATE := "70.30"
const NOTATION := "1.3"
const HOST := "2"
const REGISTERS := "140.18/444.15"
const LABEL := "candidate interim project-chosen non-classic"

const FEATURES: Array[String] = [
	"flora_growth", "contamination_onset", "wear_onset",
	"rot_onset", "ignition_onset", "snow_frost_cover"]
const TILE_STATES: Array[String] = [
	"surface_soil", "surface_stone", "underground_floor",
	"constructed_floor", "wall", "fluid_covered"]

# Spatial correlation per feature: independent,
# clustered (patch inputs) or spreading (neighbour
# inputs). No row inherits another's correlation.
const CORRELATION := {
	"flora_growth": "clustered",
	"contamination_onset": "spreading",
	"wear_onset": "independent",
	"rot_onset": "spreading",
	"ignition_onset": "spreading",
	"snow_frost_cover": "clustered"}

# Interim per-tick Bernoulli numerator over 100000,
# Prompt 1.3 notation: Bernoulli(p) on support {0,1},
# endpoints 0 and 1 explicit, waiting time geometric
# with tick grain. These are project-chosen interim
# values, never presented as classic odds.
const P_NUM := {
	"flora_growth": 100,
	"contamination_onset": 50,
	"wear_onset": 20,
	"rot_onset": 40,
	"ignition_onset": 10,
	"snow_frost_cover": 500}
const P_DEN := 100000
# Spreading neighbour step per affected 4-neighbour,
# capped; clustered patch activation share.
const NEIGHBOUR_STEP_NUM := 2000
const P_CAP_NUM := 20000
const PATCH_SIZE := 4
const PATCH_ACTIVE_NUM := 30
const PATCH_ACTIVE_DEN := 100

# Impossible feature x tile-state combinations, printed
# with reasons; every other combination is a row.
const IMPOSSIBLE := {
	"flora_growth|wall": "growth needs a floor surface; " \
		+ "a wall tile carries no floor growth",
	"flora_growth|fluid_covered": "submerged floor " \
		+ "carries no surface flora growth onset",
	"flora_growth|constructed_floor": "constructed " \
		+ "floor carries no soil flora growth onset",
	"wear_onset|fluid_covered": "wear onset is a " \
		+ "traffic/surface process; a fluid-covered tile " \
		+ "takes no wear draw",
	"ignition_onset|fluid_covered": "a fluid-covered " \
		+ "tile cannot ignite while covered",
	"snow_frost_cover|underground_floor": "snow/frost " \
		+ "cover needs sky exposure; underground floor " \
		+ "is never sky-exposed",
	"snow_frost_cover|wall": "cover settles on floors, " \
		+ "not wall faces",
	"snow_frost_cover|fluid_covered": "fluid surface " \
		+ "freezing is a phase transition, not a cover " \
		+ "draw on the covered tile"}

# Fate of held feature state under transitions, rowed
# per feature: held, cleared or epoch_reset. Load,
# reveal, conceal and revisit hold every feature.
const TRANSITION_FATE := {
	"dig": {"flora_growth": "cleared",
		"contamination_onset": "held",
		"wear_onset": "epoch_reset",
		"rot_onset": "held",
		"ignition_onset": "cleared",
		"snow_frost_cover": "cleared"},
	"construct": {"flora_growth": "cleared",
		"contamination_onset": "held",
		"wear_onset": "epoch_reset",
		"rot_onset": "cleared",
		"ignition_onset": "held",
		"snow_frost_cover": "cleared"}}

const HELD_TRANSITIONS: Array[String] = [
	"save_load", "reveal", "conceal", "revisit",
	"mode_transfer"]


static func _inputs(feature: String) -> String:
	match feature:
		"flora_growth":
			return "tile material (soil), patch cell, " \
				+ "season; neighbours not a direct input"
		"contamination_onset":
			return "affected 4-neighbours, exposure; " \
				+ "season not an input"
		"wear_onset":
			return "traffic exposure of the tile alone; " \
				+ "neighbours, material, season not inputs"
		"rot_onset":
			return "affected 4-neighbours, material; " \
				+ "season not an input"
		"ignition_onset":
			return "burning 4-neighbours, material " \
				+ "flammability; season not an input"
		"snow_frost_cover":
			return "sky exposure, patch cell, season; " \
				+ "neighbours not a direct input"
	return ""


static func _row(feature: String,
		tile_state: String) -> Dictionary:
	var key := feature + "|" + tile_state
	var impossible := IMPOSSIBLE.has(key)
	var corr := str(CORRELATION[feature])
	return {
		"feature": feature,
		"tile_state": tile_state,
		"impossible": impossible,
		"impossible_reason": str(IMPOSSIBLE.get(key, "")),
		# Full Prompt 70.30 tuple, cited not redefined.
		"outcome": "onset 0/1 per tile per tick",
		"host": HOST,
		"family": "Bernoulli per tick, geometric waiting",
		"support": "{0,1} per tile; region count " \
			+ "0..tile_count",
		"endpoints": "0 and 1 explicit, both reachable " \
			+ "only as rowed; truncation none",
		"weights": "Bernoulli(p=%d/%d) interim"
			% [int(P_NUM[feature]), P_DEN],
		"seed_source": "world seed, tile-keyed draw",
		"stream_identity": "tile-keyed substream " \
			+ "feature|coord|tick; no shared stream",
		"roll_moment": "once per tile per tick while " \
			+ "eligible and not yet onset",
		"reroll_moment": "none: no reroll surface is " \
			+ "permitted; load/reveal/revisit hold",
		"continuity": "held across save/load, reveal, " \
			+ "conceal, revisit, mode transfer",
		"streak_bounds": "whole level only if every " \
			+ "tile independently onsets (p^N), never " \
			+ "one shared roll; never-appearing region " \
			+ "permitted within support; checkerboard "
			+ ("excluded as stable clustered pattern"
				if corr == "clustered" else
				"permitted transient, not stable"),
		"visible_internal": "presence shown only on " \
			+ "revealed tiles; odds/correlation/seed " \
			+ "never player-visible; unrevealed pattern " \
			+ "leaks nothing",
		"verify_id": VERIFY_ID,
		"label": LABEL,
		"template": TEMPLATE,
		"notation": NOTATION,
		"registers": REGISTERS,
		"distribution": "Bernoulli(p) per tick, " \
			+ "geometric waiting time, tick grain",
		"inputs": _inputs(feature),
		"spatial_correlation": corr,
		"extremes": "per tile {0,1}; per region " \
			+ "0..tile_count, unbounded streak length " \
			+ "in ticks stated, no silent bound",
		"draw_keying": "tile",
		"hazard_ruling": "repaired, labelled interim: " \
			+ "excluded correlation, whole-level " \
			+ "single-roll streak and reload/reveal/" \
			+ "revisit reroll are refused",
	}


static func census() -> Dictionary:
	var rows: Array = []
	for f in FEATURES:
		for s in TILE_STATES:
			rows.append(_row(f, s))
	return {"rows": rows, "template": TEMPLATE,
		"host_cite": HOST, "registers_cite": REGISTERS,
		"verify_id": VERIFY_ID}


static func row_for(feature: String,
		tile_state: String) -> Dictionary:
	if not FEATURES.has(feature) \
			or not TILE_STATES.has(tile_state):
		return {}
	return _row(feature, tile_state)


static func validate_census() -> Dictionary:
	var errors: Array[String] = []
	var c := census()
	var rows: Array = c["rows"]
	var impossible := 0
	var fields := ["outcome", "host", "family", "support",
		"endpoints", "weights", "seed_source",
		"stream_identity", "roll_moment", "reroll_moment",
		"continuity", "streak_bounds", "visible_internal",
		"verify_id", "label", "distribution", "inputs",
		"spatial_correlation", "extremes", "draw_keying",
		"hazard_ruling"]
	for r in rows:
		if bool(r["impossible"]):
			impossible += 1
			if str(r["impossible_reason"]) == "":
				errors.append("impossible without reason "
					+ str(r["feature"]))
		for f in fields:
			if str(r.get(f, "")) == "":
				errors.append("missing " + f + " "
					+ str(r["feature"]))
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": rows.size(), "impossible": impossible,
		"features": FEATURES.size(),
		"tile_states": TILE_STATES.size()}


# Deterministic tile-keyed uniform in [0, P_DEN).
# Keyed to seed|feature|coord|tick only, so adding,
# removing or revealing other tiles cannot shift this
# tile's outcome; there is no shared-stream coupling.
static func _mix(x: int) -> int:
	var v := x
	v = (v ^ (v >> 30)) * -4658895280553007687
	v = (v ^ (v >> 27)) * -7723592293110705685
	return v ^ (v >> 31)


static func draw_num(seed_value: int, feature: String,
		x: int, y: int, z: int, tick: int) -> int:
	var code := FEATURES.find(feature) + 1
	var h := _mix(seed_value * 1000003 + code * 9176
		+ x * 131 + y * 8191 + z * 131071 + tick * 524287)
	return absi(h % P_DEN)


static func patch_active(seed_value: int, feature: String,
		x: int, y: int, z: int) -> bool:
	var px := floori(float(x) / float(PATCH_SIZE))
	var py := floori(float(y) / float(PATCH_SIZE))
	var code := FEATURES.find(feature) + 1
	var h := _mix(seed_value * 999983 + code * 31337
		+ px * 131 + py * 8191 + z * 131071)
	return absi(h % PATCH_ACTIVE_DEN) < PATCH_ACTIVE_NUM


# Effective per-tick numerator for one tile. Spreading
# adds the rowed neighbour step per affected neighbour,
# capped; clustered inactive patches draw at one tenth
# of base (integer floor, minimum 1 while eligible);
# independent ignores neighbours and patch entirely.
static func effective_p_num(feature: String,
		affected_neighbours: int,
		patch_is_active: bool) -> int:
	if not P_NUM.has(feature):
		return -1
	var base := int(P_NUM[feature])
	match str(CORRELATION[feature]):
		"spreading":
			return mini(P_CAP_NUM, base
				+ maxi(0, affected_neighbours)
				* NEIGHBOUR_STEP_NUM)
		"clustered":
			if patch_is_active:
				return base * 10
			return maxi(1, base / 10)
	return base


static func onset(seed_value: int, feature: String,
		tile_state: String, x: int, y: int, z: int,
		tick: int, affected_neighbours: int = 0) -> Dictionary:
	var row := row_for(feature, tile_state)
	if row.is_empty():
		return {"ok": false, "reason": "unrowed feature " \
			+ "or tile state refused"}
	if bool(row["impossible"]):
		return {"ok": false, "reason": "impossible " \
			+ "combination refused: "
			+ str(row["impossible_reason"])}
	var p := effective_p_num(feature,
		affected_neighbours,
		patch_active(seed_value, feature, x, y, z))
	var d := draw_num(seed_value, feature, x, y, z, tick)
	return {"ok": true, "onset": d < p, "draw": d, "p_num": p}


# Hazard refusals: a claimed draw source that the rows
# exclude is refused, never silently preserved.
static func resolve_claimed_source(feature: String,
		claimed_source: String) -> Dictionary:
	if not FEATURES.has(feature):
		return {"ok": false, "reason": "unrowed feature"}
	if claimed_source in ["shared_stream",
			"whole_level_single_roll", "reroll_on_load",
			"reroll_on_reveal", "reroll_on_revisit",
			"neighbour_copy"]:
		return {"ok": false, "reason": "excluded source "
			+ claimed_source + " refused, repaired " \
			+ "labelled interim"}
	if claimed_source != "tile_keyed":
		return {"ok": false, "reason": "unrowed source "
			+ claimed_source + " refused"}
	return {"ok": true, "source": "tile_keyed"}


# Held-state transitions. State is a Dictionary
# feature -> bool onset. Held transitions return the
# state unchanged (load never rerolls); dig/construct
# apply the rowed per-feature fate.
static func apply_transition(state: Dictionary,
		transition: String) -> Dictionary:
	if HELD_TRANSITIONS.has(transition):
		return {"ok": true, "state": state.duplicate(),
			"rerolled": false}
	if not TRANSITION_FATE.has(transition):
		return {"ok": false, "reason": "unrowed " \
			+ "transition refused"}
	var out := state.duplicate()
	var fates: Dictionary = TRANSITION_FATE[transition]
	for f in out.keys():
		if not FEATURES.has(str(f)):
			return {"ok": false, "reason": "unrowed " \
				+ "feature in state refused"}
		if str(fates[str(f)]) in ["cleared",
				"epoch_reset"]:
			out[f] = false
	return {"ok": true, "state": out, "rerolled": false}


# Acceptance sampling, stated before results are read:
# uniform field, pinned seed set, one epoch draw per
# tile at an amplified interim p for measurability is
# NOT used; instead onset is sampled over fixed ticks
# at rowed p and counts must sit inside the pre-stated
# binomial tolerance band mean +/- 6 sd (floor 10).
static func sample_field(seed_value: int, feature: String,
		tile_state: String, width: int, height: int,
		ticks: int) -> Dictionary:
	if row_for(feature, tile_state).is_empty() \
			or bool(row_for(feature, tile_state)
				["impossible"]):
		return {"ok": false, "reason": "unrowed or " \
			+ "impossible sampling refused"}
	var affected := {}
	var count := 0
	for tick in ticks:
		for y in height:
			for x in width:
				var key := "%d,%d" % [x, y]
				if affected.has(key):
					continue
				var n := 0
				for d in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
					if affected.has("%d,%d"
							% [x + d[0], y + d[1]]):
						n += 1
				var r := onset(seed_value, feature,
					tile_state, x, y, 0, tick, n)
				if bool(r["onset"]):
					affected[key] = true
					count += 1
	return {"ok": true, "count": count,
		"tiles": width * height, "affected": affected}
