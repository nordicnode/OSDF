extends RefCounted
## Prompt 2.50: tile retention forms. Sole owner
## of retained subject and retention source,
## retention kind, duration, refresh, forgetting,
## stale handling and display for tiles. Host
## Prompt 2.49 cited, restated none. Template
## Prompt 70.73 cited, never redefined; registers
## 140.58/444.55 by label only; signalling 77,
## information 40, provenance 48, absence 43,
## reversibility 57, synchronisation 68, failure
## 47, scope 76, classification 75 cited.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-78-01-F16-2-50-retention.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names no retention, forgetting,
## stale, archive, expiry or decay token at all
## in announcements/d_init/init/interface/
## world_gen text, and no retained subject,
## retention source, retention kind, duration
## rule, refresh trigger, forgetting trigger,
## stale handling, display rule or recording
## rule, so no classic tile retention rule is
## claimed.

const VERIFY_ID := "VERIFY-78-01-F16-2-50-retention"
const SURFACES := ["map_designation_displays",
	"explored_hidden_tile_states",
	"tile_detail_look_readouts",
	"stockpile_zone_tile_overlays",
	"minimap_viewport_memory"]
const TRANSITIONS := ["retain", "refresh",
	"forget", "expire"]
const VARIANTS := ["unretained", "retained",
	"refreshed", "stale", "decaying",
	"forgotten", "expired", "archived",
	"no_retention"]
const KINDS := ["explored", "designation",
	"overlay", "archived", "none"]
const SOURCES := ["tile_definition",
	"exploration_state", "designation_state",
	"viewport_setting", "no_source"]
const SUBJECT_KINDS := ["individual_tile",
	"tile_type_entry", "designation_figure",
	"explored_state_entry",
	"standing_tile_overlay"]
const DURATION_RULES := ["fixed_ticks",
	"until_refresh", "until_forgotten",
	"session_only"]
const STALE_HANDLINGS := ["held", "returned",
	"prioritised", "merged", "released",
	"left_unretained"]
const DISPLAY_RULES := ["record_only",
	"record_with_subject", "record_with_kind"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible",
	"reason", "rule", "outcome",
	"retained_subject", "retention_source",
	"retention_kind", "retention_duration_rule",
	"refresh_trigger", "forgetting_trigger",
	"stale_handling", "retention_display_rule",
	"retention_recording", "verify_id",
	"interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_retention":
		return "no retention rowed, so no " \
			+ transition + " is invented; " \
			+ "no-retention distinct from " \
			+ "unretained, and the surface " \
			+ "prints its no-retention row " \
			+ "explicitly"
	if variant == "unretained" \
			and transition in ["refresh",
			"forget", "expire"]:
		return "nothing retained yet, so " \
			+ "nothing can " + transition \
			+ "; unretained distinct from " \
			+ "refreshed, forgotten, expired " \
			+ "and stale"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for transition in TRANSITIONS:
			for variant in VARIANTS:
				var reason := _impossible(
					transition, variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/" + transition
						+ "/" + variant,
					"surface": surface,
					"transition": transition,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"rule": "interim rule for "
						+ variant + " on " + surface
						+ " via " + transition
						+ "; unretained distinct "
						+ "retained, retained "
						+ "distinct refreshed, "
						+ "refreshed distinct stale, "
						+ "stale distinct decaying, "
						+ "decaying distinct "
						+ "forgotten, forgotten "
						+ "distinct expired, expired "
						+ "distinct archived, "
						+ "archived distinct "
						+ "no-retention, stale "
						+ "distinct unretained",
					"outcome": variant,
					"retained_subject":
						"individual tile, tile "
						+ "type entry, designation "
						+ "figure, explored-state "
						+ "entry or standing tile "
						+ "overlay as rowed for "
						+ surface + "; absence "
						+ "stated in words, never "
						+ "assumed",
					"retention_source":
						"tile definition, "
						+ "exploration state, "
						+ "designation state, "
						+ "viewport setting or no "
						+ "source as rowed; a "
						+ "record retained from an "
						+ "unrowed source refused, "
						+ "absence stated in words",
					"retention_kind":
						"explored, designation, "
						+ "overlay, archived or "
						+ "none as rowed, never a "
						+ "blended or unnamed kind; "
						+ "archived presentation "
						+ "only where rowed, "
						+ "classification 75 cited",
					"retention_duration_rule":
						"rowed duration rule "
						+ "stating how long a "
						+ "record is kept, what is "
						+ "kept, what is discarded "
						+ "and the point past which "
						+ "a further record counts "
						+ "as stale rather than "
						+ "merely unretained; no "
						+ "invented classic "
						+ "duration, synchronisation "
						+ "68 cited",
					"refresh_trigger":
						"rowed refresh trigger "
						+ "deciding each refresh "
						+ "before it counts as "
						+ "refreshed; refreshing by "
						+ "an unrowed trigger "
						+ "refused, reversibility "
						+ "57 cited",
					"forgetting_trigger":
						"rowed forgetting trigger "
						+ "deciding each forgetting "
						+ "before it counts as "
						+ "forgotten; forgotten "
						+ "strictly apart from "
						+ "archived, absence 43 "
						+ "cited",
					"stale_handling":
						"rowed stale handling: "
						+ "stale records held, "
						+ "returned, prioritised, "
						+ "merged, released or left "
						+ "unretained; stale never "
						+ "presented current, "
						+ "expired strictly apart "
						+ "from refreshed, failure "
						+ "47 and scope 76 cited",
					"retention_display_rule":
						"rowed display rule; a "
						+ "stale tile record never "
						+ "displayed as current, "
						+ "and a neighbouring tile "
						+ "sharing a refreshed "
						+ "record is distinguished, "
						+ "never silently shared, "
						+ "signalling 77 and "
						+ "information 40 cited",
					"retention_recording":
						"retain, refresh, forget "
						+ "and expire events "
						+ "recorded where rowed, "
						+ "surviving save/load/"
						+ "transform/transfer and "
						+ "destruction as rowed, "
						+ "provenance 48 cited",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen "
						+ "non-classic",
				})
	return {"rows": rows, "impossible": impossible}


static func validate_census() -> Dictionary:
	var c := census()
	var errors: Array = []
	var seen := {}
	for row in c["rows"]:
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field) or \
					str(row[field]) == "":
				if field == "reason" and \
						not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"errors": errors, "rows": c["rows"].size(),
		"impossible": c["impossible"]}


static func new_state() -> Dictionary:
	return {"records": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func _kind_source_ok(kind: String,
		source: String) -> bool:
	if kind == "none":
		return source == "no_source"
	return source in SOURCES \
		and source != "no_source"


static func define(state: Dictionary, pid: String,
		surface: String, kind: String,
		source: String, subject: String,
		subject_kind: String, contents: String,
		duration_rule: String,
		duration_ticks: int,
		refresh_trigger: String,
		forgetting_trigger: String,
		stale_handling: String,
		display_rule: String) -> Dictionary:
	if state["records"].has(pid):
		return _refuse("duplicate retention id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if kind not in KINDS:
		return _refuse("unrowed retention kind; "
			+ "never a blended or unnamed kind")
	if kind == "none":
		return define_no_retention(state, pid,
			surface)
	if source not in SOURCES:
		return _refuse("record retained from an "
			+ "unrowed source refused")
	if not _kind_source_ok(kind, source):
		return _refuse("retention kind invented "
			+ "contrary to its rowed source "
			+ "refused")
	if subject == "":
		return _refuse("retained subject must "
			+ "be rowed; absence stated, "
			+ "never blank")
	if subject_kind not in SUBJECT_KINDS:
		return _refuse("unrowed retained "
			+ "subject kind; subjects are "
			+ "rowed, never assumed")
	if duration_rule not in DURATION_RULES:
		return _refuse("unrowed duration rule "
			+ "refused; no invented classic "
			+ "duration")
	if duration_ticks <= 0:
		return _refuse("rowed duration must be "
			+ "positive; absence stated, "
			+ "never blank")
	if refresh_trigger == "":
		return _refuse("refresh trigger must be "
			+ "rowed; absence stated, "
			+ "never blank")
	if forgetting_trigger == "":
		return _refuse("forgetting trigger "
			+ "must be rowed; absence stated, "
			+ "never blank")
	if stale_handling not in STALE_HANDLINGS:
		return _refuse("unrowed stale handling "
			+ "refused")
	if display_rule not in DISPLAY_RULES:
		return _refuse("unrowed retention "
			+ "display rule refused")
	state["records"][pid] = {
		"id": pid, "surface": surface,
		"kind": kind, "source": source,
		"subject": subject,
		"subject_kind": subject_kind,
		"contents": contents,
		"duration_rule": duration_rule,
		"duration_ticks": duration_ticks,
		"refresh_trigger": refresh_trigger,
		"forgetting_trigger": forgetting_trigger,
		"stale_handling": stale_handling,
		"display_rule": display_rule,
		"record_name": "", "previous_record": "",
		"age": 0, "shared_with": "",
		"merged_into": "",
		"variant": "unretained",
		"display_variant": "unretained",
		"events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "unretained"}


static func define_no_retention(
		state: Dictionary, pid: String,
		surface: String) -> Dictionary:
	if state["records"].has(pid):
		return _refuse("duplicate retention id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["records"][pid] = {
		"id": pid, "surface": surface,
		"kind": "none", "source": "no_source",
		"subject":
			"absent: no retained subject rowed",
		"subject_kind": "individual_tile",
		"contents": "",
		"duration_rule": "fixed_ticks",
		"duration_ticks": 1,
		"refresh_trigger":
			"absent: no trigger rowed",
		"forgetting_trigger":
			"absent: no trigger rowed",
		"stale_handling": "held",
		"display_rule": "record_only",
		"record_name": "", "previous_record": "",
		"age": 0, "shared_with": "",
		"merged_into": "",
		"variant": "no_retention",
		"display_variant": "no_retention",
		"events": ["no_retention"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_retention"}


static func _entry(state: Dictionary,
		pid: String) -> Dictionary:
	return state["records"].get(pid, {})


static func _sharer(state: Dictionary,
		pid: String, record_name: String) -> String:
	var e := _entry(state, pid)
	for other_id in state["records"]:
		if other_id == pid:
			continue
		var o: Dictionary = state["records"][other_id]
		if o["contents"] == e["contents"]:
			continue
		if o["record_name"] == record_name \
				and record_name != "":
			return other_id
	return ""


static func _attach(state: Dictionary,
		pid: String, record_name: String,
		verb: String) -> Dictionary:
	var e := _entry(state, pid)
	var other := _sharer(state, pid, record_name)
	if other != "":
		match e["stale_handling"]:
			"returned":
				e["events"].append(
					"shared:returned")
				return _refuse("shared record "
					+ "returned to its holder; "
					+ "a neighbouring tile "
					+ "never silently shares a "
					+ "refreshed record")
			"released", "left_unretained":
				e["record_name"] = ""
				e["previous_record"] = record_name
				e["variant"] = "forgotten"
				e["display_variant"] = "forgotten"
				e["shared_with"] = other
				e["events"].append(
					"shared:" + e["stale_handling"])
				return {"ok": true,
					"outcome": "forgotten",
					"shared_with": other}
			"merged":
				e["record_name"] = record_name
				e["shared_with"] = other
				e["merged_into"] = other
				e["events"].append("shared:merged")
				return {"ok": true,
					"outcome": "attached",
					"shared_with": other}
			"prioritised":
				e["record_name"] = record_name
				e["shared_with"] = other
				e["events"].append(
					"shared:prioritised")
				return {"ok": true,
					"outcome": "attached",
					"shared_with": other}
			_:  # held: shared record is stale
				# for this tile, never current.
				e["record_name"] = record_name
				e["variant"] = "stale"
				e["display_variant"] = "stale"
				e["shared_with"] = other
				e["events"].append("shared:held")
				return {"ok": true,
					"outcome": "stale",
					"shared_with": other}
	e["record_name"] = record_name
	e["shared_with"] = ""
	e["merged_into"] = ""
	e["events"].append(verb + ":" + record_name)
	return {"ok": true, "outcome": "attached"}


static func retain(state: Dictionary, pid: String,
		record_name: String,
		source: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown retention")
	if e["variant"] == "no_retention":
		return _refuse("no retention rowed; no "
			+ "record invented, no-retention "
			+ "distinct from unretained")
	if e["variant"] != "unretained":
		return _refuse("record already retained; "
			+ "refresh only on its rowed "
			+ "trigger")
	if source != e["source"]:
		return _refuse("record retained from "
			+ "an unrowed source refused")
	if record_name == "":
		return _refuse("retained record must be "
			+ "rowed; absence stated, "
			+ "never blank")
	var r := _attach(state, pid, record_name,
		"retain")
	if not r["ok"]:
		return r
	if r["outcome"] == "attached":
		e["variant"] = "retained"
		e["display_variant"] = "retained"
		e["age"] = 0
		r["outcome"] = "retained"
	return r


static func age(state: Dictionary, pid: String,
		ticks: int) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown retention")
	if ticks <= 0:
		return _refuse("ageing by a non-positive "
			+ "amount refused")
	if e["variant"] not in ["retained",
			"refreshed", "stale", "decaying"]:
		return _refuse("nothing retained to "
			+ "age; " + str(e["variant"])
			+ " distinct from stale")
	e["age"] = int(e["age"]) + ticks
	var limit := int(e["duration_ticks"])
	if int(e["age"]) > 2 * limit:
		e["variant"] = "decaying"
	elif int(e["age"]) > limit:
		e["variant"] = "stale"
	e["display_variant"] = e["variant"]
	e["events"].append("age:" + str(e["age"]))
	return {"ok": true, "outcome": e["variant"],
		"age": e["age"]}


static func refresh(state: Dictionary,
		pid: String, trigger: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown retention")
	if e["variant"] not in ["retained",
			"refreshed", "stale", "decaying"]:
		return _refuse("nothing retained to "
			+ "refresh; " + str(e["variant"])
			+ " distinct from refreshed")
	if trigger != e["refresh_trigger"]:
		return _refuse("refreshed by an "
			+ "unrowed trigger refused")
	e["age"] = 0
	e["variant"] = "refreshed"
	e["display_variant"] = "refreshed"
	e["events"].append("refresh:" + trigger)
	return {"ok": true, "outcome": "refreshed"}


static func forget(state: Dictionary,
		pid: String, trigger: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown retention")
	if e["variant"] not in ["retained",
			"refreshed", "stale", "decaying"]:
		return _refuse("nothing retained to "
			+ "forget; " + str(e["variant"])
			+ " distinct from forgotten, "
			+ "forgotten apart from archived")
	if trigger != e["forgetting_trigger"]:
		return _refuse("forgotten by an "
			+ "unrowed trigger refused")
	if e["variant"] in ["stale", "decaying"] \
			and e["stale_handling"] in ["held",
			"returned"]:
		e["events"].append(
			"forget:" + e["stale_handling"])
		return _refuse("stale record "
			+ e["stale_handling"]
			+ " under its rowed stale "
			+ "handling; stale distinct from "
			+ "forgotten")
	e["previous_record"] = e["record_name"]
	e["record_name"] = ""
	e["variant"] = "forgotten"
	e["display_variant"] = "forgotten"
	e["events"].append("forget:" + trigger
		+ ":" + e["stale_handling"])
	return {"ok": true, "outcome": "forgotten"}


static func expire(state: Dictionary,
		pid: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown retention")
	if e["variant"] not in ["stale", "decaying"]:
		return _refuse("expiry invented "
			+ "contrary to rows refused; only "
			+ "a stale or decaying record "
			+ "past its rowed duration "
			+ "expires, " + str(e["variant"])
			+ " distinct from expired")
	if int(e["age"]) <= int(e["duration_ticks"]):
		return _refuse("expiry invented "
			+ "contrary to rows refused; "
			+ "duration not elapsed")
	e["previous_record"] = e["record_name"]
	e["record_name"] = ""
	e["variant"] = "expired"
	e["display_variant"] = "expired"
	e["events"].append("expire")
	return {"ok": true, "outcome": "expired"}


static func archive(state: Dictionary,
		pid: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown retention")
	if e["kind"] != "archived":
		return _refuse("archived presentation "
			+ "only where rowed; archived "
			+ "invented contrary to rows "
			+ "refused, forgotten apart from "
			+ "archived")
	if e["variant"] not in ["retained",
			"refreshed", "stale", "decaying"]:
		return _refuse("nothing retained to "
			+ "archive; " + str(e["variant"])
			+ " distinct from archived")
	e["variant"] = "archived"
	e["display_variant"] = "archived"
	e["events"].append("archive")
	return {"ok": true, "outcome": "archived"}


static func display(state: Dictionary,
		pid: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown retention")
	if e["variant"] in ["unretained",
			"no_retention"]:
		return {"ok": true,
			"outcome": e["variant"], "text": ""}
	if e["variant"] in ["stale", "decaying"]:
		# Hazard 1 repaired: a stale record is
		# shown stale, never as current, and a
		# shared record is distinguished by
		# subject.
		return {"ok": true,
			"outcome": e["variant"],
			"text": e["variant"] + ": "
				+ e["record_name"]
				+ " (" + e["subject"] + ")"}
	if e["variant"] in ["forgotten", "expired"]:
		return {"ok": true,
			"outcome": e["variant"],
			"text": e["variant"] + ": "
				+ e["previous_record"]
				+ " (" + e["subject"] + ")"}
	var text: String = e["record_name"]
	if e["shared_with"] != "":
		text += " (" + e["subject"] + ")"
		return {"ok": true,
			"outcome": e["variant"],
			"text": text}
	match e["display_rule"]:
		"record_with_subject":
			text += " (" + e["subject"] + ")"
		"record_with_kind":
			text += " [" + e["kind"] + "]"
	return {"ok": true, "outcome": e["variant"],
		"text": text}


static func present_as(state: Dictionary,
		pid: String, variant: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown retention")
	if variant != e["variant"]:
		return _refuse("presenting "
			+ str(e["variant"]) + " as "
			+ variant + " refused; variants "
			+ "are distinct, stale never "
			+ "current, forgotten never "
			+ "archived, expired never "
			+ "refreshed, no-retention never "
			+ "unretained")
	return {"ok": true, "outcome": variant}


static func save_state(state: Dictionary) -> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) -> Dictionary:
	if not saved.has("records"):
		return _refuse("saved state without "
			+ "records refused")
	for pid in saved["records"]:
		var e: Dictionary = saved["records"][pid]
		if e["surface"] not in SURFACES:
			return _refuse("forged unrowed "
				+ "surface refused")
		if e["kind"] not in KINDS:
			return _refuse("forged unrowed kind "
				+ "refused")
		if e["variant"] not in VARIANTS:
			return _refuse("forged unrowed "
				+ "variant refused")
		if not _kind_source_ok(e["kind"],
				e["source"]):
			return _refuse("forged retention "
				+ "kind contrary to its source "
				+ "refused")
		if e["variant"] == "no_retention" \
				and e["record_name"] != "":
			return _refuse("forged no-retention "
				+ "carrying a record refused; "
				+ "no-retention never "
				+ "unretained")
		if e["variant"] == "unretained" \
				and e["record_name"] != "":
			return _refuse("forged unretained "
				+ "carrying a record refused")
		if e["variant"] in ["retained",
				"refreshed", "stale", "decaying",
				"archived"] \
				and e["record_name"] == "":
			return _refuse("forged retained "
				+ "without a record refused")
		if e["variant"] in ["forgotten",
				"expired"] \
				and e["record_name"] != "":
			return _refuse("forged forgotten or "
				+ "expired still carrying its "
				+ "record refused")
		# Hazard 2 repaired: a stale record
		# arriving as archived after save/load
		# where no archive was rowed.
		if e["variant"] == "archived" \
				and e["kind"] != "archived":
			return _refuse("forged archived "
				+ "where no archive was rowed "
				+ "refused; forgotten apart "
				+ "from archived")
		if e["variant"] == "expired" \
				and int(e["age"]) \
					<= int(e["duration_ticks"]):
			return _refuse("forged expired "
				+ "within its rowed duration "
				+ "refused; expiry invented "
				+ "contrary to rows")
		if e["variant"] in ["stale", "decaying"] \
				and int(e["age"]) \
					<= int(e["duration_ticks"]) \
				and e["shared_with"] == "":
			return _refuse("forged stale within "
				+ "its rowed duration refused")
		# Hazard 1 repaired on reload: a stale
		# record displayed as current.
		if e["display_variant"] != e["variant"]:
			return _refuse("forged display "
				+ "variant contrary to its "
				+ "rowed variant refused; "
				+ "stale never displayed "
				+ "current")
		if e["verify_id"] != VERIFY_ID:
			return _refuse("forged verify id "
				+ "refused")
	return {"ok": true, "state": saved}
