class_name CombatSymmetry
extends RefCounted
## Prompt 12.65 - Combat symmetry
## forms: attacker/defender
## asymmetry, sight/fire
## reciprocity and pursuit/flight
## direction. SOLE OWNER of the
## symmetry layer host 12.64 leaves
## unruled; host cited, restated
## none. Template 70.39 cited,
## never redefined. Registers
## 140.24/444.21 by label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :106 MEGABEAST_ARRIVAL BOX:P:R;
## interface.txt :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :1205
## D_MILITARY_ADD_SHIELD, :1207
## D_MILITARY_ADD_WEAPON, :1223
## D_SQUADS_KILL. No line-of-sight,
## line-of-fire, reciprocity,
## handedness, shield-side or
## pursuit/flight cost class
## evidenced in genuine init text;
## direction form, forward/reverse
## rules, mirrored equivalence and
## sign convention unevidenced; no
## remembered classic symmetry
## baked. PARTIAL naming 70.39 and
## VERIFY-44.18-12-65-symmetry.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-44.18-12-65-symmetry"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"charge_defence_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
	"add_shield_bind": true,
	"add_weapon_bind": true,
	"squads_kill_bind": true,
	"sight_reciprocity_evidenced": false,
	"fire_reciprocity_evidenced": false,
	"shield_side_evidenced": false,
	"handedness_evidenced": false,
	"pursuit_flight_cost_evidenced": false,
	"projectile_retrace_evidenced": false,
	"sign_convention_evidenced": false,
	"symmetry_persistence_evidenced": false,
}
const SURFACES := ["melee_pair",
	"line_of_sight", "line_of_fire",
	"projectile_charge_path",
	"shield_weapon_side",
	"pursuit_flight_pair"]
const FORMS := ["reciprocal", "one_way",
	"asymmetric_cost",
	"asymmetric_effect",
	"mirrored_side_equivalent",
	"side_sign_convention"]
const REACHABLE := {
	"melee_pair": ["reciprocal",
		"one_way", "asymmetric_effect"],
	"line_of_sight": ["reciprocal",
		"asymmetric_cost"],
	"line_of_fire": ["one_way",
		"asymmetric_cost"],
	"projectile_charge_path": ["one_way",
		"asymmetric_cost"],
	"shield_weapon_side": [
		"mirrored_side_equivalent",
		"side_sign_convention"],
	"pursuit_flight_pair": [
		"asymmetric_cost",
		"asymmetric_effect"],
}
const HAZARDS := {
	"sight_fire_reciprocate": "repaired interim: sight geometry reciprocal but sight permission and line of fire asymmetric interim, fire never reciprocates merely because sight does interim; faithful candidate classic full reciprocity VERIFY-flagged",
	"mirrored_shield_differs": "repaired interim: mirrored shield and weapon sides behave identically interim, no unrowed handedness interim; faithful candidate classic handedness VERIFY-flagged",
	"pursuit_flight_one_cost": "repaired interim: pursuit and flight costs rowed separately interim, never one speed compared twice interim; faithful candidate classic shared cost form VERIFY-flagged",
	"roles_collapse": "repaired interim: attacker act and defender responses distinct rows interim, reciprocal engagement never collapses roles interim; faithful candidate classic role collapse VERIFY-flagged",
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
		"subject_surface": surface,
		"direction_form": _form(form, reach),
		"forward_rule": _forward(surface, form, reach),
		"reverse_rule": _reverse(surface, form, reach),
		"back_reference": "back-reference interim: each side references the paired party, tile line or side interim; no back-reference beyond the pair stated in words interim",
		"reciprocal_obligation": _obligation(surface, form, reach),
		"rendering_per_side": "rendering per side interim: identical rows present identical surfaces from the same side interim, no interim presented as classic interim",
		"sign_convention": _sign(surface, form, reach),
		"persistence": "direction forms and side conventions persist and survive save load retire mode transfer as-of the saved moment interim, without symmetrising sight fire or sides interim",
		"template": "70.39 cited, never redefined interim; host 12.64 cited; registers 140.24/444.21 by label",
		"label": LABEL, "verify": VERIFY}

static func _form(form: String,
		reach: bool) -> String:
	if not reach:
		return "impossible combination printed interim: form does not apply to this surface interim, no fields inherited interim, reciprocal never merged with one-way interim"
	match form:
		"reciprocal":
			return "reciprocal two-way interim: both directions rowed interim, distinct from one-way interim"
		"one_way":
			return "one-way interim: forward permitted, reverse refused or distinct interim, asymmetric inverse never an exact undo interim"
		"asymmetric_cost":
			return "asymmetric cost visibility access interim: directions cost, show or admit differently interim"
		"asymmetric_effect":
			return "asymmetric effect interim: forward and reverse effects differ interim, never exact undo interim"
		"mirrored_side_equivalent":
			return "mirrored rotated equivalent interim: mirrored sides behave identically interim"
		_:
			return "side sign orientation convention interim: left right and heading sign rowed, never assumed interim"

static func _forward(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no forward rule inherited interim"
	match surface:
		"melee_pair":
			return "forward interim: attacker act rowed distinct from defender responses interim"
		"line_of_sight":
			return "forward interim: sight line A to B geometry reciprocal interim, permission and obstruction form rowed per direction interim"
		"line_of_fire":
			return "forward interim: fire line rowed apart from sight interim, seeing never implies shooting interim"
		"projectile_charge_path":
			return "forward interim: path crossing, striking and stopping forms rowed per heading interim"
		"shield_weapon_side":
			return "forward interim: shield side covers its rowed side interim, weapon side rowed interim"
		_:
			return "forward interim: pursuer cost, permission and terrain form rowed separately interim"

static func _reverse(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: reverse refusal rowed, no reverse rule inherited interim"
	match surface:
		"melee_pair":
			return "reverse interim: defender may engage in turn interim, roles swap only on a new act interim, never exact undo interim"
		"line_of_sight":
			return "reverse interim: sight B to A same geometry interim, permission may differ interim"
		"line_of_fire":
			return "reverse interim: return fire refused or costed differently interim where rowed one-way interim"
		"projectile_charge_path":
			return "reverse interim: reversing the line does not retrace identical effect interim, stopping forms differ per heading interim"
		"shield_weapon_side":
			return "reverse interim: mirrored side protects identically interim, no handedness interim"
		_:
			return "reverse interim: fleer cost, permission and terrain form rowed separately interim, never pursuer cost reused interim"

static func _obligation(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no reciprocal obligation inherited interim"
	if form == "reciprocal":
		return "reciprocal obligation interim: both parties may act or perceive in turn interim, obligation stated per side interim"
	return "no reciprocal obligation interim stated in words: reverse direction owes no matching permission, cost or effect interim"

static func _sign(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no sign convention inherited interim"
	if surface == "shield_weapon_side":
		return "sign convention interim: left and right named from bearer facing interim, mirrored placement flips sign, effect identical interim"
	return "sign convention interim: forward heading positive, reverse heading negative interim, sign flip never assumed to preserve effect interim"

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

static func evaluate(surface: String) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "surface": surface,
		"sight_geometry_reciprocal": true,
		"sight_permission_reciprocal": false,
		"fire_reciprocal": false,
		"seeing_implies_shooting": false,
		"melee_roles_distinct": true,
		"reverse_exact_undo": false,
		"mirrored_identical": true,
		"handedness": false,
		"pursuit_flight_same_cost": false,
		"path_retraces_identically": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
