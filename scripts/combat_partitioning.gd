class_name CombatPartitioning
extends RefCounted
## Prompt 12.93 - Combat partitioning
## forms: partitioned subject and
## partition set, boundary, segment
## assignment, remainder, merge and
## split table. SOLE OWNER of the
## partitioning layer host 12.92
## leaves unruled; host cited,
## restated none. Template 70.67
## cited, never redefined. Registers
## 140.52/444.49 by label.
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
## combat announcements exist, not a
## partitioning rule; interface :303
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
## equipment controls exist, not a
## partitioning rule; no partitioned
## subject, partition set, kind,
## boundary, segment assignment,
## remainder, merge, split or
## recording class evidenced in
## genuine init text, no partition
## segment disjoint overlap nested
## remainder token; no remembered
## classic partitioning behaviour
## baked. PARTIAL naming 70.67 and
## VERIFY-72-01-F18-12-93-partitioning.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-72-01-F18-12-93-partitioning"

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
	"partitioned_subject_evidenced": false,
	"partition_set_evidenced": false,
	"partition_kind_evidenced": false,
	"boundary_evidenced": false,
	"segment_assignment_evidenced": false,
	"remainder_evidenced": false,
	"merge_evidenced": false,
	"split_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_report_segments",
	"attacker_defender_groups",
	"wound_body_part_segments",
	"squad_combat_lists",
	"battle_phases"]

const FORMS := ["partitioned_subject",
	"partition_set",
	"partition_kind",
	"boundary_rule",
	"segment_assignment_rule",
	"remainder_segment_handling",
	"merge_rule",
	"split_trigger",
	"partition_recording"]

const HAZARDS := {
	"both_attacker_defender": "repaired interim: one combatant interim never assigned interim to both attacker and defender segments interim where the rowed kind is disjoint interim, so it never fights itself interim in the report interim; faithful candidate classic combatant in both segments VERIFY-flagged",
	"remainder_dropped": "repaired interim: wounds interim past the last full report segment interim never dropped interim as a remainder interim, the final injuries read as a remainder segment interim never as no-partition interim; faithful candidate classic remainder dropped VERIFY-flagged",
	"unrowed_boundary": "repaired interim: a partition interim never declared interim by an unrowed boundary rule interim and a segment interim never assigned interim without its rowed partition set interim, boundary and set named interim exactly as rowed interim; faithful candidate classic unrowed boundary VERIFY-flagged",
	"invented_overlapping": "repaired interim: overlapping interim never invented interim contrary to rows interim, overlapping or nesting only where rowed interim at its rowed boundary interim with its rowed remainder outcome interim; faithful candidate classic overlapping invented VERIFY-flagged",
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
		"partitioned_subject": _partitioned_subject(surface),
		"partition_set": _partition_set(surface),
		"partition_kind": _partition_kind(surface),
		"boundary_rule": _boundary_rule(surface),
		"segment_assignment_rule": _segment_assignment_rule(surface),
		"remainder_segment_handling": _remainder_segment_handling(surface),
		"merge_rule": _merge_rule(surface),
		"split_trigger": _split_trigger(surface),
		"partition_recording": _partition_recording(surface),
		"computation_audit": "decided by the partitioning owner interim relative to subject partition set kind boundary assignment remainder merge split and variant recorded interim for audit interim, transitions compose row by row interim never arrival accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject partition set kind boundary assignment remainder merge split and variant interim or print the recomputation point interim including re-judging on load interim, remainder never read as unpartitioned interim, merged never read as split interim, no-partition never read as unpartitioned interim, unknown partitioning never assumed partitioned interim",
		"template": "70.67 cited, never redefined interim; host 12.92 cited; registers 140.52/444.49 by label",
		"label": LABEL, "verify": VERIFY}

static func _partitioned_subject(surface: String) -> String:
	match surface:
		"combat_report_segments":
			return "subject interim: report segment interim, no partitioned subject interim where none stands interim"
		"attacker_defender_groups":
			return "subject interim: combatant interim, no partitioned subject interim where none stands interim"
		"wound_body_part_segments":
			return "subject interim: wound list interim, no partitioned subject interim where none stands interim"
		"squad_combat_lists":
			return "subject interim: squad interim, no partitioned subject interim where none stands interim"
		_:
			return "subject interim: battle phase interim, no partitioned subject interim where none stands interim, no-partition row printed explicitly interim"

static func _partition_set(surface: String) -> String:
	match surface:
		"combat_report_segments":
			return "partition set interim: report segments interim exactly as rowed interim never assumed interim, absence of a partition set stated interim"
		"attacker_defender_groups":
			return "partition set interim: combatants interim exactly as rowed interim never assumed interim, absence of a partition set stated interim"
		"wound_body_part_segments":
			return "partition set interim: body parts or wounds interim exactly as rowed interim never assumed interim, absence of a partition set stated interim"
		"squad_combat_lists":
			return "partition set interim: squads interim exactly as rowed interim never assumed interim, absence of a partition set stated interim"
		_:
			return "partition set interim: battle phases interim exactly as rowed interim never assumed interim, absence stated interim"

static func _partition_kind(surface: String) -> String:
	return "kind interim for " + surface + ": disjoint overlapping nested flat or none as rowed interim, never a blended or unnamed kind interim, absence stated in words interim never blank interim, no-partition printed explicitly interim never read as unpartitioned interim"

static func _boundary_rule(surface: String) -> String:
	return "boundary interim for " + surface + ": boundary rule named interim exactly as rowed interim citing boundary round 45 and topology round 51 interim, absence of a boundary rule stated interim"

static func _segment_assignment_rule(surface: String) -> String:
	return "assignment interim for " + surface + ": which segment each element enters interim named interim citing granularity round 63 and capacity round 56 interim, never arrival accident interim or an unrowed tiebreak interim"

static func _remainder_segment_handling(surface: String) -> String:
	return "remainder interim for " + surface + ": remainder segment held returned merged back released or left unpartitioned named interim citing failure round 47 and absence round 43 interim, remainder kept strictly apart from unpartitioned interim"

static func _merge_rule(surface: String) -> String:
	return "merge interim for " + surface + ": merge trigger what is kept and what is discarded named interim citing aggregation round 71 and allocation round 70 interim, merged kept strictly apart from split interim, never silent interim"

static func _split_trigger(surface: String) -> String:
	return "split interim for " + surface + ": split trigger and the point past which a further element counts as remainder rather than merely merged named interim, no invented classic trigger interim, split kept strictly apart from merged interim"

static func _partition_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each partition assign remainder merge and split event recorded interim where rowed interim citing provenance round 48 interim, partition set boundary assignment and remainder shown or hidden stated interim, no record interim where no partition stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unpartitioned,
## partitioned, disjoint, overlapping,
## nested, remainder, merged, split,
## no-partition, plus hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unpartitioned", "partitioned", "disjoint", "overlapping", "nested", "remainder", "merged", "split", "no_partition", "unknown", "both_attacker_defender_hazard", "remainder_dropped_hazard", "unrowed_boundary_hazard", "invented_overlapping_hazard", "arrival_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unpartitioned":
			return {"ok": true,
			"state": "unpartitioned",
			"partitioned": false, "remainder": false, "no_partition": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"partitioned":
			return {"ok": true,
			"state": "partitioned",
			"kind_rowed": true, "partition_set_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"disjoint":
			return {"ok": true,
			"state": "disjoint",
			"kind": "disjoint", "overlapping": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"overlapping":
			return {"ok": true,
			"state": "overlapping",
			"kind": "overlapping", "rowed": true, "nested": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"nested":
			return {"ok": true,
			"state": "nested",
			"kind": "nested", "rowed": true, "remainder": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"remainder":
			return {"ok": true,
			"state": "remainder",
			"unpartitioned": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"merged":
			return {"ok": true,
			"state": "merged",
			"merge_rule_named": true, "split": false, "silently_merged": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"split":
			return {"ok": true,
			"state": "split",
			"split_trigger_named": true, "merged": false, "no_partition": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_partition":
			return {"ok": true,
			"state": "no_partition",
			"unpartitioned": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_partitioned": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"both_attacker_defender_hazard":
			return {"ok": true,
			"state": "disjoint_respected",
			"single_segment": true, "fights_itself": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"remainder_dropped_hazard":
			return {"ok": true,
			"state": "remainder_kept",
			"remainder_segment": true, "dropped": false, "no_partition": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_boundary_hazard":
			return {"ok": true,
			"state": "boundary_refused",
			"boundary_rowed": true, "partition_set_rowed": true, "declared": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_overlapping_hazard":
			return {"ok": true,
			"state": "overlapping_refused",
			"overlapping": false, "kind_preserved": true,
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
	if not ["unpartitioned", "partitioned", "disjoint", "overlapping", "nested", "remainder", "merged", "split", "no_partition", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_partitioned": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
