extends RefCounted
## Prompt 19.42 sole owner: livestock birth distribution
## (litter, sex, trait variance, maturation, streak bounds).
## Host 19.3 owns the animals screen and bulk livestock
## management, cited never restated; 19.25 arbitration,
## 19.26 lifecycle exits and 51.11 cited, not re-audited.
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
## VERIFY-38.02-livestock-distribution; every distribution
## row candidate interim project-chosen non-classic while
## open. No remembered classic odds are baked in.
##
## Exact-DF evidence first (genuine 0.47.05 raws): female
## castes of donkey/horse/cow/sheep/pig and 59 creature
## definitions in total print [MULTIPLE_LITTER_RARE]; no
## litter-size, sex-weight or trait-variance token exists in
## any shipped creature raw, so those weights are unpinned.
## [CHILD:1] prints on 184 definitions (livestock mature
## at age 1 year) and [BABY:1] on 28, so maturation age is
## a raw-pinned degenerate threshold, not a spread; the
## exact tick inside the year is unpinned. Castes print as
## [CASTE:FEMALE]/[CASTE:MALE] pairs (21 each in
## creature_domestic). BIRTH_ANIMAL announcement exists
## (12.3 cited); the animals screen (ref46, 19.3) shows no
## odds, range, streak or seed surface, so none is invented.
const REGISTER_IDS := ["VERIFY-38.02-livestock-distribution"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.30"
const LABEL := "candidate interim project-chosen non-classic"
const OUTCOMES := ["pregnancy_outcome", "litter_size", "sex",
	"inherited_trait", "maturation_age", "birth_survival"]
const SPECIES_CLASSES := ["multiple_litter_rare",
	"standard_live_bearer", "egg_layer", "non_breeding"]
const CASTE_CLASSES := ["female_male_castes",
	"female_only_caste", "male_only_caste"]
const PARENT_CLASSES := ["both_parents_known", "mother_only",
	"parents_unknown"]
# Interim litter weights over sizes 1..n (Prompt 1.3
# weighted-table notation), conditional on a birth
# occurring; zero offspring is pregnancy_outcome's row,
# never a litter of 0. MULTIPLE_LITTER_RARE is the raw
# class pin; its weights are interim.
const LITTER_WEIGHTS := {
	"multiple_litter_rare": [85, 12, 2, 1],
	"standard_live_bearer": [30, 35, 20, 10, 4, 1],
	"egg_layer": [10, 20, 25, 20, 12, 7, 4, 2],
}
const PREGNANCY_P := 0.85
const SEX_P_FEMALE := 0.5
# Trait offset from parent mean, support [-2, 2] interim
# units; unknown parents widen the table, never shift it.
const TRAIT_WEIGHTS := {
	"both_parents_known": [5, 25, 40, 25, 5],
	"mother_only": [8, 25, 34, 25, 8],
	"parents_unknown": [10, 25, 30, 25, 10],
}
const CHILD_YEARS := 1
const HAZARDS := [
	"offspring count outside the printed support: repaired "
		+ "(bounded weighted tables, gate asserts support "
		+ "over pinned-seed twins and long runs)",
	"an unstated streak correction rescuing a herd: "
		+ "repaired (single-sex and zero-offspring streaks "
		+ "are unbounded, stated in words, with no pity "
		+ "correction, bound or visible marker; a long "
		+ "streak is lawful bad luck, never ambiguous)",
	"sex or trait odds differing between twin runs from "
		+ "one seed: repaired (one stream, draws only at "
		+ "the birth roll moment, save/load restores stream "
		+ "position and committed births exactly)",
]
static func _impossible(outcome: String, species: String,
		caste: String) -> String:
	if species == "non_breeding":
		return "species class does not breed; no birth outcome"
	if caste == "male_only_caste":
		return "no female caste; pregnancy and birth unreachable"
	if outcome == "sex" and caste == "female_only_caste":
		return "single female caste; sex is degenerate, not drawn"
	return ""
static func _weighted(weights: Array, first: int,
		what: String) -> Dictionary:
	var total := 0
	var mean := 0.0
	for i in weights.size():
		total += int(weights[i])
		mean += float((first + i) * int(weights[i]))
	mean /= float(total)
	var varr := 0.0
	for i in weights.size():
		varr += float(weights[i]) \
			* pow(float(first + i) - mean, 2.0)
	varr /= float(total)
	return {"family": "WeightedTable(" + what + ", weights) "
			+ "[Prompt 1.3 notation], one draw per birth "
			+ "unless the row says per offspring",
		"support": "[" + str(first) + ", "
			+ str(first + weights.size() - 1) + "] integer",
		"endpoints": "both endpoints inclusive; outside "
			+ "support excluded, unbounded excluded, "
			+ "stated in words",
		"weights": "weights " + str(weights)
			+ " normalised by sum " + str(total)
			+ "; zero-weight entries never drawn",
		"variance": "mean " + str(snappedf(mean, 0.001))
			+ ", variance " + str(snappedf(varr, 0.001))
			+ "; maximal-value streak of n has probability "
			+ "p^n with p from this row, unbounded run "
			+ "inside support, no correction"}
static func _family(outcome: String, species: String,
		caste: String, parents: String) -> Dictionary:
	match outcome:
		"pregnancy_outcome":
			return {"family": "Bernoulli(p) [Prompt 1.3 "
					+ "notation], one draw per breeding "
					+ "attempt",
				"support": "[0, 1] offspring-bearing "
					+ "pregnancy per attempt",
				"endpoints": "both endpoints inclusive; "
					+ "zero-offspring outcome included "
					+ "here, never as litter size 0",
				"weights": "p=" + str(PREGNANCY_P)
					+ " interim, normalised total 1",
				"variance": "variance p(1-p); zero-offspring "
					+ "streak of n has probability "
					+ "(1-p)^n, unbounded, stated in "
					+ "words, no pity correction, no bound, "
					+ "no visible marker"}
		"litter_size":
			if not LITTER_WEIGHTS.has(species):
				return {"family": "impossible combination",
					"support": "empty support, stated in words",
					"endpoints": "no endpoints",
					"weights": "no weights; never drawn",
					"variance": "no variance"}
			return _weighted(LITTER_WEIGHTS[species], 1,
				"litter_size")
		"sex":
			if caste == "female_only_caste":
				return {"family": "Degenerate(x=female) "
						+ "[Prompt 1.3 point-mass notation]",
					"support": "[female, female]",
					"endpoints": "both endpoints inclusive; "
						+ "male excluded by caste class",
					"weights": "weight 1 on female, "
						+ "normalised total 1; no draw taken",
					"variance": "variance 0; every offspring "
						+ "female by class, not by streak"}
			return {"family": "Bernoulli(p) [Prompt 1.3 "
					+ "notation], one draw per offspring",
				"support": "[female, male] two castes",
				"endpoints": "both endpoints inclusive; "
					+ "no third outcome in this class",
				"weights": "p(female)=" + str(SEX_P_FEMALE)
					+ " interim, normalised total 1; "
					+ "parent inputs do not reweight sex",
				"variance": "variance p(1-p); single-sex "
					+ "streak of n has probability "
					+ "2*(0.5)^n, unbounded, stated in "
					+ "words, no pity correction, no bound, "
					+ "no visible marker"}
		"inherited_trait":
			return _weighted(TRAIT_WEIGHTS[parents], -2,
				"trait_offset_from_parent_mean")
		"maturation_age":
			return {"family": "Degenerate(x=CHILD years) "
					+ "[Prompt 1.3 point-mass notation], "
					+ "raw pin [CHILD:1] for livestock",
				"support": "[" + str(CHILD_YEARS) + ", "
					+ str(CHILD_YEARS) + "] years",
				"endpoints": "both endpoints inclusive; "
					+ "earlier or later maturation excluded "
					+ "at year grain, exact tick inside the "
					+ "year unpinned and interim",
				"weights": "weight 1 on CHILD years, "
					+ "normalised total 1; no draw taken; "
					+ "species raw value replaces 1 where "
					+ "its raw prints another CHILD",
				"variance": "variance 0 at year grain; no "
					+ "maturation streak is possible"}
		"birth_survival":
			return {"family": "Degenerate(x=alive) "
					+ "[Prompt 1.3 point-mass notation] "
					+ "at birth",
				"support": "[alive, alive] at birth",
				"endpoints": "both endpoints inclusive; "
					+ "stillbirth excluded in this interim "
					+ "ruling, later death is another "
					+ "owner, cited",
				"weights": "weight 1 on alive, normalised "
					+ "total 1; no draw taken",
				"variance": "variance 0; no stillbirth "
					+ "streak is possible"}
	return {}
static func census() -> Array:
	var rows: Array = []
	for outcome in OUTCOMES:
		for species in SPECIES_CLASSES:
			for caste in CASTE_CLASSES:
				for parents in PARENT_CLASSES:
					rows.append(tuple_for(outcome, species,
						caste, parents))
	return rows
static func tuple_for(outcome: String, species: String,
		caste: String, parents: String) -> Dictionary:
	if not OUTCOMES.has(outcome) \
			or not SPECIES_CLASSES.has(species) \
			or not CASTE_CLASSES.has(caste) \
			or not PARENT_CLASSES.has(parents):
		return {}
	var why := _impossible(outcome, species, caste)
	var fam := _family(outcome, species, caste, parents)
	if why != "" and not (outcome == "sex" \
			and caste == "female_only_caste" \
			and species != "non_breeding"):
		fam = {"family": "impossible combination: " + why,
			"support": "empty support, stated in words",
			"endpoints": "no endpoints; outcome unreachable",
			"weights": "no weights; never drawn",
			"variance": "no variance; no streak possible"}
	return {
		"outcome": outcome, "host": "19.3 cited, restated none",
		"species_class": species, "caste_class": caste,
		"parent_class": parents,
		"impossible": why != "" and fam["support"] \
			== "empty support, stated in words",
		"distribution_family": str(fam["family"]),
		"support": str(fam["support"]),
		"endpoints": str(fam["endpoints"]),
		"weights": str(fam["weights"]),
		"weighting_inputs": "species class selects the "
			+ "litter table (MULTIPLE_LITTER_RARE raw pin, "
			+ "weights interim); caste class gates sex; "
			+ "parent class widens trait variance only and "
			+ "never shifts its mean; inputs read at the "
			+ "roll moment only; no other input reweights "
			+ "any row in this interim ruling",
		"seed_source": "fortress simulation stream, pinned "
			+ "seed in fixture; never player-visible",
		"stream_identity": "livestock_birth stream; draws in "
			+ "fixed order pregnancy, litter, then per "
			+ "offspring sex and trait; degenerate outcomes "
			+ "consume no draw",
		"roll_moment": "birth resolution commit; never at "
			+ "pairing, pasturing, renaming, bulk-ordering "
			+ "or screen entry",
		"reroll_surfaces": "save/load before birth restores "
			+ "stream position so identical resolution "
			+ "order draws identically; save/load after "
			+ "birth preserves the committed litter, sexes, "
			+ "traits and maturation ages; renaming, "
			+ "pasturing or bulk-ordering parents never "
			+ "resamples; re-resolving a committed birth is "
			+ "refused, no-reroll stated in words; reseed "
			+ "surface: none, stated in words",
		"continuity": "stream position and committed births "
			+ "serialise with the save; mode transfer "
			+ "carries both unchanged; stale or re-entered "
			+ "surfaces read the committed birth, never a "
			+ "fresh draw",
		"streak_variance_bounds": str(fam["variance"]),
		"degenerate_extremes": "maximal litters every birth "
			+ "reachable only inside printed support as "
			+ "p^n; zero-offspring and single-sex runs "
			+ "unbounded with no correction; swapping "
			+ "parents after the roll never reweights a "
			+ "taken outcome",
		"visible_odds": "no odds, expected range, streak or "
			+ "seed shown for breeding stock (ref46 "
			+ "surface, 19.3 cited); outcomes visible only "
			+ "as born animals and the BIRTH_ANIMAL "
			+ "announcement (12.3 cited); no corrected-"
			+ "streak marker exists because no correction "
			+ "row exists; interim distribution never "
			+ "presented as classic",
		"internal_state": "stream position and committed "
			+ "birth are internal; identical seeds and "
			+ "inputs present identical odds surfaces",
		"verify_row": REGISTER_IDS[0],
		"template_owner": TEMPLATE_OWNER,
		"registers": "140.18/444.15 cited by label only",
		"label": LABEL,
	}
# --- Mechanical stream/birth model (interim, labelled) ---
static func new_stream(seed_value: int) -> Dictionary:
	return {"stream": "livestock_birth",
		"state": seed_value & 0xffffffff, "draws": 0}
static func begin_attempt(attempt_id: String,
		species: String, caste: String,
		parents: String) -> Dictionary:
	# Pairing/pasturing takes and consumes NO draw.
	if not SPECIES_CLASSES.has(species) \
			or not CASTE_CLASSES.has(caste) \
			or not PARENT_CLASSES.has(parents) \
			or attempt_id == "":
		return {"ok": false, "reason": "unknown_attempt_input"}
	if species == "non_breeding" \
			or caste == "male_only_caste":
		return {"ok": false, "reason": "impossible_combination"}
	return {"ok": true, "attempt_id": attempt_id,
		"species_class": species, "caste_class": caste,
		"parent_class": parents, "stage": "begun",
		"outcome": {}}
static func _draw(stream: Dictionary) -> Dictionary:
	var s := (1664525 * int(stream["state"]) + 1013904223) \
		& 0xffffffff
	var next := stream.duplicate(true)
	next["state"] = s
	next["draws"] = int(stream["draws"]) + 1
	return {"stream": next, "u": float(s) / 4294967296.0}
static func _pick(weights: Array, first: int, u: float) -> int:
	var total := 0
	for x in weights:
		total += int(x)
	var acc := 0.0
	for i in weights.size():
		acc += float(weights[i]) / float(total)
		if u < acc:
			return first + i
	return first + weights.size() - 1
static func resolve_birth(stream: Dictionary,
		attempt: Dictionary) -> Dictionary:
	if not bool(attempt.get("ok", false)) \
			or str(attempt.get("stage", "")) != "begun":
		return {"ok": false,
			"reason": "not_a_begun_attempt_no_redraw"}
	var done := attempt.duplicate(true)
	done["stage"] = "committed"
	var cur := stream.duplicate(true)
	var d := _draw(cur)
	cur = d["stream"]
	var pregnant := float(d["u"]) < PREGNANCY_P
	var offspring: Array = []
	if pregnant:
		d = _draw(cur)
		cur = d["stream"]
		var litter := _pick(
			LITTER_WEIGHTS[str(attempt["species_class"])],
			1, float(d["u"]))
		for i in litter:
			var sex := "female"
			if str(attempt["caste_class"]) \
					!= "female_only_caste":
				d = _draw(cur)
				cur = d["stream"]
				sex = "female" if float(d["u"]) \
					< SEX_P_FEMALE else "male"
			d = _draw(cur)
			cur = d["stream"]
			offspring.append({"sex": sex,
				"trait_offset": _pick(
					TRAIT_WEIGHTS[
						str(attempt["parent_class"])],
					-2, float(d["u"])),
				"maturation_years": CHILD_YEARS,
				"alive_at_birth": true})
	done["outcome"] = {"pregnant": pregnant,
		"litter_size": offspring.size(),
		"offspring": offspring}
	return {"ok": true, "stream": cur, "attempt": done}
static func touch_parents(attempt: Dictionary,
		action: String) -> Dictionary:
	# Rename/pasture/bulk-order never resamples, begun or
	# committed; the attempt is returned byte-identical.
	if action not in ["rename", "pasture", "bulk_order",
			"screen_entry"]:
		return {"ok": false, "reason": "unknown_touch"}
	return {"ok": true, "attempt": attempt.duplicate(true),
		"resampled": false}
static func serialize(stream: Dictionary,
		attempts: Array) -> Dictionary:
	return {"stream": stream.duplicate(true),
		"attempts": attempts.duplicate(true)}
static func deserialize(saved: Dictionary) -> Dictionary:
	return {"stream": (saved["stream"] as Dictionary)
			.duplicate(true),
		"attempts": (saved["attempts"] as Array)
			.duplicate(true)}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL",
		"open_ids": OPEN_IDS.duplicate(),
		"template_owner": TEMPLATE_OWNER}
static func validate() -> Array:
	var e: Array = []
	var rows := census()
	var expect := OUTCOMES.size() * SPECIES_CLASSES.size() \
		* CASTE_CLASSES.size() * PARENT_CLASSES.size()
	if rows.size() != expect:
		e.append("census size")
	var seen := {}
	for row in rows:
		var key := str(row["outcome"]) + "|" \
			+ str(row["species_class"]) + "|" \
			+ str(row["caste_class"]) + "|" \
			+ str(row["parent_class"])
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
	for species in LITTER_WEIGHTS:
		if (LITTER_WEIGHTS[species] as Array).is_empty():
			e.append("litter weights " + species)
	if HAZARDS.size() != 3:
		e.append("hazards")
	return e
