extends RefCounted
## Prompt 2.33: tile custody forms. Sole owner
## of holder/custody kind, acquisition,
## transfer/handover, loss/seizure, contested
## claim and reclaim for tiles. Host Prompt 2.32
## cited, restated none. Template Prompt 70.56
## cited, never redefined; registers
## 140.41/444.38 by label only; identity 37/58,
## aggregation 46, precedence 35, failure 47,
## provenance 48, equivalence 49, selection 50,
## topology 51, authority 52, obligation 53,
## risk 54, cost 55, capacity 56,
## reversibility 57, representation 59,
## dependency 60 cited. All rows interim,
## project-chosen, non-classic, PARTIAL naming
## VERIFY-61-01-F16-2-33-custody.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only DESIGNATE_CLAIM/
## DESIGNATE_UNCLAIM, ITEM_FORBID family,
## TRADE_SEIZE and SETUP_RECLAIM binds and
## MOOD_BUILDING_CLAIMED, REORGANIZE_POSSESSIONS,
## POSSESSED_TANTRUM, AGREEMENT_ABANDONED
## announcement tokens; no held subject, holder,
## custody kind, acquisition, transfer, loss,
## contested-claim, reclaim or recording rule is
## claimed, tokens not generalised.

const VERIFY_ID := \
	"VERIFY-61-01-F16-2-33-custody"
const SURFACES := ["terrain_tile",
	"floor_or_wall", "designated_tile",
	"occupied_tile", "tile_contents",
	"revealed_or_hidden_tile"]
const FORMS := ["held_subject",
	"holder_custodian", "custody_kind",
	"acquisition_mode", "transfer_handover",
	"loss_seizure_theft",
	"contested_claim_resolution",
	"reclaim_return", "custody_recording"]
const VARIANTS := ["owned", "possessed",
	"carried", "stored", "claimed",
	"contested", "seized", "abandoned",
	"unheld", "no_custody"]
const KINDS := ["owned", "possessed",
	"carried", "worn", "stored", "claimed",
	"held_in_trust", "contested", "abandoned"]
const MODES := ["assignment", "purchase",
	"capture", "inheritance", "finding",
	"seizure", "production", "none"]
const TRIGGERS := ["digging", "building",
	"collapse", "flooding", "movement",
	"handover", "holder_death",
	"holder_removal", "contest_resolution",
	"reclaim"]
const HELD := ["owned", "possessed",
	"carried", "stored", "claimed",
	"contested", "seized"]
const REQUIRED_FIELDS := ["id", "surface",
	"form", "variant", "impossible", "reason",
	"held_subject", "holder_custodian",
	"custody_kind", "acquisition_mode",
	"transfer_handover", "loss_seizure_theft",
	"contested_claim_resolution",
	"reclaim_return", "custody_recording",
	"identities", "decided_by", "decided_when",
	"audit_record", "persistence",
	"unknown_representation",
	"feedback_surface", "verify_id",
	"interim_label"]


static func _impossible(surface: String,
		form: String, variant: String) -> String:
	if variant == "no_custody" and form in [
			"holder_custodian", "custody_kind",
			"acquisition_mode",
			"transfer_handover",
			"loss_seizure_theft",
			"contested_claim_resolution",
			"reclaim_return"]:
		return "no custody rowed, so no " \
			+ "holder, kind, acquisition, " \
			+ "transfer, loss, contest or " \
			+ "reclaim is invented; " \
			+ "no-custody distinct from " \
			+ "unheld, abandoned and merely " \
			+ "unrecorded"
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
					"id": surface + "/" + form
						+ "/" + variant,
					"surface": surface,
					"form": form,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"held_subject":
						"terrain tile, floor or "
						+ "wall, designated tile, "
						+ "occupied tile, tile "
						+ "contents or revealed/"
						+ "hidden tile named by "
						+ "bearer and coordinates, "
						+ "container and contents "
						+ "separate subjects, or "
						+ "no subject in words",
					"holder_custodian":
						"named holder/custodian "
						+ "and capacity held in, "
						+ "unknown never holds, "
						+ "one holder per subject, "
						+ "or no holder in words; "
						+ "unheld/abandoned/"
						+ "no-custody distinct",
					"custody_kind":
						"owned/possessed/carried/"
						+ "worn/stored/claimed/"
						+ "held-in-trust/contested/"
						+ "abandoned kind rowed, "
						+ "possessed/carried never "
						+ "owned, claimed never "
						+ "settled, or no kind in "
						+ "words",
					"acquisition_mode":
						"generation, designation, "
						+ "construction or "
						+ "occupation acquiring by "
						+ "assignment, purchase, "
						+ "capture, inheritance, "
						+ "finding, seizure or "
						+ "production at an exact "
						+ "change moment, or no "
						+ "acquisition in words",
					"transfer_handover":
						"digging, building, "
						+ "collapse, flooding or "
						+ "movement handing over "
						+ "with releaser, receiver "
						+ "and trigger named, "
						+ "contents moving with the "
						+ "tile only where rowed, "
						+ "no neither/both "
						+ "interval, refusal or "
						+ "interruption leaving "
						+ "custody unchanged, or "
						+ "no transfer in words",
					"loss_seizure_theft":
						"terrain destroyed, "
						+ "contents removed, site "
						+ "abandoned or reclaimed, "
						+ "holder death or removal; "
						+ "abandonment, involuntary "
						+ "loss and seizure "
						+ "separate, consequences "
						+ "for subject, container "
						+ "and contents separate, "
						+ "seized never voluntary, "
						+ "or no loss in words",
					"contested_claim_resolution":
						"competing designations, "
						+ "occupants or contents "
						+ "claiming one tile "
						+ "detected, ordered by "
						+ "rowed eligibility, "
						+ "interim holder named, "
						+ "loser outcome recorded, "
						+ "contested never "
						+ "resolved, or no contest "
						+ "in words",
					"reclaim_return":
						"who may reclaim on what "
						+ "surviving claim and "
						+ "conditions, substitute "
						+ "returned only where "
						+ "rowed, refusal leaving "
						+ "custody unchanged, "
						+ "stale claim on a rebuilt "
						+ "bearer refused, or no "
						+ "reclaim in words",
					"custody_recording":
						"subject/holder/kind/"
						+ "acquisition/transfer/"
						+ "contest/reclaim record "
						+ "kept with readers named, "
						+ "surviving save/load/"
						+ "abandonment/reclaim, or "
						+ "no recording in words",
					"identities": "tile/terrain-"
						+ "feature/designation/"
						+ "occupant/contents/"
						+ "containing-map-or-site "
						+ "identities",
					"decided_by": "named holder, "
						+ "releaser, receiver, "
						+ "seizer, claimant or "
						+ "judge at acquisition, "
						+ "transfer, loss, contest "
						+ "or reclaim time",
					"decided_when": "at generation, "
						+ "designation, "
						+ "construction, occupation, "
						+ "digging, building, "
						+ "collapse, flooding, "
						+ "movement, death, "
						+ "removal, abandonment, "
						+ "seizure, contest, "
						+ "reclaim, saving, loading "
						+ "or transferring",
					"audit_record": "subject/"
						+ "holder/kind/event/actor/"
						+ "trigger/tick/reporter/"
						+ "observers kept",
					"persistence": "tuple verbatim "
						+ "across save/load/"
						+ "transform/transfer, "
						+ "re-judged on load, or "
						+ "printed recomputation",
					"unknown_representation":
						"unknown holder or claim "
						+ "never shown held, "
						+ "settled or reclaimable",
					"feedback_surface": "tile, "
						+ "designation, occupant "
						+ "and contents with "
						+ "holder/kind/contest/"
						+ "reclaim right where "
						+ "rowed, keyboard-first "
						+ "ASCII/CP437 8x12 black "
						+ "80x25; interim never "
						+ "classic, possessed/"
						+ "carried never owned, "
						+ "claimed never settled, "
						+ "contested never "
						+ "resolved, seized never "
						+ "voluntary, abandoned/"
						+ "unheld/no-custody never "
						+ "one another",
					"verify_id": VERIFY_ID,
					"interim_label": "interim "
						+ "project-chosen "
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
			if not row.has(field) \
					or str(row[field]) == "":
				if field == "reason" \
						and not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"rows": c["rows"].size(),
		"impossible": c["impossible"],
		"errors": errors}


# Registry: {records:{id:rec}, audit:[], seq}
# rec: surface, subject{bearer,coordinates,
#   container_id}, holder, kind, state,
#   acquisition_mode, prior_holder, prior_kind,
#   surviving_claim, reclaimant, claimants[]
#   each {name,rank}, loser_outcomes[],
#   destroyed, loss_kind
static func new_state() -> Dictionary:
	return {"records": {}, "audit": [], "seq": 0}


static func _audit(state: Dictionary,
		entry: Dictionary) -> void:
	state["seq"] = int(state["seq"]) + 1
	entry["seq"] = state["seq"]
	state["audit"].append(entry)


static func _rec(state: Dictionary,
		id: String) -> Dictionary:
	if not state["records"].has(id):
		return {}
	return state["records"][id]


static func _refused(reason: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": reason}


static func _named(name: String) -> bool:
	return name != "" and name != "unknown"


static func _state_for_kind(kind: String) -> String:
	match kind:
		"worn":
			return "carried"
		"held_in_trust":
			return "stored"
		_:
			return kind


static func define(state: Dictionary, id: String,
		surface: String, subject: Dictionary,
		holder: String, kind: String,
		mode: String, tick: int) -> Dictionary:
	if not surface in SURFACES:
		return _refused("unrowed surface")
	if state["records"].has(id):
		return _refused("duplicate record id")
	if str(subject.get("bearer", "")) == "":
		return _refused("held subject without a "
			+ "named bearer refused")
	# Hazard repaired: one subject, one holder;
	# a second record for the same bearer held
	# by another holder is refused.
	for rid in state["records"]:
		var other: Dictionary = \
			state["records"][rid]
		if str(other["subject"].get("bearer", "")) \
				== str(subject["bearer"]) \
				and str(other["state"]) in HELD:
			return _refused("subject already held "
				+ "by " + str(other["holder"])
				+ "; two holders contrary to "
				+ "rows refused")
	var st := ""
	if kind == "no_custody":
		if holder != "" or mode != "none":
			return _refused("no-custody carrying "
				+ "holder or acquisition refused")
		st = "no_custody"
	elif kind == "unheld":
		if holder != "" or mode != "none":
			return _refused("unheld carrying "
				+ "holder or acquisition refused; "
				+ "unheld distinct abandoned")
		st = "unheld"
	elif kind == "abandoned":
		if holder != "":
			return _refused("abandoned carrying a "
				+ "current holder refused")
		st = "abandoned"
	elif kind in KINDS:
		if not _named(holder):
			return _refused("held custody with no "
				+ "or unknown holder refused")
		if not mode in MODES or mode == "none":
			return _refused("held custody with "
				+ "unrowed acquisition mode "
				+ "refused")
		st = _state_for_kind(kind)
	else:
		return _refused("unrowed custody kind")
	var rec := {"id": id, "surface": surface,
		"subject": subject.duplicate(true),
		"holder": holder, "kind": kind,
		"state": st, "acquisition_mode": mode,
		"prior_holder": "", "prior_kind": "",
		"surviving_claim": false,
		"reclaimant": "", "claimants": [],
		"loser_outcomes": [], "destroyed": false,
		"loss_kind": "", "created_tick": tick}
	state["records"][id] = rec
	_audit(state, {"act": "define", "id": id,
		"surface": surface, "holder": holder,
		"kind": kind, "tick": tick,
		"outcome": st})
	return {"ok": true, "outcome": st}


static func acquire(state: Dictionary, id: String,
		holder: String, kind: String,
		mode: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or not _named(holder):
		return _refused("no such subject or "
			+ "unnamed holder")
	if str(r["state"]) == "no_custody":
		return _refused("no-custody subject "
			+ "acquired refused; no-custody "
			+ "distinct unheld")
	if str(r["state"]) != "unheld":
		return _refused("subject in state "
			+ str(r["state"]) + " acquired "
			+ "refused; held/abandoned subject "
			+ "is transferred or reclaimed, "
			+ "never silently reassigned")
	if bool(r["destroyed"]):
		return _refused("destroyed subject "
			+ "acquired refused")
	if not kind in KINDS or kind in [
			"contested", "abandoned"]:
		return _refused("unrowed acquisition kind")
	if not mode in MODES or mode in [
			"none", "seizure"]:
		return _refused("unrowed acquisition "
			+ "mode; seizure is its own act")
	r["holder"] = holder
	r["kind"] = kind
	r["state"] = _state_for_kind(kind)
	r["acquisition_mode"] = mode
	_audit(state, {"act": "acquire", "id": id,
		"holder": holder, "kind": kind,
		"mode": mode, "tick": tick,
		"outcome": r["state"]})
	return {"ok": true, "outcome": r["state"]}


static func _contents_of(state: Dictionary,
		id: String) -> Array:
	var out: Array = []
	for rid in state["records"]:
		var r: Dictionary = state["records"][rid]
		if str(r["subject"].get("container_id",
				"")) == id:
			out.append(rid)
	return out


static func transfer(state: Dictionary, id: String,
		releaser: String, receiver: String,
		kind: String, trigger: String,
		contents_move: bool,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty():
		return _refused("no such subject")
	# Hazard repaired: interrupted transfer
	# (unnamed/unknown receiver, wrong releaser,
	# unrowed trigger) leaves custody unchanged;
	# never dropped, duplicated or silently
	# reassigned, no neither/both interval.
	if not _named(receiver) \
			or receiver == str(r["holder"]):
		return _refused("transfer to unnamed, "
			+ "unknown or same holder refused; "
			+ "custody unchanged")
	if releaser != str(r["holder"]):
		return _refused("transfer by non-holder "
			+ "refused; custody unchanged")
	if not trigger in TRIGGERS:
		return _refused("unrowed transfer trigger "
			+ "refused; custody unchanged")
	if str(r["state"]) in ["contested",
			"seized", "abandoned", "unheld",
			"no_custody"]:
		return _refused("subject in state "
			+ str(r["state"]) + " transferred "
			+ "refused; contest/seizure is "
			+ "resolved or reclaimed first")
	if not kind in KINDS or kind in [
			"contested", "abandoned"]:
		return _refused("unrowed transfer kind")
	var moved: Array = []
	var kept: Array = []
	for cid in _contents_of(state, id):
		var c: Dictionary = state["records"][cid]
		if contents_move:
			# Contents carry their own row and
			# holder; moving with the tile is
			# explicit, never silent.
			if str(c["state"]) in HELD:
				c["prior_holder"] = c["holder"]
				c["holder"] = receiver
			moved.append(cid)
		else:
			# Kept contents stay in the tile
			# under their own holder; container
			# link and custody both stand.
			kept.append(cid)
	r["prior_holder"] = r["holder"]
	r["prior_kind"] = r["kind"]
	r["holder"] = receiver
	r["kind"] = kind
	r["state"] = _state_for_kind(kind)
	_audit(state, {"act": "transfer", "id": id,
		"releaser": releaser,
		"receiver": receiver, "kind": kind,
		"trigger": trigger,
		"contents_moved": moved.duplicate(),
		"contents_kept": kept.duplicate(),
		"tick": tick, "outcome": r["state"]})
	return {"ok": true, "outcome": r["state"],
		"contents_moved": moved,
		"contents_kept": kept}


static func abandon(state: Dictionary, id: String,
		actor: String, surviving: bool,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or actor != str(r["holder"]) \
			or not str(r["state"]) in HELD \
			or str(r["state"]) in ["contested",
				"seized"]:
		return _refused("abandonment only by the "
			+ "current holder of a held, "
			+ "uncontested subject")
	r["prior_holder"] = r["holder"]
	r["prior_kind"] = r["kind"]
	r["holder"] = ""
	r["kind"] = "abandoned"
	r["state"] = "abandoned"
	r["surviving_claim"] = surviving
	r["reclaimant"] = r["prior_holder"] \
		if surviving else ""
	r["loss_kind"] = "abandonment"
	_audit(state, {"act": "abandon", "id": id,
		"actor": actor, "tick": tick,
		"outcome": "abandoned"})
	return {"ok": true, "outcome": "abandoned"}


static func seize(state: Dictionary, id: String,
		seizer: String, theft: bool,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or not _named(seizer) \
			or seizer == str(r["holder"]) \
			or not str(r["state"]) in HELD:
		return _refused("seizure only of a held "
			+ "subject by a named other holder")
	# Hazard repaired: seizure/theft is
	# involuntary, prior holder and surviving
	# claim recorded; never presented voluntary
	# or as abandonment.
	r["prior_holder"] = r["holder"]
	r["prior_kind"] = r["kind"]
	r["holder"] = seizer
	r["kind"] = "possessed"
	r["state"] = "seized"
	r["acquisition_mode"] = "seizure"
	r["surviving_claim"] = true
	r["reclaimant"] = r["prior_holder"]
	r["loss_kind"] = "theft" if theft \
		else "seizure"
	_audit(state, {"act": "seize", "id": id,
		"seizer": seizer, "theft": theft,
		"tick": tick, "outcome": "seized"})
	return {"ok": true, "outcome": "seized"}


static func lose(state: Dictionary, id: String,
		actor: String, cause: String,
		successor: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or actor == "":
		return _refused("no such subject or "
			+ "unnamed actor")
	if not cause in ["destruction", "removal",
			"site_abandonment", "holder_death",
			"holder_removal"]:
		return _refused("unrowed loss cause; "
			+ "abandonment and seizure are "
			+ "their own acts")
	if str(r["state"]) in ["no_custody",
			"unheld", "abandoned"] \
			and cause != "destruction":
		return _refused("loss of a subject in "
			+ "state " + str(r["state"])
			+ " refused")
	var freed: Array = []
	if cause == "destruction":
		# Hazard repaired: contents never vanish
		# when terrain changes; each contents
		# subject becomes unheld on its own row.
		for cid in _contents_of(state, id):
			var c: Dictionary = \
				state["records"][cid]
			c["subject"]["container_id"] = ""
			if str(c["state"]) in HELD:
				c["prior_holder"] = c["holder"]
				c["prior_kind"] = c["kind"]
			c["holder"] = ""
			c["kind"] = "unheld"
			c["state"] = "unheld"
			c["acquisition_mode"] = "none"
			freed.append(cid)
		r["destroyed"] = true
	r["prior_holder"] = r["holder"]
	r["prior_kind"] = r["kind"]
	r["holder"] = ""
	r["kind"] = "unheld"
	r["state"] = "unheld"
	r["acquisition_mode"] = "none"
	r["loss_kind"] = cause
	if cause in ["holder_death",
			"holder_removal"] \
			and _named(successor):
		r["surviving_claim"] = true
		r["reclaimant"] = successor
	else:
		r["surviving_claim"] = false
		r["reclaimant"] = ""
	_audit(state, {"act": "lose", "id": id,
		"actor": actor, "cause": cause,
		"contents_freed": freed.duplicate(),
		"tick": tick, "outcome": "unheld"})
	return {"ok": true, "outcome": "unheld",
		"contents_freed": freed}


static func contest(state: Dictionary, id: String,
		challenger: String, rank: int,
		holder_rank: int, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or not _named(challenger) \
			or challenger == str(r["holder"]) \
			or not str(r["state"]) in HELD \
			or str(r["state"]) == "seized":
		return _refused("contest only against a "
			+ "held, unseized subject by a "
			+ "named other claimant")
	for c in r["claimants"]:
		if str(c["name"]) == challenger:
			return _refused("duplicate claimant "
				+ "refused")
	if r["claimants"].is_empty():
		r["claimants"].append(
			{"name": r["holder"],
			"rank": holder_rank})
		r["prior_kind"] = r["kind"]
	r["claimants"].append({"name": challenger,
		"rank": rank})
	r["kind"] = "contested"
	r["state"] = "contested"
	# Interim holder unchanged until resolution;
	# contested never presented resolved.
	_audit(state, {"act": "contest", "id": id,
		"challenger": challenger, "rank": rank,
		"tick": tick, "outcome": "contested",
		"interim_holder": r["holder"]})
	return {"ok": true, "outcome": "contested",
		"interim_holder": r["holder"]}


static func resolve_contest(state: Dictionary,
		id: String, judge: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or not _named(judge) \
			or str(r["state"]) != "contested" \
			or r["claimants"].size() < 2:
		return _refused("resolution only of a "
			+ "contested subject by a named "
			+ "judge")
	# Hazard repaired: rowed eligibility order
	# decides; never an unfavoured claimant,
	# never never. Equal rank: earlier claimant
	# stands.
	var winner: Dictionary = r["claimants"][0]
	for c in r["claimants"]:
		if int(c["rank"]) < int(winner["rank"]):
			winner = c
	var losers: Array = []
	for c in r["claimants"]:
		if str(c["name"]) != str(winner["name"]):
			losers.append(str(c["name"]))
			r["loser_outcomes"].append(
				str(c["name"])
				+ ":claim_denied")
	r["prior_holder"] = r["holder"]
	r["holder"] = winner["name"]
	r["kind"] = "claimed"
	r["state"] = "claimed"
	r["claimants"] = []
	_audit(state, {"act": "resolve_contest",
		"id": id, "judge": judge,
		"winner": winner["name"],
		"losers": losers.duplicate(),
		"tick": tick, "outcome": "claimed"})
	return {"ok": true, "outcome": "claimed",
		"winner": winner["name"],
		"losers": losers}


static func reclaim(state: Dictionary, id: String,
		claimant: String,
		expected_bearer: String,
		substitute_id: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or not _named(claimant):
		return _refused("no such subject or "
			+ "unnamed claimant")
	# Hazard repaired: a stale designation or
	# claim never reclaims a rebuilt tile;
	# bearer must match the rowed subject.
	if expected_bearer != "" \
			and expected_bearer != str(
				r["subject"].get("bearer", "")):
		return _refused("stale claim on a "
			+ "rebuilt bearer refused; custody "
			+ "unchanged")
	if not bool(r["surviving_claim"]) \
			or claimant != str(r["reclaimant"]):
		return _refused("reclaim with no rowed "
			+ "surviving claim for this "
			+ "claimant refused; custody "
			+ "unchanged")
	if str(r["state"]) not in ["seized",
			"abandoned", "unheld"]:
		return _refused("reclaim of a subject in "
			+ "state " + str(r["state"])
			+ " refused")
	if bool(r["destroyed"]):
		if substitute_id == "":
			return _refused("destroyed subject "
				+ "reclaimed without a rowed "
				+ "substitute refused")
		var sub := _rec(state, substitute_id)
		if sub.is_empty() \
				or str(sub["state"]) != "unheld" \
				or bool(sub["destroyed"]):
			return _refused("substitute not an "
				+ "unheld surviving subject; "
				+ "custody unchanged")
		sub["holder"] = claimant
		sub["kind"] = "possessed"
		sub["state"] = "possessed"
		sub["acquisition_mode"] = "inheritance"
		r["surviving_claim"] = false
		r["reclaimant"] = ""
		_audit(state, {"act": "reclaim", "id": id,
			"claimant": claimant,
			"substitute": substitute_id,
			"tick": tick,
			"outcome": "possessed"})
		return {"ok": true,
			"outcome": "possessed",
			"substitute": substitute_id}
	var restored_kind := str(r["prior_kind"])
	if restored_kind == "" \
			or restored_kind in ["contested",
				"abandoned"]:
		restored_kind = "possessed"
	r["holder"] = claimant
	r["kind"] = restored_kind
	r["state"] = _state_for_kind(restored_kind)
	r["surviving_claim"] = false
	r["reclaimant"] = ""
	_audit(state, {"act": "reclaim", "id": id,
		"claimant": claimant, "tick": tick,
		"outcome": r["state"]})
	return {"ok": true, "outcome": r["state"]}


static func hazard_claim(claim: String) \
		-> Dictionary:
	# Every named hazard is repaired, labelled
	# interim/project-chosen/non-classic while
	# the VERIFY row is open; none silently
	# preserved, fixed or presented as classic.
	return _refused("hazard repaired interim "
		+ "project-chosen non-classic: "
		+ claim)


static func export_state(state: Dictionary) \
		-> Dictionary:
	return {"records": state["records"]
			.duplicate(true),
		"audit": state["audit"].duplicate(true),
		"seq": state["seq"]}


static func import_state(data: Dictionary) \
		-> Dictionary:
	if not data.has("records"):
		return {"ok": false, "reason": "no records"}
	var bearers := {}
	for id in data["records"]:
		var r: Dictionary = data["records"][id]
		if not r["surface"] in SURFACES \
				or not r["state"] in VARIANTS:
			return {"ok": false,
				"reason": "forged surface/state"}
		var bearer := str(r["subject"].get(
			"bearer", ""))
		if bearer == "":
			return {"ok": false,
				"reason": "subject without bearer"}
		if str(r["state"]) in HELD:
			if not _named(str(r["holder"])):
				return {"ok": false,
					"reason": "held subject "
						+ "with no holder"}
			if bearers.has(bearer):
				return {"ok": false,
					"reason": "subject held by "
						+ "two holders"}
			bearers[bearer] = id
		if str(r["state"]) in ["unheld",
				"abandoned", "no_custody"] \
				and str(r["holder"]) != "":
			return {"ok": false,
				"reason": str(r["state"])
					+ " carrying a holder; "
					+ "variants collapsed"}
		if str(r["state"]) == "no_custody" \
				and str(r["acquisition_mode"]) \
					!= "none":
			return {"ok": false,
				"reason": "no-custody carrying "
					+ "acquisition"}
		if str(r["state"]) == "contested" \
				and r["claimants"].size() < 2:
			return {"ok": false,
				"reason": "contested without "
					+ "competing claimants; "
					+ "contested as resolved"}
		if str(r["state"]) == "seized" \
				and (str(r["prior_holder"]) == ""
					or not bool(
						r["surviving_claim"])):
			return {"ok": false,
				"reason": "seized without prior "
					+ "holder/surviving claim; "
					+ "seized as voluntary"}
		if str(r["state"]) == "claimed" \
				and str(r["kind"]) != "claimed":
			return {"ok": false,
				"reason": "claimed presented as "
					+ "settled kind"}
		var container := str(r["subject"].get(
			"container_id", ""))
		if container != "" \
				and not data["records"].has(
					container):
			return {"ok": false,
				"reason": "contents in a "
					+ "vanished container"}
	return {"ok": true, "state": {
		"records": data["records"].duplicate(true),
		"audit": data.get("audit", [])
			.duplicate(true),
		"seq": data.get("seq", 0)}}
