class_name CombatAggregation
extends RefCounted
## Prompt 12.67 - Combat aggregation
## forms: squad strength rollups,
## wound composition and threat-total
## attribution. SOLE OWNER of the
## aggregation layer host 12.66
## leaves unruled; host cited,
## restated none. Template 70.41
## cited, never redefined.
## Registers 140.26/444.23 by
## label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :106 MEGABEAST_ARRIVAL BOX:P:R,
## :118 ADV_CREATURE_DEATH,
## :119 CITIZEN_DEATH,
## :120 PET_DEATH A_D:D_D:UCR_A,
## :134 EXHAUSTION A_D:UCR_A,
## :135 PAIN_KO A_D:UCR_A,
## :143 MARTIAL_TRANCE A_D:D_D;
## interface.txt :1117 D_MILITARY,
## :1119 D_MILITARY_CREATE_SQUAD,
## :1121 D_MILITARY_DISBAND_SQUAD,
## :1195 D_MILITARY_ADD_ARMOR,
## :2483 UNITVIEW_PRF_NEW_SQUAD,
## :2485 UNITVIEW_PRF_REMOVE_FROM_SQUAD;
## item_armor.txt ARMORLEVEL and
## COVERAGE per item (raw values,
## no composition rule). No squad
## strength sum average rollup or
## emergent figure, threat-total
## composition, wound severity
## composition, armour coverage
## composition or kill credit
## double-counting class evidenced
## in genuine init/raw text;
## member-set exclusions, shared
## member attribution, decomposition
## loss and display rounding
## unevidenced; no remembered
## classic aggregation baked.
## PARTIAL naming 70.41 and
## VERIFY-46.18-12-67-aggregation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-46.18-12-67-aggregation"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"megabeast_arrival_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"military_bind": true,
	"create_squad_bind": true,
	"disband_squad_bind": true,
	"add_armor_bind": true,
	"new_squad_bind": true,
	"remove_from_squad_bind": true,
	"armorlevel_coverage_raw": true,
	"squad_strength_form_evidenced": false,
	"threat_total_form_evidenced": false,
	"wound_composition_evidenced": false,
	"armour_composition_evidenced": false,
	"kill_credit_counting_evidenced": false,
	"shared_member_rule_evidenced": false,
	"decomposition_loss_evidenced": false,
	"display_rounding_evidenced": false,
	"aggregation_persistence_evidenced": false,
}
const SURFACES := ["squad_strength",
	"threat_totals", "wound_severity",
	"kill_credit", "armour_coverage"]
const FORMS := ["whole_part_relation",
	"sum", "average", "weighted_rollup",
	"maximum_minimum", "count",
	"emergent_total",
	"shared_member_attribution"]
const REACHABLE := {
	"squad_strength": ["whole_part_relation",
		"sum", "average", "weighted_rollup",
		"count", "emergent_total",
		"shared_member_attribution"],
	"threat_totals": ["whole_part_relation",
		"sum", "maximum_minimum", "count",
		"emergent_total",
		"shared_member_attribution"],
	"wound_severity": ["whole_part_relation",
		"weighted_rollup", "maximum_minimum",
		"emergent_total"],
	"kill_credit": ["whole_part_relation",
		"sum", "count",
		"shared_member_attribution"],
	"armour_coverage": ["whole_part_relation",
		"weighted_rollup", "maximum_minimum",
		"count"],
}
const HAZARDS := {
	"strength_sum_for_emergent": "repaired interim: squad strength prints sum average and emergent formation figure as three distinct interim figures with stated derivation interim, sum never presented where emergent is rowed interim; faithful candidate classic single unlabelled strength figure VERIFY-flagged",
	"mortal_wound_averaged": "repaired interim: wound severity is worst part plus weighted minor parts interim, a mortal part wound keeps whole severity at or above mortal interim, averaging refused interim; faithful candidate classic averaged severity VERIFY-flagged",
	"armour_coverage_hidden": "repaired interim: armour coverage composes per body part interim, uncovered parts named interim, no fictitious whole-body average unless denominator rowed interim; faithful candidate classic whole-body coverage figure VERIFY-flagged",
	"kill_credit_double_counted": "repaired interim: one kill credits member squad and fortress once each interim, summing squad credits deduplicates shared and assisted kills by kill identity interim; faithful candidate classic double-counted shared kill VERIFY-flagged",
}

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var reach: bool = REACHABLE[surface].has(form)
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": reach,
		"impossible": not reach,
		"whole_member_classes": _whole(surface, reach),
		"aggregation_form": _form(form, reach),
		"member_set_exclusions": _members(surface, reach),
		"shared_member_double_counting": _shared(surface, reach),
		"part_whole_attribution": _attribution(surface, reach),
		"emergent_divergence_derivation": _emergent(surface, reach),
		"decomposition_loss_recomposition": _decomp(surface, reach),
		"aggregate_display_rounding": _display(surface, reach),
		"persistence": "squad membership, wound composition and credit totals persist and survive save load retire mode transfer as of the saved moment interim, dead never recounted interim, composed state never re-derived from a displayed aggregate interim",
		"template": "70.41 cited, never redefined interim; host 12.66 cited; registers 140.26/444.23 by label",
		"label": LABEL, "verify": VERIFY}

static func _whole(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no whole or member class inherited interim"
	match surface:
		"squad_strength":
			return "whole squad interim, members combatants interim, identities combatant and squad interim, strength units interim"
		"threat_totals":
			return "whole threatened target interim, members threatening squads and creatures interim, threat units interim"
		"wound_severity":
			return "whole creature interim, members body part wounds interim, severity units interim"
		"kill_credit":
			return "wholes member squad and fortress interim, member one kill interim, credited actor identity interim"
		_:
			return "whole body interim, members armour layers per body part interim, coverage per part interim"

static func _form(form: String,
		reach: bool) -> String:
	if not reach:
		return "impossible combination printed interim: form does not apply to this surface interim, no fields inherited interim, sum never merged with average weighted rollup or emergent total interim"
	match form:
		"whole_part_relation":
			return "whole-part relation interim: member in one whole, shared across two wholes, and in no whole are three distinct rows interim, never merged interim"
		"sum":
			return "sum interim: member values added interim, distinct from average and emergent interim"
		"average":
			return "average interim: sum divided by rowed member count interim, denominator printed interim"
		"weighted_rollup":
			return "weighted rollup interim: rowed weights per member class interim, distinct from plain sum interim"
		"maximum_minimum":
			return "maximum minimum interim: worst or best member governs interim, other members named not averaged interim"
		"count":
			return "count interim: members counted once per identity interim"
		"emergent_total":
			return "emergent total interim: whole figure derived by stated rule interim, divergence from sum printed interim, never collapsed with sum interim"
		_:
			return "shared-member attribution interim: shared member attributed under rowed rule interim, distinct from double-counting and from dropping interim"

static func _members(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no member set inherited interim"
	match surface:
		"squad_strength":
			return "member set interim: present able members counted interim, wounded absent and non-combatant members excluded and named interim"
		"threat_totals":
			return "member set interim: squads and creatures threatening the one target interim, non-threatening excluded interim"
		"wound_severity":
			return "member set interim: every wounded body part interim, unwounded parts excluded interim"
		"kill_credit":
			return "member set interim: kills credited to the member interim, assisted kills shared by kill identity interim"
		_:
			return "member set interim: armour layers per body part interim, uncovered parts retained as uncovered interim, never excluded to flatter coverage interim"

static func _shared(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no shared-member rule inherited interim"
	match surface:
		"squad_strength":
			return "shared member interim: combatant attached to several squads counted in each squad strength interim, fortress rollup deduplicates by combatant identity interim, owning squad is the first by stable squad identity interim"
		"threat_totals":
			return "shared member interim: one combatant in two threatening squads counted once in the threat total interim, deduplicated by identity interim"
		"kill_credit":
			return "shared member interim: shared or assisted kill counted once per kill identity in squad-sum and fortress totals interim, never double-counted interim"
		_:
			return "no shared members interim stated in words: parts belong to one whole interim"

static func _attribution(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no attribution inherited interim"
	return "part-whole attribution interim: joining adds the member interim, leaving incapacitation and death remove the member from live totals interim, transfer moves attribution at the transfer moment interim, historical credit retained interim"

static func _emergent(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no emergent derivation inherited interim"
	match surface:
		"squad_strength":
			return "emergent divergence interim: formation figure equals sum plus one tenth of sum rounded down when at least three able members interim, divergence printed interim, below three emergent collapses to sum interim"
		"threat_totals":
			return "emergent divergence interim: coordinated threat equals deduplicated sum interim, no emergent divergence interim stated in words"
		"wound_severity":
			return "emergent divergence interim: whole severity equals worst part plus one tenth of the remaining parts interim, divergence from worst part printed interim"
		_:
			return "no emergent divergence interim stated in words: total is its rowed form interim"

static func _decomp(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no decomposition inherited interim"
	match surface:
		"wound_severity":
			return "decomposition interim: severity decomposes back to part wounds with attribution preserved interim, weighted minor contribution loss named interim, recomposition from parts exact interim"
		"armour_coverage":
			return "decomposition interim: coverage decomposes to layers per part exactly interim, no decomposition loss interim stated in words"
		_:
			return "decomposition interim: total decomposes to member identities and values exactly interim, recomposition identical interim, no decomposition loss interim stated in words"

static func _display(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no display inherited interim"
	match surface:
		"squad_strength":
			return "display interim: sum average and emergent each labelled by form interim, average rounds down interim, aggregate equals member truth or prints divergence interim, unrowed totals show no invented figure interim"
		"armour_coverage":
			return "display interim: coverage shown per body part interim, uncovered parts named interim, any fraction prints its denominator interim, no whole-body average interim"
		"kill_credit":
			return "display interim: member squad and fortress credits shown separately interim, shared kill shown once interim"
		_:
			return "display interim: aggregate equals member truth interim, no display rounding interim stated in words, unrowed totals show no invented figure interim"

static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		reach += REACHABLE[s].size()
	return {"rows": SURFACES.size() \
			* FORMS.size(),
		"reachable": reach,
		"impossible": SURFACES.size() \
			* FORMS.size() - reach,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: compose, decompose,
## recompose; shared and no-whole
## members; mortal part; uncovered
## part; shared kill deduplication.
static func squad_strength(
		members: Array) -> Dictionary:
	var total := 0
	for m in members:
		if int(m) < 0:
			return {"ok": false, "label": LABEL,
				"verify": VERIFY}
		total += int(m)
	var n := members.size()
	var emergent := total
	if n >= 3:
		emergent = total + total / 10
	return {"ok": true, "count": n,
		"sum": total,
		"average": total / n if n > 0 else 0,
		"emergent": emergent,
		"divergence": emergent - total,
		"label": LABEL, "verify": VERIFY}

static func threat_total(
		entries: Array) -> Dictionary:
	# entries: [identity, value] pairs;
	# shared identity counted once.
	var seen := {}
	var total := 0
	var maximum := 0
	for e in entries:
		if seen.has(e[0]):
			continue
		seen[e[0]] = true
		total += int(e[1])
		maximum = maxi(maximum, int(e[1]))
	return {"ok": true, "count": seen.size(),
		"sum": total, "maximum": maximum,
		"emergent": total, "divergence": 0,
		"label": LABEL, "verify": VERIFY}

static func wound_severity(
		parts: Array) -> Dictionary:
	var worst := 0
	var rest := 0
	for p in parts:
		if int(p) < 0:
			return {"ok": false, "label": LABEL,
				"verify": VERIFY}
		if int(p) > worst:
			rest += worst
			worst = int(p)
		else:
			rest += int(p)
	return {"ok": true, "worst_part": worst,
		"severity": worst + rest / 10,
		"mortal": worst >= 100,
		"label": LABEL, "verify": VERIFY}

static func kill_credit_total(
		kill_ids: Array) -> Dictionary:
	var seen := {}
	for k in kill_ids:
		seen[k] = true
	return {"ok": true,
		"fortress_total": seen.size(),
		"raw_rows": kill_ids.size(),
		"double_counted": kill_ids.size() \
			- seen.size(),
		"label": LABEL, "verify": VERIFY}

static func armour_coverage(
		parts: Dictionary) -> Dictionary:
	var uncovered: Array = []
	var covered := 0
	for part in parts:
		if parts[part]:
			covered += 1
		else:
			uncovered.append(part)
	uncovered.sort()
	return {"ok": true,
		"covered_parts": covered,
		"denominator": parts.size(),
		"uncovered": uncovered,
		"whole_body_average": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
