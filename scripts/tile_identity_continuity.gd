class_name TileIdentityContinuity
extends RefCounted

## Prompt 2.9 sole owner: tile identity/continuity layer
## over Prompt 2 tile data model (host cited by label
## only, restated none of its content). Rows instantiate
## the Prompt 70.29 identity template (cited, never
## redefined); registers 140.17/444.14 cited by label
## only. Every row is candidate, interim, project-chosen
## and non-classic while VERIFY-37.15-identity is open.
## Genuine 0.47.05 interface text names only adventure
## A_ASSUME_IDENTITY_* binds and DESIGNATE_* binds; no
## tile identity, heir, successor or stale-reference
## rule is named in announcements/d_init/init/interface/
## world_gen text, so no classic identity rule is
## claimed and those binds are not generalised.

const VERIFY_ID := "VERIFY-37.15-identity"
const TEMPLATE := "70.29"
const HOST := "2"
const REGISTERS := "140.17/444.14"
const LABEL := "candidate interim project-chosen non-classic"

const TRANSITIONS: Array[String] = [
	"mine", "construct", "deconstruct", "collapse",
	"flood_drain", "freeze_thaw", "smooth_engrave"]
const REFERENCE_CLASSES: Array[String] = [
	"designation", "note", "zone_stockpile",
	"patrol_waypoint", "fluid_pool", "path_cache"]

# Material-identity transitions advance the tile epoch;
# phase/surface transitions do not. A designation binds
# the epoch it was placed in and can never execute in a
# later epoch, so replacement material at the same
# coordinate is a successor occupant, never an heir.
const EPOCH_DELTA := {
	"mine": 1, "construct": 1, "deconstruct": 1,
	"collapse": 1, "flood_drain": 0, "freeze_thaw": 0,
	"smooth_engrave": 0}

const DENOTATION := {
	"designation": "material_anchored",
	"note": "coordinate_anchored",
	"zone_stockpile": "coordinate_anchored",
	"patrol_waypoint": "coordinate_anchored",
	"fluid_pool": "lineage_following",
	"path_cache": "lineage_following"}

const DENOTED_BEFORE := {
	"designation": "the material and job target present "
		+ "at designation time, bound to its epoch",
	"note": "the coordinate the player annotated, "
		+ "whatever material occupies it",
	"zone_stockpile": "coordinate membership in the "
		+ "zone/stockpile tile set",
	"patrol_waypoint": "the coordinate as a route "
		+ "waypoint, while it stands passable",
	"fluid_pool": "the connected fluid body by pool id, "
		+ "with contaminant/temperature/flow attachments",
	"path_cache": "a route through tiles at their "
		+ "passability epochs when cached"}

# Fate per transition|reference class, Prompt 70.29
# vocabulary only: follow, fork, re_point, tombstone,
# drop_with_notice. No class inherits another's fate
# because both happen to store coordinates today.
const FATE := {
	"mine|designation": "tombstone",
	"construct|designation": "drop_with_notice",
	"deconstruct|designation": "drop_with_notice",
	"collapse|designation": "drop_with_notice",
	"flood_drain|designation": "follow",
	"freeze_thaw|designation": "follow",
	"smooth_engrave|designation": "tombstone",
	"mine|note": "follow",
	"construct|note": "follow",
	"deconstruct|note": "follow",
	"collapse|note": "follow",
	"flood_drain|note": "follow",
	"freeze_thaw|note": "follow",
	"smooth_engrave|note": "follow",
	"mine|zone_stockpile": "follow",
	"construct|zone_stockpile": "drop_with_notice",
	"deconstruct|zone_stockpile": "follow",
	"collapse|zone_stockpile": "drop_with_notice",
	"flood_drain|zone_stockpile": "follow",
	"freeze_thaw|zone_stockpile": "follow",
	"smooth_engrave|zone_stockpile": "follow",
	"mine|patrol_waypoint": "follow",
	"construct|patrol_waypoint": "drop_with_notice",
	"deconstruct|patrol_waypoint": "follow",
	"collapse|patrol_waypoint": "drop_with_notice",
	"flood_drain|patrol_waypoint": "follow",
	"freeze_thaw|patrol_waypoint": "follow",
	"smooth_engrave|patrol_waypoint": "follow",
	"mine|fluid_pool": "fork",
	"construct|fluid_pool": "fork",
	"deconstruct|fluid_pool": "re_point",
	"collapse|fluid_pool": "re_point",
	"flood_drain|fluid_pool": "re_point",
	"freeze_thaw|fluid_pool": "follow",
	"smooth_engrave|fluid_pool": "impossible",
	"mine|path_cache": "tombstone",
	"construct|path_cache": "tombstone",
	"deconstruct|path_cache": "tombstone",
	"collapse|path_cache": "tombstone",
	"flood_drain|path_cache": "tombstone",
	"freeze_thaw|path_cache": "tombstone",
	"smooth_engrave|path_cache": "follow"}


static func _heir_rule(ref_class: String) -> String:
	match ref_class:
		"designation":
			return "no heir: replacement material at the " \
				+ "coordinate is a successor occupant, " \
				+ "never the designated material; the " \
				+ "designation tombstones or drops with " \
				+ "notice and never retargets"
		"note":
			return "no heir needed: the coordinate " \
				+ "persists; the note denotes the place, " \
				+ "not the material that left"
		"zone_stockpile":
			return "membership follows the coordinate " \
				+ "while the tile stays a lawful member; " \
				+ "a tile made unlawful drops with notice, " \
				+ "shown as a membership change"
		"patrol_waypoint":
			return "no heir: a waypoint whose tile is " \
				+ "built over or collapsed drops with " \
				+ "notice, never silently moves to a " \
				+ "neighbouring tile"
		"fluid_pool":
			return "merge survivor is the larger-volume " \
				+ "pool, tie to the lower pool id, the " \
				+ "other id tombstoned; split heir is the " \
				+ "largest fragment, tie to the lowest " \
				+ "fragment index, other fragments fork " \
				+ "fresh ids; references re-point to the " \
				+ "fragment containing their anchor tile"
		"path_cache":
			return "no heir: a cache whose passability " \
				+ "epoch changed tombstones and is " \
				+ "recomputed, never resolved through"
	return ""


static func _stale_presentation(ref_class: String,
		fate: String) -> String:
	if fate == "impossible":
		return "no such reference can exist to present"
	match ref_class:
		"designation":
			if fate == "follow":
				return "marker persists on the same " \
					+ "material epoch; execution may be " \
					+ "blocked by fluid/ice, shown blocked, " \
					+ "never retargeted"
			return "marker removed with notice; no marker " \
				+ "is drawn on replacement material"
		"note":
			return "note still anchors the coordinate; " \
				+ "its text is the player's and implies " \
				+ "nothing about current material"
		"zone_stockpile":
			if fate == "follow":
				return "membership highlight persists on " \
					+ "the coordinate"
			return "tile leaves the membership highlight " \
				+ "as a shown membership change, not " \
				+ "discovered later as a missing tile"
		"patrol_waypoint":
			if fate == "follow":
				return "waypoint marker persists; route " \
					+ "revalidates around current passability"
			return "waypoint removed with notice; route " \
				+ "shows the dropped waypoint, never a " \
				+ "silently moved one"
		"fluid_pool":
			return "pool references present the surviving " \
				+ "or forked pool id they re-pointed to; a " \
				+ "tombstoned merged-away id is never " \
				+ "presented as live"
		"path_cache":
			if fate == "follow":
				return "cached route stands; passability " \
					+ "identity did not change"
			return "cached route discarded and recomputed; " \
				+ "no route is drawn through a tile whose " \
				+ "passability identity changed"
	return ""


static func _row(transition: String,
		ref_class: String) -> Dictionary:
	var key := transition + "|" + ref_class
	var fate := str(FATE.get(key, ""))
	var impossible := fate == "impossible"
	var reason := ""
	if impossible:
		reason = "smooth/engrave acts on a solid surface; " \
			+ "a fluid pool denotes a fluid body and no " \
			+ "pool reference attaches to the smoothing " \
			+ "target, so no pool identity transition exists"
	var fluid_rule := "no pool identity in this row; " \
		+ "contaminant/temperature/flow attachments are " \
		+ "the pool row's, never borrowed by analogy"
	if ref_class == "fluid_pool" and not impossible:
		fluid_rule = "merge: larger volume survives, tie " \
			+ "lower id, loser id tombstoned, references " \
			+ "re-point to survivor, contaminant amount " \
			+ "sums, temperature volume-weights, flow " \
			+ "sums; split: largest fragment keeps the " \
			+ "id, others fork fresh ids, references " \
			+ "re-point by anchor fragment, attachments " \
			+ "copy by concentration; freeze/thaw keeps " \
			+ "the same pool id through the ice phase"
	return {
		"entity_class": "tile",
		"identity_key_form": "coordinate plus per-tile " \
			+ "material epoch; fluid pools by pool id",
		"transition": transition,
		"reference_class": ref_class,
		"denoted_before": DENOTED_BEFORE[ref_class],
		"denotation": DENOTATION[ref_class],
		"heir_successor_rule": _heir_rule(ref_class),
		"fate": fate,
		"id_reuse_epoch_rule": "epoch increments on mine/" \
			+ "construct/deconstruct/collapse only, never " \
			+ "reused at a coordinate; pool ids never " \
			+ "reused, forks take fresh ids, merged-away " \
			+ "ids tombstone",
		"epoch_delta": int(EPOCH_DELTA[transition]),
		"stale_reference_presentation":
			_stale_presentation(ref_class, fate),
		"feedback_surface": _stale_presentation(
			ref_class, fate),
		"fluid_merge_split": fluid_rule,
		"impossible": impossible,
		"impossible_reason": reason,
		"label": LABEL,
		"verify_row": VERIFY_ID,
		"template": TEMPLATE,
		"host_cite": HOST,
		"registers_cite": REGISTERS,
	}


static func census() -> Dictionary:
	var rows: Array = []
	for t in TRANSITIONS:
		for c in REFERENCE_CLASSES:
			rows.append(_row(t, c))
	return {"rows": rows, "template": TEMPLATE,
		"host_cite": HOST, "registers_cite": REGISTERS,
		"verify_row": VERIFY_ID, "label": LABEL,
		"hazards": hazard_rows()}


static func hazard_rows() -> Array:
	return [
		{"hazard": "a designation executing on " \
			+ "replacement material no row names",
			"ruling": "repaired: designation binds its " \
				+ "material epoch; construct/collapse/" \
				+ "deconstruct drops it with notice and " \
				+ "epoch mismatch refuses execution",
			"label": LABEL},
		{"hazard": "fluid references surviving a merge " \
			+ "or split onto the wrong pool",
			"ruling": "repaired: printed survivor/heir " \
				+ "rules, references re-point by rule " \
				+ "and anchor fragment, merged-away id " \
				+ "tombstoned and never presented live",
			"label": LABEL},
		{"hazard": "a path cache resolving through a " \
			+ "tile whose passability identity changed",
			"ruling": "repaired: cache binds passability " \
				+ "epoch; every passability transition " \
				+ "tombstones it, invalidation by epoch " \
				+ "change never by age alone",
			"label": LABEL},
		{"hazard": "a reference silently retargeting to " \
			+ "a neighbouring tile of identical material",
			"ruling": "repaired: coordinate mismatch " \
				+ "refuses resolution; identical material " \
				+ "next door inherits nothing",
			"label": LABEL},
		{"hazard": "a stranded reference with no fate " \
			+ "row presenting as if still denoting",
			"ruling": "repaired: every transition/class " \
				+ "pair has a printed fate; unrowed class " \
				+ "or transition refuses resolution",
			"label": LABEL},
	]


static func validate_census() -> Dictionary:
	var errors: Array[String] = []
	var c := census()
	var rows: Array = c["rows"]
	if rows.size() != TRANSITIONS.size() \
			* REFERENCE_CLASSES.size():
		errors.append("census size")
	var seen := {}
	var impossible := 0
	for row in rows:
		var key := str(row["transition"]) + "|" \
			+ str(row["reference_class"])
		if seen.has(key):
			errors.append("duplicate row " + key)
		seen[key] = true
		if bool(row["impossible"]):
			impossible += 1
			if str(row["impossible_reason"]) == "":
				errors.append("impossible without " \
					+ "reason " + key)
		for field in ["entity_class", "identity_key_form",
				"denoted_before", "denotation",
				"heir_successor_rule", "fate",
				"id_reuse_epoch_rule",
				"stale_reference_presentation",
				"feedback_surface", "fluid_merge_split",
				"label", "verify_row", "template"]:
			if not row.has(field) \
					or str(row[field]) == "":
				errors.append("tuple field " + field \
					+ " missing on " + key)
		if row["verify_row"] != VERIFY_ID:
			errors.append("verify row on " + key)
		if not ["coordinate_anchored",
				"material_anchored",
				"lineage_following"].has(
				str(row["denotation"])):
			errors.append("denotation vocabulary " + key)
		if not ["follow", "fork", "re_point",
				"tombstone", "drop_with_notice",
				"impossible"].has(str(row["fate"])):
			errors.append("fate vocabulary " + key)
	if hazard_rows().size() != 5:
		errors.append("hazard rows")
	for h in hazard_rows():
		if str(h["ruling"]) == "" \
				or str(h["label"]) != LABEL:
			errors.append("hazard ruling/label")
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": rows.size(), "impossible": impossible,
		"transitions": TRANSITIONS.size(),
		"reference_classes": REFERENCE_CLASSES.size()}


static func row_for(transition: String,
		ref_class: String) -> Dictionary:
	if not TRANSITIONS.has(transition) \
			or not REFERENCE_CLASSES.has(ref_class):
		return {}
	return _row(transition, ref_class)


## Resolve one reference across one transition. ref:
## {class, coord:[x,y,z], epoch}. Unrowed class or
## transition, impossible pair, and a reference whose
## coordinate is not the transition tile all refuse;
## identical material next door inherits nothing.
static func resolve(ref: Dictionary, transition: String,
		tile_coord: Array) -> Dictionary:
	var ref_class := str(ref.get("class", ""))
	var row := row_for(transition, ref_class)
	if row.is_empty():
		return {"ok": false, "reason": "refused-unrowed"}
	if bool(row["impossible"]):
		return {"ok": false,
			"reason": "refused-impossible"}
	if ref.get("coord", []) != tile_coord:
		return {"ok": false,
			"reason": "refused-coordinate-mismatch"}
	return {"ok": true, "fate": row["fate"],
		"denotation": row["denotation"],
		"epoch_delta": row["epoch_delta"],
		"new_epoch": int(ref.get("epoch", 0))
			+ int(row["epoch_delta"]),
		"stale_reference_presentation":
			row["stale_reference_presentation"]}


## A designation executes only in the material epoch it
## was placed in. Replacement construction at the same
## coordinate is a later epoch and refuses.
static func can_execute_designation(
		designation_epoch: int, tile_epoch: int) -> bool:
	return designation_epoch == tile_epoch


## A path cache is valid only at the passability epoch
## it was computed in; age never validates it.
static func path_cache_valid(cache_epoch: int,
		passability_epoch: int) -> bool:
	return cache_epoch == passability_epoch


## Compose fates across a transition sequence. Terminal
## fates (tombstone, drop_with_notice) never resurrect
## under later transitions.
static func apply_sequence(ref: Dictionary,
		transitions: Array, tile_coord: Array) -> Dictionary:
	var epoch := int(ref.get("epoch", 0))
	var fate := "follow"
	var terminal := false
	var history: Array = []
	for t in transitions:
		if terminal:
			history.append([t, fate + "-stands"])
			continue
		var r := resolve({"class": ref.get("class", ""),
			"coord": ref.get("coord", []),
			"epoch": epoch}, str(t), tile_coord)
		if not bool(r["ok"]):
			return {"ok": false, "reason": r["reason"],
				"history": history}
		fate = str(r["fate"])
		epoch = int(r["new_epoch"])
		history.append([t, fate])
		if fate == "tombstone" \
				or fate == "drop_with_notice":
			terminal = true
	return {"ok": true, "fate": fate, "epoch": epoch,
		"terminal": terminal, "history": history}


## Pool merge: larger volume survives, tie lower id.
## Attachments: contaminant amount and flow sum,
## temperature volume-weights (kept as weighted total
## over volume, exact). Loser id tombstones.
static func merge_pools(a: Dictionary,
		b: Dictionary) -> Dictionary:
	var va := int(a.get("volume", 0))
	var vb := int(b.get("volume", 0))
	if va <= 0 or vb <= 0:
		return {"ok": false, "reason": "refused-volume"}
	var survivor := a
	var loser := b
	if vb > va or (vb == va
			and int(b["id"]) < int(a["id"])):
		survivor = b
		loser = a
	return {"ok": true,
		"survivor_id": int(survivor["id"]),
		"tombstoned_id": int(loser["id"]),
		"volume": va + vb,
		"contaminant_amount":
			int(a.get("contaminant_amount", 0))
			+ int(b.get("contaminant_amount", 0)),
		"temperature_weighted_total":
			int(a.get("temperature", 0)) * va
			+ int(b.get("temperature", 0)) * vb,
		"flow": int(a.get("flow", 0))
			+ int(b.get("flow", 0)),
		"reference_fate": "re_point"}


## Pool split: largest fragment keeps the id (tie lowest
## fragment index), other fragments fork fresh ids from
## next_id. A reference re-points to the fragment
## containing its anchor tile. Attachments copy by
## concentration: amount scales with fragment volume,
## kept exact as numerator over pool volume.
static func split_pool(pool: Dictionary,
		fragments: Array, next_id: int) -> Dictionary:
	var volume := int(pool.get("volume", 0))
	if volume <= 0 or fragments.is_empty():
		return {"ok": false, "reason": "refused-split"}
	var total := 0
	var heir := 0
	for i in fragments.size():
		var fv := int(fragments[i].get("volume", 0))
		if fv <= 0:
			return {"ok": false,
				"reason": "refused-fragment-volume"}
		total += fv
		if fv > int(fragments[heir].get("volume", 0)):
			heir = i
	if total != volume:
		return {"ok": false,
			"reason": "refused-volume-not-conserved"}
	var out: Array = []
	var fork_id := next_id
	var anchor_pool_id := -1
	for i in fragments.size():
		var fv := int(fragments[i]["volume"])
		var fid := int(pool["id"]) if i == heir \
			else fork_id
		if i != heir:
			fork_id += 1
		if bool(fragments[i].get("contains_anchor",
				false)):
			anchor_pool_id = fid
		out.append({"id": fid, "volume": fv,
			"heir": i == heir,
			"contaminant_numerator":
				int(pool.get("contaminant_amount", 0))
				* fv,
			"contaminant_denominator": volume,
			"temperature": int(pool.get(
				"temperature", 0)),
			"flow_numerator":
				int(pool.get("flow", 0)) * fv,
			"flow_denominator": volume})
	return {"ok": true, "fragments": out,
		"heir_index": heir,
		"anchor_pool_id": anchor_pool_id,
		"next_id": fork_id,
		"reference_fate": "re_point"}
