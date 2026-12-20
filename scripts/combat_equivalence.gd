class_name CombatEquivalence
extends RefCounted
## Prompt 12.70 - Combat equivalence
## forms: equipment/attack
## equivalence, material-quality
## substitution and effectiveness
## loss. SOLE OWNER of the
## equivalence layer host 12.69
## leaves unruled; host cited,
## restated none. Template 70.44
## cited, never redefined.
## Registers 140.29/444.26 by
## label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :99 MADE_ARTIFACT BOX:P:R,
## :100 NAMED_ARTIFACT BOX:P:R,
## :106 MEGABEAST_ARRIVAL BOX:P:R,
## :119 CITIZEN_DEATH A_D:D_D:UCR_A,
## :134 EXHAUSTION A_D:UCR_A,
## :135 PAIN_KO A_D:UCR_A,
## :143 MARTIAL_TRANCE A_D:D_D,
## :145/:146 NIGHT_ATTACK_STARTS/
## ENDS BOX, :159 UNDEAD_ATTACK
## BOX:P:R; interface.txt :303
## A_COMBAT_ATTACK, :509
## CHARGE_ATTACK, :1195
## D_MILITARY_ADD_ARMOR, :1205
## D_MILITARY_ADD_SHIELD, :1207
## D_MILITARY_ADD_WEAPON, :1223
## D_SQUADS_KILL. Raw values only:
## item_weapon battle axe SIZE:800
## MINIMUM_SIZE:42500, item_armor
## breastplate ARMORLEVEL:3
## COVERAGE:100, inorganic_metal
## IMPACT_YIELD/SHEAR_YIELD per
## material. No equivalence class,
## fungibility, counts-as,
## substitution cost/loss,
## near-equivalence, breaking or
## persistence class evidenced in
## genuine init text; no
## equivalent, fungible,
## substitute or interchangeable
## token in init text; no
## remembered classic equivalence
## behaviour baked.
## PARTIAL naming 70.44 and
## VERIFY-49.18-12-70-equivalence.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-49.18-12-70-equivalence"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"made_artifact_token": true,
	"named_artifact_token": true,
	"megabeast_arrival_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"combat_attack_bind": true,
	"charge_attack_bind": true,
	"add_armor_bind": true,
	"add_shield_bind": true,
	"add_weapon_bind": true,
	"squads_kill_bind": true,
	"raw_weapon_values": true,
	"raw_armor_values": true,
	"raw_material_values": true,
	"equivalence_class_evidenced": false,
	"fungibility_evidenced": false,
	"counts_as_evidenced": false,
	"substitution_loss_evidenced": false,
	"near_equivalence_evidenced": false,
	"breaking_event_evidenced": false,
	"persistence_evidenced": false,
}
const SURFACES := ["attack_resolution",
	"wound_application",
	"equipment_breakage",
	"death_corpse_creation",
	"squad_orders"]
const FORMS := ["equivalence_class_fungibility",
	"counts_as",
	"substitution_cost_loss",
	"near_vs_exact",
	"breaking_event",
	"persistence"]
const REACHABLE := {
	"attack_resolution": [
		"equivalence_class_fungibility",
		"counts_as",
		"substitution_cost_loss",
		"near_vs_exact",
		"breaking_event",
		"persistence"],
	"wound_application": [
		"equivalence_class_fungibility",
		"counts_as",
		"near_vs_exact",
		"breaking_event",
		"persistence"],
	"equipment_breakage": [
		"equivalence_class_fungibility",
		"counts_as",
		"substitution_cost_loss",
		"near_vs_exact",
		"breaking_event",
		"persistence"],
	"death_corpse_creation": [
		"equivalence_class_fungibility",
		"counts_as",
		"near_vs_exact",
		"breaking_event",
		"persistence"],
	"squad_orders": [
		"equivalence_class_fungibility",
		"counts_as",
		"substitution_cost_loss",
		"near_vs_exact",
		"breaking_event",
		"persistence"],
}
const HAZARDS := {
	"near_equivalent_fights_as_exact": "repaired interim: a near-equivalent weapon or material fights with its differing fields and effectiveness loss stated interim, never silently as the exact equivalent interim; faithful candidate classic near-equivalent silently exact VERIFY-flagged",
	"broken_equipment_keeps_class": "repaired interim: damaged or broken equipment leaves its former effectiveness class at the breaking event interim, detected and rowed interim; faithful candidate classic damaged or broken equipment retaining former class VERIFY-flagged",
	"non_equivalent_wounds_merged": "repaired interim: wounds differing in body part severity or contamination are non-equivalent interim and never merged for credit or treatment interim; faithful candidate classic non-equivalent wounds merged VERIFY-flagged",
	"substitute_combatant_identical": "repaired interim: a substitute combatant carries stated skill equipment and position loss interim and is never treated as identical to the combatant replaced interim; faithful candidate classic substitute treated as identical VERIFY-flagged",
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
		"thing_equivalence_classes": _classes(surface, reach),
		"counts_as_scope_purpose": _counts(surface, reach),
		"fungible_vs_individual": _fungible(surface, reach),
		"exact_vs_near": _near(surface, form, reach),
		"substitution_cost_loss": _sub(surface, form, reach),
		"symmetry_transitivity": _sym(reach),
		"breaking_events_detection": _break(surface, reach),
		"persistence": _persist(surface, reach),
		"non_equivalence_unknown": _unknown(surface, reach),
		"template": "70.44 cited, never redefined interim; host 12.69 cited; registers 140.29/444.26 by label",
		"label": LABEL, "verify": VERIFY}

static func _classes(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no thing or equivalence class inherited interim"
	match surface:
		"attack_resolution":
			return "thing the attack interim, identities weapon armour material quality skill stance interim, equivalence classes exact near-equivalent non-equivalent interim"
		"wound_application":
			return "thing the wound interim, identities body part severity contamination interim, equivalence classes exact near-equivalent non-equivalent interim"
		"equipment_breakage":
			return "thing the weapon or armour piece interim, identities item material quality wear damage grasp interim, equivalence classes exact near-equivalent broken interim"
		"death_corpse_creation":
			return "thing the death and kill credit interim, identities creature killer weapon order interim, equivalence classes exact non-equivalent interim"
		_:
			return "thing the combatant in a squad role interim, identities member skill equipment position order interim, equivalence classes exact near-equivalent non-equivalent interim"

static func _counts(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no counts-as rule inherited interim"
	match surface:
		"attack_resolution":
			return "counts-as interim: two attacks count as equivalent for to-hit and damage only with same weapon class material quality skill and stance interim, scope and purpose stated interim, never extended to another purpose without its own row interim"
		"wound_application":
			return "counts-as interim: two wounds count as equivalent for treatment impairment or kill credit only with same body part severity and contamination interim, differing field breaks it interim"
		"equipment_breakage":
			return "counts-as interim: a piece counts as its issued class only while undamaged and grasped interim, material and quality fields stated interim"
		"death_corpse_creation":
			return "counts-as interim: one death counts as one kill credit interim, a substitute corpse or credit never counts as the original interim"
		_:
			return "counts-as interim: combatants count as interchangeable for an order station or target assignment only within the rowed role interim, skill equipment position loss stated interim"

static func _fungible(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no fungibility distinction inherited interim"
	return "fungible versus individual interim: unnamed ammunition and unissued standard pieces are fungible interim, named artifact issued or worn pieces and individual combatants and wounds are individual interim, fungible units never collapsed with individual things interim"

static func _near(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible combination printed interim: no exact versus near distinction inherited interim, near-equivalent never merged with exact interim"
	if form != "near_vs_exact":
		return "exact versus near-equivalent interim: exact has no differing field interim, near-equivalent names its differing fields interim, never presented as exact interim"
	match surface:
		"attack_resolution":
			return "near-equivalent interim: one differing field among weapon class material quality skill stance makes an attack merely near-equivalent interim with stated effectiveness loss interim, two or more differing fields are non-equivalent interim"
		"equipment_breakage":
			return "near-equivalent interim: a substitute piece differing in material quality protection damage weight or wear is near-equivalent interim with the accepted difference stated interim"
		"squad_orders":
			return "near-equivalent interim: a substitute member differing in skill equipment or position is near-equivalent interim, loss carried into the role stated interim, never identical interim"
		_:
			return "near-equivalent interim: differing fields named interim, near-equivalent distinct from exact and from non-equivalent interim"

static func _sub(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible combination printed interim: no substitution inherited interim, this surface admits no substitute interim"
	if form != "substitution_cost_loss":
		return "substitution interim: a substitute is accepted only with per-substitution cost and effectiveness loss stated interim, refused past the rowed loss bound interim"
	match surface:
		"equipment_breakage":
			return "substitution interim: a near-equivalent weapon or armour piece may replace the issued or preferred one interim accepting stated protection damage weight or wear difference interim, refused when effectiveness loss exceeds the rowed bound interim"
		"squad_orders":
			return "substitution interim: a substitute member fills the role interim carrying stated skill equipment position loss interim, never identical to the member replaced interim"
		_:
			return "substitution interim: a near-equivalent attack substitutes interim with stated effectiveness loss interim, never fighting as the exact equivalent interim"

static func _sym(reach: bool) -> String:
	if not reach:
		return "impossible interim: no symmetry or transitivity inherited interim"
	return "symmetry and transitivity interim, round 44 cited: exact equivalence within its purpose is symmetric and transitive interim, near-equivalence is symmetric in differing fields but never transitive interim, equivalence in one direction or through an intermediate never extends to a further thing or purpose without its own row interim"

static func _break(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no breaking surface inherited interim"
	return "breaking events interim: wear damage breakage grasp loss stance change and equipment drop each end former equivalence class membership interim, detected at the event interim, broken equivalence distinct from persisting equivalence interim, damaged or broken equipment never retains its former effectiveness class interim"

static func _persist(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no equivalence persistence inherited interim"
	return "persistence interim: save load retire transform transfer mode-transfer preserve each equivalence class counts-as scope and substitution term exactly as rowed interim or print the breaking point interim, unknown equivalence stays unknown interim never back-filled from resemblance interim"

static func _unknown(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no unknown representation inherited interim"
	return "non-equivalence and unknown interim: non-equivalent distinct from interchangeable interim, unknown equivalence represented as explicit unknown interim never established interchangeability interim, interim never presented as classic interim"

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

## Check legs: exact-equivalent,
## near-equivalent-material, damaged,
## broken, grasp-lost, stance-changed
## and substitute equipment and
## combatants, saved loaded
## transformed transferred.
static func classify(differing: Array,
		purpose_matches: bool) -> Dictionary:
	if not purpose_matches:
		return {"ok": true,
			"class": "non_equivalent",
			"differing": differing,
			"counts_as": false,
			"label": LABEL, "verify": VERIFY}
	if differing.is_empty():
		return {"ok": true, "class": "exact",
			"differing": differing,
			"counts_as": true,
			"effectiveness_loss_pct": 0,
			"label": LABEL, "verify": VERIFY}
	if differing.size() == 1:
		return {"ok": true,
			"class": "near_equivalent",
			"differing": differing,
			"counts_as": false,
			"effectiveness_loss_pct": 10,
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"class": "non_equivalent",
		"differing": differing,
		"counts_as": false,
		"label": LABEL, "verify": VERIFY}

static func substitute(loss_pct: int) \
		-> Dictionary:
	if loss_pct < 0:
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if loss_pct == 0:
		return {"ok": true, "accepted": true,
			"class": "exact", "loss_pct": 0,
			"presented_as_exact": true,
			"label": LABEL, "verify": VERIFY}
	if loss_pct > 25:
		return {"ok": true, "accepted": false,
			"class": "near_equivalent",
			"loss_pct": loss_pct,
			"presented_as_exact": false,
			"refused": "loss past rowed bound interim",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true, "accepted": true,
		"class": "near_equivalent",
		"loss_pct": loss_pct,
		"presented_as_exact": false,
		"label": LABEL, "verify": VERIFY}

static func breaking(event: String) \
		-> Dictionary:
	if not ["wear", "damage", "breakage",
			"grasp_loss", "stance_change",
			"equipment_drop"].has(event):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "event": event,
		"leaves_former_class": true,
		"detected": true,
		"retains_effectiveness": false,
		"label": LABEL, "verify": VERIFY}

static func wound_equivalence(
		same_part: bool, same_severity: bool,
		same_contamination: bool) \
		-> Dictionary:
	var same: bool = same_part \
		and same_severity \
		and same_contamination
	return {"ok": true,
		"class": "exact" if same \
			else "non_equivalent",
		"merged_for_credit": same,
		"merged_for_treatment": same,
		"label": LABEL, "verify": VERIFY}

static func combatant_substitute(
		skill_loss: int, equipment_loss: int,
		position_loss: int) -> Dictionary:
	if skill_loss < 0 or equipment_loss < 0 \
			or position_loss < 0:
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var total: int = skill_loss \
		+ equipment_loss + position_loss
	return {"ok": true,
		"class": "exact" if total == 0 \
			else "near_equivalent",
		"total_loss": total,
		"identical_to_replaced": total == 0,
		"label": LABEL, "verify": VERIFY}

static func fungible(kind: String) \
		-> Dictionary:
	if kind in ["ammunition",
			"unissued_standard"]:
		return {"ok": true, "fungible": true,
			"individual": false,
			"label": LABEL, "verify": VERIFY}
	if kind in ["named", "artifact",
			"issued", "worn", "combatant",
			"wound"]:
		return {"ok": true, "fungible": false,
			"individual": true,
			"label": LABEL, "verify": VERIFY}
	return {"ok": false, "label": LABEL,
		"verify": VERIFY}

static func relation(kind: String) \
		-> Dictionary:
	if kind == "exact":
		return {"ok": true, "symmetric": true,
			"transitive": true,
			"extends_without_row": false,
			"label": LABEL, "verify": VERIFY}
	if kind == "near_equivalent":
		return {"ok": true, "symmetric": true,
			"transitive": false,
			"extends_without_row": false,
			"label": LABEL, "verify": VERIFY}
	return {"ok": false, "label": LABEL,
		"verify": VERIFY}

static func persist(boundary: String,
		broken: bool) -> Dictionary:
	if not ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"].has(boundary):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": not broken,
		"represented_as": "broken" if broken \
			else "equivalence",
		"unknown_backfilled": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
