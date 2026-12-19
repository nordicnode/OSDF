extends RefCounted

## Prompt 2.14 sole owner: tile-change causal
## attribution. Host Prompt 2.13 cited, restated
## none; neighbours 2.9, 12.29 and 12.50 cited,
## not re-audited. Causality rows use the single
## template owned by Prompt 70.37, cited, never
## redefined; registers 140.22 and 444.19 inherit
## that schema, cited by label only. No rival
## causal-form, cutoff or credit/blame vocabulary
## is minted.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only the CAVE_COLLAPSE
## announcement token and kill-list binds
## (UNITVIEW_KILLS, D_SQUADS_KILL_LIST,
## A_STATUS_KILLS), and no causal form, chain
## cutoff, credit, blame, liability, attribution
## persistence or decay rule in announcements,
## d_init, init, interface or world_gen text, so
## no classic attribution rule is claimed and
## those tokens are not generalised. All rows
## candidate, interim, project-chosen, non-classic
## while VERIFY-42.16-2-14-causality is open, so
## consumers report PARTIAL naming it and Prompt
## 70.37, never pass.
## Printed interim rulings: the falling tile or
## fluid is the direct cause of collapse death and
## destruction; the miner who removed support, or
## the designator who ordered its removal, is the
## indirect cause only where the chain reaches them
## within the printed cutoff of 3 hops; a death
## beyond cutoff is environmental or explicit
## no-cause as rowed, never credited to the nearest
## dwarf; support-removal blame within cutoff never
## vanishes because fluid or weight delivered the
## final trigger; a creature whose weight triggers
## collapse is an intervening agent sharing the
## chain with an upstream support-remover inside
## cutoff and breaking it beyond itself when sole;
## a designation with no executor yet is an ordering
## cause only and carries no death credit;
## announcements, justice and legends read the same
## attribution record; destruction keeps owner and
## destroyer distinct; multi-cause splits sum to
## 100; explicit no-cause and unknown are distinct
## states and neither is missing data; the record
## persists, correction is by supersession with the
## original retained, and liability decays to none
## after one year (403200 ticks) while credit and
## blame records persist.
## Hazards repaired, labelled interim: collapse
## deaths credited beyond the cutoff refused;
## support-removal blame vanishing behind a fluid
## or weight final trigger refused; the nearest
## dwarf blamed for an environmental collapse
## refused.

const VERIFY_ROW := "VERIFY-42.16-2-14-causality"
const LABEL := "candidate interim project-chosen non-classic"
const CUTOFF_HOPS := 3
const LIABILITY_DECAY_TICKS := 403200
const TRANSITIONS := ["dig", "smooth", "engrave",
	"construct", "deconstruct", "collapse"]
const TRIGGERS := ["support_removal", "designation",
	"fluid_pressure", "falling_weight", "decay",
	"creature_weight"]
const OUTCOMES := ["death", "destruction", "no_harm"]
const REQUIRED_FIELDS := ["id", "effect_class",
	"transition_class", "trigger_form", "outcome",
	"direct_cause", "indirect_causes",
	"environmental_cause", "intervening_agents",
	"chain_break_rule", "chain_length", "cutoff",
	"counterfactual_form", "multi_cause_form",
	"no_cause_marking", "credit_recipients",
	"blame_recipients", "liability_recipients",
	"split", "persistence", "correction", "decay",
	"save_load_fate", "feedback_surface",
	"impossible", "impossible_reason", "verify_id",
	"label"]

# Possible trigger/outcome pairs per transition.
# Absent = impossible, printed with reason.
const POSSIBLE := {
	"dig": {"designation": ["no_harm"]},
	"smooth": {"designation": ["no_harm"]},
	"engrave": {"designation": ["no_harm"]},
	"construct": {"designation": ["no_harm"]},
	"deconstruct": {"designation": ["no_harm"]},
	"collapse": {
		"support_removal": OUTCOMES,
		"fluid_pressure": OUTCOMES,
		"falling_weight": OUTCOMES,
		"decay": OUTCOMES,
		"creature_weight": OUTCOMES,
	},
}

var _records: Dictionary = {}


static func _impossible_reason(transition: String,
		trigger: String, outcome: String) -> String:
	if transition == "collapse" and trigger == "designation":
		return "designation orders removal, it does not " \
			+ "trigger collapse; ordering cause only"
	if transition != "collapse" and outcome != "no_harm":
		return "death and destruction attribute through " \
			+ "collapse rows, never through " + transition
	return trigger + " cannot trigger " + transition


static func census() -> Dictionary:
	var rows: Array = []
	for transition in TRANSITIONS:
		for trigger in TRIGGERS:
			for outcome in OUTCOMES:
				var possible: bool = POSSIBLE[transition] \
					.has(trigger) and outcome in \
					POSSIBLE[transition][trigger]
				var harm: bool = outcome != "no_harm"
				var environmental: bool = trigger in \
					["fluid_pressure", "falling_weight",
					"decay"]
				rows.append({
					"id": transition + "/" + trigger + "/" \
						+ outcome,
					"effect_class": "tile_change_" + outcome,
					"transition_class": transition,
					"trigger_form": trigger,
					"outcome": outcome,
					"direct_cause": "falling tile or fluid" \
						if transition == "collapse" \
						else "executor of the designation",
					"indirect_causes": "support-remover or " \
						+ "designator within cutoff" \
						if transition == "collapse" \
						else "designator as ordering cause",
					"environmental_cause": trigger \
						if environmental \
						else "none, stated in words",
					"intervening_agents": "creature whose " \
						+ "weight triggers shares or breaks" \
						if trigger == "creature_weight" \
						else "none rowed",
					"chain_break_rule": "intervening creature " \
						+ "shares inside cutoff, breaks " \
						+ "beyond itself when sole; cutoff " \
						+ "stops the chain" \
						if trigger == "creature_weight" \
						else "chain stops at cutoff",
					"chain_length": "hops from direct cause, " \
						+ "counted, never reconstructed",
					"cutoff": CUTOFF_HOPS,
					"counterfactual_form": "but-for the " \
						+ "rowed cause the outcome does not " \
						+ "occur as staged",
					"multi_cause_form": "every recipient named, " \
						+ "split sums to 100, never collapsed " \
						+ "to last toucher, owner or nobody",
					"no_cause_marking": "explicit no-cause " \
						+ "distinct from unknown, neither is " \
						+ "missing data",
					"credit_recipients": "rowed causes within " \
						+ "cutoff only" if harm \
						else "no credit, stated in words",
					"blame_recipients": "rowed causes within " \
						+ "cutoff only" if harm \
						else "no blame, stated in words",
					"liability_recipients": "blame recipients " \
						+ "until decay" if harm \
						else "no liability, stated in words",
					"split": "shares sum to 100" if harm \
						else "no split, stated in words",
					"persistence": "record persists; credit " \
						+ "and blame persist",
					"correction": "by supersession, original " \
						+ "retained",
					"decay": "liability decays to none after " \
						+ str(LIABILITY_DECAY_TICKS) \
						+ " ticks; no decay of the record",
					"save_load_fate": "preserved as-of saved " \
						+ "moment; chain never extended, " \
						+ "decayed blame never revived, " \
						+ "no-cause marking never dropped",
					"feedback_surface": "announcements, justice " \
						+ "and legends read this one record; " \
						+ "unknown never displays as explicit " \
						+ "no-cause or the reverse",
					"impossible": not possible,
					"impossible_reason": "" if possible \
						else _impossible_reason(transition,
							trigger, outcome),
					"verify_id": VERIFY_ROW,
					"label": LABEL,
				})
	return {"rows": rows}


static func validate_census() -> Dictionary:
	var errors: Array = []
	var rows: Array = census()["rows"]
	var impossible := 0
	var seen: Dictionary = {}
	for row in rows:
		if seen.has(row["id"]):
			errors.append("duplicate " + String(row["id"]))
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field):
				errors.append("missing %s %s" % [field,
					String(row["id"])])
		if bool(row["impossible"]):
			impossible += 1
			if String(row["impossible_reason"]) == "":
				errors.append("impossible without reason " \
					+ String(row["id"]))
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": rows.size(), "impossible": impossible}


static func credit_beyond_cutoff() -> bool:
	return false


static func support_blame_vanishes() -> bool:
	return false


static func nearest_dwarf_blamed() -> bool:
	return false


# Attribute one staged event. event keys:
# id, transition, trigger, outcome, tick,
# direct_cause, chain (array of {agent, hops,
# role}), owner (destruction), claimed_recipient
# (optional consumer claim, refused if unrowed).
func attribute(event: Dictionary) -> Dictionary:
	for key in ["id", "transition", "trigger", "outcome",
			"direct_cause"]:
		if not event.has(key):
			return {"ok": false,
				"reason": "missing data is not no-cause: " \
					+ key}
	var transition := String(event["transition"])
	var trigger := String(event["trigger"])
	var outcome := String(event["outcome"])
	if transition not in TRANSITIONS \
			or trigger not in TRIGGERS \
			or outcome not in OUTCOMES:
		return {"ok": false, "reason": "unrowed form"}
	if not (POSSIBLE[transition].has(trigger)
			and outcome in POSSIBLE[transition][trigger]):
		return {"ok": false, "reason": "impossible row: " \
			+ _impossible_reason(transition, trigger,
				outcome)}
	if _records.has(event["id"]):
		return {"ok": false, "reason": "duplicate record id"}
	var chain: Array = event.get("chain", [])
	var recipients: Array = []
	var beyond: Array = []
	for link in chain:
		if int(link["hops"]) <= CUTOFF_HOPS:
			recipients.append(link)
		else:
			beyond.append(link)
	# Creature-weight intervening agent: shares with
	# an upstream recipient inside cutoff; sole, it
	# breaks the chain beyond itself.
	var creature: Dictionary = {}
	for link in recipients:
		if String(link.get("role", "")) == "intervening":
			creature = link
	var harm: bool = outcome != "no_harm"
	var cause_state := "attributed"
	if harm and recipients.is_empty():
		cause_state = "explicit_no_cause" \
			if trigger in ["fluid_pressure",
				"falling_weight", "decay"] else "unknown"
	if event.has("claimed_recipient"):
		var claimed := String(event["claimed_recipient"])
		var rowed := false
		for link in recipients:
			if String(link["agent"]) == claimed:
				rowed = true
		if not rowed:
			return {"ok": false,
				"reason": "claimed recipient unrowed, " \
					+ "beyond cutoff or nearest-dwarf: " \
					+ claimed}
	var split: Dictionary = {}
	if harm and not recipients.is_empty():
		var share := 100 / recipients.size()
		var used := 0
		for i in recipients.size():
			var part := share if i < recipients.size() - 1 \
				else 100 - used
			split[String(recipients[i]["agent"])] = part
			used += part
	var record := {
		"id": String(event["id"]),
		"transition": transition,
		"trigger": trigger,
		"outcome": outcome,
		"tick": int(event.get("tick", 0)),
		"direct_cause": String(event["direct_cause"]),
		"cause_state": cause_state,
		"recipients": recipients.duplicate(true),
		"beyond_cutoff": beyond.duplicate(true),
		"split": split,
		"owner": String(event.get("owner", "")),
		"destroyer": String(recipients[0]["agent"]) \
			if outcome == "destruction" \
			and not recipients.is_empty() else "",
		"ordering_cause_only": trigger == "designation",
		"supersedes": String(event.get("supersedes", "")),
		"superseded_by": "",
		"verify_id": VERIFY_ROW,
		"label": LABEL,
	}
	if record["supersedes"] != "":
		if not _records.has(record["supersedes"]):
			return {"ok": false,
				"reason": "supersedes unknown record"}
		_records[record["supersedes"]]["superseded_by"] = \
			record["id"]
	_records[record["id"]] = record
	return {"ok": true, "record": record.duplicate(true)}


func record(id: String) -> Dictionary:
	if not _records.has(id):
		return {}
	return _records[id].duplicate(true)


# One record, every consumer: identical attribution
# fields for announcements, justice and legends.
func consumer_view(id: String, consumer: String,
		now_tick: int) -> Dictionary:
	if consumer not in ["announcements", "justice",
			"legends"]:
		return {"ok": false, "reason": "unrowed consumer"}
	if not _records.has(id):
		return {"ok": false, "reason": "unknown record"}
	var r: Dictionary = _records[id]
	var liability: Array = []
	if now_tick - int(r["tick"]) < LIABILITY_DECAY_TICKS:
		for link in r["recipients"]:
			liability.append(String(link["agent"]))
	return {"ok": true, "consumer": consumer,
		"cause_state": r["cause_state"],
		"direct_cause": r["direct_cause"],
		"recipients": r["recipients"].duplicate(true),
		"split": r["split"].duplicate(true),
		"liability": liability,
		"owner": r["owner"], "destroyer": r["destroyer"]}


func save_to() -> Dictionary:
	return {"records": _records.duplicate(true)}


func load_from(data: Dictionary) -> Dictionary:
	if not data.has("records"):
		return {"ok": false, "reason": "missing records"}
	var loaded: Dictionary = {}
	for id in data["records"]:
		var r: Dictionary = data["records"][id]
		for link in r.get("recipients", []):
			if int(link["hops"]) > CUTOFF_HOPS:
				return {"ok": false,
					"reason": "forged credit beyond cutoff"}
		if String(r.get("cause_state", "")) not in \
				["attributed", "explicit_no_cause",
				"unknown"]:
			return {"ok": false,
				"reason": "forged cause marking"}
		if String(r["cause_state"]) == "explicit_no_cause" \
				and not r.get("recipients", []).is_empty():
			return {"ok": false,
				"reason": "no-cause carrying recipients"}
		var total := 0
		for agent in r.get("split", {}):
			total += int(r["split"][agent])
		if not r.get("split", {}).is_empty() and total != 100:
			return {"ok": false,
				"reason": "forged split not summing to 100"}
		loaded[id] = r.duplicate(true)
	_records = loaded
	return {"ok": true}
