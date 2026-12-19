class_name ListedUnitCustody
extends RefCounted
## Prompt 17.12 sole owner: listed-unit status rights and custody.
## Listing cited 17.5, exits 17.11, ownership template 20.22,
## transfer commit order 14.36; restated none, no rival owner fields.
## Exact evidence viewed decent-sized: unitlist-capture 04-pets
## (Pets/Livestock, Tame status) and 05-others (Others, Undead);
## no staged 0.47.05 record pins title/custody/rights for any row,
## so every row is candidate interim project-chosen non-classic
## while VERIFY-33.9-listed-unit-custody-rights is open; PARTIAL.
const VRF := "VERIFY-33.9-listed-unit-custody-rights"
const CLASSES: Array[String] = ["citizen", "long_term_visitor",
	"merchant", "prisoner", "invader", "pet", "livestock",
	"wild_animal"]
const EVENTS: Array[String] = ["petition", "capture", "taming",
	"emancipation", "expulsion", "death"]
const ACTORS: Array[String] = ["fortress", "self", "foreign"]
const RIGHTS: Array[String] = ["assign_labour", "assign_room",
	"assign_equipment", "release", "slaughter", "confiscate"]
## Class -> [tab, status marker, property owner kind, custodian kind]
const CLASS_ROWS := {
	"citizen": ["Citizens", "citizen", "self", "self"],
	"long_term_visitor": ["Others", "visitor", "self", "self"],
	"merchant": ["Others", "merchant", "foreign", "foreign"],
	"prisoner": ["Others", "prisoner", "self", "fortress"],
	"invader": ["Others", "invader", "foreign", "foreign"],
	"pet": ["Pets/Livestock", "Tame", "citizen", "citizen"],
	"livestock": ["Pets/Livestock", "Tame", "fortress", "fortress"],
	"wild_animal": ["Others", "wild", "none", "none"],
}
## Fortress rights per class, interim. Every other actor/right pair
## is generated explicitly in rights_bundle(), never blanket.
const FORTRESS_RIGHTS := {
	"citizen": ["assign_labour", "assign_room", "assign_equipment"],
	"long_term_visitor": ["assign_room"],
	"merchant": [],
	"prisoner": ["release"],
	"invader": [],
	"pet": ["release"],
	"livestock": ["assign_equipment", "release", "slaughter"],
	"wild_animal": [],
}
## Event -> {from_class: to_class}; absent = inapplicable, printed.
const TRANSITIONS := {
	"petition": {"long_term_visitor": "citizen"},
	"capture": {"long_term_visitor": "prisoner",
		"merchant": "prisoner", "invader": "prisoner",
		"wild_animal": "prisoner"},
	"taming": {"wild_animal": "livestock"},
	"emancipation": {"prisoner": "long_term_visitor",
		"pet": "wild_animal", "livestock": "wild_animal"},
	"expulsion": {"citizen": "long_term_visitor",
		"long_term_visitor": "long_term_visitor",
		"merchant": "merchant"},
	"death": {"citizen": "estate", "long_term_visitor": "estate",
		"merchant": "estate", "prisoner": "estate",
		"invader": "estate", "pet": "estate",
		"livestock": "estate", "wild_animal": "estate"},
}
const HAZARDS := {
	"refused_order_or_confiscation_applied": "repaired",
	"status_change_without_transfer_row": "repaired",
	"custody_or_claim_changes_title": "repaired",
	"possession_read_as_ownership": "repaired",
}

static func rights_bundle(cls: String) -> Dictionary:
	var out := {}
	for actor in ACTORS:
		var per := {}
		for right in RIGHTS:
			var granted := false
			if actor == "fortress":
				granted = right in FORTRESS_RIGHTS.get(cls, [])
			elif actor == "self":
				granted = cls in ["citizen", "long_term_visitor",
					"merchant"] and right == "assign_labour"
			elif actor == "foreign":
				granted = cls in ["merchant", "invader"] \
					and right in ["assign_labour", "assign_equipment"]
			per[right] = "granted" if granted else "refused"
		out[actor] = per
	return out

static func attempt_order(cls: String, actor: String,
		right: String) -> Dictionary:
	if cls not in CLASSES or actor not in ACTORS \
			or right not in RIGHTS:
		return {"ok": false, "reason": "unknown_class_actor_or_right"}
	var verdict: String = rights_bundle(cls)[actor][right]
	return {"ok": verdict == "granted", "verdict": verdict,
		"class": cls, "actor": actor, "right": right,
		"reason": "" if verdict == "granted" else
			"rights_bundle_refuses", "interim": true, "vrf": VRF}

## Full ownership tuple for one class x event census row. Fields
## instantiate the 20.22 template; commit order cited 14.36.
static func row(cls: String, event: String) -> Dictionary:
	if cls not in CLASSES or event not in EVENTS:
		return {}
	var base: Array = CLASS_ROWS[cls]
	var to_class: String = TRANSITIONS[event].get(cls, "")
	var applicable := to_class != ""
	var owner_after: String = base[2]
	var custodian_after: String = base[3]
	var dispute := "none"
	var trigger := "does_not_move"
	if applicable:
		match event:
			"petition":
				trigger = "petition_accepted; property title unchanged"
			"capture":
				custodian_after = "fortress"
				dispute = "contested_custody_title_unchanged"
				trigger = "capture_commit; custody moves, title does not"
			"taming":
				owner_after = "fortress"
				custodian_after = "fortress"
				trigger = "taming_commit; title none->fortress"
			"emancipation":
				if to_class == "wild_animal":
					owner_after = "none"
					custodian_after = "none"
				else:
					custodian_after = "self"
				trigger = "emancipation_commit; custody released"
			"expulsion":
				custodian_after = "self" if cls != "merchant" \
					else "foreign"
				trigger = "expulsion_commit; property title unchanged"
			"death":
				owner_after = "estate"
				custodian_after = "fortress"
				dispute = "estate_claimants_unresolved"
				trigger = "death_commit; title to estate, exits cited 17.11"
	return {"class": cls, "event": event,
		"applicable": applicable,
		"to_class": to_class if applicable else cls,
		"owner_before": {"kind": base[2], "identity": "marked_owner"},
		"owner_after": {"kind": owner_after,
			"identity": "marked_owner" if owner_after == base[2]
				else owner_after},
		"possessor": "carrier_or_container_never_owner_by_possession",
		"custodian_before": base[3],
		"custodian_after": custodian_after if applicable else base[3],
		"claimants": ["fortress"] if dispute != "none" else [],
		"rights_bundle": rights_bundle(cls),
		"transfer_trigger": trigger if applicable else
			"inapplicable_no_transfer",
		"transfer_moment": "commit_phase_cited_14.36" if applicable
			else "none",
		"dispute_state": dispute if applicable else "none",
		"resolution_trigger": "claimant_resolution_event" \
			if dispute != "none" else "not_applicable",
		"surface": {"tab": base[0], "marker": base[1],
			"orders": "only rights_bundle granted actions offered",
			"property": "owner shown distinct from possessor/custodian"},
		"template": "20.22", "interim": true, "vrf": VRF}

## Apply an event to a marked-property record. Record fields are
## the 20.22 tuple: unit_class, owner_kind, owner_id, possessor_id,
## custodian_kind, claimants, dispute_state, transfer_history.
## Unknown/inapplicable events refuse with no change (hazard row).
static func apply_event(record: Dictionary, event: String) -> Dictionary:
	var cls := str(record.get("unit_class", ""))
	var r := row(cls, event)
	if r.is_empty() or not r["applicable"]:
		return {"ok": false, "reason": "no_transfer_row_refused",
			"row": r}
	record["unit_class"] = r["to_class"]
	if event == "taming":
		record["owner_kind"] = "fortress"
		record["owner_id"] = 0
	elif event == "death":
		record["owner_kind"] = "estate"
	elif event == "emancipation" and r["to_class"] == "wild_animal":
		record["owner_kind"] = "none"
		record["owner_id"] = 0
	# petition/capture/expulsion: title deliberately unchanged.
	record["custodian_kind"] = r["custodian_after"]
	record["dispute_state"] = r["dispute_state"]
	record["claimants"] = r["claimants"].duplicate()
	var hist: Array = record.get("transfer_history", [])
	hist.append(event + ":" + cls + "->" + r["to_class"])
	record["transfer_history"] = hist
	return {"ok": true, "row": r, "record": record}

## Custody/claim/possession changes never move title by themselves.
static func set_custody(record: Dictionary, custodian_kind: String,
		possessor_id: int) -> Dictionary:
	record["custodian_kind"] = custodian_kind
	record["possessor_id"] = possessor_id
	return {"ok": true, "owner_kind": record.get("owner_kind", ""),
		"owner_id": record.get("owner_id", 0)}

static func validate() -> Array[String]:
	var errs: Array[String] = []
	for cls in CLASSES:
		var bundle := rights_bundle(cls)
		for actor in ACTORS:
			for right in RIGHTS:
				if bundle[actor].get(right, "") not in \
						["granted", "refused"]:
					errs.append("rights gap " + cls + actor + right)
		for event in EVENTS:
			var r := row(cls, event)
			for field in ["owner_before", "owner_after", "possessor",
					"custodian_before", "custodian_after", "claimants",
					"rights_bundle", "transfer_trigger",
					"transfer_moment", "dispute_state",
					"resolution_trigger", "surface"]:
				if not r.has(field):
					errs.append("tuple gap " + cls + event + field)
			if r["applicable"] and str(r["transfer_trigger"]) == "":
				errs.append("trigger gap " + cls + event)
	for h in HAZARDS:
		if HAZARDS[h] not in ["repaired", "faithful_preserved"]:
			errs.append("hazard unruled " + h)
	return errs
