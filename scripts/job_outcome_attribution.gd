class_name JobOutcomeAttribution
extends RefCounted

## Prompt 18.22 sole owner: job outcome
## attribution, worker, orderer, material,
## interruption and shared-work credit/blame.
## Host Prompt 18.21 is cited, never restated.
## Neighbours 18.15, 18.18 and 18.19 are cited
## only and not re-audited. Causality fields cite
## the Prompt 70.37 template (effect class,
## direct cause, indirect causes, environmental
## cause, intervening agents and chain-break
## rules, chain length and cutoff, counterfactual
## and multi-cause/shared-credit forms, explicit
## no-cause/unknown marking, credit, blame and
## liability recipients and split, attribution
## persistence, correction and decay, save, load,
## retire and mode-transfer survival). No rival
## vocabulary is minted. Subordinate registers
## 140.22 and 444.19 are cited by label only.
##
## Genuine evidence first (DF2014 wiki,
## older-version pages): the primary factors of
## item quality are the skill of the creator and
## the materials used, item quality depends on
## the skill and attributes of the crafter, and
## masterworks are capped at a 1 in 3 chance past
## a certain skill level. Raw materials have no
## quality levels except cloth, and blocks lack
## quality levels. Core quality is the quality
## of the craftsdwarfship of the item itself,
## while total quality is the highest of the
## item, its components and its decorations.
## Destroying a masterwork item may give the
## dwarf who made it an unhappy thought, as can
## theft of a masterwork, covering or mining
## through a masterwork engraving, while eating
## a masterwork meal does not, and dismantling
## a masterwork building made by an architect
## does not while destruction by cave-in or a
## building destroyer does. A designed building
## is built in 2 stages, first by the architect
## and then by a mason, carpenter or metalsmith,
## and its total quality is determined by the
## skill of the architect and the skill of the
## builder, 2 values added together; destroying
## a masterwork structure gives an unhappy
## thought to its designer and/or builder
## depending on whether the design or the
## construction is masterful. Most civilian
## skills give experience per use, with more for
## each new item with quality levels produced,
## and smoothing, fortification carving,
## engraving and mining give less. A job
## cancellation is announced with a stated
## reason, followed by a suspension notice for
## furniture placement and construction, hostile
## creatures spook dwarves into cancelling their
## jobs, and dismantling the wagon cancels a
## returning hauler job as misplaced while the
## item remains on the ground.
##
## PARTIAL: no staged genuine 0.47.05 record pins
## the full credit, blame and liability partition
## per outcome, the chain cutoff, shared-work
## splits, skill credit for part-done work, or
## attribution persistence and decay, so every
## row below is interim, project-chosen and
## non-classic behind the 1 open row
## VERIFY-42.24-18-22-causality, except the
## genuine creator-skill and material quality
## factors, masterwork maker thoughts, the
## architect and builder 2-value building
## quality, experience per use, and cancellation
## with a stated reason. Owner not yet wired
## into the live fortress loop. No FULL claim.

# Host and neighbours are cited by owner id only:
# preloading their shells drags in global class
# names an archive staging copy cannot resolve.
const PROMPT_OWNER := "18.22"
const HOST_OWNER := "18.21"
const TEMPLATE_OWNER := "70.37"
const NEIGHBOUR_OWNERS: Array[String] = [
	"18.15", "18.18", "18.19"]
const REGISTER_LABELS: Array[String] = [
	"140.22", "444.19"]
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-42.24-18-22-causality"
const VRF_IDS: Array[String] = [VRF_ID]
const CHAIN_CUTOFF := 3
const BLAME_DECAY_TICKS := 100000

const OUTCOMES: Array[String] = [
	"masterpiece", "ordinary_completion",
	"failed_construction", "cancelled_haul",
	"botched_task",
]
const CONTRIBUTORS: Array[String] = [
	"worker", "orderer", "material",
	"interruption", "environment",
]
const SHARED_SPLITS: Array[String] = [
	"solo", "resumed_second_worker",
	"shared_multi_worker", "designer_builder_pair",
]
const ROLES: Array[String] = [
	"worker", "orderer", "material",
	"interruption", "environment",
	"designer", "builder",
]
const CAUSE_MARKINGS: Array[String] = [
	"known", "explicit_no_cause", "unknown",
]

# Per outcome: credit rule, blame rule, liability
# rule, skill rule, persistence rule, genuine
# anchor.
const PROFILES := {
	"masterpiece": [
		"quality credit goes to the worker whose skill the row names; material contributes exactly its printed share and never takes or surrenders the whole credit; the orderer receives ordering credit only, never craftsmanship credit",
		"no blame: a masterpiece has no failure blame recipient, stated in words",
		"liability for later loss follows the maker record: destroying or stealing the masterwork gives its maker an unhappy thought, never the orderer or the last toucher",
		"skill credit follows the worker contribution actually made, at the full rowed share for the finishing worker and the printed fraction for any part-done worker",
		"maker attribution persists with the item and in records and legends; it does not decay",
		"quality primary factors are creator skill and materials, masterworks cap at a 1 in 3 chance past a certain skill level, and destroying a masterwork may give its maker an unhappy thought"],
	"ordinary_completion": [
		"quality and completion credit partition between the worker and the material share exactly as printed; the orderer receives ordering credit only where the row grants it",
		"no blame: an ordinary completion has no failure blame recipient, stated in words",
		"no liability recipient beyond the maker record for any quality component; stated in words where none is rowed",
		"skill credit follows the worker contribution actually made, including part-done work abandoned at interruption, exactly as rowed",
		"maker attribution persists with the product record; ordinary credit does not decay into no-cause",
		"item quality depends on the skill and attributes of the crafter, raw materials have no quality except cloth, and core quality is distinct from total quality across components and decorations"],
	"failed_construction": [
		"no completion credit: partial construction credit, if any, is the printed fraction only and never a finished building",
		"blame distinguishes design, material and execution causes: the designer, the material and the builder each take only the share their row states, never the whole failure by default",
		"liability follows the blamed share; a masterwork design or construction destroyed gives an unhappy thought to designer and/or builder by which part was masterful",
		"skill credit follows work actually done before failure, split designer and builder as rowed, never full completion experience for a failed build",
		"failure attribution persists with the site record and is corrected only by supersession; blame decays as rowed, the record itself does not vanish",
		"a designed building is built first by the architect then by a mason, carpenter or metalsmith, total quality comes from architect and builder skill as 2 added values, and construction cancelled for a creature occupying the site leaves it suspended"],
	"cancelled_haul": [
		"no completion credit: carrying part-way earns no delivery credit, stated in words",
		"cancellation is attributed to the cancelling cause, never to the hauler who was interrupted; the interrupted hauler takes no blame share",
		"liability rests with the cancelling cause where rowed; the item itself remains where it was left and no liability lands on the hauler for the cancellation",
		"no skill credit is rowed for the cancelled haul itself; part-done carrying does not mint delivery experience",
		"cancellation attribution persists with the job record as its stated reason; it never rewrites into hauler blame on reload",
		"a job cancellation is announced with a stated reason, hostile creatures spook dwarves into cancelling, and dismantling the wagon cancels a returning hauler job as misplaced while the item remains on the ground"],
	"botched_task": [
		"no quality credit for the botched result; any salvageable part keeps only its printed fraction",
		"blame partitions between worker, material and environment exactly as its row states; no single recipient takes the whole blame unless the row prints it",
		"liability follows the blamed shares and stops at the printed chain cutoff; an intervening agent breaks, shares or passes it only as rowed",
		"skill credit follows the contribution actually made before the botch, exactly as rowed, and is never counted twice across participants",
		"blame attribution persists, is corrected by supersession and decays as rowed; decayed blame never revives on save, load or mode transfer",
		"most civilian skills give experience per use with more for each new quality item, while smoothing, fortification carving, engraving and mining give less; exact botch partition is interim"],
}

# Per contributor: contribution form.
const CONTRIBUTOR_PROFILES := {
	"worker": "the worker contribution is the skill and labour actually applied by the named worker; only a rowed worker receives craftsmanship or execution shares",
	"orderer": "the orderer or designator contribution is ordering only: designating, queueing or mandating the work, never craftsmanship credit for another dwarf's work",
	"material": "the material contribution is exactly its printed share; raw materials carry no quality of their own except cloth, and material never silently takes or surrenders the whole credit or blame",
	"interruption": "the interruption contribution is the cancelling or breaking cause itself, named with its stated reason; it breaks or preserves the chain only as printed",
	"environment": "the environmental contribution is the site, weather, creature or terrain cause named in the row; it is a cause, not a dwarf recipient, unless liability is rowed to a named owner",
}

# Per shared split: split rule.
const SPLIT_PROFILES := {
	"solo": "1 worker takes the whole worker share; no second participant is credited or blamed",
	"resumed_second_worker": "work interrupted and resumed by a second worker splits the worker share by the fraction each actually did; the fractions sum to the whole worker share exactly once",
	"shared_multi_worker": "shared or multi-worker work splits by contribution fraction across every participant; the shares sum to 1 whole outcome, never a whole outcome counted for every participant",
	"designer_builder_pair": "design and execution are separate shares: the designer takes the design share and the builder the construction share, as 2 values, neither absorbing the other",
}

const HAZARDS := [
	{"hazard": "quality or failure credited to a non-rowed contributor",
		"ruling": "repaired",
		"rule": "only rowed roles receive shares, the orderer never receives craftsmanship credit, material never takes the whole share silently, and an unrowed recipient is refused rather than credited"},
	{"hazard": "shared work double-counted",
		"ruling": "repaired",
		"rule": "every split sums to exactly 1 whole outcome across participants; a split summing past 1 is refused as double-counted and skill credit is capped at the rowed total"},
	{"hazard": "cancellation blamed on the interrupted hauler",
		"ruling": "repaired",
		"rule": "a cancelled haul attributes cancellation to the cancelling cause with its stated reason; the interrupted hauler's blame share is 0 and any row blaming the hauler is refused"},
	{"hazard": "last-toucher credit, owner-blamed environmental harm and immortal attribution silently preserved",
		"ruling": "repaired",
		"rule": "credit follows contribution fractions, never the last toucher alone; environmental causes blame the environment share, not the owner by default; blame decays as rowed while maker credit persists, neither silently immortal nor silently dropped"},
]

var outcomes: Dictionary = {}


static func _impossible(outcome: String,
		split: String) -> bool:
	# A haul has no designer/builder pair: that
	# split cannot attribute a cancelled haul.
	return outcome == "cancelled_haul" \
			and split == "designer_builder_pair"


static func census() -> Dictionary:
	var impossible := 0
	for oc in OUTCOMES:
		for _c in CONTRIBUTORS:
			for sp in SHARED_SPLITS:
				if _impossible(oc, sp):
					impossible += 1
	return {
		"outcomes": OUTCOMES.size(),
		"contributors": CONTRIBUTORS.size(),
		"shared_splits": SHARED_SPLITS.size(),
		"rows": OUTCOMES.size() * CONTRIBUTORS.size() \
			* SHARED_SPLITS.size(),
		"impossible_rows": impossible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size(),
		"host_owner": HOST_OWNER,
		"template_owner": TEMPLATE_OWNER,
		"chain_cutoff": CHAIN_CUTOFF,
		"generic_form": false,
	}


static func row(outcome: String, contributor: String,
		split: String) -> Dictionary:
	if outcome not in OUTCOMES \
			or contributor not in CONTRIBUTORS \
			or split not in SHARED_SPLITS:
		return {}
	var p: Array = PROFILES[outcome]
	var impossible := _impossible(outcome, split)
	return {
		"outcome": outcome,
		"contributor": contributor,
		"shared_split": split,
		"verdict": "impossible" if impossible else "rowed",
		"effect_class": outcome + " outcome attributed under host Prompt 18.21, cited never restated",
		"direct_cause": ("impossible: a cancelled haul has no designer or builder, so no direct cause is rowed for this split") if impossible else str(CONTRIBUTOR_PROFILES[contributor]),
		"indirect_causes": "indirect, orderer, builder and handler causes are named per row and take only their printed shares; no indirect cause silently becomes the direct cause",
		"environmental_cause": "the environmental cause is named in words where present, or stated as no environmental cause where absent, never left silent",
		"intervening_agents": "an intervening agent is named where it enters the chain; unnamed intervening agents take no share",
		"chain_break_rules": "interruption breaks the chain for a cancelled haul and for a botched task at the breaking cause, preserves it across suspension and resumed work, and shares it across designer and builder, exactly as printed per outcome",
		"chain_length_cutoff": "chain length stops at the printed cutoff of " + str(CHAIN_CUTOFF) + " links; a longer chain is refused or truncated at an intervening break, never extended by reconstruction",
		"counterfactual_form": "the counterfactual names what would have happened without this contributor and which recipient would then take the share, rather than collapsing to the last toucher, the owner or nobody",
		"multi_cause_shared_credit_form": str(SPLIT_PROFILES[split]),
		"no_cause_unknown_marking": "explicit no-cause is marked in words as no cause and is distinct from unknown cause and from missing data; unknown never displays as no-cause or the reverse",
		"credit_recipients_split": str(p[0]),
		"blame_recipients_split": str(p[1]),
		"liability_recipients_split": str(p[2]),
		"worker_contribution": str(CONTRIBUTOR_PROFILES["worker"]),
		"orderer_contribution": str(CONTRIBUTOR_PROFILES["orderer"]),
		"material_environment_cause": str(CONTRIBUTOR_PROFILES["material"]) + "; " + str(CONTRIBUTOR_PROFILES["environment"]),
		"interruption_break": str(CONTRIBUTOR_PROFILES["interruption"]),
		"shared_credit_split": str(SPLIT_PROFILES[split]),
		"skill_record_persistence": str(p[3]),
		"attribution_persistence": str(p[4]),
		"correction": "attribution is corrected only by supersession: the corrected record names its predecessor, the predecessor stays readable as superseded, and no consumer reads the old split as current",
		"decay": "maker and quality credit does not decay; failure and cancellation blame decays after the rowed interval and decayed blame never revives, while the record itself persists",
		"save_load_retire_mode_fate": "attribution survives save, load, retire and mode transfer as of the saved moment, without extending a chain, reviving decayed blame or dropping a no-cause marking; identical causal shapes attribute identically in records, panels and legends",
		"genuine_anchor": str(p[5]),
		"host_cited": HOST_OWNER,
		"template_cited": TEMPLATE_OWNER,
		"neighbours_cited": NEIGHBOUR_OWNERS.duplicate(),
		"registers_cited": REGISTER_LABELS.duplicate(),
		"interim": true,
		"label": INTERIM_LABEL,
		"verify": VRF_IDS.duplicate(),
	}


static func hazard_rows() -> Array:
	var out: Array = []
	for h in HAZARDS:
		var r: Dictionary = (h as Dictionary).duplicate()
		r["interim"] = true
		r["label"] = INTERIM_LABEL
		r["verify"] = VRF_IDS.duplicate()
		out.append(r)
	return out


static func fixture_legs() -> Array:
	var legs: Array = []
	for oc in OUTCOMES:
		legs.append({
			"leg": oc + "_attribution_staged",
			"fixture_cited": "6.14",
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"outside_data_save": true,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"quality or failure is never credited to a non-rowed contributor",
				"shared work is never double-counted as a whole outcome per participant",
				"cancellation is never blamed on the interrupted hauler",
				"the orderer never receives craftsmanship credit",
				"material never silently takes or surrenders the whole credit",
				"a chain never exceeds its printed cutoff",
				"explicit no-cause never displays as unknown or missing data",
				"decayed blame never revives on reload and records, panels and legends never disagree",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if OUTCOMES.size() != 5 or CONTRIBUTORS.size() != 5 \
			or SHARED_SPLITS.size() != 4:
		errs.append("census size")
	var impossible := 0
	for oc in OUTCOMES:
		for c in CONTRIBUTORS:
			for sp in SHARED_SPLITS:
				var r := row(oc, c, sp)
				if r.is_empty():
					errs.append("missing row " + oc)
					continue
				if str(r["verdict"]) == "impossible":
					impossible += 1
				for field in ["effect_class",
						"direct_cause",
						"indirect_causes",
						"environmental_cause",
						"intervening_agents",
						"chain_break_rules",
						"chain_length_cutoff",
						"counterfactual_form",
						"multi_cause_shared_credit_form",
						"no_cause_unknown_marking",
						"credit_recipients_split",
						"blame_recipients_split",
						"liability_recipients_split",
						"worker_contribution",
						"orderer_contribution",
						"material_environment_cause",
						"interruption_break",
						"shared_credit_split",
						"skill_record_persistence",
						"attribution_persistence",
						"correction", "decay",
						"save_load_retire_mode_fate",
						"genuine_anchor"]:
					if str(r.get(field, "")).is_empty():
						errs.append("empty " + field)
				if not bool(r["interim"]):
					errs.append("unlabelled " + oc)
	if impossible != 5:
		errs.append("impossible count %d" % impossible)
	if str(row("cancelled_haul", "worker",
			"designer_builder_pair")["verdict"]) \
			!= "impossible" \
			or str(row("masterpiece", "worker",
			"solo")["verdict"]) != "rowed" \
			or str(row("failed_construction",
			"material",
			"designer_builder_pair")["verdict"]) \
			!= "rowed":
		errs.append("pinned rows")
	if not row("unknown", "worker", "solo").is_empty() \
			or not row("masterpiece", "unknown",
			"solo").is_empty() \
			or not row("masterpiece", "worker",
			"unknown").is_empty():
		errs.append("unknown row not empty")
	if hazard_rows().size() != 4:
		errs.append("hazards")
	return errs


# Engine: 1 attribution record per outcome, shares
# summing to exactly 1 whole outcome, chain capped
# at the printed cutoff, correction by supersession.
func _check_entries(outcome: String,
		entries: Array) -> Dictionary:
	var total := 0.0
	for e in entries:
		var role := str(e.get("role", ""))
		var share := float(e.get("share", 0.0))
		if role not in ROLES:
			return {"standing": "refused_non_rowed",
				"role": role}
		if share < 0.0 or share > 1.0:
			return {"standing": "refused_share_range",
				"role": role}
		if role == "orderer" \
				and str(e.get("kind", "ordering")) \
				== "craftsmanship":
			return {"standing":
				"refused_orderer_craftsmanship"}
		if outcome == "cancelled_haul" \
				and role == "worker" and share > 0.0:
			return {"standing":
				"refused_hauler_blame"}
		if outcome == "masterpiece" \
				and role == "material" \
				and share >= 1.0:
			return {"standing":
				"refused_material_whole_credit"}
		total += share
	if total > 1.001:
		return {"standing": "refused_double_count",
			"total": total}
	if total < 0.999:
		return {"standing": "refused_undercount",
			"total": total}
	return {"standing": "ok", "total": total}


func record_outcome(outcome_id: String, outcome: String,
		entries: Array, chain: Array = [],
		cause_marking: String = "known") -> Dictionary:
	if outcome not in OUTCOMES \
			or outcomes.has(outcome_id):
		return {"standing": "refused",
			"outcome": outcome_id}
	if cause_marking not in CAUSE_MARKINGS:
		return {"standing": "refused_missing_data",
			"outcome": outcome_id}
	if cause_marking == "explicit_no_cause" \
			and not entries.is_empty():
		return {"standing": "refused_no_cause_shares",
			"outcome": outcome_id}
	# Chain discipline: an intervening agent breaks
	# the chain, truncating what follows it; the
	# effective chain may not exceed the cutoff.
	var effective: Array = []
	var broke := false
	for link in chain:
		effective.append(link)
		if str(link).begins_with("intervening:"):
			broke = true
			break
	if effective.size() > CHAIN_CUTOFF:
		return {"standing": "refused_chain_cutoff",
			"outcome": outcome_id,
			"chain_length": effective.size()}
	if cause_marking == "known":
		var chk := _check_entries(outcome, entries)
		if str(chk["standing"]) != "ok":
			chk["outcome"] = outcome_id
			return chk
	var display := "attributed"
	if cause_marking == "explicit_no_cause":
		display = "no cause"
	elif cause_marking == "unknown":
		display = "cause unknown"
	outcomes[outcome_id] = {
		"id": outcome_id, "outcome": outcome,
		"entries": entries.duplicate(true),
		"chain": effective, "chain_broke": broke,
		"cause_marking": cause_marking,
		"display": display, "version": 1,
		"supersedes": "", "superseded_by": "",
		"skill_granted": {}, "skill_total": 0.0,
		"blame_decayed": false, "age_ticks": 0,
	}
	return {"standing": "attributed",
		"outcome": outcome_id, "display": display,
		"chain_length": effective.size(),
		"chain_broke": broke}


func read_attribution(outcome_id: String,
		consumer: String) -> Dictionary:
	if not outcomes.has(outcome_id) \
			or consumer not in ["records", "panels",
			"legends"]:
		return {}
	var o: Dictionary = outcomes[outcome_id]
	# Every consumer reads the 1 current record.
	return {
		"id": outcome_id, "consumer": consumer,
		"outcome": str(o["outcome"]),
		"entries": (o["entries"] as Array).duplicate(true),
		"display": str(o["display"]),
		"cause_marking": str(o["cause_marking"]),
		"version": int(o["version"]),
		"blame_decayed": bool(o["blame_decayed"]),
	}


func grant_skill(outcome_id: String, worker: String,
		fraction: float, base_xp: float) -> Dictionary:
	if not outcomes.has(outcome_id) \
			or fraction <= 0.0 or fraction > 1.0:
		return {"standing": "refused",
			"outcome": outcome_id}
	var o: Dictionary = outcomes[outcome_id]
	# Skill follows contribution actually made,
	# including part-done work abandoned at
	# interruption, capped at the rowed total so
	# shared work is never double-counted.
	if float(o["skill_total"]) + fraction > 1.001:
		return {"standing": "refused_double_count",
			"outcome": outcome_id,
			"skill_total": float(o["skill_total"])}
	var granted: Dictionary = o["skill_granted"]
	var xp := fraction * base_xp
	granted[worker] = float(granted.get(worker, 0.0)) + xp
	o["skill_total"] = float(o["skill_total"]) + fraction
	return {"standing": "skill_granted",
		"outcome": outcome_id, "worker": worker,
		"xp": xp, "skill_total": float(o["skill_total"])}


func correct_attribution(outcome_id: String,
		entries: Array) -> Dictionary:
	if not outcomes.has(outcome_id):
		return {"standing": "refused",
			"outcome": outcome_id}
	var o: Dictionary = outcomes[outcome_id]
	if str(o["cause_marking"]) != "known":
		return {"standing": "refused_not_known",
			"outcome": outcome_id}
	var chk := _check_entries(str(o["outcome"]), entries)
	if str(chk["standing"]) != "ok":
		chk["outcome"] = outcome_id
		return chk
	var old_version := int(o["version"])
	o["entries"] = entries.duplicate(true)
	o["version"] = old_version + 1
	o["supersedes"] = outcome_id + "-v" \
		+ str(old_version)
	return {"standing": "corrected",
		"outcome": outcome_id,
		"version": int(o["version"]),
		"supersedes": str(o["supersedes"])}


func age_attribution(outcome_id: String,
		ticks: int) -> Dictionary:
	if not outcomes.has(outcome_id):
		return {"standing": "refused",
			"outcome": outcome_id}
	var o: Dictionary = outcomes[outcome_id]
	o["age_ticks"] = int(o["age_ticks"]) + ticks
	# Blame decays as rowed; maker credit and the
	# record itself persist and never decay away.
	if int(o["age_ticks"]) >= BLAME_DECAY_TICKS \
			and str(o["outcome"]) in [
			"failed_construction", "cancelled_haul",
			"botched_task"]:
		o["blame_decayed"] = true
	return {"standing": "aged", "outcome": outcome_id,
		"age_ticks": int(o["age_ticks"]),
		"blame_decayed": bool(o["blame_decayed"])}


func save_state() -> Dictionary:
	return {"outcomes": outcomes.duplicate(true)}


func load_state(state: Dictionary) -> void:
	outcomes = (state.get("outcomes", {}) \
		as Dictionary).duplicate(true)
