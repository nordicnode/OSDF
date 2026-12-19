extends RefCounted
## Prompt 2.38: tile propagation forms. Sole owner of
## source and medium, spread rule, reach, speed,
## attenuation, barrier and extinction for tiles. Host
## Prompt 2.37 cited, restated none. Template Prompt
## 70.61 cited, never redefined; registers
## 140.46/444.43 by label only; causality 42 and
## custody 61, topology 51 and granularity 63,
## measurement 36 and feedback 65, boundary 45 and
## capacity 56, lifecycle 41 and absence 43,
## provenance 48 cited by label only.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-66-01-F16-2-38-propagation.
## Genuine 0.47.05 init/interface checked 2026-12-19
## names only the RUMOR_SPREAD announcement token and
## WALKING_SPREADS_SPATTER_DWF:NO /
## WALKING_SPREADS_SPATTER_ADV:YES in d_init; no
## propagating subject, source/origin, medium/carrier,
## spread rule, direction/reach, speed/rate,
## attenuation/decay, barrier/blocking, amplification,
## extinction/end or recording rule is claimed, and
## those tokens are not generalised.

const VERIFY_ID := "VERIFY-66-01-F16-2-38-propagation"
const SURFACES := ["tile_designation_clearing",
	"tile_type_material_change",
	"occupancy_visibility_update",
	"fluid_temperature_presence",
	"tile_state_across_z_levels"]
const TRANSITIONS := ["origin", "spread", "block",
	"extinct"]
const VARIANTS := ["propagating", "contained",
	"blocked", "attenuating", "amplifying",
	"diffusing", "directed", "extinct", "latent",
	"no_propagation"]
const SUBJECTS := ["tile_state", "designation",
	"material_change", "occupancy_flag"]
const SOURCES := ["designation_order",
	"construction_digging_job", "fluid_movement",
	"neighbouring_tile_change"]
const MEDIA := ["adjacent_tiles", "shared_occupancy",
	"fluid_body", "visibility_calculation"]
const RULES := ["contact", "adjacency", "flow",
	"airborne", "social", "signal"]
const DIRECTIONS := ["all", "north", "south", "east",
	"west", "up", "down"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible", "reason",
	"rule", "outcome", "propagating_subject",
	"source_origin", "medium_carrier", "spread_rule",
	"direction_reach", "speed_rate",
	"attenuation_decay", "barrier_blocking",
	"amplification", "extinction_end",
	"propagation_recording", "verify_id",
	"interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_propagation" and transition \
			in ["spread", "block", "extinct"]:
		return "no propagation rowed, so no spread, " \
			+ "barrier encounter or extinction is " \
			+ "invented; no-propagation distinct " \
			+ "from latent and extinct"
	if variant == "extinct" and transition == "spread":
		return "extinct spread does not spread; " \
			+ "extinct distinct from latent, " \
			+ "contained and blocked"
	if variant == "latent" and transition == "spread":
		return "latent spread is dormant and does " \
			+ "not spread until reactivated; " \
			+ "latent distinct from extinct"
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
						+ "; propagating distinct "
						+ "contained and blocked, "
						+ "contained distinct extinct, "
						+ "blocked distinct attenuating, "
						+ "attenuating distinct "
						+ "amplifying, amplifying "
						+ "distinct diffusing, diffusing "
						+ "distinct directed, directed "
						+ "distinct extinct, extinct "
						+ "distinct latent, latent "
						+ "distinct no-propagation",
					"outcome": variant,
					"propagating_subject":
						"tile state, designation, "
						+ "material change or occupancy "
						+ "flag as rowed for " + surface
						+ "; absence of a subject stated "
						+ "in words",
					"source_origin":
						"designation order, construction "
						+ "or digging job, fluid movement "
						+ "or neighbouring tile change as "
						+ "rowed; absence of a source "
						+ "stated in words, spread from an "
						+ "unrowed source refused",
					"medium_carrier":
						"adjacent tiles, shared occupancy, "
						+ "fluid body or visibility "
						+ "calculation as rowed; absence "
						+ "of a medium stated in words, "
						+ "spread through an unrowed "
						+ "medium refused",
					"spread_rule":
						"contact, adjacency, flow, "
						+ "airborne, social or signal as "
						+ "rowed; a designation or state "
						+ "flag copying itself to "
						+ "neighbours without a rowed "
						+ "spread rule refused",
					"direction_reach":
						"rowed direction and maximum "
						+ "reach in tiles; spread never "
						+ "silently extended beyond its "
						+ "rowed reach, topology 51 and "
						+ "granularity 63 cited",
					"speed_rate":
						"rowed speed or rate of advance "
						+ "per step; speed invented "
						+ "contrary to rows refused, "
						+ "measurement 36 and feedback "
						+ "65 cited",
					"attenuation_decay":
						"rowed attenuation or decay with "
						+ "distance or time, recorded "
						+ "separately from amplification; "
						+ "attenuation invented contrary "
						+ "to rows refused",
					"barrier_blocking":
						"rowed wall, floor or level "
						+ "boundary blocking spread; "
						+ "absence of a barrier stated in "
						+ "words, leaking through a rowed "
						+ "barrier refused, boundary 45 "
						+ "and capacity 56 cited",
					"amplification":
						"what strengthens spread and by "
						+ "how much as rowed, never "
						+ "collapsed into attenuation; "
						+ "absence of amplification stated "
						+ "in words",
					"extinction_end":
						"rowed extinction or end "
						+ "condition and latency rule; "
						+ "absence of an extinction path "
						+ "stated in words, extinct never "
						+ "resumed, latent never discarded "
						+ "as extinct, lifecycle 41 and "
						+ "absence 43 cited",
					"propagation_recording":
						"origin, path, reach, barrier "
						+ "encounters and extinction "
						+ "recorded where rowed, surviving "
						+ "save/load/transform/transfer as "
						+ "rowed; where classic shows "
						+ "nothing the silence is stated, "
						+ "no marker invented, provenance "
						+ "48 cited",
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
	return {"spreads": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, pid: String,
		surface: String, subject: String,
		source: String, medium: String,
		rule: String, direction: String,
		reach: int, speed: int, attenuation: int,
		amplification: int, barriers: Array,
		extinction_strength: int,
		initial_strength: int) -> Dictionary:
	if state["spreads"].has(pid):
		return _refuse("duplicate spread id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if subject not in SUBJECTS:
		return _refuse("unrowed propagating subject")
	if source not in SOURCES:
		return _refuse("spread from an unrowed "
			+ "source refused; absence of a source "
			+ "must be rowed, not invented")
	if medium not in MEDIA:
		return _refuse("spread through an unrowed "
			+ "medium refused; absence of a medium "
			+ "must be rowed, not invented")
	if rule not in RULES:
		return _refuse("no rowed spread rule; a "
			+ "designation or state flag copying "
			+ "itself to neighbouring tiles without "
			+ "a rowed spread rule refused")
	if direction not in DIRECTIONS:
		return _refuse("unrowed direction")
	if reach <= 0:
		return _refuse("reach must be a rowed "
			+ "positive quantity")
	if speed <= 0:
		return _refuse("speed must be a rowed "
			+ "positive quantity; speed invented "
			+ "contrary to rows refused")
	if attenuation < 0 or amplification < 0:
		return _refuse("attenuation or amplification "
			+ "invented contrary to rows refused")
	if extinction_strength < 0:
		return _refuse("unrowed extinction strength")
	if initial_strength <= extinction_strength:
		return _refuse("initial strength at or below "
			+ "the rowed extinction strength is "
			+ "extinct at origin, not propagating")
	var variant := "diffusing" if direction == "all" \
		else "directed"
	state["spreads"][pid] = {
		"id": pid, "surface": surface,
		"subject": subject, "source": source,
		"medium": medium, "rule": rule,
		"direction": direction, "reach": reach,
		"speed": speed, "attenuation": attenuation,
		"amplification": amplification,
		"barriers": barriers.duplicate(),
		"extinction_strength": extinction_strength,
		"strength": initial_strength,
		"front": 0, "variant": variant,
		"contained": false, "latent": false,
		"extinct": false, "barrier_encounters": 0,
		"last_attenuation": 0,
		"last_amplification": 0, "events": ["origin"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": variant}


static func define_no_propagation(
		state: Dictionary, pid: String,
		surface: String, subject: String) \
		-> Dictionary:
	if state["spreads"].has(pid):
		return _refuse("duplicate spread id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if subject not in SUBJECTS:
		return _refuse("unrowed propagating subject")
	state["spreads"][pid] = {
		"id": pid, "surface": surface,
		"subject": subject,
		"source": "absent: no source rowed",
		"medium": "absent: no medium rowed",
		"rule": "absent: no spread rule rowed",
		"direction": "absent: no direction rowed",
		"reach": 0, "speed": 0, "attenuation": 0,
		"amplification": 0, "barriers": [],
		"extinction_strength": 0, "strength": 0,
		"front": 0, "variant": "no_propagation",
		"contained": false, "latent": false,
		"extinct": false, "barrier_encounters": 0,
		"last_attenuation": 0,
		"last_amplification": 0,
		"events": ["no_propagation"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_propagation"}


static func _spread(state: Dictionary,
		pid: String) -> Dictionary:
	return state["spreads"].get(pid, {})


static func advance(state: Dictionary, pid: String,
		steps: int, into_barrier: bool = false) \
		-> Dictionary:
	var s := _spread(state, pid)
	if s.is_empty():
		return _refuse("unknown spread")
	if s["variant"] == "no_propagation":
		return _refuse("no propagation rowed; no "
			+ "source, medium or spread invented, "
			+ "no-propagation distinct latent and "
			+ "extinct")
	if bool(s["extinct"]):
		return _refuse("extinct spread never resumes, "
			+ "including after save/load; extinct "
			+ "distinct latent and contained")
	if bool(s["latent"]):
		return _refuse("latent spread is dormant and "
			+ "does not spread until reactivated; "
			+ "latency never mistaken for extinction")
	if bool(s["contained"]):
		return _refuse("contained spread is held in "
			+ "place without ending; containment "
			+ "never presented as extinction")
	if steps <= 0:
		return _refuse("non-positive advance unrowed")
	if steps > int(s["speed"]):
		return _refuse("advance beyond the rowed "
			+ "speed refused; speed invented "
			+ "contrary to rows refused")
	if into_barrier:
		if (s["barriers"] as Array).is_empty():
			return _refuse("no barrier rowed; a "
				+ "barrier encounter is not invented")
		s["barrier_encounters"] = \
			int(s["barrier_encounters"]) + 1
		s["variant"] = "blocked"
		s["events"].append("blocked")
		return {"ok": true, "outcome": "blocked",
			"front": s["front"],
			"strength": s["strength"],
			"barrier_encounters":
				s["barrier_encounters"]}
	if int(s["front"]) + steps > int(s["reach"]):
		return _refuse("spread beyond its rowed "
			+ "reach refused; live spread never "
			+ "silently extended beyond rowed reach")
	var att := int(s["attenuation"]) * steps
	var amp := int(s["amplification"]) * steps
	s["last_attenuation"] = att
	s["last_amplification"] = amp
	s["strength"] = int(s["strength"]) - att + amp
	s["front"] = int(s["front"]) + steps
	s["events"].append("spread:" + str(steps))
	if int(s["strength"]) <= \
			int(s["extinction_strength"]):
		s["extinct"] = true
		s["variant"] = "extinct"
		s["events"].append("extinct")
	elif amp > att and amp > 0:
		s["variant"] = "amplifying"
	elif att > amp and att > 0:
		s["variant"] = "attenuating"
	elif s["direction"] == "all":
		s["variant"] = "diffusing"
	else:
		s["variant"] = "directed"
	return {"ok": true, "outcome": s["variant"],
		"front": s["front"],
		"strength": s["strength"],
		"attenuation": att, "amplification": amp}


static func cross_barrier(state: Dictionary,
		pid: String, barrier: String) -> Dictionary:
	var s := _spread(state, pid)
	if s.is_empty():
		return _refuse("unknown spread")
	if barrier not in s["barriers"]:
		return _refuse("unrowed barrier; barrier "
			+ "state is rowed, not invented")
	return _refuse("tile change leaking through a "
		+ "wall, floor or level boundary its row "
		+ "declared blocking refused; blocked "
		+ "never presented propagating")


static func spontaneous_copy(state: Dictionary,
		pid: String, neighbour: String) \
		-> Dictionary:
	var s := _spread(state, pid)
	if s.is_empty():
		return _refuse("unknown spread")
	return _refuse("designation or state flag "
		+ "copying itself to neighbouring tile "
		+ neighbour + " without a rowed spread "
		+ "rule refused")


static func contain(state: Dictionary, pid: String) \
		-> Dictionary:
	var s := _spread(state, pid)
	if s.is_empty():
		return _refuse("unknown spread")
	if s["variant"] == "no_propagation" \
			or bool(s["extinct"]):
		return _refuse("nothing live to contain; "
			+ "contained distinct extinct and "
			+ "no-propagation")
	s["contained"] = true
	s["variant"] = "contained"
	s["events"].append("contained")
	return {"ok": true, "outcome": "contained",
		"strength": s["strength"],
		"front": s["front"]}


static func release_containment(
		state: Dictionary, pid: String) \
		-> Dictionary:
	var s := _spread(state, pid)
	if s.is_empty():
		return _refuse("unknown spread")
	if not bool(s["contained"]):
		return _refuse("spread is not contained")
	s["contained"] = false
	s["variant"] = "diffusing" \
		if s["direction"] == "all" else "directed"
	s["events"].append("released")
	return {"ok": true, "outcome": s["variant"]}


static func go_latent(state: Dictionary,
		pid: String) -> Dictionary:
	var s := _spread(state, pid)
	if s.is_empty():
		return _refuse("unknown spread")
	if s["variant"] == "no_propagation" \
			or bool(s["extinct"]):
		return _refuse("extinct or no-propagation "
			+ "spread never presented latent")
	s["latent"] = true
	s["variant"] = "latent"
	s["events"].append("latent")
	return {"ok": true, "outcome": "latent",
		"strength": s["strength"],
		"front": s["front"]}


static func reactivate(state: Dictionary,
		pid: String) -> Dictionary:
	var s := _spread(state, pid)
	if s.is_empty():
		return _refuse("unknown spread")
	if bool(s["extinct"]):
		return _refuse("extinct spread never "
			+ "reactivates; extinct distinct latent")
	if not bool(s["latent"]):
		return _refuse("spread is not latent")
	s["latent"] = false
	s["variant"] = "diffusing" \
		if s["direction"] == "all" else "directed"
	s["events"].append("reactivated")
	return {"ok": true, "outcome": s["variant"],
		"strength": s["strength"]}


static func extinguish(state: Dictionary,
		pid: String, end_condition: String) \
		-> Dictionary:
	var s := _spread(state, pid)
	if s.is_empty():
		return _refuse("unknown spread")
	if s["variant"] == "no_propagation":
		return _refuse("no propagation rowed; no "
			+ "extinction invented")
	if bool(s["extinct"]):
		return _refuse("already extinct")
	if end_condition != "rowed_end_condition":
		return _refuse("extinction only on the "
			+ "rowed end condition; unrowed "
			+ "extinction refused")
	s["extinct"] = true
	s["latent"] = false
	s["contained"] = false
	s["variant"] = "extinct"
	s["events"].append("extinct")
	return {"ok": true, "outcome": "extinct"}


static func amend(state: Dictionary, pid: String,
		speed: int, attenuation: int,
		authority: String) -> Dictionary:
	var s := _spread(state, pid)
	if s.is_empty():
		return _refuse("unknown spread")
	if authority != "rowed_amendment":
		return _refuse("speed or attenuation "
			+ "invented contrary to rows refused")
	if speed <= 0 or attenuation < 0:
		return _refuse("unrowed speed or attenuation "
			+ "refused")
	s["speed"] = speed
	s["attenuation"] = attenuation
	s["events"].append("amend")
	return {"ok": true, "outcome": s["variant"],
		"speed": speed, "attenuation": attenuation}


static func present(state: Dictionary, pid: String,
		as_variant: String) -> Dictionary:
	var s := _spread(state, pid)
	if s.is_empty():
		return _refuse("unknown spread")
	if as_variant != s["variant"]:
		return _refuse("presented as " + as_variant
			+ " but rowed " + s["variant"]
			+ "; blocked never propagating, "
			+ "latent never extinct, contained "
			+ "never extinct, attenuating never "
			+ "amplifying, diffusing never "
			+ "directed, no-propagation never "
			+ "latent or extinct")
	return {"ok": true, "outcome": as_variant}


static func save_state(state: Dictionary) \
		-> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) \
		-> Dictionary:
	if not saved.has("spreads"):
		return _refuse("forged save: no spreads")
	for pid in saved["spreads"]:
		var s: Dictionary = saved["spreads"][pid]
		if s.get("variant", "") not in VARIANTS:
			return _refuse("forged save: unrowed "
				+ "variant")
		if s["variant"] == "no_propagation" and \
				(int(s.get("reach", 0)) != 0
				or int(s.get("speed", 0)) != 0
				or int(s.get("front", 0)) != 0):
			return _refuse("forged save: "
				+ "no-propagation carrying reach, "
				+ "speed or front, presented "
				+ "propagating")
		if bool(s.get("extinct", false)) and \
				s["variant"] != "extinct":
			return _refuse("forged save: extinct "
				+ "spread presented " + s["variant"]
				+ ", resuming after save/load")
		if bool(s.get("latent", false)) and \
				s["variant"] == "extinct":
			return _refuse("forged save: latent "
				+ "presented extinct, dormant "
				+ "subject discarded")
		if bool(s.get("contained", false)) and \
				s["variant"] == "extinct":
			return _refuse("forged save: contained "
				+ "presented extinct")
		if int(s.get("front", 0)) > \
				int(s.get("reach", 0)):
			return _refuse("forged save: front "
				+ "beyond rowed reach, live spread "
				+ "silently extended")
		if int(s.get("speed", 0)) < 0 or \
				int(s.get("attenuation", 0)) < 0 or \
				int(s.get("amplification", 0)) < 0:
			return _refuse("forged save: speed, "
				+ "attenuation or amplification "
				+ "invented contrary to rows")
		if s["variant"] == "blocked" and \
				int(s.get("barrier_encounters",
					0)) <= 0:
			return _refuse("forged save: blocked "
				+ "with no rowed barrier encounter")
	return {"ok": true, "outcome": "loaded",
		"state": saved.duplicate(true)}
