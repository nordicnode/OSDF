class_name MoodOnsetDistribution
extends RefCounted
## Prompt 12.59 - Strange-mood onset
## distribution: waiting time,
## candidate weighting and streak
## bounds. SOLE OWNER of the
## randomness/distribution/seed layer
## Prompt 12.26 leaves unruled; host
## 12.26 cited, restated none of it.
## Template 70.30 and notation 1.3
## cited, never redefined; mood
## preemption 12.45 and exit cleanup
## 12.48 cited neighbours, never
## re-ruled. Registers 140.18/444.15
## cited by label only.
## Genuine evidence first:
## announcements.txt:98
## [STRANGE_MOOD:A_D:D_D:P:R],
## :99 [MADE_ARTIFACT:A_D:D_D:BOX:P:R],
## :100 [NAMED_ARTIFACT:A_D:D_D:BOX:P:R],
## :104 [MOOD_BUILDING_CLAIMED:A_D:D_D:P:R],
## :105 [ARTIFACT_BEGUN:A_D:D_D:P:R]
## pin labels/flags only;
## creature_standard.txt:16
## [STRANGE_MOODS] on DWARF is the
## only vanilla candidate token in
## raws/objects; d_init.txt:42
## [ARTIFACTS:YES]. Waiting-time
## family, grain, weighting inputs,
## minimum gap, streak bounds,
## pending state and save/load reroll
## unevidenced; no remembered odds
## baked.
## PARTIAL VERIFY-38.20-mood-onset-distribution.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-38.20-mood-onset-distribution"
const GENUINE := {
	"strange_mood_token": true,
	"made_artifact_token": true,
	"named_artifact_token": true,
	"mood_building_claimed_token": true,
	"artifact_begun_token": true,
	"strange_moods_raw_token_dwarf_only": true,
	"artifacts_toggle": true,
	"waiting_time_family_evidenced": false,
	"candidate_weighting_evidenced": false,
	"minimum_gap_evidenced": false,
	"streak_bounds_evidenced": false,
	"pity_timer_evidenced": false,
	"pending_mood_state_evidenced": false,
	"save_load_reroll_evidenced": false,
	"odds_disclosure_evidenced": false,
}
const ROUTES := ["no_eligible_candidate",
	"single_eligible_candidate",
	"multiple_eligible_candidates"]
const CANDIDATES := ["strange_moods_creature",
	"non_strange_moods_creature",
	"modded_strange_moods_creature"]
const ABSENT_CANDIDATES := [
	"non_strange_moods_creature",
	"modded_strange_moods_creature"]
const WAITING := "interim waiting-time family geometric memoryless, grain 1 day, per-day onset probability 1/28 project-chosen, support [1 day, unbounded) endpoints explicit, minimum gap none beyond grain, no pity-timer term and no drought correction interim; elapsed drought never changes next-day probability interim"
const WEIGHTING := "interim candidate weighting uniform over eligible [STRANGE_MOODS] candidates at selection moment interim; skill not an input, recent mood history not an input, population enters only through eligible count, eligibility read at selection moment so later training injury or expulsion cannot reweight a made selection interim; simultaneous eligibility changes resolve eligibility-then-selection order interim, never processing order"
const STREAKS := "interim streak bounds: back-to-back moods permitted unbounded subject to grain, drought length permitted unbounded, repeated selection of one candidate permitted unbounded, no pity or drought correction term interim; one observed streak neither proves nor refutes the row interim"
const PENDING := "interim pending-mood or pre-selected-candidate state no-evidence/impossible: none asserted interim, no save/load hold-or-reroll rule asserted for it interim; save load and mode transfer follow printed stream fate citing 20.30 interim, reload never rerolls a held pending mood because none is held interim"
const SEED := "interim seed source simulation stream, stream identity mood_onset interim, roll moments interval check then candidate selection interim, reroll surfaces excluded in words interim; seed or stream differences never change presented odds or disclosures interim"
const FEEDBACK := "interim feedback surface: nothing shown about mood likelihood eligibility or timing before onset interim; no odds pity state or pending candidate disclosed interim; no surface presents interim form as classic or implies a guarantee interim"
const HAZARDS := {
	"intervals_or_selection_contrary_to_rows": "repaired interim: waiting intervals and candidate selection follow printed geometric uniform rows; faithful candidate contrary classic distribution VERIFY-flagged",
	"unstated_pity_or_drought_correction": "repaired interim: no hidden pity or drought term, memoryless form printed; faithful candidate hidden classic correction VERIFY-flagged",
	"reload_rerolls_pending_mood": "repaired interim: no pending state held, reload rerolls nothing; faithful candidate classic pending reroll VERIFY-flagged",
}

static func row(route: String,
		candidate: String) -> Dictionary:
	if not ROUTES.has(route) \
			or not CANDIDATES.has(candidate):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var absent := ABSENT_CANDIDATES.has(candidate)
	var outcome := "mood onset selects one eligible candidate interim"
	var support := "[1 day, unbounded) interim"
	if route == "no_eligible_candidate":
		outcome = "no onset interim: population with no eligible candidate prints no mood, no candidate selected, no waiting interval running interim"
		support = "none interim, onset impossible until an eligible candidate exists"
	elif route == "single_eligible_candidate":
		outcome = "mood onset selects the sole eligible candidate interim, weighting degenerate uniform interim"
	if absent:
		outcome = "impossible interim: candidate class absent in vanilla 0.47.05, absence printed, row not omitted, no distribution inherited; modded raw adding [STRANGE_MOODS] would need its own row interim"
		support = "none interim, class absent"
	return {"ok": true,
		"key": route + "_" + candidate,
		"route": route,
		"candidate": candidate,
		"impossible": absent,
		"outcome": outcome,
		"host": "12.26 cited, restated none of it interim",
		"family": WAITING,
		"support": support,
		"endpoints": "lower endpoint 1 day included, upper unbounded stated in words interim" if not absent and route != "no_eligible_candidate" else "none interim, stated in words",
		"weights": WEIGHTING,
		"seed_source": SEED,
		"stream_identity": SEED,
		"roll_and_reroll_moments": PENDING,
		"continuity": PENDING,
		"streak_bounds": STREAKS,
		"visible_internal_boundary": FEEDBACK,
		"template": "70.30 cited, never redefined interim; notation 1.3 cited interim; host 12.26 cited, restated none of it; 12.45/12.48 cited neighbours; registers 140.18/444.15 by label",
		"label": LABEL, "verify": VERIFY}

static func census() -> Dictionary:
	var impossible := 0
	for r in ROUTES:
		for c in CANDIDATES:
			if ABSENT_CANDIDATES.has(c):
				impossible += 1
	return {"rows": ROUTES.size() \
			* CANDIDATES.size(),
		"impossible": impossible,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func resolve(route: String,
		candidate: String,
		eligible_count: int) -> Dictionary:
	var r := row(route, candidate)
	if not r["ok"] or eligible_count < 0:
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var onset_possible: bool = not r["impossible"] \
		and eligible_count > 0
	var weight := 0.0
	if onset_possible:
		weight = 1.0 / float(eligible_count)
	return {"ok": true, "key": r["key"],
		"impossible": r["impossible"],
		"onset_possible": onset_possible,
		"candidate_weight": weight,
		"memoryless": true,
		"pity_correction": false,
		"pending_state_held": false,
		"reload_rerolls": false,
		"odds_disclosed": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
