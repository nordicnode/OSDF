class_name AutosaveRecovery
extends RefCounted

## Prompt 20.11 sole owner: autosave recovery contract --
## rotation depth against disaster timescale, save-back on
## autosave (dated AUTOBACKUP copy) load, warning-or-silence,
## branch identity after recovery, and pre-rotation
## validation so a broken live state cannot rotate every
## recovery slot to broken copies.
##
## Exact-DF evidence first (genuine 0.47.05 data/init/
## d_init.txt, quoted at Prompt 20/20.1/20.2): AUTOSAVE
## NONE/SEASONAL/YEARLY "updates your save at these
## intervals"; AUTOBACKUP YES copies "the updated save to
## another folder so that you'll have several copies of
## your world at different times"; defaults [AUTOSAVE:NONE]
## [AUTOBACKUP:YES] [AUTOSAVE_PAUSE:NO]. Classic therefore
## has no separate rotating autosave slots to deepen: the
## active save updates in place (20.1/20.2, cited) and the
## recovery horizon is the AUTOBACKUP copies. The spec's
## slot-rotation framing is read through that pinned form,
## never built as invented slots. Depth figures below are
## this project's shipped form (internal depth 3, Prompt 20
## BACKUP_DEPTH; dated copies accumulating, Prompt 20.2)
## printed with their span arithmetic; whether classic
## retention/warning/save-back matches is unpinned behind
## the VERIFY rows, so this prompt reports PARTIAL and the
## loss-class save-back row blocks consumer Checks citing it.
##
## Hazard printed, not softened: loading a dated copy makes
## that folder the save target (20.2 interim), so the next
## save/autosave overwrites the very copy recovered from.
## No warning, confirmation, protected slot, pinning or
## copy-on-load safeguard is added while the loss-class row
## is open; ruled silence is the interim, labelled interim.

const TICKS_PER_SEASON := 100800
const TICKS_PER_YEAR := 403200
const INTERNAL_DEPTH := 3
const FORBIDDEN_SURFACES: Array[String] = [
	"protected_slot", "pin_save", "copy_on_load_prompt",
	"rotation_warning", "timeline_save", "slot_browser",
]
const VRF_ROWS: Array = [
	{
		"id": "VRF-20.11-rotation-depth",
		"owner": "20.11",
		"type": "verify-decision",
		"deadline": "before long fortresses are played from 20.x saves",
		"interim": "candidate interim project-chosen non-classic; active save updates in place, internal AUTOBACKUP depth 3 previous saves, dated AUTOBACKUP copies accumulate unbounded; seasonal internal horizon 3 seasons/302400 ticks, yearly 3 years/1209600 ticks, dated copies extend horizon disk-bound; classic retention depth not staged",
		"evidence": "genuine d_init AUTOSAVE/AUTOBACKUP wording and defaults pinned at 20/20.1/20.2; no staged genuine rotation series yet",
	},
	{
		"id": "VRF-20.11-save-back",
		"owner": "20.11",
		"type": "verify-decision-loss-class",
		"deadline": "before long fortresses are played from 20.x saves",
		"interim": "candidate interim project-chosen non-classic LOSS-CLASS; loading a dated AUTOBACKUP copy makes that folder the save target, next save/autosave overwrites the recovered copy itself, remaining dated copies untouched, NO warning or confirmation on load or before rotation consumes the last pre-disaster slot, no protected slot/pinning/copy-on-load; classic save-back destination and warning-or-silence not staged",
		"evidence": "genuine d_init wording pinned; no staged genuine load-a-backup-then-save observation yet",
	},
	{
		"id": "VRF-20.11-branch-identity",
		"owner": "20.11",
		"type": "verify-decision",
		"deadline": "before long fortresses are played from 20.x saves",
		"interim": "candidate interim project-chosen non-classic; branch_generation marker incremented on recovery-load, newest defined by branch then tick never wall clock, abandoned lower-branch states kept listed but never offered as newest after recovery, rotation never destroys the pre-recovery newest slot in the same cycle",
		"evidence": "Round-22 tuple owner 20.14 cited; classic branch identity unobservable in classic folder form, not staged",
	},
	{
		"id": "VRF-20.11-autosave-rotation-corruption",
		"owner": "20.11",
		"type": "verify-decision",
		"deadline": "before long fortresses are played from 20.x saves",
		"interim": "candidate interim project-chosen non-classic; pre-rotation validation of incoming fortress state (tick present/non-negative, creature ids unique, no degenerate-RNG/invalid-graph marker), failed validation halts save+rotation with a plain message naming the folder, every prior recovery slot byte-identical; classic validation behaviour unverified",
		"evidence": "Round-26 tuple; classic autosave rotation/validation not staged",
	},
]

static func status() -> Dictionary:
	var ids: Array = []
	for r in VRF_ROWS:
		ids.append(str(r["id"]))
	return {"status": "PARTIAL", "owner": "20.11",
		"verify": VRF_ROWS, "open_ids": ids}

## Depth printed against disaster timescale, per cadence.
## span_ticks is how far back the internal copies reach;
## a disaster running past it has overwritten every
## pre-disaster internal slot. Dated copies are the only
## horizon extender and only while AUTOBACKUP is YES.
static func depth_table() -> Array:
	return [
		{"cadence": "SEASONAL", "autobackup": true,
			"active_slots": 1, "internal_depth": INTERNAL_DEPTH,
			"dated_copies": "unbounded accumulate, one per save date",
			"internal_span_ticks": 3 * TICKS_PER_SEASON,
			"internal_span": "3 seasons (9 months)",
			"disaster": "a spiral/siege/starvation running into its 4th seasonal autosave has overwritten every pre-disaster internal slot; only dated copies older than the disaster remain",
			"autobackup_effect": "extends horizon: dated copies are not rotated out, disk-bound only",
			"verify": "VRF-20.11-rotation-depth"},
		{"cadence": "YEARLY", "autobackup": true,
			"active_slots": 1, "internal_depth": INTERNAL_DEPTH,
			"dated_copies": "unbounded accumulate, one per save date",
			"internal_span_ticks": 3 * TICKS_PER_YEAR,
			"internal_span": "3 years",
			"disaster": "a disaster running into its 4th yearly autosave has overwritten every pre-disaster internal slot; only dated copies older than the disaster remain",
			"autobackup_effect": "extends horizon: dated copies are not rotated out, disk-bound only",
			"verify": "VRF-20.11-rotation-depth"},
		{"cadence": "NONE", "autobackup": true,
			"active_slots": 1, "internal_depth": INTERNAL_DEPTH,
			"dated_copies": "unbounded accumulate, one per save date",
			"internal_span_ticks": 0,
			"internal_span": "3 previous manual saves, span set by the player",
			"disaster": "no autosave overwrites anything; 4 manual saves during a disaster overwrite every pre-disaster internal slot, dated copies remain",
			"autobackup_effect": "extends horizon on manual saves exactly as on autosaves",
			"verify": "VRF-20.11-rotation-depth"},
		{"cadence": "SEASONAL/YEARLY", "autobackup": false,
			"active_slots": 1, "internal_depth": 0,
			"dated_copies": "none",
			"internal_span_ticks": 0,
			"internal_span": "none",
			"disaster": "the first autosave after a disaster starts overwrites the only pre-disaster state; no recovery point survives",
			"autobackup_effect": "AUTOBACKUP NO removes the entire recovery horizon",
			"verify": "VRF-20.11-rotation-depth"},
	]

## Save-back rule, deterministic and hazardous as printed.
static func save_back_rule() -> Dictionary:
	return {
		"loaded_dated_copy_target": "the loaded folder itself",
		"next_save": "overwrites the recovered copy folder",
		"next_autosave": "overwrites the recovered copy folder",
		"remaining_dated_copies": "byte-identical, untouched",
		"internal_rotation": "inside the loaded folder, depth 3",
		"hazard": "recovering from a copy and then saving spends that copy; inspect-then-save destroys the clean state inspected",
		"warning_on_load": "none (ruled silence, interim)",
		"warning_before_last_slot_consumed": "none (ruled silence, interim)",
		"protected_slot": false, "pinning": false,
		"copy_on_load": false,
		"verify": "VRF-20.11-save-back",
	}

## Branch identity: recovery-load increments the marker.
## Newest is branch-then-tick; wall clock never consulted,
## so an abandoned branch with a later tick (or a fixture
## clock moved backwards) is never offered as newest once
## a higher branch exists. Abandoned states stay listed.
static func mark_recovery_load(record: Dictionary,
		source: String) -> Dictionary:
	var out := record.duplicate(true)
	out["branch_generation"] = int(out.get("branch_generation", 0)) + 1
	out["_recovered_from"] = source
	return out

static func newest_recovery_point(candidates: Array) -> Dictionary:
	var best: Dictionary = {}
	for c in candidates:
		if not (c is Dictionary):
			continue
		if best.is_empty():
			best = c
			continue
		var cb := int(c.get("branch_generation", 0))
		var bb := int(best.get("branch_generation", 0))
		if cb > bb or (cb == bb
				and int(c.get("tick", 0)) > int(best.get("tick", 0))):
			best = c
	return best

## Pre-rotation validation. Only a fortress state is
## judged; a worldgen record with no fortress yet is not
## broken. Broken markers are explicit so a merely sparse
## state never halts a legitimate save.
static func validate_state(record: Dictionary) -> Dictionary:
	var reasons: Array[String] = []
	if record.get("state_valid", true) == false:
		reasons.append("state marked invalid")
	if record.get("degenerate_rng", false) == true:
		reasons.append("degenerate RNG state")
	if record.get("entity_graph_valid", true) == false:
		reasons.append("invalid entity graph")
	var sim: Variant = record.get("fortress_sim", {})
	if sim is Dictionary and not (sim as Dictionary).is_empty():
		var s: Dictionary = sim
		if not s.has("tick") or int(s.get("tick", -1)) < 0:
			reasons.append("fortress tick missing or negative")
		if s.get("degenerate_rng", false) == true:
			reasons.append("degenerate RNG state")
		var seen: Dictionary = {}
		var creatures: Variant = s.get("creatures", [])
		if creatures is Array:
			for c in creatures:
				if c is Dictionary and (c as Dictionary).has("id"):
					var cid := str((c as Dictionary)["id"])
					if seen.has(cid):
						reasons.append("duplicate creature id " + cid)
					seen[cid] = true
	return {"ok": reasons.is_empty(), "reasons": reasons}

## Rotation decision: failed validation halts save and
## rotation together, prior slots byte-identical, plain
## message naming the folder (failure form cited from
## Prompt 20.1, never a private save-failure rule).
static func rotation_decision(record: Dictionary,
		folder: String) -> Dictionary:
	var v := validate_state(record)
	if bool(v["ok"]):
		return {"ok": true, "halt": false, "error": ""}
	return {"ok": false, "halt": true,
		"error": "Save failed: fortress state in %s failed validation (%s); previous save and backups preserved, nothing rotated." % [
			folder, ", ".join(v["reasons"])],
		"verify": "VRF-20.11-autosave-rotation-corruption"}

static func census() -> Array:
	var rows: Array = []
	for surface in ["load_game_list", "fortress_main",
			"esc_save_flow", "autosave_boundary"]:
		for op in ["load_dated_copy", "manual_save",
				"autosave_tick", "full_rotation",
				"broken_state_autosave", "recovery_load"]:
			rows.append({
				"surface": surface, "operation": op,
				"save_back": "loaded folder itself, no warning",
				"newest": "branch then tick, never wall clock",
				"forbidden_absent": FORBIDDEN_SURFACES.duplicate(),
				"verify": "VRF-20.11-save-back",
			})
	return rows
