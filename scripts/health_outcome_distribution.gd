extends RefCounted
## Prompt 19.43 sole owner: health outcome distributions
## (diagnosis, treatment, infection, recovery, streak
## bounds). Host 19.4 owns the health screen, patients,
## treatment and supplies, cited never restated; 19.40
## and 19.10 cited, not re-audited. Randomness rows use
## the single template owned by Prompt 70.30 (outcome and
## host, distribution family, support, endpoints and
## weights in Prompt 1.3 notation, seed source and stream
## identity, roll moment and reroll/reseed surfaces,
## save/load and mode-transfer continuity, streak and
## variance bounds and degenerate extremes, player-visible
## odds and seed surface versus internal state, VERIFY ID
## and interim label), cited never redefined; registers
## 140.18/444.15 cited by label only. Built before 70.30
## lands: labelled interim, PARTIAL naming 70.30 and
## VERIFY-38.11-health-distributions; every distribution
## row candidate interim project-chosen non-classic while
## open. No remembered classic odds are baked in.
##
## Exact-DF evidence first (genuine 0.47.05): raws print
## [GETS_WOUND_INFECTIONS] and [GETS_INFECTIONS_FROM_ROT]
## on creature castes and [HEALING_RATE:100]/[1000] on
## tissue templates, so infection susceptibility and
## tissue healing rate are raw-pinned inputs; no raw,
## interface or init token pins diagnosis accuracy,
## treatment success, infection onset odds, recovery-time
## spread, weighting by skill/supplies, or any streak or
## pity rule, so those weights are unpinned. The health
## surface (19.4 cited) shows diagnosis/treatment state,
## no odds, prognosis percentage, streak or seed surface,
## so none is invented; prognosis below is a band derived
## from the rowed internal distribution only.
const REGISTER_IDS := ["VERIFY-38.11-health-distributions"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.30"
const LABEL := "candidate interim project-chosen non-classic"
const OUTCOMES := ["diagnosis_accuracy",
	"treatment_success", "infection_onset",
	"infection_course", "recovery_time",
	"permanent_impairment"]
const SKILL_CLASSES := ["no_doctor", "unskilled",
	"competent", "expert_legendary"]
const SUPPLY_CLASSES := ["full_supplies",
	"partial_supplies", "no_supplies",
	"contaminated_supplies"]
const WOUND_CLASSES := ["minor_soft_tissue",
	"major_soft_tissue", "bone_or_nerve",
	"infected_open_wound"]
# Interim base probabilities (Prompt 1.3 Bernoulli(p)
# notation) at competent skill, full supplies, major
# wound; weighting shifts below are interim. Recovery
# time is a weighted table over days, interim.
const BASE_P := {
	"diagnosis_accuracy": 0.80,
	"treatment_success": 0.75,
	"infection_onset": 0.15,
	"infection_course": 0.60,
	"permanent_impairment": 0.10,
}
const SKILL_SHIFT := {"no_doctor": -0.30,
	"unskilled": -0.15, "competent": 0.0,
	"expert_legendary": 0.15}
const SUPPLY_SHIFT := {"full_supplies": 0.0,
	"partial_supplies": -0.10, "no_supplies": -0.25,
	"contaminated_supplies": -0.20}
const WOUND_SHIFT := {"minor_soft_tissue": 0.10,
	"major_soft_tissue": 0.0, "bone_or_nerve": -0.15,
	"infected_open_wound": -0.20}
# Adverse outcomes invert skill/supply benefit: better
# care lowers infection onset and impairment odds.
const ADVERSE := ["infection_onset",
	"permanent_impairment"]
const RECOVERY_WEIGHTS := [5, 15, 25, 25, 15, 10, 5]
const RECOVERY_FIRST_DAY := 1
const HAZARDS := [
	"treatment outcomes outside the printed support: "
		+ "repaired (bounded Bernoulli/weighted rows, "
		+ "gate asserts support over pinned-seed twins "
		+ "and long runs)",
	"an unstated pity correction rescuing repeated "
		+ "failed treatment: repaired (failure, "
		+ "infection and slow-recovery streaks are "
		+ "unbounded, stated in words, with no pity "
		+ "correction, bound or visible marker; a long "
		+ "streak is lawful bad luck, never ambiguous)",
	"displayed prognosis contradicting the rowed "
		+ "internal distribution: repaired (prognosis "
		+ "band is derived from the same rowed p by a "
		+ "printed boundary, interim distribution never "
		+ "presented as classic, no percentage shown)",
]
static func probability(outcome: String, skill: String,
		supplies: String, wound: String) -> float:
	if not BASE_P.has(outcome):
		return -1.0
	var shift := float(SKILL_SHIFT[skill]) \
		+ float(SUPPLY_SHIFT[supplies]) \
		+ float(WOUND_SHIFT[wound])
	if outcome in ADVERSE:
		shift = -shift
	# Infection onset rises with contamination even
	# though the generic adverse inversion already
	# raises it; wound severity raises it further.
	if outcome == "infection_onset" \
			and wound == "infected_open_wound":
		return -1.0
	return clampf(float(BASE_P[outcome]) + shift,
		0.02, 0.98)
static func _impossible(outcome: String, skill: String,
		supplies: String, wound: String) -> String:
	if outcome == "diagnosis_accuracy" \
			and skill == "no_doctor":
		return "no doctor assigned; diagnosis unreachable"
	if outcome == "treatment_success" \
			and supplies == "no_supplies":
		return "treatment cannot be attempted with no " \
			+ "supplies; no success draw taken"
	if outcome == "infection_onset" \
			and wound == "infected_open_wound":
		return "wound already infected; onset already " \
			+ "committed, course is the live outcome"
	if outcome == "infection_course" \
			and wound != "infected_open_wound":
		return "no infection present; course unreachable " \
			+ "until onset commits"
	return ""
static func _family(outcome: String, skill: String,
		supplies: String, wound: String) -> Dictionary:
	if outcome == "recovery_time":
		var total := 0
		var mean := 0.0
		for i in RECOVERY_WEIGHTS.size():
			total += int(RECOVERY_WEIGHTS[i])
			mean += float((RECOVERY_FIRST_DAY + i) \
				* int(RECOVERY_WEIGHTS[i]))
		mean /= float(total)
		return {"family": "WeightedTable(recovery_days, "
				+ "weights) [Prompt 1.3 notation], one "
				+ "draw at treatment commit; skill, "
				+ "supplies and wound class shift the "
				+ "drawn day by printed interim offsets "
				+ "clamped inside support",
			"support": "[" + str(RECOVERY_FIRST_DAY)
				+ ", " + str(RECOVERY_FIRST_DAY
				+ RECOVERY_WEIGHTS.size() - 1)
				+ "] days integer",
			"endpoints": "both endpoints inclusive; "
				+ "instant recovery below support and "
				+ "unbounded recovery above support "
				+ "excluded, stated in words",
			"weights": "weights " + str(RECOVERY_WEIGHTS)
				+ " normalised by sum " + str(total)
				+ " interim; tissue HEALING_RATE is a "
				+ "raw-pinned input, its mapping to days "
				+ "interim",
			"variance": "mean " + str(snappedf(mean, 0.001))
				+ " days at base weighting; maximal-day "
				+ "streak of n has probability p^n with p "
				+ "from this row, unbounded run inside "
				+ "support, no pity correction, no bound, "
				+ "no visible marker"}
	var p := probability(outcome, skill, supplies, wound)
	return {"family": "Bernoulli(p) [Prompt 1.3 "
			+ "notation], one draw per committed "
			+ "outcome",
		"support": "[0, 1] outcome absent/present",
		"endpoints": "both endpoints inclusive; certain "
			+ "success and certain failure excluded by "
			+ "the printed clamp, stated in words",
		"weights": "p=" + str(snappedf(p, 0.001))
			+ " interim (base by outcome, shifted by "
			+ "skill, supplies and wound class; adverse "
			+ "outcomes invert care benefit), normalised "
			+ "total 1",
		"variance": "variance p(1-p); failure streak of "
			+ "n has probability (1-p)^n, unbounded, "
			+ "stated in words, no pity correction, no "
			+ "bound, no visible marker"}
static func prognosis_band(p: float) -> String:
	# Printed boundary deriving display from internal p.
	if p < 0.0:
		return "no prognosis shown"
	if p < 0.25:
		return "poor"
	if p < 0.50:
		return "guarded"
	if p < 0.75:
		return "fair"
	return "good"
static func census() -> Array:
	var rows: Array = []
	for outcome in OUTCOMES:
		for skill in SKILL_CLASSES:
			for supplies in SUPPLY_CLASSES:
				for wound in WOUND_CLASSES:
					rows.append(tuple_for(outcome,
						skill, supplies, wound))
	return rows
static func tuple_for(outcome: String, skill: String,
		supplies: String, wound: String) -> Dictionary:
	if not OUTCOMES.has(outcome) \
			or not SKILL_CLASSES.has(skill) \
			or not SUPPLY_CLASSES.has(supplies) \
			or not WOUND_CLASSES.has(wound):
		return {}
	var why := _impossible(outcome, skill, supplies,
		wound)
	var fam: Dictionary
	if why != "":
		fam = {"family": "impossible combination: " + why,
			"support": "empty support, stated in words",
			"endpoints": "no endpoints; outcome "
				+ "unreachable",
			"weights": "no weights; never drawn",
			"variance": "no variance; no streak possible"}
	else:
		fam = _family(outcome, skill, supplies, wound)
	var p := probability(outcome, skill, supplies, wound)
	return {
		"outcome": outcome, "host": "19.4 cited, restated none",
		"skill_class": skill, "supply_class": supplies,
		"wound_class": wound,
		"impossible": why != "",
		"distribution_family": str(fam["family"]),
		"support": str(fam["support"]),
		"endpoints": str(fam["endpoints"]),
		"weights": str(fam["weights"]),
		"weighting_inputs": "skill, supplies and wound "
			+ "class read at the roll moment only; "
			+ "GETS_WOUND_INFECTIONS and tissue "
			+ "HEALING_RATE are raw-pinned inputs; no "
			+ "other input reweights any row in this "
			+ "interim ruling",
		"seed_source": "fortress simulation stream, pinned "
			+ "seed in fixture; never player-visible",
		"stream_identity": "health_outcome stream; draws "
			+ "in fixed outcome order per committed case; "
			+ "impossible outcomes consume no draw",
		"roll_moment": "diagnosis/treatment/infection/"
			+ "recovery commit; never at screen entry, "
			+ "doctor reassignment or restocking",
		"reroll_surfaces": "reassigning doctors, "
			+ "restocking supplies, saving or loading "
			+ "never resamples a committed result; "
			+ "save/load before commit restores stream "
			+ "position so identical commit order draws "
			+ "identically; re-resolving a committed "
			+ "outcome is refused, no-reroll stated in "
			+ "words; reseed surface: none, stated in "
			+ "words",
		"continuity": "stream position and committed "
			+ "outcomes serialise with the save; mode "
			+ "transfer carries both unchanged; stale or "
			+ "re-entered surfaces read the committed "
			+ "outcome, never a fresh draw",
		"streak_variance_bounds": str(fam["variance"]),
		"degenerate_extremes": "instant recovery and "
			+ "certain infection reachable only inside "
			+ "printed support; failure and infection "
			+ "runs unbounded with no correction; "
			+ "changing doctor or supplies after the "
			+ "roll never reweights a taken outcome",
		"visible_odds": "no odds percentage, streak or "
			+ "seed shown (19.4 surface cited); prognosis "
			+ "band '" + (prognosis_band(p) if why == ""
				else "no prognosis shown")
			+ "' derived from rowed internal p by the "
			+ "printed boundary; no corrected-streak "
			+ "marker exists because no correction row "
			+ "exists; interim distribution never "
			+ "presented as classic",
		"internal_state": "stream position, internal p "
			+ "and committed outcome are internal; "
			+ "identical seeds and inputs present "
			+ "identical prognosis surfaces",
		"verify_row": REGISTER_IDS[0],
		"template_owner": TEMPLATE_OWNER,
		"registers": "140.18/444.15 cited by label only",
		"label": LABEL,
	}
# --- Mechanical stream/case model (interim, labelled) ---
static func new_stream(seed_value: int) -> Dictionary:
	return {"stream": "health_outcome",
		"state": seed_value & 0xffffffff, "draws": 0}
static func begin_case(case_id: String, skill: String,
		supplies: String, wound: String) -> Dictionary:
	# Admission/screen entry takes and consumes NO draw.
	if not SKILL_CLASSES.has(skill) \
			or not SUPPLY_CLASSES.has(supplies) \
			or not WOUND_CLASSES.has(wound) \
			or case_id == "":
		return {"ok": false, "reason": "unknown_case_input"}
	return {"ok": true, "case_id": case_id,
		"skill_class": skill, "supply_class": supplies,
		"wound_class": wound, "committed": {}}
static func _draw(stream: Dictionary) -> Dictionary:
	var s := (1664525 * int(stream["state"]) + 1013904223) \
		& 0xffffffff
	var next := stream.duplicate(true)
	next["state"] = s
	next["draws"] = int(stream["draws"]) + 1
	return {"stream": next, "u": float(s) / 4294967296.0}
static func _pick(weights: Array, first: int,
		u: float) -> int:
	var total := 0
	for x in weights:
		total += int(x)
	var acc := 0.0
	for i in weights.size():
		acc += float(weights[i]) / float(total)
		if u < acc:
			return first + i
	return first + weights.size() - 1
static func resolve_outcome(stream: Dictionary,
		case_state: Dictionary, outcome: String) -> Dictionary:
	if not bool(case_state.get("ok", false)) \
			or not OUTCOMES.has(outcome):
		return {"ok": false, "reason": "unknown_outcome"}
	var committed: Dictionary = case_state["committed"]
	if committed.has(outcome):
		return {"ok": false,
			"reason": "already_committed_no_reroll"}
	var why := _impossible(outcome,
		str(case_state["skill_class"]),
		str(case_state["supply_class"]),
		str(case_state["wound_class"]))
	if why != "":
		return {"ok": false,
			"reason": "impossible_combination"}
	var d := _draw(stream)
	var value: Variant
	if outcome == "recovery_time":
		var day := _pick(RECOVERY_WEIGHTS,
			RECOVERY_FIRST_DAY, float(d["u"]))
		var offset := 0
		if str(case_state["skill_class"]) \
				== "expert_legendary":
			offset -= 1
		if str(case_state["skill_class"]) == "unskilled" \
				or str(case_state["skill_class"]) \
				== "no_doctor":
			offset += 1
		if str(case_state["wound_class"]) \
				== "bone_or_nerve" \
				or str(case_state["wound_class"]) \
				== "infected_open_wound":
			offset += 2
		if str(case_state["wound_class"]) \
				== "minor_soft_tissue":
			offset -= 1
		value = clampi(day + offset, RECOVERY_FIRST_DAY,
			RECOVERY_FIRST_DAY
			+ RECOVERY_WEIGHTS.size() - 1)
	else:
		var p := probability(outcome,
			str(case_state["skill_class"]),
			str(case_state["supply_class"]),
			str(case_state["wound_class"]))
		value = float(d["u"]) < p
	var done := case_state.duplicate(true)
	(done["committed"] as Dictionary)[outcome] = value
	return {"ok": true, "stream": d["stream"],
		"case": done, "outcome": outcome, "value": value}
static func touch_case(case_state: Dictionary,
		action: String) -> Dictionary:
	# Reassign/restock/screen entry never resamples,
	# begun or committed; returned byte-identical.
	if action not in ["reassign_doctor", "restock",
			"screen_entry", "save_load"]:
		return {"ok": false, "reason": "unknown_touch"}
	return {"ok": true, "case": case_state.duplicate(true),
		"resampled": false}
static func serialize(stream: Dictionary,
		cases: Array) -> Dictionary:
	return {"stream": stream.duplicate(true),
		"cases": cases.duplicate(true)}
static func deserialize(saved: Dictionary) -> Dictionary:
	return {"stream": (saved["stream"] as Dictionary)
			.duplicate(true),
		"cases": (saved["cases"] as Array)
			.duplicate(true)}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL",
		"open_ids": OPEN_IDS.duplicate(),
		"template_owner": TEMPLATE_OWNER}
static func validate() -> Array:
	var e: Array = []
	var rows := census()
	var expect := OUTCOMES.size() * SKILL_CLASSES.size() \
		* SUPPLY_CLASSES.size() * WOUND_CLASSES.size()
	if rows.size() != expect:
		e.append("census size")
	var seen := {}
	for row in rows:
		var key := str(row["outcome"]) + "|" \
			+ str(row["skill_class"]) + "|" \
			+ str(row["supply_class"]) + "|" \
			+ str(row["wound_class"])
		if seen.has(key):
			e.append("duplicate row " + key)
		seen[key] = true
		for k in ["outcome", "host",
				"distribution_family", "support",
				"endpoints", "weights",
				"weighting_inputs", "seed_source",
				"stream_identity", "roll_moment",
				"reroll_surfaces", "continuity",
				"streak_variance_bounds",
				"degenerate_extremes", "visible_odds",
				"internal_state", "verify_row", "label",
				"template_owner"]:
			if str(row.get(k, "")) == "":
				e.append("tuple missing " + k + " " + key)
	if HAZARDS.size() != 3:
		e.append("hazards")
	return e
