extends RefCounted
## Prompt 18.14 sole owner: claim stealing versus theft.
## Host arbitration cited 18.11, input eligibility cited 18.13,
## ownership tuple cited 20.22, commit order cited 14.36;
## restated none, no per-system owner fields minted.
## Exact-DF evidence first: ref 26-job-list viewed decent-sized
## shows generic job names, Inactive/worker and target columns,
## no owner, claim or contested marker. No staged genuine
## 0.47.05 marked-property record pins title, custody or rights
## below, so every row is candidate interim, project-chosen and
## non-classic while VERIFY-33.11-claim-steal-vs-theft is open.
const VRF := "VERIFY-33.11-claim-steal-vs-theft"
const CLASSES: Array[String] = ["job_claimed", "carried",
	"personal", "reserved"]
const EVENTS: Array[String] = ["system_preemption",
	"player_ordered_taking", "unauthorised_taking",
	"loser_requeue", "remedy"]
const ACTORS: Array[String] = ["system", "player",
	"unauthorised_taker", "prior_claimant", "owner"]
const RIGHTS: Array[String] = ["take", "retain", "requeue",
	"accuse", "recover"]
## class -> [owner kind, custodian, resting dispute, marker]
const CLASS_ROWS := {
	"job_claimed": ["marked_owner_preserved", "prior_claimant_job",
		"competing_claim", "{claimed}"],
	"carried": ["marked_owner_preserved", "carrier",
		"possession_not_title", "{carried}"],
	"personal": ["citizen", "citizen", "none", "{personal}"],
	"reserved": ["marked_owner_preserved", "reservation_holder",
		"mood_or_military_reservation", "{reserved}"],
}
const HAZARDS := {
	"claim_stealing_silently_becomes_theft": "repaired interim",
	"unauthorised_taking_laundered_as_preemption":
		"repaired interim",
	"custody_or_claim_changes_title": "repaired interim",
	"possession_read_as_ownership": "repaired interim",
}

static func _take_granted(cls: String, actor: String) -> bool:
	if actor == "player":
		return true
	if actor == "system":
		return cls == "job_claimed"
	return false

static func rights_bundle(cls: String) -> Dictionary:
	var out := {}
	for actor in ACTORS:
		var per := {}
		for right in RIGHTS:
			var granted := false
			match right:
				"take":
					granted = _take_granted(cls, actor)
				"retain":
					granted = actor in ["prior_claimant", "owner"]
				"requeue":
					granted = actor in ["system", "player",
						"prior_claimant"]
				"accuse":
					granted = actor in ["prior_claimant", "owner"]
				"recover":
					granted = actor in ["system", "player",
						"prior_claimant", "owner"]
			per[right] = "granted" if granted else "refused"
		out[actor] = per
	return out

static func _event_actor(event: String) -> String:
	return {"system_preemption": "system",
		"player_ordered_taking": "player",
		"unauthorised_taking": "unauthorised_taker",
		"loser_requeue": "prior_claimant",
		"remedy": "owner"}.get(event, "")

static func _event_right(event: String) -> String:
	return {"system_preemption": "take",
		"player_ordered_taking": "take",
		"unauthorised_taking": "take",
		"loser_requeue": "requeue",
		"remedy": "recover"}.get(event, "")

static func verdict(cls: String, event: String) -> String:
	if cls not in CLASSES or event not in EVENTS:
		return "unknown"
	match event:
		"system_preemption":
			return "lawful_preemption" if cls == "job_claimed" \
				else "preemption_refused"
		"player_ordered_taking":
			return "player_override_contested" \
				if cls != "job_claimed" else "player_override"
		"unauthorised_taking":
			return "theft_refused"
		"loser_requeue":
			return "loser_requeued"
		"remedy":
			return "remedy_recovery"
	return "unknown"

## Full 20.22 tuple. Interim repaired boundary: title never
## moves on taking, requeue or remedy; only claim, custody,
## possession and dispute state move, each with a trace.
static func row(cls: String, event: String) -> Dictionary:
	if cls not in CLASSES or event not in EVENTS:
		return {}
	var base: Array = CLASS_ROWS[cls]
	var v := verdict(cls, event)
	var applicable := v not in ["preemption_refused",
		"theft_refused", "unknown"]
	var owner := {"kind": str(base[0]),
		"identity": "marked_owner"}
	var custodian_after := str(base[1])
	var claimants_after: Array = ["prior_claimant"]
	var dispute := str(base[2])
	var resolution := "remedy_or_loser_requeue"
	var trigger := "does_not_move"
	match v:
		"lawful_preemption", "player_override":
			custodian_after = "winning_claimant_job"
			claimants_after = ["winning_claimant_job"]
			dispute = "none"
			resolution = "not_applicable"
			trigger = "preemption_commit; claim and custody move, title does not"
		"player_override_contested":
			custodian_after = "fortress"
			claimants_after = ["fortress", "prior_claimant"]
			dispute = "player_override_contested"
			resolution = "remedy_recovery_or_owner_release"
			trigger = "player_order_commit; custody moves, title does not"
		"loser_requeued":
			dispute = "loser_requeued"
			resolution = "replacement_claim_or_remedy"
			trigger = "requeue_commit; claim queued again, title does not move"
		"remedy_recovery":
			custodian_after = "owner"
			claimants_after = []
			dispute = "none"
			resolution = "not_applicable"
			trigger = "remedy_commit; custody returns to owner, title does not move"
		"theft_refused":
			dispute = "theft_accusation"
			resolution = "remedy_recovery"
			trigger = "refused_no_transfer; accusation recorded"
		"preemption_refused":
			trigger = "refused_no_transfer; reservation or possession retained"
	return {"class": cls, "event": event, "verdict": v,
		"applicable": applicable,
		"owner_before": owner, "owner_after": owner.duplicate(),
		"possessor": "carrier_container_workshop_or_list_never_owner_by_possession",
		"custodian_before": str(base[1]),
		"custodian_after": custodian_after,
		"claimants_before": ["prior_claimant"],
		"claimants_after": claimants_after,
		"rights_bundle": rights_bundle(cls),
		"transfer_trigger": trigger,
		"transfer_moment": "commit_phase_cited_14.36" \
			if applicable else "none",
		"dispute_state": dispute,
		"resolution_trigger": resolution,
		"observable_surface": {
			"report": "verdict named " + v + "; owner distinct from possessor, custodian and claimant",
			"cancellation": "reason presentation cited 12.23/18.9; contested property never unqualified fortress property",
			"marker": str(base[3]) + (" removed only when dispute resolves" if dispute == "none" else " retained while contested"),
			"offered_actions": "only rights_bundle granted actions offered"},
		"hazard_ruling": "repaired interim",
		"template": "20.22", "commit_order": "14.36",
		"host": "18.11 cited, restated none",
		"interim": true, "vrf": VRF}

static func classify(item: Dictionary) -> String:
	var declared := str(item.get("claim_class", ""))
	if declared in CLASSES:
		return declared
	if bool(item.get("reserved", false)) \
			or str(item.get("reservation", "")) != "":
		return "reserved"
	if str(item.get("owner_kind", "")) in ["citizen", "personal"]:
		return "personal"
	if int(item.get("carrier_id", 0)) > 0 \
			or int(item.get("possessor_id", 0)) > 0 \
			and bool(item.get("carried", false)):
		return "carried"
	return "job_claimed"

## Apply to marked property (owner may differ from possessor).
## Refused theft/preemption changes no title, custody or claim;
## it records only the accusation/dispute trace.
static func apply_event(record: Dictionary, event: String,
		actor: String = "", winner_job_id: int = 0) -> Dictionary:
	var cls := classify(record)
	if actor == "":
		actor = _event_actor(event)
	var r := row(cls, event)
	if r.is_empty() or actor not in ACTORS:
		return {"ok": false, "reason": "unknown", "row": r}
	var right := _event_right(event)
	var granted := str(r["rights_bundle"][actor][right]) \
		== "granted"
	if not granted or not bool(r["applicable"]):
		record["dispute_state"] = r["dispute_state"]
		var hist0: Array = record.get("transfer_history", [])
		hist0.append(event + ":" + str(r["verdict"]) + ":refused")
		record["transfer_history"] = hist0
		return {"ok": false, "verdict": r["verdict"],
			"reason": "rights_bundle_refuses", "row": r}
	match str(r["verdict"]):
		"lawful_preemption", "player_override":
			record["claimed_by_job_id"] = winner_job_id
			record["claimants"] = ["job:" + str(winner_job_id)]
			record["custodian_kind"] = "winning_claimant_job"
			record["loser_requeued"] = true
		"player_override_contested":
			record["custodian_kind"] = "fortress"
			record["claimants"] = ["fortress", "prior_claimant"]
			record["contested"] = true
		"loser_requeued":
			record["loser_requeued"] = true
		"remedy_recovery":
			record["claimed_by_job_id"] = 0
			record["claimants"] = []
			record["custodian_kind"] = "owner"
			record["contested"] = false
			record["reserved"] = false
			if int(record.get("owner_id", 0)) > 0:
				record["possessor_id"] = int(record["owner_id"])
	record["dispute_state"] = r["dispute_state"]
	var hist: Array = record.get("transfer_history", [])
	hist.append(event + ":" + str(r["verdict"]))
	record["transfer_history"] = hist
	return {"ok": true, "verdict": r["verdict"], "row": r,
		"record": record}

static func validate() -> Array[String]:
	var errs: Array[String] = []
	var rows := 0
	for cls in CLASSES:
		var bundle := rights_bundle(cls)
		for actor in ACTORS:
			for right in RIGHTS:
				if str(bundle[actor].get(right, "")) \
						not in ["granted", "refused"]:
					errs.append("rights gap " + cls + actor + right)
		for event in EVENTS:
			rows += 1
			var r := row(cls, event)
			for field in ["owner_before", "owner_after",
					"possessor", "custodian_before",
					"custodian_after", "claimants_before",
					"claimants_after", "rights_bundle",
					"transfer_trigger", "transfer_moment",
					"dispute_state", "resolution_trigger",
					"observable_surface", "verdict"]:
				if not r.has(field):
					errs.append("tuple gap " + cls + event + field)
			if r["owner_before"] != r["owner_after"]:
				errs.append("title moved " + cls + event)
	if rows != 20:
		errs.append("census rows != 20")
	for h in HAZARDS:
		if str(HAZARDS[h]) not in ["repaired interim",
				"faithful-preserved interim"]:
			errs.append("hazard unruled " + h)
	return errs
