class_name KillAttribution
extends RefCounted
## Prompt 12.63 - Combat and cascade
## kill attribution: direct killer,
## trap builder, animal handler,
## friendly fire and environment.
## SOLE OWNER of causality layer host
## 12.62 leaves unruled; host cited,
## restated none. Neighbours 12.29,
## 12.42, 12.51, 21.27 cited, never
## re-ruled. Template 70.37 cited,
## never redefined. Registers
## 140.22/444.19 by label only.
## Genuine evidence first:
## announcements.txt 339 tokens;
## :94 CAVE_COLLAPSE A_D:D_D:P:R,
## :118 ADV_CREATURE_DEATH,
## :119 CITIZEN_DEATH, :120
## PET_DEATH all A_D:D_D:UCR_A,
## :122 CAUGHT_IN_FLAMES A_D:UCR_A,
## :165 FLOUNDER_IN_LIQUID A_D;
## interface.txt trap binds
## :1718-1736 HOTKEY_TRAP_* and
## animal training binds :2174
## ANIMAL_SELECT_TRAINER, :2176
## ANIMAL_WAR_TRAINING, :2178
## ANIMAL_HUNTING_TRAINING. No
## kill-credit, grudge, friendly-fire,
## trap-builder or animal-handler
## attribution class evidenced in
## genuine init/raw text. Causal
## form, chain cutoff, credit/blame
## recipient, liability, persistence
## and decay unevidenced; no
## remembered classic attribution
## baked. PARTIAL naming 70.37 and
## VERIFY-42.18-12-63-causality.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-42.18-12-63-causality"
const GENUINE := {
	"token_count_339": true,
	"cave_collapse_token": true,
	"citizen_death_token": true,
	"pet_death_token": true,
	"adv_creature_death_token": true,
	"caught_in_flames_token": true,
	"flounder_in_liquid_token": true,
	"trap_binds_evidenced": true,
	"animal_training_binds_evidenced": true,
	"kill_credit_class_evidenced": false,
	"grudge_class_evidenced": false,
	"friendly_fire_class_evidenced": false,
	"trap_builder_credit_evidenced": false,
	"animal_handler_credit_evidenced": false,
	"chain_cutoff_evidenced": false,
	"liability_recipient_evidenced": false,
	"attribution_persistence_evidenced": false,
	"one_attribution_record_evidenced": false,
}
const EFFECTS := ["death", "damage"]
const DEALERS := ["invader", "defender",
	"trap", "war_animal", "fall",
	"fire", "other_environment"]
const CUTOFF := 3
const DIRECT := {
	"invader": "direct cause invader interim: blow credits invader interim, grudge and legends recipients no-evidence interim",
	"defender": "direct cause defender interim: stray shot killing defender is friendly-fire form, never enemy kill interim; grudge justice recipients no-evidence interim",
	"trap": "direct cause trap interim: builder recipient no-evidence interim, no split asserted, builder neither credited nor cleared interim",
	"war_animal": "direct cause war animal interim: handler recipient no-evidence interim, no split asserted, handler neither credited nor cleared interim",
	"fall": "environmental cause fall interim: agent who set fall in motion within cutoff indirect interim, else explicit no-cause interim",
	"fire": "environmental cause fire interim: agent who set fire in motion within cutoff indirect interim, else explicit no-cause interim",
	"other_environment": "environmental cause other interim: collapse drowning and like attribute to environment and any rowed agent within cutoff interim, else explicit no-cause interim",
}
const HAZARDS := {
	"trap_animal_credit_contrary": "repaired interim: trap builder and animal handler recipients printed no-evidence, neither credited nor cleared; faithful candidate classic builder/handler credit VERIFY-flagged",
	"friendly_fire_enemy_kill": "repaired interim: defender stray shot records defender direct cause friendly-fire form, never enemy kill; faithful candidate classic friendly fire as enemy kill VERIFY-flagged",
	"cascade_links_dropped": "repaired interim: knock into trap fire or fall keeps blow as indirect cause within cutoff, links never dropped silently; faithful candidate classic last-toucher credit VERIFY-flagged",
	"immortal_attribution": "repaired interim: attribution decays at named boundary interim, decayed blame never revived by reload; faithful candidate classic immortal attribution VERIFY-flagged",
}

static func row(effect: String,
		dealer: String) -> Dictionary:
	if not EFFECTS.has(effect) \
			or not DEALERS.has(dealer):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true,
		"key": effect + "__" + dealer,
		"effect_class": effect,
		"dealer_form": dealer,
		"direct_cause": DIRECT[dealer],
		"indirect_causes": "indirect orderer builder handler causes named per row interim: trap builder and war-animal handler positions printed no-evidence interim, ordering agent indirect only where rowed action set dealer in motion interim",
		"environmental_cause": _env(dealer),
		"intervening_agents": "intervening agent breaks shares or passes attribution only as row states interim: independent redirecting agent breaks chain interim, joint causes share interim, passive conduit passes interim",
		"chain_cutoff": "chain length stops at cutoff 3 links interim; beyond cutoff explicit no-agent environmental marking interim, never blank unknown interim",
		"counterfactual_shared": "counterfactual and multi-cause forms name every recipient and split interim, never collapsing to last toucher owner or nobody interim",
		"no_cause_marking": "explicit no-cause unknown marking distinct from missing data interim: no-cause stated in words interim, unknown reserved genuinely missing data interim",
		"credit_blame_liability": _credit(dealer),
		"persistence": "attribution persists corrected by supersession decays at named boundary interim; kill counts announcements reports legends separate evidenced surfaces, whether one record unpinned interim",
		"save_load_fate": "save load retire mode transfer preserve attribution as-of saved moment interim, without extending chain reviving decayed blame or dropping no-cause marking interim",
		"surface": _surface(effect, dealer),
		"template": "70.37 cited, never redefined interim; host 12.62 cited; 12.29/12.42/12.51/21.27 neighbours; registers 140.22/444.19 by label",
		"label": LABEL, "verify": VERIFY}

static func _env(dealer: String) -> String:
	if dealer in ["fall", "fire",
			"other_environment"]:
		return "environmental cause is direct dealer interim; setting agent indirect within cutoff interim"
	return "no environmental cause stated in words interim; dealer agent direct interim"

static func _credit(dealer: String) -> String:
	match dealer:
		"invader":
			return "kill credit invader interim; blame liability grudge recipients no-evidence interim, no split asserted interim"
		"defender":
			return "kill credit defender interim friendly-fire form where victim defender interim; blame liability grudge justice recipients no-evidence interim"
		"trap", "war_animal":
			return "kill credit recipient no-evidence interim; builder handler blame liability no-evidence interim, no split asserted interim"
		_:
			return "no kill credit to agent stated in words interim unless setting agent within cutoff interim; blame liability no-evidence interim"

static func _surface(effect: String,
		dealer: String) -> String:
	return "surface interim: " + effect \
		+ " by " + dealer \
		+ ", credited recipient per row, friendly-fire and environmental forms named, grudges no-evidence interim, unknown never displays as explicit no-cause interim"

static func census() -> Dictionary:
	return {"rows": EFFECTS.size() \
			* DEALERS.size(),
		"cutoff": CUTOFF,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func attribute(dealer: String,
		victim_side: String,
		chain_links: int) -> Dictionary:
	if not DEALERS.has(dealer) \
			or victim_side not in ["defender",
				"invader", "animal"] \
			or chain_links < 0:
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var friendly := dealer == "defender" \
		and victim_side == "defender"
	var beyond := chain_links > CUTOFF
	return {"ok": true, "dealer": dealer,
		"victim_side": victim_side,
		"friendly_fire": friendly,
		"enemy_kill": dealer == "invader" \
			and victim_side == "defender",
		"credit_recipient": _recipient(dealer,
			beyond),
		"builder_handler_credit": "no_evidence" \
			if dealer in ["trap", "war_animal"] \
			else "not_applicable",
		"beyond_cutoff": beyond,
		"no_cause_marking": "explicit_no_agent" \
			if beyond else "attributed",
		"label": LABEL, "verify": VERIFY}

static func _recipient(dealer: String,
		beyond: bool) -> String:
	if beyond:
		return "environmental_no_agent"
	match dealer:
		"invader": return "invader"
		"defender": return "defender"
		"trap", "war_animal":
			return "no_evidence"
		_: return "environmental_no_agent"

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
