extends RefCounted
## Prompt 2.26: tile risk forms. Sole owner of
## cave-in/fall/flood exposure from digging and
## constructions, warning, support mitigation and
## residual risk. Host Prompt 2.25 cited, restated
## none. Template Prompt 70.49 cited, never
## redefined; registers 140.34/444.31 by label
## only; pathway cites round 51 topology,
## probability basis round 38 randomness and round
## 36 measurement, warning round 40 knowledge,
## mitigation round 53 obligation and round 52
## authority, realised harm round 42 causality and
## round 47 failure, boundary round 45, selection
## round 50. All rows interim, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-54.16-2-26-risk. Genuine 0.47.05
## init/interface checked 2026-12-19 names only
## CAVE_COLLAPSE and AGREEMENT_WARNING
## announcement tokens, CAVEINS and
## EMBARK_WARNING_ALWAYS toggles; no hazard source,
## exposed party, exposure window/pathway,
## probability basis, severity, warning,
## mitigation, residual, acceptance, transfer or
## realised-harm rule is claimed, and no classic
## risk numbers are invented.

const VERIFY_ID := "VERIFY-54.16-2-26-risk"
const SURFACES := ["tile_types_shapes",
	"floors_walls_ramps_stairs", "constructions",
	"designation_digging"]
const FORMS := ["hazard_source",
	"exposed_party_asset", "exposure_window_pathway",
	"probability_likelihood_basis",
	"severity_consequence", "detectability_warning",
	"mitigation_prevention", "residual_risk",
	"risk_acceptance_tolerance", "transfer_sharing",
	"realised_harm_recording"]
const VARIANTS := ["exposed", "unexposed",
	"mitigated", "residual", "accepted", "realised",
	"averted", "no_risk"]
const HAZARDS := ["cave_in", "fall", "flood",
	"unsupported_construction"]
const MITIGATIONS := ["support", "exclusion",
	"sequencing"]
const SEVERITIES := ["minor", "major", "fatal",
	"structural"]
const SEVERITY_RANK := {"minor": 0, "major": 1,
	"structural": 2, "fatal": 3}
const ACCEPTORS := ["player", "office"]
const REQUIRED_FIELDS := ["id", "surface", "form",
	"variant", "impossible", "reason",
	"hazard_source", "exposed_party_asset",
	"exposure_window_pathway",
	"probability_likelihood_basis",
	"severity_consequence", "detectability_warning",
	"mitigation_prevention", "residual_risk",
	"risk_acceptance_tolerance", "transfer_sharing",
	"realised_harm_recording", "identities",
	"decided_by", "decided_when", "audit_record",
	"persistence", "unknown_representation",
	"feedback_surface", "verify_id", "interim_label"]


static func _impossible(surface: String, form: String,
		variant: String) -> String:
	if variant == "no_risk" and form in [
			"transfer_sharing",
			"realised_harm_recording",
			"risk_acceptance_tolerance"]:
		return "no risk held, so nothing transfers, " \
			+ "is accepted or harms to record"
	if surface == "tile_types_shapes" \
			and form == "detectability_warning" \
			and variant == "exposed":
		return "a shape alone issues no warning; " \
			+ "warning attaches to an exposed party " \
			+ "with a detection pathway"
	if surface == "tile_types_shapes" \
			and form == "mitigation_prevention" \
			and variant == "mitigated":
		return "a shape alone mitigates nothing; " \
			+ "mitigation is support, exclusion or " \
			+ "sequencing applied by an actor"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var reason := _impossible(surface,
					form, variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/" + form + "/"
						+ variant,
					"surface": surface, "form": form,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"hazard_source": "cave-in/fall/"
						+ "flood/unsupported rowed, "
						+ "inherent or created by "
						+ "adjacent change, or no "
						+ "hazard source in words",
					"exposed_party_asset": "named "
						+ "digger/occupant/structure "
						+ "above, below or beside, "
						+ "or no exposed party/asset "
						+ "in words; unknown never "
						+ "presented safe",
					"exposure_window_pathway":
						"round 51 pathway and rowed "
						+ "window from designation/"
						+ "arrival/final cut, or no "
						+ "exposure window/pathway",
					"probability_likelihood_basis":
						"round 38 draw and round 36 "
						+ "measurement basis rowed "
						+ "in words, no invented "
						+ "classic risk numbers, or "
						+ "no probability basis",
					"severity_consequence": "minor/"
						+ "major/structural/fatal "
						+ "rowed, or no severity "
						+ "in words",
					"detectability_warning": "round "
						+ "40 detection pathway and "
						+ "warning issued/withheld "
						+ "rowed, or no warning in "
						+ "words; undetectable never "
						+ "presented warned",
					"mitigation_prevention": "round "
						+ "53 who must mitigate, "
						+ "round 52 who may accept/"
						+ "forbid; support/exclusion/"
						+ "sequencing, or no "
						+ "mitigation in words",
					"residual_risk": "risk remaining "
						+ "after mitigation named, "
						+ "distinct from mitigated, "
						+ "or no residual risk in "
						+ "words",
					"risk_acceptance_tolerance":
						"acceptance by player/office "
						+ "within rowed tolerance, "
						+ "distinct from residual, "
						+ "or no acceptance in words",
					"transfer_sharing": "transferred/"
						+ "shared risk binds named "
						+ "new bearer as rowed, or "
						+ "no transfer/sharing in "
						+ "words; unnamed refused",
					"realised_harm_recording":
						"round 42 causality and "
						+ "round 47 failure: harm "
						+ "recorded against its "
						+ "exposure, or no realised-"
						+ "harm recording in words",
					"identities": "tile/floor/wall/"
						+ "ramp/stair/construction/"
						+ "designation/digger/"
						+ "occupant/support identities",
					"decided_by": "risk owner at "
						+ "event time, before the "
						+ "exposure it governs",
					"decided_when": "at exposure "
						+ "opening, warning, "
						+ "mitigation, acceptance, "
						+ "transfer or realisation",
					"audit_record": "hazard/party/"
						+ "window/warning/mitigation/"
						+ "residual/state/actor/tick/"
						+ "reporter/observers retained",
					"persistence": "hazard/party/"
						+ "window/mitigation/residual "
						+ "verbatim across save/load/"
						+ "retire/transform/transfer/"
						+ "mode-transfer, or printed "
						+ "recomputation point",
					"unknown_representation":
						"unknown/unmapped risk is "
						+ "never shown safe and gets "
						+ "no invented hazard, "
						+ "warning or tolerance",
					"feedback_surface": "tile/"
						+ "construction/designation/"
						+ "digger/occupant/support/"
						+ "hazard/party/window/"
						+ "warning/mitigation/residual/"
						+ "state where rowed; interim "
						+ "never classic, states "
						+ "never collapsed",
					"verify_id": VERIFY_ID,
					"interim_label": "interim "
						+ "project-chosen non-classic",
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
			if not row.has(field) \
					or str(row[field]) == "":
				if field == "reason" \
						and not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"rows": c["rows"].size(),
		"impossible": c["impossible"], "errors": errors}


# Registry state: {risks: {id: risk}, audit: [],
# seq: int}. Risk: {id, tile, surface, hazard,
# party, asset, pathway, window_start, window_end,
# basis, severity, detectable, warning, mitigation,
# residual, accepted_by, tolerance, bearer, shared,
# state, harm, created_tick}.
static func new_state() -> Dictionary:
	return {"risks": {}, "audit": [], "seq": 0}


static func _audit(state: Dictionary,
		entry: Dictionary) -> void:
	state["seq"] = int(state["seq"]) + 1
	entry["seq"] = state["seq"]
	state["audit"].append(entry)


static func assess(state: Dictionary, id: String,
		tile: String, surface: String,
		hazard: String, party: String,
		pathway: String, window_start: int,
		window_end: int, severity: String,
		detectable: bool, tick: int) -> Dictionary:
	# No hazard rowed is no-risk, distinct from a
	# party merely unexposed to a standing hazard.
	if hazard == "none" or hazard == "":
		_audit(state, {"act": "assess", "id": id,
			"tile": tile, "tick": tick,
			"outcome": "no_risk"})
		return {"ok": true, "outcome": "no_risk"}
	if not surface in SURFACES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed surface"}
	if not hazard in HAZARDS:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed hazard source"}
	if party == "" or party == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "unknown exposed party never "
				+ "presented safe"}
	if pathway == "":
		return {"ok": false, "outcome": "refused",
			"reason": "no exposure pathway rowed; "
				+ "flooding/collapse with no prior "
				+ "exposure row refused"}
	if not severity in SEVERITIES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed severity"}
	if window_end != -1 and window_end <= window_start:
		return {"ok": false, "outcome": "refused",
			"reason": "exposure window empty"}
	if state["risks"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "duplicate risk id"}
	var risk := {"id": id, "tile": tile,
		"surface": surface, "hazard": hazard,
		"party": party, "asset": tile,
		"pathway": pathway,
		"window_start": window_start,
		"window_end": window_end,
		"basis": "rowed_basis_no_classic_number",
		"severity": severity,
		"detectable": detectable, "warning": "none",
		"mitigation": "", "residual": "",
		"accepted_by": "", "tolerance": "",
		"bearer": party, "shared": false,
		"state": "exposed", "harm": "",
		"created_tick": tick}
	state["risks"][id] = risk
	_audit(state, {"act": "exposure_open", "id": id,
		"tile": tile, "hazard": hazard,
		"party": party, "tick": tick,
		"outcome": "exposed"})
	return {"ok": true, "outcome": "exposed"}


static func is_exposed(state: Dictionary,
		tile: String, party: String) -> bool:
	for id in state["risks"]:
		var r: Dictionary = state["risks"][id]
		if r["tile"] == tile and r["party"] == party \
				and r["state"] in ["exposed",
					"mitigated", "residual",
					"accepted"]:
			return true
	return false


static func warn(state: Dictionary, id: String,
		issued: bool, actor: String,
		tick: int) -> Dictionary:
	if not state["risks"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no exposure row to warn on"}
	var r: Dictionary = state["risks"][id]
	if r["state"] != "exposed":
		return {"ok": false, "outcome": "refused",
			"reason": "risk not exposed: "
				+ str(r["state"])}
	if issued and not bool(r["detectable"]):
		# Repaired, interim: an occupant with no
		# pathway to detect is never presented
		# warned; exposure stands, warning withheld.
		r["warning"] = "withheld_undetectable"
		_audit(state, {"act": "warning_withheld",
			"id": id, "actor": actor, "tick": tick,
			"outcome": "exposed"})
		return {"ok": false, "outcome": "refused",
			"reason": "no detection pathway; "
				+ "warning withheld, exposure stands"}
	r["warning"] = "issued" if issued else "withheld"
	_audit(state, {"act": "warning", "id": id,
		"actor": actor, "tick": tick,
		"outcome": r["warning"]})
	return {"ok": true, "outcome": r["warning"]}


static func mitigate(state: Dictionary, id: String,
		mitigation: String, tick: int) -> Dictionary:
	if not mitigation in MITIGATIONS:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed mitigation"}
	if not state["risks"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no exposure row to mitigate"}
	var r: Dictionary = state["risks"][id]
	if r["state"] != "exposed":
		return {"ok": false, "outcome": "refused",
			"reason": "risk not exposed: "
				+ str(r["state"])}
	r["mitigation"] = mitigation
	r["state"] = "mitigated"
	# Residual named, distinct from mitigated and
	# from no-risk: support/exclusion/sequencing
	# reduce, never silently erase.
	r["residual"] = "residual_after_" + mitigation
	_audit(state, {"act": "mitigation", "id": id,
		"mitigation": mitigation, "tick": tick,
		"outcome": "mitigated",
		"residual": r["residual"]})
	return {"ok": true, "outcome": "mitigated",
		"residual": r["residual"]}


static func accept(state: Dictionary, id: String,
		by: String, tolerance: String,
		tick: int) -> Dictionary:
	if not by in ACCEPTORS:
		return {"ok": false, "outcome": "refused",
			"reason": "acceptance only by rowed "
				+ "authority (round 52 cited)"}
	if not tolerance in SEVERITIES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed tolerance"}
	if not state["risks"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no risk row to accept"}
	var r: Dictionary = state["risks"][id]
	if r["state"] not in ["exposed", "mitigated",
			"residual"]:
		return {"ok": false, "outcome": "refused",
			"reason": "risk not acceptable: "
				+ str(r["state"])}
	if int(SEVERITY_RANK[r["severity"]]) \
			> int(SEVERITY_RANK[tolerance]):
		return {"ok": false, "outcome": "refused",
			"reason": "severity beyond tolerance; "
				+ "residual never enforced beyond "
				+ "tolerance"}
	if r["state"] == "mitigated":
		r["state"] = "residual"
	r["accepted_by"] = by
	r["tolerance"] = tolerance
	var prior: String = r["state"]
	r["state"] = "accepted"
	_audit(state, {"act": "acceptance", "id": id,
		"by": by, "tolerance": tolerance,
		"prior": prior, "tick": tick,
		"outcome": "accepted"})
	return {"ok": true, "outcome": "accepted",
		"residual": r["residual"]}


static func transfer(state: Dictionary, id: String,
		new_bearer: String, shared: bool,
		tick: int) -> Dictionary:
	if new_bearer == "" or new_bearer == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "risk never transferred/shared "
				+ "to an unnamed party"}
	if not state["risks"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no risk row to transfer"}
	var r: Dictionary = state["risks"][id]
	if r["state"] in ["realised", "averted",
			"no_risk", "unexposed"]:
		return {"ok": false, "outcome": "refused",
			"reason": "risk not transferable: "
				+ str(r["state"])}
	var old: String = r["bearer"]
	r["bearer"] = new_bearer
	r["shared"] = shared
	_audit(state, {"act": "transfer", "id": id,
		"from": old, "to": new_bearer,
		"shared": shared, "tick": tick,
		"outcome": r["state"]})
	return {"ok": true, "outcome": r["state"],
		"bearer": new_bearer, "shared": shared}


static func realise(state: Dictionary, id: String,
		harmed: String, tick: int) -> Dictionary:
	if not state["risks"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "hazard realised with no "
				+ "prior exposure row refused"}
	var r: Dictionary = state["risks"][id]
	if r["state"] in ["realised", "averted",
			"no_risk", "unexposed"]:
		return {"ok": false, "outcome": "refused",
			"reason": "risk already " + str(r["state"])}
	if int(r["window_end"]) != -1 \
			and tick > int(r["window_end"]):
		r["state"] = "unexposed"
		_audit(state, {"act": "window_closed",
			"id": id, "tick": tick,
			"outcome": "unexposed"})
		return {"ok": false, "outcome": "unexposed",
			"reason": "exposure window closed; "
				+ "party unexposed, distinct "
				+ "from no-risk"}
	if r["mitigation"] == "support" \
			and r["hazard"] in ["cave_in",
				"unsupported_construction"]:
		# Repaired, interim: a supported
		# construction is not imminently
		# collapsing; realisation averted by the
		# rowed mitigation, residual stands.
		r["state"] = "averted"
		_audit(state, {"act": "averted", "id": id,
			"mitigation": "support", "tick": tick,
			"outcome": "averted",
			"residual": r["residual"]})
		return {"ok": true, "outcome": "averted",
			"residual": r["residual"]}
	if harmed != r["party"] and harmed != r["bearer"] \
			and harmed != r["asset"]:
		return {"ok": false, "outcome": "refused",
			"reason": "realised harm against the "
				+ "wrong exposure refused"}
	r["state"] = "realised"
	r["harm"] = "harm:" + str(r["hazard"]) + ":" \
		+ harmed + ":tick" + str(tick)
	_audit(state, {"act": "realised", "id": id,
		"harmed": harmed, "tick": tick,
		"outcome": "realised", "harm": r["harm"]})
	return {"ok": true, "outcome": "realised",
		"harm": r["harm"]}


static func avert(state: Dictionary, id: String,
		tick: int) -> Dictionary:
	if not state["risks"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no exposure row to avert"}
	var r: Dictionary = state["risks"][id]
	if r["mitigation"] == "":
		return {"ok": false, "outcome": "refused",
			"reason": "averted with no mitigation "
				+ "row refused"}
	if r["state"] in ["realised", "averted"]:
		return {"ok": false, "outcome": "refused",
			"reason": "risk already " + str(r["state"])}
	r["state"] = "averted"
	_audit(state, {"act": "averted", "id": id,
		"mitigation": r["mitigation"], "tick": tick,
		"outcome": "averted"})
	return {"ok": true, "outcome": "averted",
		"residual": r["residual"]}


static func claim_hazard(claim: String) -> Dictionary:
	var hazards := {
		"digger_under_unsupported_no_warning":
			"warning row required before final cut",
		"occupant_undetectable_presented_warned":
			"no detection pathway, never warned",
		"flood_no_prior_exposure_row":
			"exposure row precedes realisation",
		"supported_treated_imminent_collapse":
			"support mitigation averts, residual "
				+ "named",
		"unknown_shown_safe":
			"unknown/unmapped never safe",
		"mitigated_as_no_risk":
			"mitigated carries named residual",
		"residual_as_accepted":
			"acceptance is a rowed act",
		"accepted_as_averted":
			"accepted risk stands within tolerance",
		"realised_as_averted":
			"harm recorded against its exposure",
		"no_risk_carrying_hazard":
			"no-risk carries no hazard source",
		"unexposed_as_no_risk":
			"hazard stands, party outside window",
		"transfer_to_unnamed":
			"new bearer named as rowed",
	}
	if hazards.has(claim):
		return {"ok": false, "outcome": "refused",
			"reason": hazards[claim]}
	return {"ok": false, "outcome": "refused",
		"reason": "unrowed hazard claim"}


static func serialize(state: Dictionary) -> Dictionary:
	return {"risks": state["risks"].duplicate(true),
		"audit": state["audit"].duplicate(true),
		"seq": state["seq"]}


static func deserialize(data: Dictionary) -> Dictionary:
	if not data.has("risks") or not data.has("audit") \
			or not data.has("seq"):
		return {"ok": false, "reason": "missing fields"}
	for id in data["risks"]:
		var r: Dictionary = data["risks"][id]
		for field in ["tile", "surface", "hazard",
				"party", "pathway", "window_start",
				"window_end", "severity",
				"detectable", "warning",
				"mitigation", "residual",
				"accepted_by", "tolerance",
				"bearer", "state", "harm"]:
			if not r.has(field):
				return {"ok": false,
					"reason": "missing " + field}
		if not r["surface"] in SURFACES \
				or not r["hazard"] in HAZARDS:
			return {"ok": false,
				"reason": "forged surface/hazard"}
		if r["party"] == "unknown" \
				or r["bearer"] == "unknown" \
				or r["bearer"] == "":
			return {"ok": false,
				"reason": "forged unknown party/bearer"}
		if r["state"] == "no_risk" \
				and r["hazard"] != "":
			return {"ok": false,
				"reason": "no-risk carrying hazard"}
		if r["state"] == "realised" and r["harm"] == "":
			return {"ok": false,
				"reason": "realised harm unrecorded"}
		if r["state"] == "averted" \
				and r["mitigation"] == "":
			return {"ok": false,
				"reason": "averted without mitigation"}
		if r["state"] == "mitigated" \
				and r["mitigation"] == "":
			return {"ok": false,
				"reason": "mitigated without mitigation"}
		if r["state"] == "accepted" \
				and (not r["accepted_by"] \
					in ACCEPTORS
					or r["tolerance"] == ""):
			return {"ok": false,
				"reason": "accepted without "
					+ "acceptor/tolerance"}
		if r["warning"] == "issued" \
				and not bool(r["detectable"]):
			return {"ok": false,
				"reason": "warned without pathway"}
		if int(r["window_end"]) != -1 \
				and int(r["window_end"]) \
					<= int(r["window_start"]):
			return {"ok": false,
				"reason": "empty exposure window"}
	return {"ok": true, "state": {
		"risks": data["risks"].duplicate(true),
		"audit": data["audit"].duplicate(true),
		"seq": data["seq"]}}
