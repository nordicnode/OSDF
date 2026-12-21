class_name LookEstimateSampling
extends RefCounted
## Prompt 15.16 sole owner: look-mode estimate sampling.
## Host Prompt 15 (look mode) cited, none restated; container
## contents cite 15.5, stock-count uncertainty form cites 19.18,
## bookkeeper precision cites 19.35, stream fate on save/load/mode
## transfer cites 20.30. Randomness template Prompt 70.30 cited
## (outcome, host, family, support, endpoints, weights, seed
## source, stream identity, roll and reroll moments, continuity,
## streak bounds, visible-versus-internal boundary, VERIFY ID,
## interim label), never redefined; notation Prompt 1.3 cited,
## never redefined; registers 140.18/444.15 cited by label only.
## PARTIAL naming VERIFY-38.22-look-estimate-sampling: no
## look-mode estimate class is evidenced in genuine 0.47.05
## material -- the look panel shows exact names and exact values
## (15.6: fluid "[n/7]", container count exact), while tiered
## uncertainty counts belong to the stocks surface under the
## bookkeeper's accounting precision (19.18/19.35), not look.
## Every candidate row below therefore prints
## impossible/no-evidence: no sampling, reroll, distribution or
## re-look-farming row is built as if such a class existed, no
## draw is taken, and no simulation stream is ever advanced by
## looking. Exact displayed values print exact, no sampling row.
const CANDIDATES := ["item_stack_count", "container_contents_count",
	"fluid_depth", "creature_condition", "item_value", "material_quantity"]
const TARGET_STATES := ["present_exact", "present_uncertain",
	"remembered", "unrevealed"]
const CONTINUITY_EVENTS := ["look_again", "look_away_and_back",
	"scroll", "save_and_load", "true_value_changes",
	"bookkeeper_precision_changes", "observer_skill_changes",
	"second_observer", "mode_transfer"]
const HAZARDS := [
	{"hazard": "estimates flickering across repeated looks where held sampling is rowed", "ruling": "impossible/no-evidence hazard interim: no estimate class evidenced, nothing sampled, nothing to flicker; exact values present exact every look; VERIFY-38.22-look-estimate-sampling"},
	{"hazard": "estimates outside the printed support around truth", "ruling": "impossible/no-evidence hazard interim: no support, distribution or bias term exists to violate; no estimate may be presented at all until staged evidence exhibits one; VERIFY-38.22-look-estimate-sampling"},
	{"hazard": "reload or re-look rerolling held estimates", "ruling": "impossible/no-evidence hazard interim: no roll or reroll moment exists, re-look farming excluded in words, save/load/mode transfer draw nothing and advance no stream (20.30 cited); VERIFY-38.22-look-estimate-sampling"},
]
static func resolve(candidate: String, target_state: String) -> Dictionary:
	if not CANDIDATES.has(candidate) or not TARGET_STATES.has(target_state):
		return {"verdict": "unrowed"}
	return {"verdict": "impossible/no-evidence",
		"outcome": "no look-mode estimate presented for %s (%s); exact value or no row" % [candidate, target_state],
		"host": "Prompt 15 look mode; 15.5/19.18/19.35 cited, none restated",
		"family": "none: no evidenced estimate family in genuine 0.47.05 look material",
		"support": "none, stated in words: no support around truth exists",
		"endpoints": "none, stated in words: unbounded is not rowed either; no interval exists",
		"weights": "none: no distribution, no bias term, no weights",
		"seed_source": "none: no seed is read, shown or consumed by looking",
		"stream_identity": "presentation-only in the strongest form: no stream touched, simulation streams never advanced by a look",
		"roll_moment": "no-evidence: never drawn once and held, never redrawn per look, never derived from the true value",
		"reroll_moment": "no-reroll, stated in words: every reroll surface excluded",
		"sampling_moment": "no-evidence",
		"distribution": "no-evidence: no distribution around truth, Prompt 1.3 notation cited and unused",
		"precision_claimed": "none: no estimate, precision or uncertainty presentation evidenced for look mode",
		"continuity": "looking again, away and back, scrolling, save/load, truth or bookkeeper-precision change, second observer and mode transfer all present the same exact value or no row; nothing held, nothing redrawn, nothing re-derived",
		"streak_bounds": "none needed: with no draws there are no streaks; one observed streak could neither prove nor refute a row that does not exist",
		"visible_internal_boundary": "no estimate presented as exact, no truth/seed/stream state disclosed through any estimate pattern, interim sampling never presented as classic",
		"feedback_surface": "look panel shows exact names/values only (15.6); stocks tiered uncertainty stays on the stocks surface under bookkeeper precision (19.18/19.35)",
		"truth_boundary": "impossible/no-evidence: distance from truth, threshold crossing, averaging toward truth and re-look farming are each excluded in words until staged evidence exhibits a class",
		"verify": "VERIFY-38.22-look-estimate-sampling",
		"interim_label": "candidate interim project-chosen non-classic"}
static func present_exact(value: String) -> Dictionary:
	# Negative control: exact displayed values print exact and
	# carry no sampling row, however often they are looked at.
	return {"presentation": value, "kind": "exact",
		"sampling_row": "none", "draws_taken": 0, "stream_advance": 0}
static func attempt_draw(candidate: String, event: String) -> Dictionary:
	if not CANDIDATES.has(candidate) or not CONTINUITY_EVENTS.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": "refused: impossible/no-evidence",
		"candidate": candidate, "event": event,
		"estimate": "", "draws_taken": 0, "stream_advance": 0,
		"reroll": "excluded in words",
		"verify": "VERIFY-38.22-look-estimate-sampling"}
static func validate() -> Array:
	var e: Array = []
	var rows := 0
	for c in CANDIDATES:
		for t in TARGET_STATES:
			rows += 1
			var r := resolve(c, t)
			if r["verdict"] != "impossible/no-evidence": e.append("verdict %s/%s" % [c, t]); continue
			for k in ["outcome", "host", "family", "support", "endpoints",
					"weights", "seed_source", "stream_identity", "roll_moment",
					"reroll_moment", "sampling_moment", "distribution",
					"precision_claimed", "continuity", "streak_bounds",
					"visible_internal_boundary", "feedback_surface",
					"truth_boundary", "verify", "interim_label"]:
				if String(r.get(k, "")).is_empty(): e.append("tuple " + k)
			if not String(r["roll_moment"]).begins_with("no-evidence"): e.append("roll baked " + c)
			if not String(r["distribution"]).begins_with("no-evidence"): e.append("distribution baked " + c)
	if rows != 24: e.append("rows 24 got %d" % rows)
	# No continuity event ever draws, rerolls or advances a stream:
	# re-look farming and reload reroll are excluded, not bounded.
	for c in CANDIDATES:
		for ev in CONTINUITY_EVENTS:
			var d := attempt_draw(c, ev)
			if d["draws_taken"] != 0 or d["stream_advance"] != 0: e.append("draw " + c + ev)
			if d["estimate"] != "": e.append("estimate minted " + c + ev)
	# Exact controls present exact, identically, every look.
	for v in ["Water [3/7]", "granite boulder", "12"]:
		var p := present_exact(v)
		if p["presentation"] != v or p["kind"] != "exact": e.append("exact control " + v)
		if p["sampling_row"] != "none" or p["draws_taken"] != 0: e.append("exact sampling " + v)
	if resolve("bogus", "present_exact")["verdict"] != "unrowed": e.append("unrowed candidate")
	if attempt_draw("item_value", "bogus")["verdict"] != "unrowed": e.append("unrowed event")
	if HAZARDS.size() != 3: e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with("impossible/no-evidence"): e.append("hazard ruling")
	return e
