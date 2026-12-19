extends RefCounted
## Prompt 19.45 sole owner: kitchen ingredient
## consumption atomicity (claim, partial failure and
## rollback against competing jobs). Host 19.1 owns
## cook/brew permissions, cited never restated;
## neighbours 19.21, 18.14 and 14.36 cited, not
## re-audited. Concurrency rows use the single
## template owned by Prompt 70.31 (operation or reader
## and host, actors, processing-order key, read basis
## per step, atomic unit and observable intermediates,
## claim winner and loser fate, queue timing and chain
## bound, exactly-once scope, permutation invariance
## or stated order-dependence, VERIFY ID and interim
## label), cited never redefined; registers
## 140.19/444.16 cited by label only. Built before
## 70.31 lands: labelled interim, PARTIAL naming
## 70.31 and VERIFY-39.02-19-45-concurrency; every
## row candidate interim project-chosen non-classic
## while open. No remembered classic tick order,
## winner, snapshot, atomicity or queue rule is
## baked in.
##
## Exact-DF evidence first (genuine 0.47.05):
## interface.txt pins KITCHEN_COOK c and KITCHEN_BREW
## b; the ref47 kitchen surface shows categories,
## Ingredient Type/Number/Permissions and the c/b/Tab
## footer, with no claim, rollback or competing-job
## marker, so none is invented -- a veteran would
## spot one instantly. Genuine reaction_other.txt
## pins brew inputs/outputs (19.36) but no staging
## pins whether classic consumption is all-or-nothing,
## whether a second job can take an ingredient
## between claim and consumption, or the same-tick
## winner, so those cells stay interim behind the
## VERIFY row.
const REGISTER_IDS := ["VERIFY-39.02-19-45-concurrency"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.31"
const LABEL := "candidate interim project-chosen non-classic"
const STEPS := ["claim", "haul", "consume", "produce"]
const RECIPES := ["cook_easy", "cook_fine",
	"cook_lavish", "brew"]
const PAIRINGS := ["no_competing_job",
	"same_tick_scarce_ingredient",
	"competing_haul_claim", "missing_final_ingredient"]
const HAZARDS := [
	"ingredients destroyed by a job that produced " \
		+ "nothing without a row: repaired interim " \
		+ "(whole recipe is the atomic unit; every " \
		+ "ingredient is claimed before any is " \
		+ "consumed, a missing final ingredient " \
		+ "rolls back every tentative claim, " \
		+ "returning earlier inputs unconsumed and " \
		+ "producing nothing; gate asserts the " \
		+ "scarce ingredient stays claimable)",
	"both jobs consuming the same unit: repaired " \
		+ "interim (a claimed unit cannot be taken, " \
		+ "stolen or split by a competing job; only " \
		+ "the unclaimed remainder of a stack may be " \
		+ "split off, and consumption commits " \
		+ "exactly once per job)",
	"the winner decided by unprinted list order: " \
		+ "repaired interim (same-tick jobs resolve " \
		+ "by the printed tie key (tick, ready_tick, " \
		+ "job_id, actor_id) citing Prompt 14.5; " \
		+ "permuting the job list changes neither " \
		+ "winner nor consumed set, asserted in " \
		+ "the gate)",
]
static func _impossible(step: String,
		pairing: String) -> String:
	if step == "produce" \
			and pairing == "missing_final_ingredient":
		return "impossible: a job whose final " \
			+ "ingredient is missing rolls back at " \
			+ "claim and never reaches produce; no " \
			+ "partial product is minted"
	if step == "consume" \
			and pairing == "missing_final_ingredient":
		return "impossible: consumption never starts " \
			+ "for a rolled-back job; earlier " \
			+ "ingredients are returned, not consumed"
	return ""
static func tuple_for(step: String, recipe: String,
		pairing: String) -> Dictionary:
	return {
		"operation_reader": step + " step of " + recipe \
			+ " against " + pairing,
		"host": "19.1 kitchen cook/brew permissions " \
			+ "(cited, restated none)",
		"actors": "the job's cook/brewer, the " \
			+ "competing job and its actor where the " \
			+ "pairing names one, haulers of claimed " \
			+ "ingredients",
		"processing_order_key": "(tick, ready_tick, " \
			+ "job_id, actor_id), same-tick tie key " \
			+ "citing Prompt 14.5; list scan order " \
			+ "never decides",
		"read_basis": "claim reads unclaimed quantities " \
			+ "at the claim step only; haul, consume " \
			+ "and produce read the job's own claimed " \
			+ "set, never a re-scan of the stockpile",
		"atomic_unit": "whole recipe: every ingredient " \
			+ "claimed before any is consumed; consume " \
			+ "and produce commit together, with no " \
			+ "observable intermediate between them",
		"observable_intermediates": "claimed and hauled " \
			+ "states at step boundaries only; a " \
			+ "half-consumed recipe is never " \
			+ "observable, pausable, savable or " \
			+ "exportable",
		"claim_winner": "first claim under the " \
			+ "processing-order key wins; no steal of " \
			+ "a claimed unit; stack split only from " \
			+ "the unclaimed remainder",
		"loser_fate": "loser claims nothing: tentative " \
			+ "claims on its other ingredients roll " \
			+ "back in the same step, it waits queued " \
			+ "with the scarce or missing ingredient " \
			+ "named, no queue chain beyond one " \
			+ "waiting entry per job",
		"queue_timing": "losing job re-evaluated at the " \
			+ "next tick boundary, never inside the " \
			+ "winner's consume/produce commit",
		"chain_bound": "1 waiting entry per job; " \
			+ "re-submitting a waiting job coalesces, " \
			+ "never a second claim attempt in one tick",
		"exactly_once_scope": "each claimed unit " \
			+ "consumed once, each job produces once, " \
			+ "each rollback or cancel releases each " \
			+ "claim once",
		"permutation": "permutation invariant: " \
			+ "permuting job, ingredient or stockpile " \
			+ "list order changes neither winner, " \
			+ "claimed set nor consumed set; the one " \
			+ "stated order-dependence is the printed " \
			+ "tie key itself",
		"partial_failure_fate": "rollback: earlier " \
			+ "inputs returned unconsumed and " \
			+ "unclaimed, nothing destroyed, no " \
			+ "partial product",
		"pause_save": "pausing or saving at a step " \
			+ "boundary preserves claims exactly once, " \
			+ "neither duplicating an ingredient nor " \
			+ "freeing it twice; no save inside the " \
			+ "consume/produce commit",
		"visible_surface": "kitchen categories, " \
			+ "permissions and counts only, as ref47; " \
			+ "no claim, rollback or winner marker " \
			+ "exists on the classic surface and none " \
			+ "is invented; a waiting job's named " \
			+ "shortage is internal until a classic " \
			+ "surface is staged",
		"internal_state": "claimed set per job, waiting " \
			+ "reason, tie key, commit flag",
		"impossible": _impossible(step, pairing),
		"verify_row": REGISTER_IDS[0],
		"label": LABEL,
		"template_owner": TEMPLATE_OWNER,
	}
static func census() -> Array:
	var out := []
	for step in STEPS:
		for recipe in RECIPES:
			for pairing in PAIRINGS:
				out.append(tuple_for(step, recipe, pairing))
	return out
static func validate() -> Array:
	var bad := []
	var seen := {}
	for row in census():
		var key := str(row["operation_reader"])
		if seen.has(key):
			bad.append("duplicate row " + key)
		seen[key] = true
		for k in row.keys():
			if k != "impossible" and str(row[k]) == "":
				bad.append("empty " + k + " in " + key)
	return bad
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS,
		"template_owner": TEMPLATE_OWNER, "label": LABEL,
		"hazards": HAZARDS}
# --- mechanical model ---------------------------------
# Items: {id, kind, qty}. A claim reserves qty units
# of a stack for one job; claimed_qty never exceeds
# qty, and only qty - claimed_qty is claimable.
static func new_state(items: Array, tick: int = 0) \
		-> Dictionary:
	var by_id := {}
	for it in items:
		by_id[str(int(it["id"]))] = {
			"id": int(it["id"]),
			"kind": str(it["kind"]),
			"qty": int(it.get("qty", 1)),
			"claimed_qty": 0,
			"location": str(it.get("location",
				"stockpile"))}
	return {"tick": tick, "items": by_id, "jobs": {},
		"products": []}
static func _job_key(j: Dictionary) -> Array:
	return [int(j.get("ready_tick", 0)),
		int(j["job_id"]), int(j.get("actor_id", 0))]
static func _available(state: Dictionary,
		kind: String) -> int:
	var total := 0
	for id in (state["items"] as Dictionary).keys():
		var it: Dictionary = state["items"][id]
		if str(it["kind"]) == kind:
			total += int(it["qty"]) \
				- int(it["claimed_qty"])
	return total
static func submit_jobs(state: Dictionary,
		jobs: Array) -> Dictionary:
	# Same-tick jobs resolve by the printed tie key
	# regardless of input list order. Each job claims
	# its whole recipe or nothing: if any ingredient
	# is scarce or missing, tentative claims roll
	# back in the same step and the job waits with
	# the shortage named.
	var s := state.duplicate(true)
	var ordered := jobs.duplicate()
	ordered.sort_custom(func(a, b):
		var ka := _job_key(a)
		var kb := _job_key(b)
		for i in 3:
			if int(ka[i]) != int(kb[i]):
				return int(ka[i]) < int(kb[i])
		return false)
	var results := []
	for j in ordered:
		var jid := str(int(j["job_id"]))
		if (s["jobs"] as Dictionary).has(jid):
			results.append({"job_id": int(jid),
				"ok": false, "reason": "already_known",
				"coalesced": true})
			continue
		var needs: Array = j["needs"]
		var shortage := ""
		for n in needs:
			if _available(s, str(n["kind"])) \
					< int(n["qty"]):
				shortage = str(n["kind"])
				break
		if shortage != "":
			s["jobs"][jid] = {
				"job_id": int(jid),
				"recipe": str(j["recipe"]),
				"actor_id": int(j.get("actor_id", 0)),
				"ready_tick": int(j.get("ready_tick", 0)),
				"needs": needs.duplicate(true),
				"claims": [], "stage": "waiting",
				"waiting_for": shortage}
			results.append({"job_id": int(jid),
				"ok": false, "reason": "waiting",
				"waiting_for": shortage})
			continue
		var claims := []
		for n in needs:
			var want := int(n["qty"])
			var ids := (s["items"] as Dictionary).keys()
			ids.sort_custom(func(a, b):
				return int(a) < int(b))
			for id in ids:
				if want <= 0:
					break
				var it: Dictionary = s["items"][id]
				if str(it["kind"]) != str(n["kind"]):
					continue
				var free := int(it["qty"]) \
					- int(it["claimed_qty"])
				if free <= 0:
					continue
				var take := mini(free, want)
				it["claimed_qty"] = \
					int(it["claimed_qty"]) + take
				claims.append({"item_id": int(id),
					"kind": str(n["kind"]),
					"qty": take})
				want -= take
		s["jobs"][jid] = {
			"job_id": int(jid),
			"recipe": str(j["recipe"]),
			"actor_id": int(j.get("actor_id", 0)),
			"ready_tick": int(j.get("ready_tick", 0)),
			"needs": needs.duplicate(true),
			"claims": claims, "stage": "claimed",
			"waiting_for": ""}
		results.append({"job_id": int(jid), "ok": true,
			"reason": "claimed", "claims": claims})
	return {"ok": true, "state": s, "results": results}
static func steal_attempt(state: Dictionary,
		_job_id: int, item_id: int) -> Dictionary:
	# A competing job can never take a claimed unit
	# between claim and consumption.
	var s := state.duplicate(true)
	var id := str(item_id)
	if not (s["items"] as Dictionary).has(id):
		return {"ok": false, "reason": "no_such_item",
			"state": s}
	var it: Dictionary = s["items"][id]
	if int(it["claimed_qty"]) >= int(it["qty"]):
		return {"ok": false,
			"reason": "claimed_by_other_job",
			"state": s}
	return {"ok": false,
		"reason": "claim_only_via_whole_recipe",
		"state": s}
static func haul(state: Dictionary,
		job_id: int) -> Dictionary:
	var s := state.duplicate(true)
	var jid := str(job_id)
	if not (s["jobs"] as Dictionary).has(jid) \
			or str(s["jobs"][jid]["stage"]) != "claimed":
		return {"ok": false, "reason": "not_claimed",
			"state": s}
	for c in s["jobs"][jid]["claims"]:
		s["items"][str(int(c["item_id"]))]["location"] \
			= "kitchen"
	s["jobs"][jid]["stage"] = "hauled"
	return {"ok": true, "state": s}
static func commit(state: Dictionary,
		job_id: int) -> Dictionary:
	# Consume and produce are one indivisible commit:
	# claimed units are removed exactly once and the
	# product minted in the same step; a second
	# commit, or a commit from any other stage, is
	# refused with nothing consumed.
	var s := state.duplicate(true)
	var jid := str(job_id)
	if not (s["jobs"] as Dictionary).has(jid):
		return {"ok": false, "reason": "no_such_job",
			"state": s}
	var job: Dictionary = s["jobs"][jid]
	if str(job["stage"]) == "committed":
		return {"ok": false,
			"reason": "already_committed", "state": s}
	if str(job["stage"]) != "hauled":
		return {"ok": false, "reason": "not_hauled",
			"state": s}
	for c in job["claims"]:
		var id := str(int(c["item_id"]))
		var it: Dictionary = s["items"][id]
		it["qty"] = int(it["qty"]) - int(c["qty"])
		it["claimed_qty"] = int(it["claimed_qty"]) \
			- int(c["qty"])
		if int(it["qty"]) <= 0:
			(s["items"] as Dictionary).erase(id)
	job["stage"] = "committed"
	var product := {"job_id": job_id,
		"recipe": str(job["recipe"])}
	(s["products"] as Array).append(product)
	return {"ok": true, "state": s, "product": product}
static func cancel(state: Dictionary,
		job_id: int) -> Dictionary:
	# Cancel before commit releases every claim
	# exactly once and returns ingredients unconsumed;
	# after commit there is nothing to roll back.
	var s := state.duplicate(true)
	var jid := str(job_id)
	if not (s["jobs"] as Dictionary).has(jid):
		return {"ok": false, "reason": "no_such_job",
			"state": s}
	var job: Dictionary = s["jobs"][jid]
	if str(job["stage"]) == "committed":
		return {"ok": false,
			"reason": "already_committed", "state": s}
	if str(job["stage"]) == "cancelled":
		return {"ok": false,
			"reason": "already_cancelled", "state": s}
	for c in job["claims"]:
		var id := str(int(c["item_id"]))
		if (s["items"] as Dictionary).has(id):
			var it: Dictionary = s["items"][id]
			it["claimed_qty"] = maxi(0,
				int(it["claimed_qty"]) - int(c["qty"]))
			it["location"] = "stockpile"
	job["claims"] = []
	job["stage"] = "cancelled"
	return {"ok": true, "state": s}
static func save_at(state: Dictionary) -> Dictionary:
	# Step boundaries (waiting/claimed/hauled/
	# committed) are savable with claims preserved
	# exactly once; there is no half-consumed state
	# to save because consume/produce is one commit.
	return {"ok": true, "saved": JSON.stringify(state)}
static func _ints(v):
	if typeof(v) == TYPE_FLOAT and v == floorf(v):
		return int(v)
	if typeof(v) == TYPE_DICTIONARY:
		var out := {}
		for k in v.keys():
			out[k] = _ints(v[k])
		return out
	if typeof(v) == TYPE_ARRAY:
		var arr := []
		for e in v:
			arr.append(_ints(e))
		return arr
	return v
static func load_saved(saved: String) -> Dictionary:
	var parsed = JSON.parse_string(saved)
	if typeof(parsed) != TYPE_DICTIONARY:
		return {"ok": false, "reason": "bad_save"}
	return {"ok": true, "state": _ints(parsed)}
