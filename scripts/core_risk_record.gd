extends RefCounted

## Prompt 1.18 sole owner: core risk record.
## Host Prompt 1.17 cited, restated none. Template owner
## Prompt 70.49 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.49 and
## VERIFY-54.15-1-18-risk. Registers 140.34/444.31
## cited by label only. Round 51 topology cited for the
## pathway, round 38 randomness and round 36 measurement
## for any probability basis, round 40 knowledge for
## warning, round 53 obligation for who must mitigate,
## round 52 authority for who may accept, round 42
## causality and round 47 failure for realised harm,
## round 45 boundary, round 50 selection; all cited,
## never restated. Genuine 0.47.05 init/interface text
## checked 2026-12-19 names save corruption only beside
## [COMPRESSED_SAVES:YES] in init.txt; no hazard source,
## exposed party/asset, exposure window/pathway,
## probability basis, severity, warning, mitigation,
## residual risk, acceptance/tolerance, transfer/sharing
## or realised-harm rule is named, so no classic risk
## rule and no classic risk numbers are claimed; every
## ruling below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: an entity
## silently dropped across a transition with no exposure
## row is refused (invalidation prints its point and
## lands unknown/unmapped, never safe); a duplicated
## record accepted as authoritative is refused
## (duplicate record id refused); corruption detected
## only after the good copy is replaced is refused
## (realised harm must name its prior exposure row and
## harm record before state moves); a transformed asset
## carrying its predecessor's realised harm unrecorded
## is refused (crossing preserves harm recording or
## invalidates explicitly). Exposed, unexposed,
## mitigated, residual, accepted, realised, averted and
## no-risk never collapse; unknown/unmapped risk is
## never shown as safe. No quirk silently preserved.

const VERIFY_ROW := "VERIFY-54.15-1-18-risk"
const TEMPLATE_OWNER := "70.49"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entities", "items",
	"records_settings", "save_load", "mode_transitions",
	"transformation_transfer"]
const FORMS := ["hazard_source", "exposed_party_asset",
	"exposure_window_pathway",
	"probability_likelihood_basis",
	"severity_consequence", "detectability_warning",
	"mitigation_prevention", "residual_risk",
	"risk_acceptance_tolerance", "transfer_sharing",
	"realised_harm_recording"]
const VARIANTS := ["exposed", "unexposed", "mitigated",
	"residual", "accepted", "realised", "averted",
	"no_risk"]
const STATES := ["exposed", "unexposed", "mitigated",
	"residual", "accepted", "realised", "averted",
	"no_risk", "unknown_unmapped"]
const PERSISTENCE_POINTS := ["save", "load", "retire",
	"transform", "transfer", "mode_transfer"]
const LIVE := ["exposed", "mitigated", "residual",
	"accepted"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
	"save_load/transfer_sharing":
		"save/load itself shares risk with no new bearer; the rowed bearer, hazard, window, mitigation and residual state persist verbatim across the round trip or invalidate at the printed point, and any transfer was rowed at its own site before saving",
	"mode_transitions/risk_acceptance_tolerance":
		"a mode transition itself grants no risk acceptance; acceptance by the named acceptor within tolerance was rowed before the handover or the exposure crosses unaccepted, never silently tolerated by crossing",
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
					"risk_form": form,
					"variant": variant,
					"impossible": impossible,
					"impossible_proof": String(IMPOSSIBLE.get(key,
						"reachable: surface, form and variant all named")),
					"hazard_source": "hazard source named on " + surface + ", or no hazard source in words; a no-risk variant carrying a hazard is refused",
					"exposed_party_asset": "exposed party/asset named, or no exposed party/asset in words; unknown/unmapped exposure explicit, never shown as safe",
					"exposure_window_pathway": "exposure window and pathway named citing round 51 topology, or no exposure window/pathway in words; state owned by neither mode during handover is rowed, never dropped",
					"probability_basis": "probability/likelihood basis named in words citing round 38 randomness and round 36 measurement, or no probability basis in words; no invented classic risk numbers",
					"severity_consequence": "severity/consequence named, or no severity in words; interim level project-chosen, never a classic number",
					"detectability_warning": "detectability and warning named citing round 40 knowledge, warning issued or withheld with actor and reason, or no warning in words",
					"mitigation_prevention": "mitigation/prevention named citing round 53 obligation for who must mitigate, applied or omitted with actor, or no mitigation in words; averted requires a mitigation row",
					"residual_risk": "residual risk after mitigation named, or no residual risk in words; mitigated distinct from residual, residual from accepted",
					"acceptance_tolerance": "risk acceptance/tolerance named citing round 52 authority for who may accept, accepted only within tolerance by the named acceptor, or no acceptance in words",
					"transfer_sharing": "transfer/sharing to a named new bearer who then bears the risk as rowed, or no transfer/sharing in words; transfer to an unnamed or unknown party refused",
					"realised_harm_recording": "realised-harm recording named citing round 42 causality and round 47 failure, harm attributed to its prior exposure row even when the asset no longer exists in its prior form, or no realised-harm recording in words; realised distinct from averted",
					"decider_audit": "who decides risk state, when relative to the exposure governed, and what record survives for audit, named per row",
					"crossing_persistence": "hazard, exposed party, window, mitigation and residual state after save/load/retire/transform/transfer/mode-transfer stated per row, or the recomputation/invalidation point printed; invalidation lands unknown/unmapped, never safe, and exposure follows original, successor, both or neither as rowed",
					"distinction": "exposed/unexposed/mitigated/residual/accepted/realised/averted/no-risk never merge without a row; no-risk distinct from unexposed and from unknown/unmapped",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


var _records := {} # record_id -> risk record
var _unknown := {} # party/asset id -> true, unmapped
var _events: Array = [] # rowed change events
var _seq := 0


# Unknown/unmapped risk is explicit and never safe:
# a registered unknown party/asset cannot be exposed,
# accept or bear transferred risk until mapped.
func register_unknown(party_id: String) -> Dictionary:
	if party_id == "" or _unknown.has(party_id):
		return {"ok": false,
			"reason": "duplicate or blank party id"}
	_unknown[party_id] = true
	return {"ok": true, "party_id": party_id,
		"state": "unknown_unmapped"}


# Open an exposure row: hazard, exposed party/asset,
# window/pathway, probability basis in words, severity,
# warning, mitigation, tolerance, acceptor, decider,
# observers and crossing points all rowed; an exposure
# claim with no hazard or no exposed party is refused,
# and a duplicated record id is never authoritative.
func create(record_id: String, surface: String,
		asset: String, hazard: String,
		exposed_party: String, window_pathway: String,
		probability_basis: String, severity: String,
		severity_level: int, warning: String,
		mitigation: String, tolerance: String,
		tolerance_level: int, acceptor: String,
		actor: String, observers: Array,
		persists_across: Array,
		can_transfer: bool = false) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if record_id == "" or _records.has(record_id):
		return {"ok": false, "reason":
			"duplicate or blank record id; duplicated record never authoritative"}
	if asset == "" or hazard == "" \
			or exposed_party == "" or actor == "":
		return {"ok": false, "reason":
			"asset, hazard source, exposed party/asset and actor required"}
	if _unknown.has(exposed_party) \
			or _unknown.has(asset):
		return {"ok": false, "reason":
			"unknown/unmapped party/asset; map before exposure row"}
	if window_pathway == "":
		return {"ok": false, "reason":
			"exposure window/pathway required in words"}
	if probability_basis == "" \
			or not _has_letter(probability_basis):
		return {"ok": false, "reason":
			"probability basis required in words; no invented classic risk numbers"}
	if severity == "" or severity_level < 1 \
			or severity_level > 5:
		return {"ok": false, "reason":
			"severity/consequence and interim level 1-5 required"}
	if warning == "" or mitigation == "" \
			or tolerance == "":
		return {"ok": false, "reason":
			"warning, mitigation and tolerance required in words, none stated where that is the ruling"}
	if tolerance_level < 0 or tolerance_level > 5:
		return {"ok": false, "reason":
			"interim tolerance level 0-5 required"}
	if acceptor == "" or _unknown.has(acceptor):
		return {"ok": false, "reason":
			"named acceptor required citing round 52 authority"}
	if observers.is_empty():
		return {"ok": false,
			"reason": "change-event observers required"}
	for point in persists_across:
		if not PERSISTENCE_POINTS.has(String(point)):
			return {"ok": false,
				"reason": "unrowed persistence point"}
	_seq += 1
	_records[record_id] = {
		"record_id": record_id, "surface": surface,
		"asset": asset, "hazard": hazard,
		"exposed_party": exposed_party,
		"bearer": exposed_party, "former_bearer": "",
		"window_pathway": window_pathway,
		"probability_basis": probability_basis,
		"severity": severity,
		"severity_level": severity_level,
		"warning": warning, "warning_state": "pending",
		"mitigation": mitigation,
		"mitigation_applied": "",
		"residual_risk": "", "residual_level": -1,
		"tolerance": tolerance,
		"tolerance_level": tolerance_level,
		"acceptor": acceptor, "accepted_by": "",
		"harm_record": "", "state": "exposed",
		"created_seq": _seq,
		"can_transfer": can_transfer,
		"observers": observers.duplicate(),
		"persists_across": persists_across.duplicate(),
		"invalidation_point": "",
	}
	_events.append({"event": "exposure_opened",
		"record_id": record_id, "actor": actor,
		"hazard": hazard, "exposed_party": exposed_party,
		"observers": observers.duplicate()})
	return {"ok": true, "record_id": record_id,
		"state": "exposed"}


# Explicit no-risk: examined, no hazard source. Distinct
# from unexposed (window passed) and from unknown.
func create_no_risk(record_id: String, surface: String,
		asset: String, examination: String,
		actor: String, observers: Array) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if record_id == "" or _records.has(record_id):
		return {"ok": false, "reason":
			"duplicate or blank record id"}
	if asset == "" or examination == "" or actor == "":
		return {"ok": false, "reason":
			"asset, examination basis and actor required"}
	if _unknown.has(asset):
		return {"ok": false, "reason":
			"unknown/unmapped asset is never no-risk"}
	if observers.is_empty():
		return {"ok": false,
			"reason": "change-event observers required"}
	_seq += 1
	_records[record_id] = {
		"record_id": record_id, "surface": surface,
		"asset": asset, "hazard": "",
		"exposed_party": "", "bearer": "",
		"former_bearer": "", "window_pathway": "",
		"probability_basis": "no probability basis: no hazard source",
		"severity": "no severity: no hazard source",
		"severity_level": 0,
		"warning": "no warning: no hazard source",
		"warning_state": "none",
		"mitigation": "no mitigation: no hazard source",
		"mitigation_applied": "",
		"residual_risk": "no residual risk: no hazard source",
		"residual_level": 0,
		"tolerance": "no acceptance: no hazard source",
		"tolerance_level": 0, "acceptor": "",
		"accepted_by": "", "harm_record": "",
		"examination": examination,
		"state": "no_risk", "created_seq": _seq,
		"can_transfer": false,
		"observers": observers.duplicate(),
		"persists_across": [],
		"invalidation_point": "",
	}
	_events.append({"event": "no_risk_recorded",
		"record_id": record_id, "actor": actor,
		"observers": observers.duplicate()})
	return {"ok": true, "record_id": record_id,
		"state": "no_risk"}


static func _has_letter(text: String) -> bool:
	for i in text.length():
		var c := text.unicode_at(i)
		if (c >= 65 and c <= 90) or (c >= 97 and c <= 122):
			return true
	return false


# Warning issued or withheld, named actor; withheld
# requires a reason. State does not move.
func warn(record_id: String, actor: String,
		issued: bool, reason: String = "") -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if not LIVE.has(String(rec["state"])):
		return {"ok": false, "reason":
			"only a live exposure is warned on"}
	if not issued and reason == "":
		return {"ok": false, "reason":
			"withheld warning requires a reason"}
	rec["warning_state"] = "issued" if issued else "withheld"
	_events.append({"event":
		"warning_issued" if issued else "warning_withheld",
		"record_id": record_id, "actor": actor,
		"reason": reason,
		"observers": rec["observers"].duplicate()})
	return {"ok": true,
		"warning_state": String(rec["warning_state"])}


# Mitigation applied by a named actor: exposed becomes
# mitigated, distinct from residual until assessed.
func mitigate(record_id: String, actor: String,
		applied: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "" or applied == "":
		return {"ok": false, "reason":
			"record, actor and applied mitigation required"}
	if String(rec["state"]) != "exposed":
		return {"ok": false, "reason":
			"only an exposed risk is mitigated"}
	rec["state"] = "mitigated"
	rec["mitigation_applied"] = applied
	_events.append({"event": "mitigation_applied",
		"record_id": record_id, "actor": actor,
		"applied": applied,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "mitigated"}


# Residual risk assessed after mitigation, named in
# words with an interim level; mitigated is not
# residual and residual is not accepted.
func assess_residual(record_id: String, actor: String,
		residual: String,
		residual_level: int) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "" or residual == "":
		return {"ok": false, "reason":
			"record, actor and residual risk required"}
	if String(rec["state"]) != "mitigated":
		return {"ok": false, "reason":
			"only a mitigated risk is assessed residual"}
	if residual_level < 0 or residual_level > 5:
		return {"ok": false, "reason":
			"interim residual level 0-5 required"}
	rec["state"] = "residual"
	rec["residual_risk"] = residual
	rec["residual_level"] = residual_level
	_events.append({"event": "residual_assessed",
		"record_id": record_id, "actor": actor,
		"residual_level": residual_level,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "residual",
		"residual_level": residual_level}


# Acceptance only by the named acceptor (round 52
# authority cited) and only within tolerance; residual
# beyond tolerance is never enforced as accepted.
func accept(record_id: String, actor: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if actor != String(rec["acceptor"]):
		return {"ok": false, "reason":
			"only the named acceptor accepts risk"}
	if String(rec["state"]) != "residual":
		return {"ok": false, "reason":
			"only assessed residual risk is accepted"}
	if int(rec["residual_level"]) \
			> int(rec["tolerance_level"]):
		return {"ok": false, "reason":
			"residual risk beyond tolerance refused"}
	rec["state"] = "accepted"
	rec["accepted_by"] = actor
	_events.append({"event": "acceptance_granted",
		"record_id": record_id, "actor": actor,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "accepted"}


# Hazard realised: prior exposure row and a harm record
# are required before state moves, so corruption is
# never recorded only after the good copy is replaced.
# Harm is attributed to this exposure row even when the
# asset no longer exists in its prior form.
func realise(record_id: String, actor: String,
		harm_record: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty():
		return {"ok": false, "reason":
			"hazard realised with no prior exposure row refused"}
	if actor == "" or harm_record == "":
		return {"ok": false, "reason":
			"actor and realised-harm recording required"}
	if not LIVE.has(String(rec["state"])):
		return {"ok": false, "reason":
			"only a live exposure is realised"}
	rec["state"] = "realised"
	rec["harm_record"] = harm_record
	_events.append({"event": "hazard_realised",
		"record_id": record_id, "actor": actor,
		"harm_record": harm_record,
		"exposed_party": String(rec["exposed_party"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "realised",
		"harm_record": harm_record}


# Hazard averted only where mitigation was applied;
# averted with no mitigation row is refused.
func avert(record_id: String, actor: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if String(rec["mitigation_applied"]) == "":
		return {"ok": false, "reason":
			"averted with no mitigation row refused"}
	if not ["mitigated", "residual", "accepted"].has(
			String(rec["state"])):
		return {"ok": false, "reason":
			"only a mitigated live risk is averted"}
	rec["state"] = "averted"
	_events.append({"event": "hazard_averted",
		"record_id": record_id, "actor": actor,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "averted"}


# Exposure window passed with no harm and no mitigation
# claim: unexposed, distinct from averted and no-risk.
func close_window(record_id: String,
		actor: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if String(rec["state"]) != "exposed":
		return {"ok": false, "reason":
			"only an exposed risk closes unexposed"}
	rec["state"] = "unexposed"
	_events.append({"event": "exposure_closed",
		"record_id": record_id, "actor": actor,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "unexposed"}


# Transfer/sharing where rowed: the named new bearer
# bears the risk as rowed; unnamed or unknown bearer
# refused, state and residual preserved.
func transfer_risk(record_id: String,
		new_bearer: String, actor: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if not bool(rec["can_transfer"]):
		return {"ok": false, "reason":
			"transfer/sharing not rowed on record"}
	if new_bearer == "" or _unknown.has(new_bearer):
		return {"ok": false, "reason":
			"risk transferred/shared to an unnamed or unknown party refused"}
	if not LIVE.has(String(rec["state"])):
		return {"ok": false, "reason":
			"only a live risk transfers"}
	rec["former_bearer"] = String(rec["bearer"])
	rec["bearer"] = new_bearer
	_events.append({"event": "risk_transferred",
		"record_id": record_id, "actor": actor,
		"former_bearer": String(rec["former_bearer"]),
		"bearer": new_bearer,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": String(rec["state"]),
		"bearer": new_bearer}


func state_of(record_id: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty():
		# No row is unknown/unmapped, never safe.
		return {"ok": true, "state": "unknown_unmapped"}
	return {"ok": true, "state": String(rec["state"]),
		"hazard": String(rec["hazard"]),
		"exposed_party": String(rec["exposed_party"]),
		"bearer": String(rec["bearer"]),
		"warning_state": String(rec["warning_state"]),
		"residual_level": int(rec["residual_level"]),
		"tolerance_level": int(rec["tolerance_level"])}


func events() -> Array:
	return _events.duplicate(true)


# Crossing a persistence point: rowed points preserve
# hazard, exposed party, window, mitigation, residual
# and harm recording verbatim; unrowed points
# invalidate explicitly, print the point, and land
# unknown/unmapped, never silently dropped or safe.
func cross_point(record_id: String,
		point: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() \
			or not PERSISTENCE_POINTS.has(point):
		return {"ok": false, "reason":
			"unrowed record or persistence point"}
	if rec["persists_across"].has(point):
		return {"ok": true, "persisted": true,
			"state": String(rec["state"]),
			"bearer": String(rec["bearer"]),
			"record_count": _records.size()}
	rec["state"] = "unknown_unmapped"
	rec["invalidation_point"] = point
	_events.append({"event": "invalidated",
		"record_id": record_id, "actor": "simulation",
		"point": point,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "persisted": false,
		"invalidation_point": point,
		"state": "unknown_unmapped"}


func serialize() -> Dictionary:
	return {
		"records": _records.duplicate(true),
		"unknown": _unknown.duplicate(true),
		"events": _events.duplicate(true),
		"seq": _seq,
		"verify_row": VERIFY_ROW,
		"label": LABEL,
	}


# Load verbatim; forged records refused: realised
# without harm recording, averted without mitigation,
# accepted without acceptor or beyond tolerance,
# mitigated/residual without their rows, no-risk
# carrying a hazard, live exposure with no hazard,
# exposed party, window or severity, unknown bearer
# bound, truncated sets.
func deserialize(data: Dictionary) -> Dictionary:
	for field in ["records", "unknown", "events"]:
		if not data.has(field):
			return {"ok": false,
				"reason": "truncated risk record"}
	var records: Dictionary = data["records"]
	var unknown: Dictionary = data["unknown"]
	for record_id in records:
		var rec: Dictionary = records[record_id]
		if not SURFACES.has(String(rec.get("surface", ""))):
			return {"ok": false, "reason":
				"unrowed risk surface on load"}
		var state := String(rec.get("state", ""))
		if not STATES.has(state):
			return {"ok": false, "reason":
				"unrowed risk state on load"}
		if state == "no_risk" \
				and String(rec.get("hazard", "")) != "":
			return {"ok": false, "reason":
				"no-risk variant carrying a hazard on load"}
		if LIVE.has(state) and (
				String(rec.get("hazard", "")) == ""
				or String(rec.get("exposed_party", "")) == ""
				or String(rec.get("window_pathway", "")) == ""
				or String(rec.get("severity", "")) == ""):
			return {"ok": false, "reason":
				"live exposure with dropped hazard/party/window/severity on load"}
		if unknown.has(String(rec.get("bearer", ""))) \
				and String(rec.get("bearer", "")) != "":
			return {"ok": false, "reason":
				"unknown bearer bound on load"}
		if state == "realised" \
				and String(rec.get("harm_record", "")) == "":
			return {"ok": false, "reason":
				"realised harm unrecorded on load"}
		if state == "averted" and String(
				rec.get("mitigation_applied", "")) == "":
			return {"ok": false, "reason":
				"averted without mitigation on load"}
		if state == "mitigated" and String(
				rec.get("mitigation_applied", "")) == "":
			return {"ok": false, "reason":
				"mitigated without mitigation on load"}
		if state in ["residual", "accepted"] and (
				String(rec.get("residual_risk", "")) == ""
				or int(rec.get("residual_level", -1)) < 0):
			return {"ok": false, "reason":
				"residual without residual row on load"}
		if state == "accepted" and (
				String(rec.get("accepted_by", "")) == ""
				or String(rec.get("accepted_by", ""))
					!= String(rec.get("acceptor", ""))
				or int(rec.get("residual_level", 99))
					> int(rec.get("tolerance_level", -1))):
			return {"ok": false, "reason":
				"accepted without acceptor or beyond tolerance on load"}
	_records = records.duplicate(true)
	_unknown = unknown.duplicate(true)
	_events = Array(data["events"]).duplicate(true)
	_seq = int(data.get("seq", records.size()))
	return {"ok": true}
