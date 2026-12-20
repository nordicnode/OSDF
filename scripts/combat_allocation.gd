class_name CombatAllocation
extends RefCounted
## Prompt 12.91 - Combat allocation
## forms: allocated subject and
## recipient pool, share, rule,
## reallocation, remainder and
## over-allocation table. SOLE OWNER
## of allocation layer host 12.90
## leaves unruled; host cited,
## restated none. Template 70.65
## cited, never redefined. Registers
## 140.50/444.47 by label.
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
## shared-item resolution and a quota
## announcement exist, not an
## allocation rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :527
## A_INV_DRAW_WEAPON, :627 A_COMBAT,
## :1099 D_REPORTS, :1117 D_MILITARY,
## :1143 D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1195
## D_MILITARY_ADD_ARMOR, :1205
## D_MILITARY_ADD_SHIELD, :1207
## D_MILITARY_ADD_WEAPON, :1223
## D_SQUADS_KILL prove combat,
## equipment and ammunition controls
## exist, not an allocation rule; no
## allocated subject, recipient pool,
## share, allocation rule,
## reallocation, remainder,
## over-allocation or recording class
## evidenced in genuine init text, no
## allocat realloc remainder rotat or
## proportional token; no remembered
## classic allocation behaviour baked.
## PARTIAL naming 70.65 and
## VERIFY-70-01-F18-12-91-allocation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-70-01-F18-12-91-allocation"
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
	"military_add_armor_bind": true,
	"military_add_shield_bind": true,
	"military_add_weapon_bind": true,
	"squads_kill_bind": true,
	"allocated_subject_evidenced": false,
	"recipient_pool_evidenced": false,
	"share_quota_evidenced": false,
	"allocation_rule_evidenced": false,
	"reallocation_evidenced": false,
	"remainder_evidenced": false,
	"over_allocation_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["attack_defence_resolution",
	"wound_bleeding_application",
	"squad_order_station_assignment",
	"ammunition_equipment_issue",
	"combat_report_generation"]

const FORMS := ["allocated_subject",
	"recipient_pool",
	"allocation_kind",
	"share_or_quota",
	"allocation_rule",
	"reallocation_trigger",
	"unallocated_remainder_handling",
	"over_allocation_handling",
	"allocation_recording"]

const HAZARDS := {
	"all_shares_one_combatant": "repaired interim: every attack share interim never allocated interim to one combatant interim while squadmates hold quotas interim that never rotate interim, shares follow the rowed rule interim and rotation occurs interim where rowed interim at its rowed period interim; faithful candidate classic every attack share allocated to one combatant while squadmates hold quotas that never rotate VERIFY-flagged",
	"ammunition_over_allocated": "repaired interim: ammunition interim never over-allocated interim past the issued bound interim with the excess silently withdrawn interim, excess refused interim queued interim scaled back interim withdrawn interim or allowed interim exactly as rowed interim and reported interim; faithful candidate classic ammunition over-allocated past the issued bound with the excess silently withdrawn VERIFY-flagged",
	"unrowed_allocation_recipient": "repaired interim: a recipient interim never declared interim by an unrowed allocation rule interim and a share interim never counted interim without its rowed quota interim, both refused interim and reported interim, never arrival accident interim or an unrowed tiebreak interim; faithful candidate classic recipient declared by an unrowed allocation rule or share counted without its rowed quota VERIFY-flagged",
	"invented_rotation": "repaired interim: rotation interim never invented interim contrary to rows interim, rotation or proportional division interim only where rowed interim at its rowed period or proportion interim with its rowed rounding interim, remainder kept strictly apart from unallocated interim and over-allocated strictly apart from shared interim, no-allocation never collapsed interim into unallocated interim; faithful candidate classic rotation invented contrary to rows VERIFY-flagged",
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
		"allocated_subject": _allocated_subject(surface),
		"recipient_pool": _recipient_pool(surface),
		"allocation_kind": _allocation_kind(surface),
		"share_or_quota": _share_or_quota(surface),
		"allocation_rule": _allocation_rule(surface),
		"reallocation_trigger": _reallocation_trigger(surface),
		"unallocated_remainder_handling": _unallocated_remainder_handling(surface),
		"over_allocation_handling": _over_allocation_handling(surface),
		"allocation_recording": _allocation_recording(surface),
		"computation_audit": "decided by the allocation owner interim relative to subject pool kind share rule reallocation remainder over-allocation and variant recorded interim for audit interim, transitions compose row by row interim never arrival accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject pool kind share rule reallocation remainder over-allocation and variant interim or print the recomputation point interim including re-judging on load interim, remainder never read as unallocated interim, over-allocated never read as shared interim, no-allocation never read as unallocated interim, unknown allocation never assumed allocated interim",
		"template": "70.65 cited, never redefined interim; host 12.90 cited; registers 140.50/444.47 by label",
		"label": LABEL, "verify": VERIFY}

static func _allocated_subject(surface: String) -> String:
	match surface:

		"attack_defence_resolution":
			return "subject interim: attack opportunity interim, no allocated subject interim where no attack stands interim"

		"wound_bleeding_application":
			return "subject interim: wound effect interim, no allocated subject interim where no wound stands interim"

		"squad_order_station_assignment":
			return "subject interim: squad slot interim, no allocated subject interim where no order stands interim"

		"ammunition_equipment_issue":
			return "subject interim: ammunition share or equipment item interim, no allocated subject interim where no issue stands interim"

		_:
			return "subject interim: report share interim, no allocated subject interim where no report stands interim, no-allocation row printed explicitly interim"

static func _recipient_pool(surface: String) -> String:
	return "pool interim for {s} interim for " + surface + ": recipient pool combatant squad target report or engagement pool named interim exactly as rowed interim never assumed interim, absence of a recipient pool stated interim"

static func _allocation_kind(surface: String) -> String:
	return "kind interim for {s} interim for " + surface + ": exclusive shared rotating proportional or none as rowed interim, kind named interim never blended or unnamed interim, absence of any allocation stated in words interim never blank interim, no-allocation printed explicitly interim never read as unallocated interim"

static func _share_or_quota(surface: String) -> String:
	return "share interim for {s} interim for " + surface + ": share or quota each recipient carries named interim citing selection round 50 and capacity round 56 interim, share never counted without its rowed quota interim"

static func _allocation_rule(surface: String) -> String:
	return "rule interim for {s} interim for " + surface + ": distribution only on the rowed allocation rule interim citing contention round 69 and dependency round 60 interim, never arrival accident interim or an unrowed tiebreak interim, recipient never declared by an unrowed rule interim"

static func _reallocation_trigger(surface: String) -> String:
	return "reallocation interim for {s} interim for " + surface + ": trigger what share moves interim from which pool to which interim and whether the old quota is released interim before the new one counts named interim citing custody round 61 and obligation round 53 interim, rotation or proportional division only where rowed interim at its rowed period or proportion interim with its rowed rounding interim"

static func _unallocated_remainder_handling(surface: String) -> String:
	return "remainder interim for {s} interim for " + surface + ": unallocated remainder held pooled discarded carried forward or left stranded named interim citing failure round 47 and absence round 43 interim, remainder kept strictly apart from unallocated interim, withdrawn who withdraws interim what is released interim and where the released share goes named interim"

static func _over_allocation_handling(surface: String) -> String:
	return "over-allocation interim for {s} interim for " + surface + ": excess refused queued scaled back withdrawn or allowed past the bound named interim citing failure round 47 and absence round 43 interim, over-allocated kept strictly apart from shared interim, excess never silently withdrawn interim"

static func _allocation_recording(surface: String) -> String:
	return "recording interim for {s} interim for " + surface + ": each allocate share rotate reallocate withdraw remainder and over-allocation event recorded interim where rowed interim citing provenance round 48 interim, share rule trigger and remainder shown or hidden stated interim, no record interim where no allocation stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unallocated,
## allocated, shared, rotated,
## reallocated, remainder,
## over-allocated, withdrawn,
## no-allocation, plus hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unallocated", "allocated", "shared", "rotated", "reallocated", "remainder", "over_allocated", "withdrawn", "no_allocation", "unknown", "all_shares_one", "ammo_over_allocated", "unrowed_recipient", "invented_rotation", "arrival_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unallocated":
			return {"ok": true,
			"state": "unallocated",
			"allocated": false, "remainder": false, "no_allocation": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"allocated":
			return {"ok": true,
			"state": "allocated",
			"rule_rowed": true, "quota_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"shared":
			return {"ok": true,
			"state": "shared",
			"over_allocated": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"rotated":
			return {"ok": true,
			"state": "rotated",
			"rotation_rowed": true, "period_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"reallocated":
			return {"ok": true,
			"state": "reallocated",
			"trigger_named": true, "old_quota_release_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"remainder":
			return {"ok": true,
			"state": "remainder",
			"unallocated": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"over_allocated":
			return {"ok": true,
			"state": "over_allocated",
			"shared": false, "excess_fate_named": true, "silently_withdrawn": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"withdrawn":
			return {"ok": true,
			"state": "withdrawn",
			"released_share_destination_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_allocation":
			return {"ok": true,
			"state": "no_allocation",
			"unallocated": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_allocated": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"all_shares_one":
			return {"ok": true,
			"state": "shares_follow_rule",
			"all_to_one": false, "rotation_where_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"ammo_over_allocated":
			return {"ok": true,
			"state": "excess_handled_as_rowed",
			"silently_withdrawn": false, "excess_fate_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_recipient":
			return {"ok": true,
			"state": "recipient_refused",
			"declared_unrowed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_rotation":
			return {"ok": true,
			"state": "rotation_refused",
			"rotated_unrowed": false,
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
	if not ["unallocated", "allocated", "shared", "rotated", "reallocated", "remainder", "over_allocated", "withdrawn", "no_allocation", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_allocated": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
