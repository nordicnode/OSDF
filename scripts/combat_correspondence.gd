class_name CombatCorrespondence
extends RefCounted
## Prompt 12.83 - Combat correspondence
## forms: mapped pair and mapping kind,
## key, totality, collision, inverse
## lookup, drift and reconciliation
## table. SOLE OWNER of correspondence
## layer host 12.82 leaves unruled; host
## cited, restated none. Template 70.57
## cited, never redefined. Registers
## 140.42/444.39 by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN A_D:D_D:P:R, :119
## CITIZEN_DEATH, :134 EXHAUSTION,
## :135 PAIN_KO, :143 MARTIAL_TRANCE,
## :145/:146 NIGHT_ATTACK_STARTS/ENDS
## BOX, :159 UNDEAD_ATTACK BOX:P:R,
## :191 CITIZEN_TANTRUM A_D:D_D, :27
## COMBAT_CHARGE_COLLISION A_D:UCR is a
## physical charge collision, not a
## mapping collision; interface.txt
## :303 A_COMBAT_ATTACK, :311
## A_STATUS_WRESTLE, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :527
## A_INV_DRAW_WEAPON, :617 A_INV_DROP,
## :621 A_THROW, :1099 D_REPORTS,
## :1143 D_MILITARY_EQUIP, :1223
## D_SQUADS_KILL; no mapped-pair,
## mapping-kind, mapping-key, totality,
## collision/ambiguity, inverse-lookup,
## drift/desync, reconciliation/repair
## or mapping-recording class evidenced
## in genuine init text (zero
## correspondence/mapping/inverse/
## drift/reconciliation/orphan tokens);
## no remembered classic correspondence
## behaviour baked.
## PARTIAL naming 70.57 and
## VERIFY-62-01-F18-12-83-correspondence.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-62-01-F18-12-83-correspondence"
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
	"charge_collision_is_physical": true,
	"combat_attack_bind": true,
	"status_wrestle_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
	"inv_drop_bind": true,
	"throw_bind": true,
	"reports_bind": true,
	"military_equip_bind": true,
	"squads_kill_bind": true,
	"mapped_pair_evidenced": false,
	"mapping_kind_evidenced": false,
	"mapping_key_evidenced": false,
	"totality_evidenced": false,
	"collision_ambiguity_evidenced": false,
	"inverse_lookup_evidenced": false,
	"drift_desync_evidenced": false,
	"reconciliation_evidenced": false,
	"recording_evidenced": false,
}
const SURFACES := ["attack_declaration",
	"blow_resolution",
	"wound_injury_application",
	"weapon_projectile_flight",
	"combat_report_generation",
	"death_incapacitation"]
const FORMS := ["mapped_pair",
	"mapping_kind", "mapping_key",
	"totality_coverage",
	"collision_ambiguity",
	"inverse_lookup", "drift_desync",
	"reconciliation_repair",
	"mapping_recording"]
const HAZARDS := {
	"wound_wrong_attacker": "repaired interim: a wound interim maps interim to the striker weapon struck part and blow interim that inflicted it interim as one traceable chain interim even when the weapon interim leaves the hand interim before impact interim, blame skill credit and report text interim never name a combatant interim who never struck that blow interim; faithful candidate classic wound mapped to the wrong attacker or weapon VERIFY-flagged",
	"untraceable_report_line": "repaired interim: every report line interim traces interim back to exactly one attacker target weapon part and blow interim, one blow interim never spawns two contradictory wound mappings interim; faithful candidate classic report line whose blow cannot be traced back or one blow spawning two contradictory mappings VERIFY-flagged",
	"source_two_targets": "repaired interim: a source interim maps interim to its rowed target count interim only interim, two targets interim where one is rowed interim is a collision interim detected interim and resolved interim by rowed ordering interim, none interim where a mapping is rowed interim is unmapped interim and reported interim; faithful candidate classic source mapped to two targets at once contrary to rows or to none where rowed VERIFY-flagged",
	"inverse_disagrees": "repaired interim: inverse lookup interim agrees interim with the forward mapping interim or is refused interim as drifted interim and reported interim, never silently returning a different side interim; faithful candidate classic inverse lookup disagreeing with the forward mapping VERIFY-flagged",
	"drift_undetected": "repaired interim: drift interim from death dropping lodging severing renaming moving splitting merging destroying or regenerating either side interim is detected interim at the change interim, repair interim stays within the rowed sides interim by a granted actor interim only interim; faithful candidate classic drift undetected or repair beyond the rowed sides or by an ungranted actor VERIFY-flagged",
	"partial_presented_total": "repaired interim: a partial mapping interim is presented interim as partial interim with its unmapped sides named interim, colliding ambiguous drifted desynced orphaned unmapped and no-mapping interim never presented interim as resolved reconciled or still mapped interim; faithful candidate classic partial presented as total or variants collapsed VERIFY-flagged",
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
		"mapped_pair": _pair(surface),
		"mapping_kind": _kind(surface),
		"mapping_key": _key(surface),
		"totality_coverage": _totality(surface),
		"collision_ambiguity": _collision(surface),
		"inverse_lookup": _inverse(surface),
		"drift_desync": _drift(surface),
		"reconciliation_repair": _repair(surface),
		"mapping_recording": _recording(surface),
		"computation_audit": "decided by the correspondence owner interim relative to both sides it joins interim, source target kind key coverage collision drift repair and state recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim stating order and intermediate mapping interim",
		"persistence": "save load retire transform transfer mode-transfer preserve source target kind key coverage collision drift repair and state interim or print the recomputation point interim including re-judging on load interim, partial never read as total interim, colliding or ambiguous never read as resolved interim, drifted or desynced never read as reconciled interim, orphaned unmapped and no-mapping never read as still mapped interim, unknown correspondence never assumed mapped interim",
		"template": "70.57 cited, never redefined interim; host 12.82 cited; registers 140.42/444.39 by label",
		"label": LABEL, "verify": VERIFY}

static func _pair(surface: String) -> String:
	match surface:
		"attack_declaration":
			return "pair interim: attacker interim to target interim citing identity rounds 37/58 and custody round 61 interim, direction attacker to target interim, no pair interim where no attack stands interim"
		"blow_resolution":
			return "pair interim: blow interim to struck body part interim citing identity rounds 37/58 interim, striker weapon part and wound one traceable chain interim, no pair interim where no blow stands interim"
		"wound_injury_application":
			return "pair interim: weapon or body part interim to the wound it inflicts interim citing provenance round 48 interim, no pair interim where no wound stands interim"
		"weapon_projectile_flight":
			return "pair interim: projectile interim to its firer and intended target interim citing custody round 61 interim, chain survives the weapon leaving the hand interim, no pair interim where no projectile stands interim"
		"combat_report_generation":
			return "pair interim: blow interim to the combat report line that describes it interim citing representation round 59 interim, no pair interim where no report line stands interim"
		_:
			return "pair interim: dying or incapacitated combatant interim to successor combatant or none interim citing identity rounds 37/58 interim, no pair interim where no death stands interim"

static func _kind(surface: String) -> String:
	return "kind interim for " + surface \
		+ ": one-to-one one-to-many many-to-one many-to-many and partial distinct interim citing aggregation round 46 and capacity round 56 interim, simultaneous blows between the same pair are separate mappings interim never merged interim, no kind interim where no mapping stands interim"

static func _key(surface: String) -> String:
	return "key interim for " + surface \
		+ ": stable identity interim joins the sides interim citing representation round 59 and provenance round 48 interim, name position index and designation never the sole key interim, rename or move never breaks the join interim, no key interim where no mapping stands interim"

static func _totality(surface: String) -> String:
	return "totality interim for " + surface \
		+ ": every landed blow wound and report line must map interim, a missed blow legitimately maps to no wound interim citing absence round 43 interim, partial coverage named interim never presented total interim, no totality ruling interim where no side stands interim"

static func _collision(surface: String) -> String:
	return "collision interim for " + surface \
		+ ": two sources claiming one target interim or one source claiming two interim is detected interim and resolved interim by rowed ordering and eligibility interim citing precedence round 35 and selection round 50 interim, colliding and ambiguous distinct interim and never presented resolved interim before resolution interim, no collision ruling interim where no claim competes interim"

static func _inverse(surface: String) -> String:
	return "inverse interim for " + surface \
		+ ": inverse lookup defined interim and agrees interim with the forward mapping interim citing reversibility round 57 interim, disagreement is drift interim refused and reported interim never silently returned interim, no inverse ruling interim where no mapping stands interim"

static func _drift(surface: String) -> String:
	return "drift interim for " + surface \
		+ ": target dying mid-exchange weapon dropped or lodged part severed report generated after participants changed rename move split merge destroy and regenerate interim each trigger drift detection interim citing dependency round 60 interim, drifted and desynced distinct interim, severed part stays mapped to its owner interim, projectile of a dead firer keeps its chain interim, no drift ruling interim where neither side changes interim"

static func _repair(surface: String) -> String:
	return "repair interim for " + surface \
		+ ": reconciliation interim by a granted actor interim within the rowed sides interim only interim citing authority round 52 interim, orphaned side named interim never silently remapped interim, repair outcome recorded interim, no repair ruling interim where no drift stands interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface \
		+ ": map remap collision drift and repair events recorded interim citing provenance round 48 interim, record survives save load and side destruction interim, unmapped orphaned and no-mapping distinct from merely unrecorded interim, no record interim where no mapping stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: mapped, unmapped,
## partially-mapped, colliding,
## ambiguous, drifted, desynced,
## reconciled, orphaned, no-mapping,
## plus hazard and boundary legs.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["mapped", "unmapped",
			"partially_mapped", "colliding",
			"ambiguous", "drifted",
			"desynced", "reconciled",
			"orphaned", "no_mapping",
			"unknown", "wrong_attacker",
			"untraceable_report",
			"two_targets",
			"inverse_disagrees",
			"drift_detected",
			"missed_blow", "severed_part",
			"firer_dead",
			"simultaneous_blows"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_mapped": false,
				"target": "",
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_mapping":
			return {"ok": true,
				"state": "no_mapping",
				"target": "",
				"unmapped": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unmapped":
			return {"ok": true,
				"state": "unmapped",
				"target": "",
				"no_mapping": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"orphaned":
			return {"ok": true,
				"state": "orphaned",
				"target": "",
				"still_mapped": false,
				"named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"mapped":
			return {"ok": true,
				"state": "mapped",
				"target": "rowed_target",
				"inverse_agrees": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"partially_mapped":
			return {"ok": true,
				"state": "partially_mapped",
				"presented_total": false,
				"unmapped_named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"colliding":
			return {"ok": true,
				"state": "colliding",
				"resolved": false,
				"ambiguous": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"ambiguous":
			return {"ok": true,
				"state": "ambiguous",
				"resolved": false,
				"colliding": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"drifted":
			return {"ok": true,
				"state": "drifted",
				"reconciled": false,
				"desynced": false,
				"detected": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"desynced":
			return {"ok": true,
				"state": "desynced",
				"reconciled": false,
				"drifted": false,
				"detected": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"reconciled":
			return {"ok": true,
				"state": "reconciled",
				"inverse_agrees": true,
				"within_rowed_sides": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"wrong_attacker":
			return {"ok": true,
				"state": "chain_to_true_striker",
				"blamed_non_striker": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"untraceable_report":
			return {"ok": true,
				"state": "report_traces_to_one_blow",
				"contradictory_mappings": 0,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"two_targets":
			return {"ok": true,
				"state": "collision_resolved_one_target",
				"targets": 1,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"inverse_disagrees":
			return {"ok": true,
				"state": "inverse_refused_as_drift",
				"silently_returned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"drift_detected":
			return {"ok": true,
				"state": "drift_detected_repair_rowed",
				"repair_beyond_sides": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"missed_blow":
			return {"ok": true,
				"state": "mapped_to_no_wound",
				"wound_invented": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"severed_part":
			return {"ok": true,
				"state": "part_mapped_to_owner",
				"orphaned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"firer_dead":
			return {"ok": true,
				"state": "chain_kept_firer_dead",
				"attribution_lost": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			# simultaneous_blows
			return {"ok": true,
				"state": "separate_mappings",
				"merged": false,
				"mappings": 2,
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
	if not ["mapped", "unmapped",
			"partially_mapped", "colliding",
			"ambiguous", "drifted",
			"desynced", "reconciled",
			"orphaned", "no_mapping",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_mapped": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
