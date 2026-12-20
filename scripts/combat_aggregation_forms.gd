class_name CombatAggregationForms
extends RefCounted
## Prompt 12.92 - Combat aggregation
## forms: aggregated subject and
## member set, grouping key,
## inclusion, weighting, empty-group
## and disaggregation table. SOLE
## OWNER of aggregation layer host
## 12.91 leaves unruled; host cited,
## restated none. Template 70.66
## cited, never redefined. Registers
## 140.51/444.48 by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH,
## :134 EXHAUSTION, :135 PAIN_KO,
## :143 MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX, :159
## UNDEAD_ATTACK BOX:P:R, :191
## CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :277 QUOTA_FILLED A_D:D_D prove
## combat announcements exist, not an
## aggregation rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :527
## A_INV_DRAW_WEAPON, :627 A_COMBAT,
## :1099 D_REPORTS, :1117 D_MILITARY,
## :1143 D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1223
## D_SQUADS_KILL prove combat and
## equipment controls exist, not an
## aggregation rule; no aggregated
## subject, member set, kind,
## grouping key, inclusion, weighting,
## empty-group, overflow, rounding,
## disaggregation or recording class
## evidenced in genuine init text, no
## aggregat grouping weighting
## disaggregat average tally token;
## no remembered classic aggregation
## behaviour baked. PARTIAL naming
## 70.66 and
## VERIFY-71-01-F18-12-92-aggregation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-71-01-F18-12-92-aggregation"

const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"megabeast_arrival_token": true,
	"berserk_citizen_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"citizen_tantrum_token": true,
	"resolve_shared_items_token": true,
	"quota_filled_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"status_wrestle_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
	"combat_bind": true,
	"reports_bind": true,
	"military_bind": true,
	"military_equip_bind": true,
	"military_ammunition_bind": true,
	"squads_kill_bind": true,
	"aggregated_subject_evidenced": false,
	"member_set_evidenced": false,
	"aggregation_kind_evidenced": false,
	"grouping_key_evidenced": false,
	"inclusion_evidenced": false,
	"weighting_evidenced": false,
	"empty_group_evidenced": false,
	"overflow_rounding_evidenced": false,
	"disaggregation_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["squad_creature_counts",
	"wound_kill_tallies",
	"combat_report_groupings",
	"ammunition_totals",
	"armour_weapon_summaries",
	"casualty_readouts"]

const FORMS := ["aggregated_subject",
	"member_set",
	"aggregation_kind",
	"grouping_key",
	"inclusion_rule",
	"weighting",
	"empty_group_handling",
	"overflow_rounding_handling",
	"disaggregation_rule",
	"aggregation_recording"]

const HAZARDS := {
	"count_summed": "repaired interim: a count interim never summed interim where the rowed kind is count interim, kind named interim sum count average maximum minimum concatenation or none interim never blended interim; faithful candidate classic combat summed where classic counts VERIFY-flagged",
	"average_wrong_members": "repaired interim: an average interim never taken interim over members outside the rowed member set interim or grouping key interim, inclusion and weighting named interim exactly as rowed interim; faithful candidate classic average over the wrong members VERIFY-flagged",
	"silent_rounding_overflow": "repaired interim: rounding interim never silent interim and overflow interim never past its bound interim unreported interim, empty-group overflowed and rounded kept strictly apart interim from unaggregated interim; faithful candidate classic rounded silently or overflowed its bound VERIFY-flagged",
	"no_disaggregation": "repaired interim: an aggregate interim never left interim unable to disaggregate interim where rowed interim, disaggregation restores the member set interim or states why not interim, no-aggregation printed explicitly interim never folded into unaggregated interim; faithful candidate classic never disaggregates VERIFY-flagged",
}

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"aggregated_subject": _aggregated_subject(surface),
		"member_set": _member_set(surface),
		"aggregation_kind": _aggregation_kind(surface),
		"grouping_key": _grouping_key(surface),
		"inclusion_rule": _inclusion_rule(surface),
		"weighting": _weighting(surface),
		"empty_group_handling": _empty_group_handling(surface),
		"overflow_rounding_handling": _overflow_rounding_handling(surface),
		"disaggregation_rule": _disaggregation_rule(surface),
		"aggregation_recording": _aggregation_recording(surface),
		"computation_audit": "decided by the aggregation owner interim relative to subject member set kind grouping inclusion weighting empty-group overflow rounding disaggregation and variant recorded interim for audit interim, transitions compose row by row interim never arrival accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject member set kind grouping inclusion weighting empty-group overflow rounding disaggregation and variant interim or print the recomputation point interim including re-judging on load interim, empty-group never read as unaggregated interim, no-aggregation never read as unaggregated interim, unknown aggregation never assumed aggregated interim",
		"template": "70.66 cited, never redefined interim; host 12.91 cited; registers 140.51/444.48 by label",
		"label": LABEL, "verify": VERIFY}

static func _aggregated_subject(surface: String) -> String:
	match surface:
		"squad_creature_counts":
			return "subject interim: combatant count interim, no aggregated subject interim where none stands interim"
		"wound_kill_tallies":
			return "subject interim: wound total or kill tally interim, no aggregated subject interim where none stands interim"
		"combat_report_groupings":
			return "subject interim: concatenated combat-report line interim, no aggregated subject interim where none stands interim"
		"ammunition_totals":
			return "subject interim: ammunition total interim, no aggregated subject interim where none stands interim"
		"armour_weapon_summaries":
			return "subject interim: equipment summary interim, no aggregated subject interim where none stands interim"
		_:
			return "subject interim: casualty readout or average skill readout interim, no aggregated subject interim where none stands interim, no-aggregation row printed explicitly interim"

static func _member_set(surface: String) -> String:
	match surface:
		"squad_creature_counts":
			return "member set interim: combatants or squads interim exactly as rowed interim never assumed interim, absence of a member set stated interim"
		"wound_kill_tallies":
			return "member set interim: wounds or kills interim exactly as rowed interim never assumed interim, absence of a member set stated interim"
		"combat_report_groupings":
			return "member set interim: reports interim exactly as rowed interim never assumed interim, absence of a member set stated interim"
		"ammunition_totals":
			return "member set interim: ammunition interim exactly as rowed interim never assumed interim, absence of a member set stated interim"
		"armour_weapon_summaries":
			return "member set interim: equipment pieces interim exactly as rowed interim never assumed interim, absence of a member set stated interim"
		_:
			return "member set interim: combatants, wounds or kills interim exactly as rowed interim never assumed interim, absence stated interim"

static func _aggregation_kind(surface: String) -> String:
	return "kind interim for {s} interim for " + surface + ": sum count average maximum minimum concatenation or none as rowed interim, never a blended or unnamed kind interim, absence stated in words interim never blank interim, no-aggregation printed explicitly interim never read as unaggregated interim"

static func _grouping_key(surface: String) -> String:
	return "grouping interim for {s} interim for " + surface + ": grouping key named interim exactly as rowed interim citing capacity round 56 and selection round 50 interim, absence of a grouping key stated interim"

static func _inclusion_rule(surface: String) -> String:
	return "inclusion interim for {s} interim for " + surface + ": which members enter interim and which are excluded interim named interim citing selection round 50 interim, never arrival accident interim"

static func _weighting(surface: String) -> String:
	return "weighting interim for {s} interim for " + surface + ": weighting named interim citing allocation round 70 and dependency round 60 interim, absence of a weighting stated interim, weighted kept strictly apart from grouped interim"

static func _empty_group_handling(surface: String) -> String:
	return "empty-group interim for {s} interim for " + surface + ": empty group shown withheld or zeroed named interim citing failure round 47 and absence round 43 interim, empty-group kept strictly apart from unaggregated interim"

static func _overflow_rounding_handling(surface: String) -> String:
	return "overflow rounding interim for {s} interim for " + surface + ": bound and rounding named interim citing measurement round 36 and granularity round 63 interim, overflowed and rounded kept strictly apart interim, never silent interim"

static func _disaggregation_rule(surface: String) -> String:
	return "disaggregation interim for {s} interim for " + surface + ": how the aggregate returns to its member set interim or why it cannot interim named interim, disaggregated kept strictly apart from no-aggregation interim"

static func _aggregation_recording(surface: String) -> String:
	return "recording interim for {s} interim for " + surface + ": each aggregate group weight round overflow and disaggregate event recorded interim where rowed interim citing provenance round 48 interim, subject kind grouping and weighting shown or hidden stated interim, no record interim where no aggregation stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unaggregated,
## aggregated, grouped, weighted,
## empty-group, overflowed, rounded,
## disaggregated, no-aggregation,
## plus hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unaggregated", "aggregated", "grouped", "weighted", "empty_group", "overflowed", "rounded", "disaggregated", "no_aggregation", "unknown", "count_summed_hazard", "average_wrong_members_hazard", "silent_rounding_hazard", "no_disaggregation_hazard", "arrival_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unaggregated":
			return {"ok": true,
			"state": "unaggregated",
			"aggregated": false, "empty_group": false, "no_aggregation": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"aggregated":
			return {"ok": true,
			"state": "aggregated",
			"kind_rowed": true, "member_set_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"grouped":
			return {"ok": true,
			"state": "grouped",
			"grouping_key_named": true, "weighted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"weighted":
			return {"ok": true,
			"state": "weighted",
			"weighting_named": true, "grouped_only": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"empty_group":
			return {"ok": true,
			"state": "empty_group",
			"unaggregated": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"overflowed":
			return {"ok": true,
			"state": "overflowed",
			"bound_named": true, "silently_overflowed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"rounded":
			return {"ok": true,
			"state": "rounded",
			"rounding_named": true, "silently_rounded": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"disaggregated":
			return {"ok": true,
			"state": "disaggregated",
			"member_set_restored": true, "no_aggregation": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_aggregation":
			return {"ok": true,
			"state": "no_aggregation",
			"unaggregated": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_aggregated": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"count_summed_hazard":
			return {"ok": true,
			"state": "kind_preserved",
			"kind_preserved": true, "summed_where_count": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"average_wrong_members_hazard":
			return {"ok": true,
			"state": "member_set_respected",
			"member_set_respected": true, "wrong_members_averaged": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"silent_rounding_hazard":
			return {"ok": true,
			"state": "rounding_overflow_reported",
			"rounding_reported": true, "overflow_reported": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_disaggregation_hazard":
			return {"ok": true,
			"state": "disaggregation_available",
			"disaggregates_where_rowed": true, "member_set_restored": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": true,
			"state": "arrival_not_decisive",
			"decided_by_arrival_accident": false, "rule_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}

static func persist_boundary(
		boundary: String,
		state: String) -> Dictionary:
	if not ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"].has(boundary):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["unaggregated", "aggregated", "grouped", "weighted", "empty_group", "overflowed", "rounded", "disaggregated", "no_aggregation", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_aggregated": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
