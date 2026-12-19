extends RefCounted
## Prompt 2.37: tile feedback forms. Sole
## owner of sensed variable and setpoint,
## comparator, controller, response, gain,
## delay and stability for tiles. Host Prompt
## 2.36 cited, restated none. Template Prompt
## 70.60 cited, never redefined; registers
## 140.45/444.42 by label only; knowledge 40,
## representation 59, boundary 45, selection
## 50, authority 52, obligation 53,
## measurement 36, concurrency 39, capacity
## 56, cost 55, provenance 48, interruption
## 64, dependency 60, causality 42 cited.
## All rows interim, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-65-01-F16-2-37-feedback.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names no feedback, feedforward,
## setpoint, comparator, controller,
## oscillation, overshoot or saturation token
## at all; no regulated subject, sensed
## variable, sensor, setpoint, comparator,
## controller, response, gain, delay,
## stability, saturation or recording rule is
## claimed.

const VERIFY_ID := \
	"VERIFY-65-01-F16-2-37-feedback"
const SURFACES := ["tile_designation_removal",
	"digging_channeling", "smoothing_engraving",
	"construction_placement",
	"fluid_temperature_tile",
	"tile_occupancy_wear_contamination"]
const TRANSITIONS := ["sense", "compare",
	"decide", "respond"]
const VARIANTS := ["regulated", "unregulated",
	"feedback", "feedforward",
	"positive_feedback", "negative_feedback",
	"stable", "oscillating", "overshooting",
	"saturated", "no_feedback"]
const SENSED_VARIABLES := ["designation_state",
	"material_layer", "fluid_depth",
	"temperature", "occupancy",
	"completion_progress"]
const MODES := ["negative_feedback",
	"positive_feedback", "feedforward"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible",
	"reason", "rule", "outcome",
	"regulated_subject", "sensed_variable",
	"sensor_source", "setpoint_target",
	"comparator_threshold",
	"controller_decision_rule",
	"response_actuator", "gain_strength",
	"delay_lag", "stability_oscillation",
	"saturation", "feedback_recording",
	"verify_id", "interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_feedback" and transition \
			in ["compare", "decide", "respond"]:
		return "no feedback rowed, so no " \
			+ "comparator, controller or " \
			+ "response is invented; " \
			+ "no-feedback distinct from " \
			+ "unregulated and feedforward"
	if variant == "unregulated" and transition \
			in ["decide", "respond"]:
		return "an unregulated surface has no " \
			+ "controller deciding or actuator " \
			+ "responding; unregulated distinct " \
			+ "from regulated and no-feedback"
	if variant == "feedforward" \
			and transition == "compare":
		return "feedforward acts on a " \
			+ "disturbance before deviation, " \
			+ "so no comparator deviation is " \
			+ "rowed; feedforward distinct " \
			+ "from feedback"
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
					"id": surface + "/"
						+ transition + "/"
						+ variant,
					"surface": surface,
					"transition": transition,
					"variant": variant,
					"impossible":
						reason != "",
					"reason": reason,
					"rule": "interim rule for "
						+ variant + " on "
						+ surface + " via "
						+ transition
						+ "; regulated distinct "
						+ "unregulated, feedback "
						+ "distinct feedforward, "
						+ "positive-feedback "
						+ "distinct "
						+ "negative-feedback, "
						+ "stable distinct "
						+ "oscillating and "
						+ "overshooting and "
						+ "saturated, no-feedback "
						+ "distinct unregulated",
					"outcome": variant,
					"regulated_subject":
						"single tile, designated "
						+ "region, construction "
						+ "site or fluid/"
						+ "temperature field "
						+ "as rowed for "
						+ surface + "; absence "
						+ "of a subject stated "
						+ "in words",
					"sensed_variable":
						"designation state, "
						+ "material or layer, "
						+ "fluid depth, "
						+ "temperature, occupancy "
						+ "or completion progress "
						+ "as rowed; responding "
						+ "to an unsensed "
						+ "variable refused",
					"sensor_source":
						"rowed sensor or source, "
						+ "sensing cadence and "
						+ "staleness stated; "
						+ "absence of a sensor "
						+ "stated in words, "
						+ "never blank",
					"setpoint_target":
						"rowed setpoint or "
						+ "target; absence of a "
						+ "setpoint stated in "
						+ "words, an unrowed "
						+ "setpoint refused",
					"comparator_threshold":
						"rowed comparator or "
						+ "threshold turning a "
						+ "sensed value into a "
						+ "deviation, deadbands "
						+ "and one-sided "
						+ "thresholds as rowed; "
						+ "absence stated in "
						+ "words",
					"controller_decision_rule":
						"rowed controller or "
						+ "decision rule choosing "
						+ "the response, with who "
						+ "or what may override "
						+ "it stated; absence of "
						+ "a controller stated in "
						+ "words",
					"response_actuator":
						"rowed response or "
						+ "actuator acting on the "
						+ "regulated subject; "
						+ "absence of a response "
						+ "stated in words",
					"gain_strength":
						"gain or response "
						+ "strength as a rowed "
						+ "quantity or rule, "
						+ "never a builder-chosen "
						+ "constant; gain invented "
						+ "contrary to rows "
						+ "refused",
					"delay_lag":
						"rowed lag between "
						+ "sensing, deciding and "
						+ "responding, deviations "
						+ "sensed inside the lag "
						+ "queued and recorded, "
						+ "never dropped; delay "
						+ "invented contrary to "
						+ "rows refused",
					"stability_oscillation":
						"whether the loop "
						+ "settles, oscillates, "
						+ "overshoots or runs "
						+ "away under each rowed "
						+ "perturbation stated; "
						+ "oscillating or "
						+ "overshooting never "
						+ "presented stable",
					"saturation":
						"where response strength, "
						+ "rate or subject range "
						+ "caps out stated, with "
						+ "what is discarded, "
						+ "queued or clamped "
						+ "beyond the cap "
						+ "recorded; saturated "
						+ "never presented "
						+ "responsive or stable",
					"feedback_recording":
						"each sense, compare, "
						+ "decide, respond and "
						+ "saturate event recorded "
						+ "where rowed, surviving "
						+ "save/load and subject "
						+ "destruction as rowed, "
						+ "provenance 48 cited",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim "
						+ "project-chosen "
						+ "non-classic",
				})
	return {"rows": rows,
		"impossible": impossible}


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
				errors.append("missing "
					+ field + " " + row["id"])
	return {"ok": errors.is_empty(),
		"errors": errors,
		"rows": c["rows"].size(),
		"impossible": c["impossible"]}


static func new_state() -> Dictionary:
	return {"loops": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, lid: String,
		surface: String, subject: String,
		sensed_variable: String, sensor: String,
		setpoint: int, deadband: int,
		controller: String, overrider: String,
		actuator: String, gain: int,
		delay_ticks: int, saturation_cap: int,
		mode: String, initial_value: int) \
		-> Dictionary:
	if state["loops"].has(lid):
		return _refuse("duplicate loop id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if sensed_variable not in SENSED_VARIABLES:
		return _refuse("unrowed sensed variable")
	if sensor == "":
		return _refuse("absence of a sensor "
			+ "must be rowed, not invented")
	if controller == "" or actuator == "":
		return _refuse("absence of a controller "
			+ "or response must be rowed, "
			+ "not invented")
	if deadband < 0:
		return _refuse("negative deadband unrowed")
	if gain <= 0:
		return _refuse("gain must be a rowed "
			+ "positive quantity")
	if delay_ticks < 0:
		return _refuse("negative delay unrowed")
	if saturation_cap <= 0:
		return _refuse("saturation cap must be "
			+ "a rowed positive quantity")
	if mode not in MODES:
		return _refuse("unrowed feedback mode")
	state["loops"][lid] = {
		"id": lid, "surface": surface,
		"subject": subject,
		"sensed_variable": sensed_variable,
		"sensor": sensor, "setpoint": setpoint,
		"deadband": deadband,
		"controller": controller,
		"overrider": overrider,
		"actuator": actuator, "gain": gain,
		"delay_ticks": delay_ticks,
		"saturation_cap": saturation_cap,
		"mode": mode, "value": initial_value,
		"variant": mode, "tick": 0,
		"pending": [], "events": [],
		"saturated": false,
		"discarded_total": 0,
		"last_deviation": 0,
		"sign_flips": 0, "overshoots": 0,
		"completed_tiles": [],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": mode}


static func define_unregulated(
		state: Dictionary, lid: String,
		surface: String, subject: String,
		sensed_variable: String,
		initial_value: int) -> Dictionary:
	if state["loops"].has(lid):
		return _refuse("duplicate loop id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if sensed_variable not in SENSED_VARIABLES:
		return _refuse("unrowed sensed variable")
	state["loops"][lid] = {
		"id": lid, "surface": surface,
		"subject": subject,
		"sensed_variable": sensed_variable,
		"sensor": "absent: no sensor rowed",
		"setpoint": 0, "deadband": 0,
		"controller":
			"absent: no controller rowed",
		"overrider": "",
		"actuator": "absent: no response rowed",
		"gain": 0, "delay_ticks": 0,
		"saturation_cap": 0,
		"mode": "unregulated",
		"value": initial_value,
		"variant": "unregulated", "tick": 0,
		"pending": [], "events": [],
		"saturated": false, "discarded_total": 0,
		"last_deviation": 0, "sign_flips": 0,
		"overshoots": 0, "completed_tiles": [],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "unregulated"}


static func define_no_feedback(
		state: Dictionary, lid: String,
		surface: String, subject: String) \
		-> Dictionary:
	if state["loops"].has(lid):
		return _refuse("duplicate loop id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["loops"][lid] = {
		"id": lid, "surface": surface,
		"subject": subject,
		"sensed_variable":
			"absent: no sensed variable rowed",
		"sensor": "absent: no sensor rowed",
		"setpoint": 0, "deadband": 0,
		"controller":
			"absent: no controller rowed",
		"overrider": "",
		"actuator": "absent: no response rowed",
		"gain": 0, "delay_ticks": 0,
		"saturation_cap": 0,
		"mode": "no_feedback", "value": 0,
		"variant": "no_feedback", "tick": 0,
		"pending": [], "events": [],
		"saturated": false, "discarded_total": 0,
		"last_deviation": 0, "sign_flips": 0,
		"overshoots": 0, "completed_tiles": [],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_feedback"}


static func _loop(state: Dictionary,
		lid: String) -> Dictionary:
	return state["loops"].get(lid, {})


static func sense(state: Dictionary, lid: String,
		variable: String, observed: int) \
		-> Dictionary:
	var s := _loop(state, lid)
	if s.is_empty():
		return _refuse("unknown loop")
	if s["mode"] == "no_feedback":
		return _refuse("no feedback rowed, "
			+ "no sensor invented")
	if variable != s["sensed_variable"]:
		return _refuse("responding to an "
			+ "unsensed variable refused")
	s["value"] = observed
	s["events"].append("sense:" + str(observed))
	return {"ok": true, "outcome": "sensed",
		"value": observed,
		"deviation": observed - int(s["setpoint"])}


static func _schedule(s: Dictionary,
		response: int) -> Dictionary:
	var cap := int(s["saturation_cap"])
	var applied := clampi(response, -cap, cap)
	var discarded := absi(response - applied)
	if discarded != 0:
		s["saturated"] = true
		s["discarded_total"] = \
			int(s["discarded_total"]) \
			+ absi(discarded)
		s["variant"] = "saturated"
		s["events"].append("saturate:"
			+ str(discarded))
	s["pending"].append({
		"due": int(s["tick"])
			+ int(s["delay_ticks"]),
		"amount": applied,
		"discarded": discarded})
	return {"applied": applied,
		"discarded": discarded}


static func step(state: Dictionary, lid: String,
		advance_ticks: int) -> Dictionary:
	var s := _loop(state, lid)
	if s.is_empty():
		return _refuse("unknown loop")
	if s["mode"] in ["no_feedback",
			"unregulated"]:
		return _refuse(s["mode"]
			+ " surface never decides or "
			+ "responds; never presented "
			+ "regulated")
	if s["mode"] == "feedforward":
		return _refuse("feedforward acts on a "
			+ "disturbance before deviation; "
			+ "feedback step refused, "
			+ "feedforward distinct feedback")
	if advance_ticks < 0:
		return _refuse("negative tick advance "
			+ "unrowed")
	s["tick"] = int(s["tick"]) + advance_ticks
	# Apply due responses first; deviations
	# sensed inside the delay stay queued.
	var still_pending: Array = []
	var applied_total := 0
	for item in s["pending"]:
		if int(item["due"]) <= int(s["tick"]):
			var before := int(s["value"]) \
				- int(s["setpoint"])
			s["value"] = int(s["value"]) \
				+ int(item["amount"])
			applied_total += int(item["amount"])
			var after := int(s["value"]) \
				- int(s["setpoint"])
			if before != 0 and after != 0 \
					and signi(before) \
						!= signi(after):
				s["sign_flips"] = \
					int(s["sign_flips"]) + 1
				if absi(after) >= absi(before):
					s["overshoots"] = \
						int(s["overshoots"]) + 1
			s["events"].append("respond:"
				+ str(item["amount"]))
		else:
			still_pending.append(item)
	s["pending"] = still_pending
	var deviation := int(s["value"]) \
		- int(s["setpoint"])
	s["last_deviation"] = deviation
	if absi(deviation) <= int(s["deadband"]):
		if not s["saturated"]:
			s["variant"] = "stable"
		s["events"].append("compare:stable")
		return {"ok": true,
			"outcome": s["variant"],
			"value": s["value"],
			"deviation": deviation,
			"applied": applied_total,
			"pending": s["pending"].size()}
	# Comparator exceeded: controller decides.
	var response := deviation * int(s["gain"])
	if s["mode"] == "negative_feedback":
		response = -response
	var sched := _schedule(s, response)
	if not s["saturated"]:
		if int(s["overshoots"]) >= 2:
			s["variant"] = "oscillating"
		elif int(s["overshoots"]) == 1:
			s["variant"] = "overshooting"
		else:
			s["variant"] = s["mode"]
	s["events"].append("decide:"
		+ str(sched["applied"]))
	return {"ok": true, "outcome": s["variant"],
		"value": s["value"],
		"deviation": deviation,
		"applied": applied_total,
		"scheduled": sched["applied"],
		"discarded": sched["discarded"],
		"pending": s["pending"].size()}


static func disturb(state: Dictionary,
		lid: String, disturbance: int) \
		-> Dictionary:
	var s := _loop(state, lid)
	if s.is_empty():
		return _refuse("unknown loop")
	if s["mode"] != "feedforward":
		return _refuse("only a feedforward loop "
			+ "acts before deviation; "
			+ "feedback distinct feedforward")
	var response := -disturbance * int(s["gain"])
	var sched := _schedule(s, response)
	if not s["saturated"]:
		s["variant"] = "feedforward"
	s["events"].append("feedforward:"
		+ str(sched["applied"]))
	return {"ok": true,
		"outcome": s["variant"],
		"scheduled": sched["applied"],
		"discarded": sched["discarded"],
		"deviation": int(s["value"])
			- int(s["setpoint"])}


static func advance_time(state: Dictionary,
		lid: String, advance_ticks: int) \
		-> Dictionary:
	# Time passes and due responses land, but
	# no new compare/decide cycle is invented.
	var s := _loop(state, lid)
	if s.is_empty():
		return _refuse("unknown loop")
	if advance_ticks < 0:
		return _refuse("negative tick advance "
			+ "unrowed")
	s["tick"] = int(s["tick"]) + advance_ticks
	var still_pending: Array = []
	var applied_total := 0
	for item in s["pending"]:
		if int(item["due"]) <= int(s["tick"]):
			s["value"] = int(s["value"]) \
				+ int(item["amount"])
			applied_total += int(item["amount"])
			s["events"].append("respond:"
				+ str(item["amount"]))
		else:
			still_pending.append(item)
	s["pending"] = still_pending
	var deviation := int(s["value"]) \
		- int(s["setpoint"])
	if absi(deviation) <= int(s["deadband"]) \
			and s["mode"] not in \
				["no_feedback", "unregulated"] \
			and not s["saturated"]:
		s["variant"] = "stable" \
			if s["mode"] != "feedforward" \
			else "feedforward"
	return {"ok": true, "outcome": s["variant"],
		"value": s["value"],
		"deviation": deviation,
		"applied": applied_total,
		"pending": s["pending"].size()}


static func override_response(
		state: Dictionary, lid: String,
		actor: String, amount: int) \
		-> Dictionary:
	var s := _loop(state, lid)
	if s.is_empty():
		return _refuse("unknown loop")
	if s["mode"] in ["no_feedback",
			"unregulated"]:
		return _refuse(s["mode"]
			+ " surface has no response "
			+ "to override")
	if actor == "" or actor != s["overrider"]:
		return _refuse("override only by the "
			+ "rowed overrider; unrowed "
			+ "override refused")
	var sched := _schedule(s, amount)
	s["events"].append("override:" + actor)
	return {"ok": true, "outcome": s["variant"],
		"scheduled": sched["applied"],
		"discarded": sched["discarded"]}


static func amend(state: Dictionary, lid: String,
		gain: int, delay_ticks: int,
		authority: String) -> Dictionary:
	var s := _loop(state, lid)
	if s.is_empty():
		return _refuse("unknown loop")
	if authority != "rowed_amendment":
		return _refuse("gain or delay invented "
			+ "contrary to rows refused")
	if gain <= 0 or delay_ticks < 0:
		return _refuse("unrowed gain or delay "
			+ "refused")
	s["gain"] = gain
	s["delay_ticks"] = delay_ticks
	s["events"].append("amend")
	return {"ok": true, "outcome": s["variant"],
		"gain": gain, "delay_ticks": delay_ticks}


static func mark_completed(
		state: Dictionary, lid: String,
		tile: String) -> Dictionary:
	var s := _loop(state, lid)
	if s.is_empty():
		return _refuse("unknown loop")
	if tile not in s["completed_tiles"]:
		s["completed_tiles"].append(tile)
	return {"ok": true, "outcome": "completed",
		"tile": tile}


static func reissue(state: Dictionary,
		lid: String, tile: String) \
		-> Dictionary:
	var s := _loop(state, lid)
	if s.is_empty():
		return _refuse("unknown loop")
	if tile in s["completed_tiles"]:
		return _refuse("designation loop "
			+ "re-issuing work on a tile its "
			+ "own response already completed "
			+ "refused")
	s["events"].append("reissue:" + tile)
	return {"ok": true, "outcome": "reissued",
		"tile": tile}


static func present(state: Dictionary,
		lid: String, as_variant: String) \
		-> Dictionary:
	var s := _loop(state, lid)
	if s.is_empty():
		return _refuse("unknown loop")
	if as_variant == "regulated" and s["mode"] \
			in ["no_feedback", "unregulated"]:
		return _refuse(s["mode"]
			+ " never presented regulated")
	if as_variant != s["variant"]:
		return _refuse("presented as "
			+ as_variant + " but rowed "
			+ s["variant"]
			+ "; positive never negative, "
			+ "feedforward never feedback, "
			+ "oscillating/overshooting/"
			+ "saturated never stable, "
			+ "unregulated/no-feedback never "
			+ "regulated")
	return {"ok": true, "outcome": as_variant}


static func save_state(state: Dictionary) \
		-> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) \
		-> Dictionary:
	if not saved.has("loops"):
		return _refuse("forged save: no loops")
	for lid in saved["loops"]:
		var s: Dictionary = saved["loops"][lid]
		if s.get("variant", "") not in VARIANTS:
			return _refuse("forged save: "
				+ "unrowed variant")
		if s["mode"] == "no_feedback" and \
				(int(s.get("gain", 0)) != 0 \
				or not (s.get("pending", []) \
					as Array).is_empty()):
			return _refuse("forged save: "
				+ "no-feedback carrying a "
				+ "response, presented "
				+ "regulated")
		if s["mode"] == "unregulated" and \
				not str(s.get("controller", "")) \
					.begins_with("absent"):
			return _refuse("forged save: "
				+ "unregulated carrying a "
				+ "controller, presented "
				+ "regulated")
		if s["mode"] == "positive_feedback" \
				and s["variant"] \
					== "negative_feedback":
			return _refuse("forged save: "
				+ "positive feedback "
				+ "presented negative")
		if s["mode"] == "feedforward" \
				and s["variant"] in \
					["feedback",
					"negative_feedback",
					"positive_feedback"]:
			return _refuse("forged save: "
				+ "feedforward presented "
				+ "as feedback")
		if bool(s.get("saturated", false)) \
				and s["variant"] == "stable":
			return _refuse("forged save: "
				+ "saturated presented "
				+ "stable/responsive")
		if int(s.get("overshoots", 0)) >= 2 \
				and s["variant"] == "stable":
			return _refuse("forged save: "
				+ "oscillating presented "
				+ "stable")
		if int(s.get("gain", 0)) < 0 \
				or int(s.get("delay_ticks", 0)) \
					< 0:
			return _refuse("forged save: gain "
				+ "or delay invented contrary "
				+ "to rows")
	return {"ok": true, "outcome": "loaded",
		"state": saved.duplicate(true)}
