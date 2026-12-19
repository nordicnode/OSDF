extends RefCounted
## Prompt 19.41 sole owner: kitchen yield/quality/spoilage
## distribution, support and reroll boundary. Host 19.21 owns
## transformation inheritance and is cited, never restated;
## 19.36 owns yield measurement/rounding, 19.24 seed
## provenance, 20.15 commitment timing, all cited only.
## Randomness rows use the single template owned by Prompt
## 70.30 (outcome and host, distribution family, support,
## endpoints and weights in Prompt 1.3 notation, seed source
## and stream identity, roll moment and reroll/reseed
## surfaces, save/load and mode-transfer continuity, streak
## and variance bounds and degenerate extremes, player-visible
## odds and seed surface versus internal state, VERIFY ID and
## interim label), cited never redefined; registers
## 140.18/444.15 cited by label only. Built before 70.30
## lands: labelled interim, PARTIAL naming 70.30 and
## VERIFY-38.01-kitchen-distribution; every distribution row
## candidate interim project-chosen non-classic while open.
##
## Exact-DF evidence first (genuine 0.47.05 raws,
## reaction_other.txt): every kitchen reaction product prints
## PRODUCT:100 (BREW_DRINK_FROM_PLANT 100:5 drink + 100:1
## seeds, PROCESS_PLANT_TO_BAG, PRESS_*, RENDER_FAT), so
## reaction yield and seed byproduct are degenerate (certain),
## not a spread; cooking is hardcoded with no raw pin, so its
## yield row stays interim. No odds, range or seed surface
## exists on the kitchen screen (ref47, 19.1), so none is
## invented. Quality weighting by skill is unpinned by any
## raw/interface text: the weighted table below is interim
## only and must never be presented as classic.
const REGISTER_IDS := ["VERIFY-38.01-kitchen-distribution"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.30"
const LABEL := "candidate interim project-chosen non-classic"
const OUTCOMES := ["yield_count", "quality_tier", "spoilage",
	"seed_byproduct"]
const TRANSFORMS := ["cook", "brew", "mill", "press", "render"]
const SKILL_BANDS := ["unskilled", "competent", "expert",
	"legendary"]
const INGREDIENT_CLASSES := ["fresh", "ordinary", "rotten"]
const BATCH_SIZES := ["single", "small", "large"]
# Quality tiers 0..5 (base, -, +, *, exceptional, masterwork
# marks are 19.21/look-surface owned, cited not restated).
# Interim weights per skill band, normalised by their sum
# (Prompt 1.3 weighted-table notation); higher skill shifts
# weight upward, ingredient class and batch size do not
# reweight quality in this interim ruling.
const QUALITY_WEIGHTS := {
	"unskilled": [70, 20, 7, 2, 1, 0],
	"competent": [45, 30, 15, 6, 3, 1],
	"expert": [20, 30, 28, 13, 6, 3],
	"legendary": [5, 15, 30, 27, 15, 8],
}
const QUALITY_TRANSFORMS := ["cook", "brew"]
const SEED_TRANSFORMS := ["brew", "mill"]
const HAZARDS := [
	"yield or quality outside the printed support: repaired "
		+ "(degenerate yield, bounded quality table, gate "
		+ "asserts support over pinned-seed twins)",
	"quality rerolled by cancel and reissue with no row "
		+ "permitting it: repaired (no draw is taken or "
		+ "consumed before completion; cancel/reissue before "
		+ "the roll moment resamples nothing, and a committed "
		+ "outcome can never be redrawn)",
	"distribution family chosen silently by the builder: "
		+ "repaired (every family printed in Prompt 1.3 "
		+ "notation with support, endpoints and weights, "
		+ "labelled interim while the VERIFY row is open)",
]
static func _impossible(outcome: String, transform: String,
		ingredient: String) -> String:
	if ingredient == "rotten":
		return ("rotten ingredient refused upstream, never "
			+ "transformed (19.21 cited)")
	if outcome == "quality_tier" \
			and not QUALITY_TRANSFORMS.has(transform):
		return "no quality tier on this transformation output"
	if outcome == "seed_byproduct" \
			and not SEED_TRANSFORMS.has(transform):
		return "no seed byproduct from this transformation"
	return ""
static func _family(outcome: String, transform: String,
		skill: String) -> Dictionary:
	match outcome:
		"yield_count":
			return {"family": "Degenerate(x=base_yield) "
					+ "[Prompt 1.3 point-mass notation]",
				"support": "[base_yield, base_yield]",
				"endpoints": "both endpoints inclusive; "
					+ "zero yield excluded, unbounded "
					+ "excluded, stated in words",
				"weights": "weight 1 on base_yield, "
					+ "normalised total 1; base from 19.36 "
					+ "conversion, PRODUCT:100 raw pin for "
					+ "reactions, cook interim",
				"variance": "variance 0; streak bound: "
					+ "every job identical, no run possible"}
		"quality_tier":
			var w: Array = QUALITY_WEIGHTS[skill]
			var total := 0
			var mean := 0.0
			for i in w.size():
				total += int(w[i])
				mean += float(i * int(w[i]))
			mean /= float(total)
			var varr := 0.0
			for i in w.size():
				varr += float(w[i]) * pow(float(i) - mean, 2.0)
			varr /= float(total)
			return {"family": "WeightedTable(tier, weights) "
					+ "[Prompt 1.3 notation], one draw "
					+ "per job for the whole batch",
				"support": "[0, 5] integer tiers",
				"endpoints": "both endpoints inclusive; "
					+ "tier 5 weight 0 at unskilled is "
					+ "unreachable there, never silently "
					+ "reachable; unbounded excluded",
				"weights": "weights " + str(w) + " normalised "
					+ "by sum " + str(total) + "; zero-weight "
					+ "entries never drawn",
				"variance": "mean " + str(snappedf(mean, 0.001))
					+ ", variance " + str(snappedf(varr, 0.001))
					+ "; top-tier streak of n has probability "
					+ "p^n with p from this row, unbounded run "
					+ "inside support but never guaranteed"}
		"spoilage":
			return {"family": "Degenerate(x=0) [Prompt 1.3 "
					+ "point-mass notation] at completion",
				"support": "[0, 0] spoiled units at completion",
				"endpoints": "both endpoints inclusive; "
					+ "spoiled output excluded at completion, "
					+ "later rot is another owner, cited",
				"weights": "weight 1 on 0, normalised total 1",
				"variance": "variance 0; no spoilage streak "
					+ "at completion is possible"}
		"seed_byproduct":
			return {"family": "Degenerate(x=seed_per_unit) "
					+ "[Prompt 1.3 point-mass notation]",
				"support": "[seed_per_unit, seed_per_unit] "
					+ "per consumed input unit (19.24 cited)",
				"endpoints": "both endpoints inclusive; "
					+ "unbounded excluded, stated in words",
				"weights": "weight 1, normalised total 1; "
					+ "PRODUCT:100 raw pin",
				"variance": "variance 0; every job identical"}
	return {}
static func census() -> Array:
	var rows: Array = []
	for outcome in OUTCOMES:
		for transform in TRANSFORMS:
			for skill in SKILL_BANDS:
				for ingredient in INGREDIENT_CLASSES:
					for batch in BATCH_SIZES:
						rows.append(tuple_for(outcome,
							transform, skill, ingredient,
							batch))
	return rows
static func tuple_for(outcome: String, transform: String,
		skill: String, ingredient: String,
		batch: String) -> Dictionary:
	if not OUTCOMES.has(outcome) \
			or not TRANSFORMS.has(transform) \
			or not SKILL_BANDS.has(skill) \
			or not INGREDIENT_CLASSES.has(ingredient) \
			or not BATCH_SIZES.has(batch):
		return {}
	var why := _impossible(outcome, transform, ingredient)
	var fam := _family(outcome, transform, skill)
	if why != "":
		fam = {"family": "impossible combination: " + why,
			"support": "empty support, stated in words",
			"endpoints": "no endpoints; outcome unreachable",
			"weights": "no weights; never drawn",
			"variance": "no variance; no streak possible"}
	return {
		"outcome": outcome, "host": "19.21 cited, restated none",
		"transform": transform, "skill_band": skill,
		"ingredient_class": ingredient, "batch_size": batch,
		"impossible": why != "",
		"distribution_family": str(fam["family"]),
		"support": str(fam["support"]),
		"endpoints": str(fam["endpoints"]),
		"weights": str(fam["weights"]),
		"weighting_inputs": "skill band shifts quality weight "
			+ "upward with skill; ingredient class fresh vs "
			+ "ordinary does not reweight, rotten refused; "
			+ "batch size scales degenerate yield linearly "
			+ "(19.36) and does not reweight quality; inputs "
			+ "read at the roll moment only",
		"seed_source": "fortress simulation stream, pinned "
			+ "seed in fixture; never player-visible",
		"stream_identity": "kitchen_quality stream, one draw "
			+ "per completed cook/brew job; degenerate "
			+ "outcomes consume no draw",
		"roll_moment": "job completion commit (20.15 cited); "
			+ "never at job creation, claim or ingredient "
			+ "selection",
		"reroll_surfaces": "cancel before completion: no draw "
			+ "taken or consumed, reissue resamples nothing; "
			+ "cancel after completion: impossible, outcome "
			+ "committed, no-reroll stated in words; split "
			+ "batch before completion: each sub-job draws "
			+ "once at its own completion in stream order; "
			+ "save/load before completion restores stream "
			+ "position so identical completion order draws "
			+ "identically; save/load after completion "
			+ "preserves the committed outcome; reseed "
			+ "surface: none, stated in words",
		"continuity": "stream position and committed outcomes "
			+ "serialise with the save; mode transfer carries "
			+ "both unchanged; stale or re-entered surfaces "
			+ "read the committed outcome, never a fresh draw",
		"streak_variance_bounds": str(fam["variance"]),
		"degenerate_extremes": "zero yield excluded by "
			+ "support; unbounded quality run inside support "
			+ "only as p^n, never through an unrowed path; "
			+ "swapping worker or ingredients after the roll "
			+ "never reweights a taken outcome",
		"visible_odds": "no odds, range or seed shown before "
			+ "committing ingredients (ref47 surface); "
			+ "outcome visible only as produced items and "
			+ "their quality marks; reissued job is "
			+ "indistinguishable from fresh because no draw "
			+ "was taken; interim distribution never "
			+ "presented as classic",
		"internal_state": "stream position and committed "
			+ "outcome are internal; identical seeds and "
			+ "inputs present identical odds surfaces",
		"verify_row": REGISTER_IDS[0],
		"template_owner": TEMPLATE_OWNER,
		"registers": "140.18/444.15 cited by label only",
		"label": LABEL,
	}
# --- Mechanical stream/job model (interim, labelled) ---
static func new_stream(seed_value: int) -> Dictionary:
	return {"stream": "kitchen_quality",
		"state": seed_value & 0xffffffff, "draws": 0}
static func begin_job(job_id: String, transform: String,
		skill: String, ingredient: String,
		batch_units: int) -> Dictionary:
	# Creation/claim takes and consumes NO draw.
	if not TRANSFORMS.has(transform) \
			or not SKILL_BANDS.has(skill) \
			or not INGREDIENT_CLASSES.has(ingredient) \
			or batch_units <= 0 or job_id == "":
		return {"ok": false, "reason": "unknown_job_input"}
	if ingredient == "rotten":
		return {"ok": false, "reason": "rotten_refused"}
	return {"ok": true, "job_id": job_id,
		"transform": transform, "skill_band": skill,
		"ingredient_class": ingredient,
		"batch_units": batch_units, "stage": "begun",
		"outcome": {}}
static func _draw(stream: Dictionary) -> Dictionary:
	var s := (1664525 * int(stream["state"]) + 1013904223) \
		& 0xffffffff
	var next := stream.duplicate(true)
	next["state"] = s
	next["draws"] = int(stream["draws"]) + 1
	return {"stream": next, "u": float(s) / 4294967296.0}
static func quality_for_u(skill: String, u: float) -> int:
	var w: Array = QUALITY_WEIGHTS[skill]
	var total := 0
	for x in w:
		total += int(x)
	var acc := 0.0
	for i in w.size():
		acc += float(w[i]) / float(total)
		if u < acc:
			return i
	return w.size() - 1
static func complete_job(stream: Dictionary,
		job: Dictionary) -> Dictionary:
	if not bool(job.get("ok", false)) \
			or str(job.get("stage", "")) != "begun":
		return {"ok": false,
			"reason": "not_a_begun_job_no_redraw"}
	var done := job.duplicate(true)
	done["stage"] = "completed"
	var next_stream := stream.duplicate(true)
	var quality := -1
	if QUALITY_TRANSFORMS.has(str(job["transform"])):
		var d := _draw(stream)
		next_stream = d["stream"]
		quality = quality_for_u(str(job["skill_band"]),
			float(d["u"]))
	done["outcome"] = {"quality_tier": quality,
		"spoilage_units": 0,
		"yield_rule": "degenerate base_yield (19.36 cited)",
		"seed_rule": "degenerate seed_per_unit (19.24 cited)"
			if SEED_TRANSFORMS.has(str(job["transform"]))
			else "no seed byproduct"}
	return {"ok": true, "stream": next_stream, "job": done}
static func cancel_job(stream: Dictionary,
		job: Dictionary) -> Dictionary:
	# Before completion: stream untouched, nothing to reroll.
	# After completion: refused, committed outcome stands.
	if str(job.get("stage", "")) == "completed":
		return {"ok": false, "reason": "committed_no_reroll",
			"stream": stream.duplicate(true),
			"job": job.duplicate(true)}
	if str(job.get("stage", "")) != "begun":
		return {"ok": false, "reason": "not_a_begun_job"}
	var gone := job.duplicate(true)
	gone["stage"] = "cancelled"
	return {"ok": true, "stream": stream.duplicate(true),
		"job": gone}
static func split_job(job: Dictionary,
		parts: Array) -> Dictionary:
	if str(job.get("stage", "")) != "begun" or parts.is_empty():
		return {"ok": false, "reason": "split_only_begun_job"}
	var sum := 0
	for p in parts:
		if int(p) <= 0:
			return {"ok": false, "reason": "empty_part"}
		sum += int(p)
	if sum != int(job["batch_units"]):
		return {"ok": false, "reason": "parts_must_sum_to_batch"}
	var subs: Array = []
	for i in parts.size():
		subs.append(begin_job(str(job["job_id"]) + "/" + str(i),
			str(job["transform"]), str(job["skill_band"]),
			str(job["ingredient_class"]), int(parts[i])))
	return {"ok": true, "sub_jobs": subs}
static func serialize(stream: Dictionary,
		jobs: Array) -> Dictionary:
	return {"stream": stream.duplicate(true),
		"jobs": jobs.duplicate(true)}
static func deserialize(saved: Dictionary) -> Dictionary:
	# Save/load restores stream position and committed
	# outcomes exactly; nothing is redrawn on load.
	return {"stream": (saved["stream"] as Dictionary)
			.duplicate(true),
		"jobs": (saved["jobs"] as Array).duplicate(true)}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL",
		"open_ids": OPEN_IDS.duplicate(),
		"template_owner": TEMPLATE_OWNER}
static func validate() -> Array:
	var e: Array = []
	var rows := census()
	var expect := OUTCOMES.size() * TRANSFORMS.size() \
		* SKILL_BANDS.size() * INGREDIENT_CLASSES.size() \
		* BATCH_SIZES.size()
	if rows.size() != expect:
		e.append("census size")
	var seen := {}
	for row in rows:
		var key := str(row["outcome"]) + "|" \
			+ str(row["transform"]) + "|" \
			+ str(row["skill_band"]) + "|" \
			+ str(row["ingredient_class"]) + "|" \
			+ str(row["batch_size"])
		if seen.has(key):
			e.append("duplicate row " + key)
		seen[key] = true
		for k in ["outcome", "host", "distribution_family",
				"support", "endpoints", "weights",
				"weighting_inputs", "seed_source",
				"stream_identity", "roll_moment",
				"reroll_surfaces", "continuity",
				"streak_variance_bounds",
				"degenerate_extremes", "visible_odds",
				"internal_state", "verify_row", "label",
				"template_owner"]:
			if str(row.get(k, "")) == "":
				e.append("tuple missing " + k + " " + key)
	for skill in SKILL_BANDS:
		var w: Array = QUALITY_WEIGHTS[skill]
		if w.size() != 6:
			e.append("weights size " + skill)
	if HAZARDS.size() != 3:
		e.append("hazards")
	return e
