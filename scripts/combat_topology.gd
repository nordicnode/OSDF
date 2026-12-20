class_name CombatTopology
extends RefCounted
## Prompt 12.72 - Combat topology
## forms: engagement adjacency,
## line-of-reach components,
## enclosure and barrier/portal
## combat. SOLE OWNER of topology
## layer host 12.71 leaves unruled;
## host cited, restated none.
## Template 70.46 cited, never
## redefined. Registers
## 140.31/444.28 by label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :106 MEGABEAST_ARRIVAL BOX:P:R,
## :119 CITIZEN_DEATH, :134
## EXHAUSTION, :135 PAIN_KO, :143
## MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX,
## :159 UNDEAD_ATTACK BOX:P:R;
## interface.txt :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :509
## CHARGE_ATTACK, :883
## HOTKEY_BUILDING_BRIDGE, :905
## HOTKEY_BUILDING_CAGE, :1047
## HOTKEY_BUILDING_CONSTRUCTION_
## FORTIFICATION, :1117 D_MILITARY.
## No component, adjacency,
## reachability, enclosure,
## barrier/portal-state, split/merge
## or disconnected-handling class
## evidenced in genuine init text;
## no topology/component/adjacency/
## enclosure/reachability/portal
## token in init text; no remembered
## classic topology behaviour baked.
## PARTIAL naming 70.46 and
## VERIFY-51.18-12-72-topology.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-51.18-12-72-topology"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"megabeast_arrival_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"charge_attack_bind": true,
	"building_bridge_bind": true,
	"building_cage_bind": true,
	"fortification_bind": true,
	"military_bind": true,
	"component_evidenced": false,
	"adjacency_evidenced": false,
	"reachability_evidenced": false,
	"enclosure_evidenced": false,
	"barrier_portal_evidenced": false,
	"split_merge_evidenced": false,
	"disconnected_handling_evidenced": false,
}
const SURFACES := ["melee_combat",
	"ranged_combat", "wrestling",
	"charge_dodge", "combat_reports"]
const FORMS := ["component_definition",
	"adjacency_edges",
	"reachability_predicate",
	"enclosure_test",
	"barrier_portal_states",
	"split_merge_events",
	"disconnected_handling"]
const HAZARDS := {
	"struck_through_sealed_enclosure": "repaired interim: a creature in a sealed enclosure with no portal is not struck interim, enclosure blocks every attack kind interim; faithful candidate classic creature struck through sealed enclosure VERIFY-flagged",
	"charge_crosses_closed_barrier": "repaired interim: a barrier closing mid-charge cancels the charge at the barrier interim, never crosses interim; faithful candidate classic charge crossing a barrier that closed mid-charge VERIFY-flagged",
	"ranged_reach_symmetric_with_melee": "repaired interim: ranged line-of-reach is ruled separately interim, crossing pits and fortifications melee cannot interim, never assumed symmetric interim; faithful candidate classic ranged reach symmetric with melee reach VERIFY-flagged",
	"engagement_persists_after_split": "repaired interim: a split severing attacker from defender ends engagement interim with split event interim, never persisting silently interim; faithful candidate classic engagement persisting after a split VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# A report cites topology; it cannot
	# fire a split/merge event itself.
	return surface == "combat_reports" \
		and form == "split_merge_events"

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if _impossible(surface, form):
		return {"ok": true,
			"key": surface + "__" + form,
			"reachable": false,
			"impossible": true,
			"reason": "impossible interim: a combat report cites component adjacency and enclosure facts interim, it fires no split or merge event interim, no fields inherited interim",
			"template": "70.46 cited, never redefined interim; host 12.71 cited; registers 140.31/444.28 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"component_membership": _component(surface),
		"adjacency_edges": _adjacency(surface),
		"reachability_predicate": _reach(surface),
		"enclosure_test": _enclosure(surface),
		"barrier_portal_states": _barrier(surface),
		"split_merge_events": _split(surface),
		"disconnected_handling": _disconnected(surface),
		"computation_audit": "computed by the topology owner interim when engagement is evaluated interim, component edges reachability enclosure barrier state and split merge events recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim",
		"persistence": "save load retire transform transfer mode-transfer preserve engagement components and barrier states interim or print the rebuild point interim, unknown position represented unknown interim never silently in reach interim",
		"template": "70.46 cited, never redefined interim; host 12.71 cited; registers 140.31/444.28 by label",
		"label": LABEL, "verify": VERIFY}

static func _component(surface: String) -> String:
	match surface:
		"melee_combat":
			return "component interim: walkable connected region per mover interim, membership by flood from the combatant tile interim, markers attacker defender weapon interim, connected distinct from disconnected interim, isolated-singleton distinct from connected interim"
		"ranged_combat":
			return "component interim: line-of-reach region per projectile interim, membership by unobstructed projectile path interim, markers attacker defender projectile fortification interim, ranged component distinct from melee component interim"
		"wrestling":
			return "component interim: same-tile and adjacent grapple region interim, membership by held or adjacent position interim, markers grappler held creature cage pit interim"
		"charge_dodge":
			return "component interim: charge-path region per mover interim, membership by traversable path interim, markers charger defender door bridge interim"
		_:
			return "component interim: report cites the engagement component of attacker and defender interim, never presenting disconnected or enclosed target as plainly engaged interim, markers report attacker defender interim"

static func _adjacency(surface: String) -> String:
	match surface:
		"melee_combat":
			return "adjacency interim: melee edges reach adjacent tiles and up or down a ramp interim, never across a pit through a wall or through a fortification interim, edges symmetric interim, never transitive interim"
		"ranged_combat":
			return "adjacency interim: projectile edges cross a pit and pass a fortification interim, never through a wall or closed door interim, edges directed from attacker to defender interim, never transitive interim"
		"wrestling":
			return "adjacency interim: grapple edges same tile or adjacent interim, throw edges adjacent interim, never across a pit wall or sealed cage interim, edges symmetric for grapple interim directed for throw interim"
		"charge_dodge":
			return "adjacency interim: charge edges follow traversable path interim through portal-open door or lowered bridge interim, never through barrier-closed interim, edges directed interim"
		_:
			return "adjacency interim: report cites adjacency edge kind interim, connected disconnected enclosed-no-portal portal-open barrier-closed isolated-singleton kept distinct interim"

static func _reach(surface: String) -> String:
	match surface:
		"melee_combat":
			return "reachability interim: melee reachable only same component and adjacent interim, disconnected component never engaged interim, unknown position unknown interim never reachable interim"
		"ranged_combat":
			return "reachability interim: ranged reachable only line-of-reach component interim, disconnected walkable component may still be shot interim if projectile path open interim, sealed enclosure never shot interim"
		"wrestling":
			return "reachability interim: grapple reachable same tile or adjacent interim, held creature moved only through portal-open interim, cage or pit enclosure ends continued engagement interim"
		"charge_dodge":
			return "reachability interim: charge reachable only traversable path interim, dodge into disconnected component ends engagement interim, barrier-closed path unreachable interim"
		_:
			return "reachability interim: report states reachability outcome interim with component and enclosure facts interim, unknown never presented reachable interim"

static func _enclosure(surface: String) -> String:
	return "enclosure interim for " + surface \
		+ ": sealed room cage or pit with no portal is enclosed-no-portal interim and blocks engagement interim, portal-open is distinct interim, interior exterior test by component membership interim, enclosed-no-portal never presented portal-open interim"

static func _barrier(surface: String) -> String:
	match surface:
		"charge_dodge":
			return "barrier interim: door closing or bridge raising mid-charge cancels charge at barrier interim, portal-open charge proceeds interim, barrier-closed distinct from portal-open interim"
		"ranged_combat":
			return "barrier interim: closed door and raised bridge block projectile interim, fortification passes projectile interim, open door passes interim"
		_:
			return "barrier interim for " + surface \
				+ ": closed door raised bridge sealed cage block interim, open door lowered bridge pass interim, barrier state change mid-fight re-evaluates engagement interim"

static func _split(surface: String) -> String:
	return "split merge interim for " + surface \
		+ ": door closing bridge raising collapse or cage sealing fires split event interim, opening lowering or breach fires merge event interim, observers attacker defender and report interim, prior engagement invalidated interim, split-event distinct from merge-event interim"

static func _disconnected(surface: String) -> String:
	return "disconnected interim for " + surface \
		+ ": attacker and defender in separate components means no engagement interim for this attack kind interim, engagement ends interim never persists silently interim, disconnected never presented connected interim, isolated-singleton named interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 1,
		"impossible": 1,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: connected, disconnected,
## enclosed-no-portal, barrier-closed,
## portal-open, split/merge, singleton.
## ctx: {kind, same_component, adjacent,
## line_of_reach, enclosed_no_portal,
## barrier, unknown_position}
static func engage(ctx: Dictionary) \
		-> Dictionary:
	var kind := String(ctx.get("kind", ""))
	if not ["melee", "ranged", "wrestling",
			"charge"].has(kind):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if bool(ctx.get("unknown_position", false)):
		return {"ok": true, "engaged": false,
			"state": "unknown",
			"label": LABEL, "verify": VERIFY}
	if bool(ctx.get("enclosed_no_portal",
			false)):
		return {"ok": true, "engaged": false,
			"state": "enclosed_no_portal",
			"label": LABEL, "verify": VERIFY}
	if String(ctx.get("barrier", "open")) \
			== "closed":
		return {"ok": true, "engaged": false,
			"state": "barrier_closed",
			"label": LABEL, "verify": VERIFY}
	var engaged := false
	match kind:
		"melee", "wrestling":
			engaged = bool(ctx.get(
				"same_component", false)) \
				and bool(ctx.get(
				"adjacent", false))
		"ranged":
			engaged = bool(ctx.get(
				"line_of_reach", false))
		"charge":
			engaged = bool(ctx.get(
				"same_component", false))
	var state := "connected" if engaged \
		else "disconnected"
	if bool(ctx.get("isolated_singleton",
			false)) and not engaged:
		state = "isolated_singleton"
	return {"ok": true, "engaged": engaged,
		"state": state,
		"label": LABEL, "verify": VERIFY}

static func barrier_change(event: String,
		engaged_before: bool) -> Dictionary:
	match event:
		"door_closes", "bridge_raises", "collapse", "cage_seals":
			return {"ok": true,
				"event_kind": "split",
				"engaged_after": false,
				"invalidated": engaged_before,
				"label": LABEL,
				"verify": VERIFY}
		"door_opens", "bridge_lowers", "breach":
			return {"ok": true,
				"event_kind": "merge",
				"engaged_after": engaged_before,
				"invalidated": false,
				"reevaluate": true,
				"label": LABEL,
				"verify": VERIFY}
	return {"ok": false, "label": LABEL,
		"verify": VERIFY}

static func persist_boundary(
		boundary: String,
		state: String) -> Dictionary:
	if not ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"].has(boundary):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["connected", "disconnected",
			"enclosed_no_portal",
			"barrier_closed", "portal_open",
			"isolated_singleton",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_reachable": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
