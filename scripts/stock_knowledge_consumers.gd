extends RefCounted
## Prompt 19.47 sole owner: stock knowledge consumers --
## which source each decision reads. Host 19.20 cited,
## restated none; 19.16, 19.18, 19.44 cited, not
## re-audited. Knowledge rows use the single template
## owned by Prompt 70.34, cited never redefined;
## registers 140.20/444.17 cited by label only. Built
## before 70.34 lands: interim, PARTIAL naming 70.34
## and VERIFY-40.01-19-47-knowledge.
##
## Exact-classic correction over the spec premise:
## 19.16/19.20 established there is no stale bookkeeper
## ledger and no as-of count in classic 0.47.05; counts
## are live at current bookkeeper precision, uncertainty
## the ? form only, and undiscovered in-scope theft moves
## the count at once. Inventing a stale record governing
## availability, or a per-dwarf belief store governing
## item choice, would be a veteran-visible invention, so
## those spec forms are struck, not shipped. What remains
## rowed here is the real split 19.16 already pinned:
## player display and manager/work-order conditions read
## the displayed precision figure over live truth, while
## dwarf choice, trade valuation and cancellation read
## live eligible truth. Local belief is rowed as a
## non-governing record: it may be corrected by failed
## search or observation, but no consumer reads it.
## Every assigned-source cell is interim candidate
## project-chosen non-classic while the VERIFY row is
## open; no remembered classic epistemics are baked in.
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const REGISTER_IDS := ["VERIFY-40.01-19-47-knowledge"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.34"
const LABEL := "candidate interim project-chosen non-classic"
const CONSUMERS := ["player_display", "job_offer",
	"dwarf_choice", "trade_valuation", "cancellation"]
const SOURCES := ["live_truth", "bookkeeper_record",
	"local_dwarf_belief"]
const RECORD_STATES := ["accurate", "stale",
	"believed_false", "unknown"]
# consumer -> the one source it reads. bookkeeper_record
# here is the precision projection of the live count
# (19.16/19.20), never a stale as-of ledger.
const ASSIGNED := {
	"player_display": "bookkeeper_record",
	"job_offer": "bookkeeper_record",
	"dwarf_choice": "live_truth",
	"trade_valuation": "live_truth",
	"cancellation": "live_truth",
}
const HAZARDS := [
	"a job offered for an item nobody knows exists: " \
		+ "repaired interim (out-of-scope undiscovered " \
		+ "stock enters no consumer; a manager offer " \
		+ "from a rounded-up displayed figure for " \
		+ "in-scope stock is the 19.16 quirk, " \
		+ "faithful-preserved interim, corrected by " \
		+ "failed search and cancellation)",
	"a refusal for a visibly present item driven by an " \
		+ "unrowed source: manager refusal from a " \
		+ "rounded-down displayed figure is " \
		+ "faithful-preserved interim (19.16), corrected " \
		+ "by records work raising precision; every " \
		+ "other consumer reads live truth, so no other " \
		+ "refusal of present eligible stock is rowed",
	"a false count never corrected by any rowed " \
		+ "channel: repaired interim (the count is " \
		+ "live, so it is never false; precision is " \
		+ "corrected by Update Stockpile Records, a " \
		+ "false local belief by failed search or " \
		+ "direct observation, each at its rowed moment)",
]
static func _impossible(consumer: String, source: String,
		state: String) -> String:
	if source != str(ASSIGNED[consumer]):
		return "impossible: " + consumer + " reads " \
			+ str(ASSIGNED[consumer]) + " only; " \
			+ source + " governs no part of it"
	if source == "live_truth" and state != "accurate":
		return "impossible: live truth has no " + state \
			+ " state; scope exclusion (19.16) is the " \
			+ "only withholding, and it is not staleness"
	if source == "bookkeeper_record" \
			and state in ["stale", "believed_false"]:
		return "impossible: the bookkeeper figure is a " \
			+ "precision projection of the live count " \
			+ "(19.16/19.20), never a stale or false " \
			+ "ledger; its interval always contains " \
			+ "the true count (19.35)"
	return ""
static func tuple_for(consumer: String, source: String,
		state: String) -> Dictionary:
	var imp := _impossible(consumer, source, state)
	var assigned := source == str(ASSIGNED[consumer])
	return {
		"subject_host": "stock count for one category; " \
			+ "host 19.20 cited, restated none",
		"consumer": consumer,
		"source": source,
		"record_state": state,
		"assigned_source": str(ASSIGNED[consumer]),
		"knower_set": "player for display and manager " \
			+ "conditions; the acting dwarf for choice " \
			+ "and cancellation; broker/depot for trade; " \
			+ "no other knower is rowed",
		"per_knower_state": state + " for the rowed " \
			+ "source; other sources keep their own " \
			+ "state and are never collapsed into it",
		"learning_channel": "live count movement at the " \
			+ "stock change itself (19.20); precision " \
			+ "by Update Stockpile Records; local belief " \
			+ "by direct observation or failed search",
		"discovery_moment": "scope event for undiscovered " \
			+ "stock (19.16); the change tick for counts; " \
			+ "the failed-search tick for belief",
		"ceiling_per_surface": "display and manager " \
			+ "conditions are capped at current " \
			+ "bookkeeper precision; dwarf choice, trade " \
			+ "and cancellation have no count ceiling, " \
			+ "only eligibility and scope",
		"leakage_verdict": "faithful leak, bounded: the " \
			+ "live count moves for undiscovered in-scope " \
			+ "theft (19.20), so the player can infer a " \
			+ "loss happened but not actor, place or " \
			+ "moment beyond the change tick; ordering, " \
			+ "sorting, filtering, totals, timing, " \
			+ "refusal wording, absence and silence add " \
			+ "no channel beyond the rowed figure, and " \
			+ "out-of-scope stock is neither confirmed " \
			+ "nor denied by any of them",
		"inference_bound": "the displayed figure bounds " \
			+ "truth to its 19.35 preimage interval and " \
			+ "nothing tighter; no derivative surface " \
			+ "narrows it",
		"propagation_rule": "no propagation: correction " \
			+ "updates the rowed knower at the rowed " \
			+ "moment only, with no hops, delay or carrier " \
			+ "to other dwarves",
		"persistence_decay_forgetting": "live truth and " \
			+ "precision persist; precision deteriorates " \
			+ "with change volume and is restored by " \
			+ "records work (19.16); local belief " \
			+ "persists with no decay and no forgetting " \
			+ "until observation or failed search, interim",
		"correction_channel": "records work for precision; " \
			+ "failed search at the believed location or " \
			+ "direct observation for belief; scope event " \
			+ "for undiscovered stock; no correction is " \
			+ "retroactive",
		"stale_false_action": "none from a stale or false " \
			+ "record, because none governs; the only " \
			+ "permitted pre-correction actions are a " \
			+ "manager offer from a rounded-up figure and " \
			+ "a manager refusal from a rounded-down " \
			+ "figure, both interim",
		"record_as_of": "no as-of moment exists to print; " \
			+ "the figure is live at current precision " \
			+ "and no stamp is invented",
		"discrepancy_form": "the ? form on the stocks " \
			+ "screen and a manager offer or refusal that " \
			+ "live truth later contradicts, corrected by " \
			+ "cancellation or recount; no source marker, " \
			+ "age stamp or belief marker is shown",
		"save_load_mode_transfer": "live count, precision " \
			+ "level and each local belief save and load " \
			+ "separately; mode transfer collapses none " \
			+ "of them into one count",
		"feedback_surface": consumer + " reads " \
			+ str(ASSIGNED[consumer]) + "; no surface " \
			+ "presents interim as classic or discloses " \
			+ "beyond its row; identical knowledge states " \
			+ "present identical surfaces",
		"impossible": imp,
		"governs": assigned and imp == "",
		"verify_id": REGISTER_IDS[0],
		"interim_label": LABEL + "; PARTIAL naming " \
			+ "template owner 70.34",
	}
static func census() -> Array:
	var out := []
	for c in CONSUMERS:
		for s in SOURCES:
			for st in RECORD_STATES:
				out.append(tuple_for(c, s, st))
	return out
static func new_state(live: int, level: int = 1,
		belief: int = -1, discovered: bool = true,
		eligible: bool = true) -> Dictionary:
	return {"live": maxi(0, live),
		"level": clampi(level, 1, 5),
		"belief": belief, "discovered": discovered,
		"eligible": eligible, "tick": 0,
		"corrections": []}
static func displayed(state: Dictionary) -> String:
	if not bool(state["discovered"]):
		return "None"
	return Stocks19.count_display(int(state["live"]),
		int(state["level"]))
static func displayed_estimate(state: Dictionary) -> int:
	var d := displayed(state)
	if d == "None":
		return 0
	return int(d.trim_suffix("?"))
static func decide(state: Dictionary, consumer: String,
		need: int = 1) -> Dictionary:
	# Each consumer reads exactly its assigned source.
	# Local belief is never consulted here.
	if consumer not in CONSUMERS:
		return {"ok": false, "reason": "unknown_consumer"}
	var src := str(ASSIGNED[consumer])
	var out := {"ok": true, "consumer": consumer,
		"source": src, "need": need,
		"belief_consulted": false}
	match consumer:
		"player_display":
			out["display"] = displayed(state)
			out["estimate"] = displayed_estimate(state)
		"job_offer":
			# Manager/work-order condition on the
			# displayed figure (19.16): may offer on a
			# rounded-up figure or refuse on a
			# rounded-down one, interim.
			out["estimate"] = displayed_estimate(state)
			out["offered"] = bool(state["discovered"]) \
				and out["estimate"] >= need
			out["reason"] = "" if out["offered"] \
				else "displayed_count_below_need"
		"dwarf_choice":
			out["chosen"] = bool(state["discovered"]) \
				and bool(state["eligible"]) \
				and int(state["live"]) >= need
			out["reason"] = "" if out["chosen"] \
				else "no_live_eligible_stock"
		"trade_valuation":
			# Live appraisal scope (19.16): merchant,
			# visitor and unrevealed stock excluded by
			# the discovered/eligible gate here.
			out["valued_qty"] = int(state["live"]) \
				if bool(state["discovered"]) \
				and bool(state["eligible"]) else 0
		"cancellation":
			out["cancelled"] = not (
				bool(state["discovered"])
				and bool(state["eligible"])
				and int(state["live"]) >= need)
			out["reason"] = "no_live_eligible_stock" \
				if out["cancelled"] else ""
	return out
static func apply_event(state: Dictionary,
		event: String, qty: int = 1) -> Dictionary:
	var s := state.duplicate(true)
	var ok := true
	var reason := ""
	match event:
		"stock_change":
			# Live truth and the displayed figure move
			# at once; belief does not.
			s["live"] = maxi(0, int(s["live"]) + qty)
			s["tick"] = int(s["tick"]) + 1
		"records_work":
			# Recount: precision rises one step; the
			# count itself never moves.
			s["level"] = mini(5, int(s["level"]) + 1)
			s["corrections"] = s["corrections"] + \
				["recount"]
		"failed_search":
			# The searching dwarf's belief is corrected
			# to live truth at this moment, that dwarf
			# only, no propagation.
			s["belief"] = int(s["live"]) \
				if bool(s["discovered"]) else 0
			s["corrections"] = s["corrections"] + \
				["failed_search"]
		"observe":
			s["belief"] = int(s["live"]) \
				if bool(s["discovered"]) else 0
			s["corrections"] = s["corrections"] + \
				["observe"]
		"discover":
			s["discovered"] = true
			s["corrections"] = s["corrections"] + \
				["discover"]
		"set_belief":
			s["belief"] = qty
		_:
			ok = false
			reason = "unknown_event"
	return {"ok": ok, "reason": reason, "state": s}
static func save_state(state: Dictionary) -> String:
	return JSON.stringify(state)
static func load_state(text: String) -> Dictionary:
	var d: Dictionary = JSON.parse_string(text)
	d["live"] = int(d["live"])
	d["level"] = int(d["level"])
	d["belief"] = int(d["belief"])
	d["tick"] = int(d["tick"])
	return d
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS}
static func validate() -> Array:
	var e := []
	if census().size() != 60:
		e.append("census60")
	for c in CONSUMERS:
		var governing := 0
		for s in SOURCES:
			for st in RECORD_STATES:
				if bool(tuple_for(c, s, st)["governs"]):
					governing += 1
		if governing == 0:
			e.append("no governing row " + c)
	if HAZARDS.size() != 3:
		e.append("hazards3")
	return e
