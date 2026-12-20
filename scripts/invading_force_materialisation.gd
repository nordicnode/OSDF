class_name InvadingForceMaterialisation
extends RefCounted
## Prompt 12.54 — Invading force
## abstract-to-individual
## materialisation boundary. SOLE
## OWNER of invading-force grain,
## materialisation, aggregation and
## loss for parents 1-70. 12.24 host
## threat lifecycle and siege-active
## predicate, 12.47 threat terminal
## cleanup, 12.51 threat property
## title, 70.26 scale-tier template,
## 14.37 cadence tiers. All cited,
## never restated; no rival tier
## vocabulary minted.
## Genuine evidence first:
## announcements.txt:64-78 AMBUSH
## family A_D:D_D:P:R, :66
## AMBUSH_HERO also BOX, :79
## CARAVAN_ARRIVAL A_D:D_D:P:R, :106
## MEGABEAST_ARRIVAL A_D:D_D:BOX:P:R,
## :145/:146 NIGHT_ATTACK_STARTS/ENDS
## BOX only, :159 UNDEAD_ATTACK
## BOX:P:R; no siege, raid or
## caravan-guard announcement class in
## the 339 types, siege is a fortress
## state/banner word. d_init.txt:40
## [INVADERS:YES] toggle, :255-258
## serious invasions truncated by
## [INVASION_SOLDIER_CAP:120] and
## [INVASION_MONSTER_CAP:40], smaller
## raids, mounts, ambushers and other
## special units ignore the cap, a cap
## of zero is ignored. Off-map
## pooling, count representation,
## partial-entry remainder, sampling
## moment and stream unevidenced in
## init, raws, interface text and
## captures; absence prints as
## absence.
## PARTIAL under VERIFY-34.1-scale.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-34.1-scale"
const SOLDIER_CAP := 120
const MONSTER_CAP := 40
const GENUINE := {
	"ambush_announcement_family": true,
	"ambush_hero_box": true,
	"caravan_arrival_announcement": true,
	"megabeast_arrival_box": true,
	"night_attack_box_only": true,
	"undead_attack_box": true,
	"invaders_toggle": true,
	"invasion_soldier_cap_120": true,
	"invasion_monster_cap_40": true,
	"smaller_raids_mounts_ambushers_ignore_cap": true,
	"cap_zero_ignored": true,
	"siege_announcement_class_evidenced": false,
	"raid_force_class_evidenced": false,
	"caravan_guard_force_class_evidenced": false,
	"off_map_pooling_evidenced": false,
	"count_representation_evidenced": false,
	"partial_entry_remainder_evidenced": false,
	"sampling_moment_stream_evidenced": false,
	"conservation_equation_evidenced": false,
}
const CLASSES := ["ambush",
	"megabeast_arrival", "caravan_arrival",
	"siege_state", "raid",
	"caravan_guard"]
const TRANSITIONS := ["entry",
	"partial_entry", "reinforcement_entry",
	"retreat_dematerialise",
	"departure_dematerialise"]
const ABSENT := ["raid", "caravan_guard"]
const GRAIN_BEFORE := {
	"ambush": "absent interim: no off-map count or composition record evidenced before the ambush token fires, absence printed; interim candidate count record VERIFY-flagged",
	"megabeast_arrival": "named individual interim: one megabeast, no count record evidenced, absence of pooling printed",
	"caravan_arrival": "absent interim: no off-map count or composition record evidenced before caravan arrival, absence printed; interim candidate count record VERIFY-flagged",
	"siege_state": "fortress state/banner interim: siege is a banner state, not a force record; member grain belongs to the arriving classes interim",
	"raid": "absent interim: raid as an invading-force class unsupported in genuine evidence, absence printed, no row inherited",
	"caravan_guard": "absent interim: caravan-guard as an invading-force class unsupported in genuine evidence, absence printed, no row inherited",
}
const CONSERVATION := "interim: materialised plus remainder plus losses equals starting count is NOT evidenced for capped invasions; serious invasions truncated by soldier cap 120 and monster cap 40, smaller raids, mounts, ambushers and other special units ignore the cap, INVADERS toggle off removes invaders entirely, cap zero ignored; truncated members are a printed loss-ledger entry interim, never silently dropped"
const LOSS := "interim loss ledger: cap truncation printed as loss, fields discarded at transition named per row, remainder fate absent printed with retained-count candidate VERIFY-flagged, no member represented twice interim"
const BOUNDARY := "interim count-versus-individual boundary: a member is either in the un-materialised remainder or a full individual on tiles, never both; observation alone never changes the tuple interim"
const CADENCE := "cadence tier cited from 14.37, never re-derived interim; no rate lawful unless it names its 14.37 tier"
const FIELDS := "interim: identity, species and caste and composition counts fixed before the transition where a record exists; equipment and wounds sampled once at materialisation and stable thereafter, never re-rolled on re-entry; mounts and prisoners carried through where present; announcement entitlement per genuine token flags interim"
const OBS := "genuine surface only interim: ambush, caravan and megabeast announcement wording per token, SIEGE banner word for siege state, unit-list rows and look-mode lines for materialised members only; abstract remainder shows no finer detail than counts interim, absence printed"
const TRANSITION_ROWS := {
	"entry": ["full individuals on tiles interim",
		"materialisation trigger interim: member crosses the map edge, host arrival transition cited from 12.24 and restated none of it; whole-force spawn at announcement refused interim",
		"dematerialisation trigger interim: none at entry"],
	"partial_entry": ["entered members full individuals, remainder absent printed interim with retained-count candidate VERIFY-flagged",
		"materialisation trigger interim: only members crossing the edge materialise, entry frontage does not mint the remainder interim",
		"dematerialisation trigger interim: none at partial entry"],
	"reinforcement_entry": ["reinforcing members full individuals on crossing interim, un-crossed reinforcements absent printed, never silently lost interim",
		"materialisation trigger interim: reinforcement member crosses the edge, host reinforcement transition cited from 12.24",
		"dematerialisation trigger interim: none at reinforcement entry"],
	"retreat_dematerialise": ["retreating members leave individual grain at the edge interim, equipment and wounds carried, never re-rolled interim",
		"materialisation trigger interim: none at retreat",
		"dematerialisation trigger interim: member crosses the edge outward, host flight transition cited from 12.24; remainder fate absent printed"],
	"departure_dematerialise": ["departed members leave individual grain interim, identity retained for possible return interim",
		"materialisation trigger interim: none at departure",
		"dematerialisation trigger interim: member leaves the map, host departure transition cited from 12.24 and terminal cleanup cited from 12.47, restated none of either"],
}
const HAZARDS := {
	"whole_force_spawn_at_announcement": "repaired interim: members materialise on crossing the edge, announcement does not spawn the whole force; faithful candidate whole-force spawn at announcement VERIFY-flagged",
	"equipment_wounds_rerolled_on_entry": "repaired interim: equipment and wounds sampled once at materialisation and stable across retreat and re-entry, never re-rolled; faithful candidate re-roll on entry VERIFY-flagged",
	"reinforcements_never_crossed_silently_lost": "repaired interim: un-crossed reinforcements are a printed loss-ledger or remainder entry, never silently lost; faithful candidate silent loss VERIFY-flagged",
}

static func row(force_class: String,
		transition: String) -> Dictionary:
	if not CLASSES.has(force_class) \
			or not TRANSITIONS.has(transition):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var absent := ABSENT.has(force_class)
	var t: Array = TRANSITION_ROWS[transition]
	var grain_after: String = t[0]
	var mat_trigger: String = t[1]
	var demat_trigger: String = t[2]
	if absent:
		grain_after = "impossible interim: " \
			+ force_class + " is an absent force class, absence printed, row not omitted, no grain inherited"
		mat_trigger = "impossible interim, class absent"
		demat_trigger = "impossible interim, class absent"
	return {"ok": true,
		"key": force_class + "_" + transition,
		"force_class": force_class,
		"transition": transition,
		"impossible": absent,
		"grain_before": GRAIN_BEFORE[force_class],
		"grain_after": grain_after,
		"cadence_tier": CADENCE,
		"materialisation_trigger": mat_trigger,
		"dematerialisation_trigger": demat_trigger,
		"loss_ledger": LOSS,
		"count_individual_boundary": BOUNDARY,
		"conservation_equation": CONSERVATION,
		"fields": FIELDS,
		"observable": OBS,
		"template": "70.26 cited, never redefined interim; cadence 14.37 cited; host 12.24 cited, restated none of it",
		"label": LABEL, "verify": VERIFY}

static func census() -> Dictionary:
	return {"rows": CLASSES.size() \
			* TRANSITIONS.size(),
		"impossible": ABSENT.size() \
			* TRANSITIONS.size(),
		"hazards": HAZARDS.size(),
		"soldier_cap": SOLDIER_CAP,
		"monster_cap": MONSTER_CAP,
		"label": LABEL, "verify": VERIFY}

static func resolve(force_class: String,
		transition: String) -> Dictionary:
	var r := row(force_class, transition)
	if not r["ok"]:
		return r
	return {"ok": true, "key": r["key"],
		"impossible": r["impossible"],
		"two_representations_one_member": false,
		"observation_changes_tuple": false,
		"whole_force_spawn_at_announcement": false,
		"equipment_wounds_rerolled": false,
		"reinforcements_silently_lost": false,
		"cap_truncation_silent": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
