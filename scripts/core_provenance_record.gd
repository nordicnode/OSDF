extends RefCounted

## Prompt 1.12 sole owner: core provenance record.
## Host Prompt 1.11 cited, restated none. Template owner
## Prompt 70.43 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.43 and
## VERIFY-48.15-1-12-provenance. Registers 140.28/444.25
## cited by label only. Genuine 0.47.05 init/interface
## text checked 2026-12-19 names artifact announcements
## (MADE_ARTIFACT, NAMED_ARTIFACT, ARTIFACT_BEGUN) but no
## general origin, derivation, attribution, copy-status,
## inheritance, loss/forgery or lineage-persistence rule,
## so no classic provenance rule is claimed; every ruling
## below is interim, project-chosen and non-classic.
## Hazards repaired, labelled interim: a copy is never
## presented as an original, inherited state is never
## conflated with acquired state, derivation chains are
## never silently truncated at save or mode boundaries,
## and unknown provenance is never backfilled as invented
## lineage. No quirk is silently preserved or fixed.

const VERIFY_ROW := "VERIFY-48.15-1-12-provenance"
const TEMPLATE_OWNER := "70.43"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entities", "items", "records_settings",
	"save_load", "mode_transitions",
	"transformation_transfer"]
const FORMS := ["origin_derivation_chain",
	"source_attribution", "copied_vs_original",
	"inherited_vs_acquired", "provenance_loss_forgery",
	"lineage_persistence"]
const VARIANTS := ["original", "copied", "inherited",
	"acquired", "forged", "lost"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
	"save_load/inherited_vs_acquired":
		"save/load neither inherits nor acquires traits; it persists provenance verbatim or represents rowed loss, never a new inheritance",
	"mode_transitions/copied_vs_original":
		"a mode transition does not copy the thing; the same thing crosses the boundary and inherits prior records, so no copy generation is minted",
}


static func census() -> Array:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var key := "%s/%s" % [surface, form]
				var impossible: bool = IMPOSSIBLE.has(key)
				rows.append({
					"surface": surface,
					"provenance_form": form,
					"variant": variant,
					"impossible": impossible,
					"impossible_proof": String(IMPOSSIBLE.get(key,
						"reachable: surface, form and variant all named")),
					"thing_class": "named thing class on " + surface,
					"provenance_class": "named provenance class for " + form,
					"origin_event": "origin event named, or no origin recorded in words where that is the ruling",
					"originator_source": "originator/source attribution named, or unattributable in words",
					"derivation_chain": "ordered derivation steps with per-step source; steps append, earlier steps never rewritten",
					"copy_status": "original, or copied with source and copy generation; copied never presented as original",
					"inherited_vs_acquired": "inherited traits/state with inheritance source, kept distinct from state acquired after creation",
					"loss_forgery": "provenance loss points and forgery forms with detection, or no loss/forgery surface in words",
					"lineage_persistence": "lineage outcome after save/load/retire/transform/transfer/mode-transfer stated per row",
					"unknown_representation": "unknown or unattributable provenance is explicit unknown, distinct from provenance loss, never backfilled",
					"distinction": "copied/original, inherited/acquired, forged/genuine descent and loss/unknown never merge without a row",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


var _things := {} # thing_id -> provenance record


func _record(thing_id: String) -> Dictionary:
	return _things.get(thing_id, {})


# Register a fresh original. Origin event and originator
# are mandatory: a thing with no origin row is refused.
func register_original(thing_id: String, surface: String,
		origin_event: String, originator: String,
		inherited: Dictionary = {},
		inheritance_source: String = "") -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if thing_id == "" or _things.has(thing_id):
		return {"ok": false, "reason": "duplicate or blank thing id"}
	if origin_event == "" or originator == "":
		return {"ok": false,
			"reason": "origin event and originator required"}
	if not inherited.is_empty() and inheritance_source == "":
		return {"ok": false,
			"reason": "inherited state requires inheritance source"}
	_things[thing_id] = {
		"thing_id": thing_id, "surface": surface,
		"status": "known", "copy_status": "original",
		"copy_generation": 0, "copy_source": "",
		"origin_event": origin_event,
		"originator": originator,
		"chain": [{"step": "origin", "event": origin_event,
			"source": originator}],
		"inherited": inherited.duplicate(true),
		"inheritance_source": inheritance_source,
		"acquired": {}, "forgeries": [],
		"loss_point": "", "holder": "",
	}
	return {"ok": true, "thing_id": thing_id}


# Unknown provenance: never had a recorded origin.
# Distinct from loss, which had one and lost it.
func register_unknown(thing_id: String,
		surface: String) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if thing_id == "" or _things.has(thing_id):
		return {"ok": false, "reason": "duplicate or blank thing id"}
	_things[thing_id] = {
		"thing_id": thing_id, "surface": surface,
		"status": "unknown", "copy_status": "unknown",
		"copy_generation": -1, "copy_source": "",
		"origin_event": "", "originator": "",
		"chain": [], "inherited": {},
		"inheritance_source": "", "acquired": {},
		"forgeries": [], "loss_point": "", "holder": "",
	}
	return {"ok": true, "thing_id": thing_id}


# Derive a new thing from a source: chain extends with a
# named step, earlier steps carried verbatim.
func derive(new_id: String, source_id: String,
		step_event: String, actor: String,
		inherited: Dictionary = {}) -> Dictionary:
	var src := _record(source_id)
	if src.is_empty() or _things.has(new_id) or new_id == "":
		return {"ok": false, "reason": "unknown source or duplicate id"}
	if step_event == "" or actor == "":
		return {"ok": false, "reason": "derivation step and source required"}
	if String(src["status"]) != "known":
		return {"ok": false,
			"reason": "cannot derive known lineage from unknown or lost provenance"}
	var chain: Array = src["chain"].duplicate(true)
	chain.append({"step": "derivation", "event": step_event,
		"source": actor, "from": source_id})
	_things[new_id] = {
		"thing_id": new_id, "surface": src["surface"],
		"status": "known", "copy_status": "derived",
		"copy_generation": int(src["copy_generation"]),
		"copy_source": source_id,
		"origin_event": src["origin_event"],
		"originator": src["originator"], "chain": chain,
		"inherited": inherited.duplicate(true),
		"inheritance_source": source_id if not inherited.is_empty() else "",
		"acquired": {}, "forgeries": [], "loss_point": "",
		"holder": src["holder"],
	}
	return {"ok": true, "thing_id": new_id}


# Copy: generation increments, source named, never an
# original however many times it is copied or moved.
func copy_thing(new_id: String, source_id: String,
		actor: String) -> Dictionary:
	var src := _record(source_id)
	if src.is_empty() or _things.has(new_id) or new_id == "":
		return {"ok": false, "reason": "unknown source or duplicate id"}
	if actor == "":
		return {"ok": false, "reason": "copy source attribution required"}
	if String(src["status"]) != "known":
		return {"ok": false,
			"reason": "copy of unknown or lost provenance stays unknown, not minted"}
	var chain: Array = src["chain"].duplicate(true)
	chain.append({"step": "copy", "event": "copied",
		"source": actor, "from": source_id})
	_things[new_id] = {
		"thing_id": new_id, "surface": src["surface"],
		"status": "known", "copy_status": "copied",
		"copy_generation": int(src["copy_generation"]) + 1,
		"copy_source": source_id,
		"origin_event": src["origin_event"],
		"originator": src["originator"], "chain": chain,
		"inherited": src["inherited"].duplicate(true),
		"inheritance_source": src["inheritance_source"],
		"acquired": {}, "forgeries": [], "loss_point": "",
		"holder": src["holder"],
	}
	return {"ok": true, "thing_id": new_id,
		"copy_generation": _things[new_id]["copy_generation"]}


# Acquired state after creation, kept apart from
# inherited state; reclassifying inherited as acquired
# (or the reverse) is refused.
func acquire(thing_id: String, trait_name: String,
		value: Variant, source: String) -> Dictionary:
	var rec := _record(thing_id)
	if rec.is_empty() or trait_name == "" or source == "":
		return {"ok": false, "reason": "unknown thing or unnamed trait/source"}
	if rec["inherited"].has(trait_name):
		return {"ok": false,
			"reason": "inherited trait cannot be reclassified as acquired"}
	rec["acquired"][trait_name] = {"value": value,
		"source": source}
	return {"ok": true}


# Forged attribution is detected against the recorded
# originator, stored apart, and never rewrites descent.
func claim_originator(thing_id: String,
		claimed: String) -> Dictionary:
	var rec := _record(thing_id)
	if rec.is_empty() or claimed == "":
		return {"ok": false, "reason": "unknown thing or blank claim"}
	if String(rec["status"]) != "known":
		return {"ok": false,
			"reason": "unknown or lost provenance cannot be backfilled by claim"}
	if claimed == String(rec["originator"]):
		return {"ok": true, "genuine": true}
	rec["forgeries"].append({"claimed_originator": claimed,
		"recorded_originator": rec["originator"]})
	return {"ok": true, "genuine": false, "forged": true}


# Provenance loss: had an origin, lost it at a named
# point. Explicit loss, never unknown, never continuity.
func lose_provenance(thing_id: String,
		loss_point: String) -> Dictionary:
	var rec := _record(thing_id)
	if rec.is_empty() or loss_point == "":
		return {"ok": false, "reason": "unknown thing or unnamed loss point"}
	if String(rec["status"]) != "known":
		return {"ok": false,
			"reason": "only known provenance can be lost"}
	rec["status"] = "lost"
	rec["loss_point"] = loss_point
	rec["origin_event"] = ""
	rec["originator"] = ""
	rec["chain"] = []
	return {"ok": true, "status": "lost"}


# Transform/transfer extend the chain; ancestry is kept
# and the thing never becomes a fresh original.
func transform(thing_id: String, new_form: String,
		actor: String) -> Dictionary:
	return _extend(thing_id, "transformation", new_form, actor)


func transfer(thing_id: String, new_holder: String,
		actor: String) -> Dictionary:
	var out := _extend(thing_id, "transfer", new_holder, actor)
	if out["ok"]:
		_things[thing_id]["holder"] = new_holder
	return out


func _extend(thing_id: String, step: String,
		event: String, actor: String) -> Dictionary:
	var rec := _record(thing_id)
	if rec.is_empty() or event == "" or actor == "":
		return {"ok": false, "reason": "unknown thing or unnamed step"}
	if String(rec["status"]) != "known":
		return {"ok": false,
			"reason": "unknown or lost lineage is not silently continued"}
	rec["chain"].append({"step": step, "event": event,
		"source": actor})
	return {"ok": true, "chain_length": rec["chain"].size()}


func display(thing_id: String) -> Dictionary:
	var rec := _record(thing_id)
	if rec.is_empty():
		return {"ok": false, "reason": "unrowed provenance shows no invented attribution"}
	return {"ok": true, "thing_id": thing_id,
		"status": rec["status"],
		"copy_status": rec["copy_status"],
		"copy_generation": rec["copy_generation"],
		"origin_event": rec["origin_event"],
		"originator": rec["originator"],
		"chain": rec["chain"].duplicate(true),
		"inherited": rec["inherited"].duplicate(true),
		"inheritance_source": rec["inheritance_source"],
		"acquired": rec["acquired"].duplicate(true),
		"forgeries": rec["forgeries"].duplicate(true),
		"loss_point": rec["loss_point"],
		"holder": rec["holder"], "label": LABEL}


func serialize() -> Dictionary:
	var out := {}
	for id in _things:
		var rec: Dictionary = _things[id].duplicate(true)
		rec["chain_length"] = rec["chain"].size()
		out[id] = rec
	return out


# Load refuses forged records: a copy presented as an
# original, a silently truncated chain, and unknown or
# lost provenance backfilled with an origin.
func deserialize(data: Dictionary) -> Dictionary:
	var loaded := {}
	for id in data:
		var rec: Dictionary = data[id]
		if not SURFACES.has(String(rec.get("surface", ""))):
			return {"ok": false, "reason": "unrowed surface in save"}
		var status := String(rec.get("status", ""))
		var copy_status := String(rec.get("copy_status", ""))
		var generation := int(rec.get("copy_generation", -99))
		if copy_status == "original" and generation != 0:
			return {"ok": false,
				"reason": "copy presented as original refused"}
		if copy_status == "copied" and generation < 1:
			return {"ok": false,
				"reason": "copied status without generation refused"}
		if rec["chain"].size() != int(rec.get("chain_length", -1)):
			return {"ok": false,
				"reason": "silently truncated derivation chain refused"}
		if status != "known" and (String(rec.get("originator", "")) != ""
				or String(rec.get("origin_event", "")) != ""):
			return {"ok": false,
				"reason": "unknown or lost provenance backfilled refused"}
		if status == "known" and String(rec.get("originator", "")) == "":
			return {"ok": false,
				"reason": "known provenance without originator refused"}
		var clean: Dictionary = rec.duplicate(true)
		clean.erase("chain_length")
		loaded[id] = clean
	_things = loaded
	return {"ok": true, "count": loaded.size()}
