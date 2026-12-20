class_name DegradationTerminals
extends RefCounted
## Prompt 14.34 sole owner: degradation terminal
## states and reference cleanup per decay chain.
## Cites 14.27 cadences, 14.35 exempt-tier replay,
## 18.12 job claim-release order, 20.21 tombstones;
## none restated. Item engine post-70 consumer, no
## live consumers rewired, no screen changed.
## Genuine evidence first: material_template_default
## .txt carries [ROTS] on 34 templates,
## [GENERATES_MIASMA] on 14 as a separate flag, and
## [EVAPORATES] on exactly three templates, tears
## :3189, spit :3234, sweat :3279 (grep verified).
## Wear is evidenced only as an inventory
## presentation marker on still-worn items
## (x<...>x) with no raw wear token; interface
## A_INV_WEAR is the wear verb bind. Zero terminal,
## residue, contents-spoilage or generic liquid
## evaporation evidence in genuine interface,
## d_init, init and announcements text. No classic
## terminal state, threshold, stage count, residue
## identity, reference transfer or slot-reuse
## verdict is evidenced; contents spoilage and
## generic liquid evaporation are no-evidence rows.
## Discharge batch 9 (2026-12-20, research R1
## topic 4): wear terminal is destruction after XX
## (806400 points/level, value 100/75/50/25%), no
## worthless rags; rot has three terminals - corpse
## to persistent skeleton, vermin remains vanish,
## severed part to bone (DF2014:Corpse/Remains).
## Liquid evaporation conditions pinned (1/7 at
## normal underground temperature), rate unknown.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-200-01-F18-14-34-terminals,
## spec VERIFY-32.5-degradation-terminals, deadline
## before consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-200-01-F18-14-34-terminals"
const SPEC_VERIFY := "VERIFY-32.5-degradation-terminals"
const GENUINE := {"rots_templates_34_evidenced": true, "generates_miasma_14_separate_flag_evidenced": true, "evaporates_tears_spit_sweat_only_evidenced": true, "wear_presentation_marker_evidenced": true, "inv_wear_verb_bind_evidenced": true, "wear_levels_value_destroyed_terminal_evidenced": true, "rot_three_terminals_evidenced": true, "liquid_evaporation_conditions_evidenced": true, "terminal_state_evidenced": false, "terminal_threshold_evidenced": false, "residue_identity_evidenced": false, "reference_transfer_evidenced": false, "slot_reuse_evidenced": false, "contents_spoilage_evidenced": false, "liquid_evaporation_rate_evidenced": false}
const SURFACES := ["rots_material", "generates_miasma_material", "evaporates_material", "clothing_item_wear", "contents_spoilage", "generic_liquid_evaporation"]
const FORMS := ["chain_census", "terminal_state", "reference_cleanup", "residue_identity", "id_slot_reuse", "interruption_arrest", "observable_surface", "hazard_labelling", "unevidenced_labelling"]
const REACHABLE := {
	"rots_material": ["chain_census", "terminal_state", "reference_cleanup", "residue_identity", "id_slot_reuse", "interruption_arrest", "observable_surface", "hazard_labelling", "unevidenced_labelling"],
	"generates_miasma_material": ["chain_census", "terminal_state", "reference_cleanup", "residue_identity", "id_slot_reuse", "interruption_arrest", "observable_surface", "hazard_labelling", "unevidenced_labelling"],
	"evaporates_material": ["chain_census", "terminal_state", "reference_cleanup", "residue_identity", "id_slot_reuse", "interruption_arrest", "observable_surface", "hazard_labelling", "unevidenced_labelling"],
	"clothing_item_wear": ["chain_census", "terminal_state", "reference_cleanup", "residue_identity", "id_slot_reuse", "interruption_arrest", "observable_surface", "hazard_labelling", "unevidenced_labelling"],
	"contents_spoilage": ["chain_census", "hazard_labelling", "unevidenced_labelling"],
	"generic_liquid_evaporation": ["chain_census", "hazard_labelling", "unevidenced_labelling"],
}
const HAZARDS := {
	"chain_without_terminal_row": "repaired interim",
	"no_evidence_chain_built_classic": "repaired interim",
	"terminal_leaves_dangling_reference": "repaired interim",
	"residue_and_original_both_live": "repaired interim",
	"threshold_baked_from_memory": "repaired interim",
	"hazard_preserved_or_repaired_unlabelled": "repaired interim",
}
## Interim terminal fate per evidenced chain,
## project-chosen, no remembered threshold baked
## as classic. No-evidence chains and unknown
## refused a terminal fate.
static func terminal_fate(chain: String) -> String:
	match chain:
		"rots_material":
			return "converted_to_remains_refuse"
		"generates_miasma_material":
			return "deleted_after_miasma"
		"evaporates_material":
			return "deleted_no_residue"
		"clothing_item_wear":
			return "destroyed_no_residue"
	return ""
## Pinned wear levels: plain/x/X/XX, value percent,
## fourth step destroys. Level from wear points.
static func wear_level(points: int) -> int:
	return mini(points / 806400, 4)
static func wear_value_percent(level: int) -> int:
	match level:
		0: return 100
		1: return 75
		2: return 50
		3: return 25
	return 0
## Pinned rot terminals per subject (DF2014).
static func rot_terminal(subject: String) -> String:
	match subject:
		"corpse": return "skeleton_persistent"
		"partial_corpse": return "partial_skeleton"
		"vermin_remains": return "vanishes_no_bones_no_miasma"
		"severed_part": return "bone_item"
	return ""
## Pinned liquid evaporation conditions (DF2014):
## depth 1/7 at normal underground temperature;
## deeper only in scorching heat; never 1/7 over 7/7.
static func liquid_evaporates(depth: int, scorching: bool, over_full: bool) -> bool:
	if over_full:
		return false
	return depth == 1 or scorching
static func is_evidenced_chain(chain: String) -> bool:
	return terminal_fate(chain) != ""
## Interim residue verdict: only the rot chain
## leaves remains, carrying a new identity; jobs,
## claims and designations never transfer to it.
static func residue_created(chain: String) -> bool:
	return chain == "rots_material"
static func references_transfer(chain: String) -> bool:
	if not is_evidenced_chain(chain):
		return false
	return false
## Interim ID verdict citing 20.21: the terminal
## item's ID is tombstoned and never reused while
## any reference can still resolve to it.
static func id_reused(chain: String) -> bool:
	if not is_evidenced_chain(chain):
		return false
	return false
## Interim cleanup order citing 18.12: every
## reference class releases before the terminal
## transition, never by iteration order.
static func cleanup_before_terminal(reference_class: String) -> bool:
	match reference_class:
		"jobs", "claims", "container_contents", "stockpile_membership", "worn_held_slots", "stocks_aggregate", "designations", "ownership", "schedules":
			return true
	return false
## Interim interruption verdict: a fired terminal
## transition is never reversed; arrest happens
## only before it, by the 14.27 same-tick consumer.
static func terminal_reversible(chain: String) -> bool:
	if not is_evidenced_chain(chain):
		return false
	return false
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"chain_census":
				behaviour = "every evidenced chain prints its row keyed by material template token interim, rot for the 34 [ROTS] templates, miasma as the separate [GENERATES_MIASMA] flag on 14, evaporation only for tears, spit and sweat, clothing wear as a presentation chain with no raw token, contents spoilage and generic liquid evaporation printing as no-evidence rows, no chain applying to a material whose template lacks its token and no chain inheriting another chain's terminal by default"
			"terminal_state":
				behaviour = "the terminal fate prints per chain interim, rot converting to remains or refuse, miasma material deleted after miasma, evaporating liquid deleted with no residue, worn clothing destroyed after XX with no rags, no single global decay-to-nothing rule deciding for every chain, a chain with stages but no terminal row incomplete and holding PARTIAL naming the missing row, no remembered threshold, stage count or probability baked in"
			"reference_cleanup":
				behaviour = "cleanup obligations print across jobs, claims, lists, relationships, inventories and schedules interim, hauling, eating, drinking and wearer jobs cancelled, material and ownership claims released, container contents and stockpile membership removed, worn and held slots cleared, stocks aggregates decremented under 19.27, forbid, dump and melt designations dying with the item, each reference class naming its cleanup owner and release order before the terminal transition following 18.12 and cited, cleanup by container or job-list iteration order forbidden, a terminal item still satisfying a job after its row says deleted a defect"
			"residue_identity":
				behaviour = "residue creation prints per chain interim, only the rot chain leaving remains under a new identity, jobs, claims and designations dying with the original and never transferring to the residue except under a printed transfer row, duplication of residue plus surviving original both live and countable forbidden, silent deletion of a residue the row says remains equally a defect"
			"id_slot_reuse":
				behaviour = "the ID and slot verdict prints under 20.21 interim, the terminal item's ID tombstoned and never reused while any job, list, container or stocks aggregate can still resolve to it, a residue never aliasing onto the original's references, slot reuse making a stale reference inspect or designate the wrong entity a correctness defect, never a lawful source of behaviour"
			"interruption_arrest":
				behaviour = "interruption, reversal and arrest print per chain interim, a fired terminal transition never reversed and arrest lawful only before it by the 14.27 same-tick consumer reaching the item first, citing 14.27 for cadence and restating none of it, no helpful default silently preserving or silently repairing a terminal fate"
			"observable_surface":
				behaviour = "the observable surface prints per chain interim, final presentation or disappearance, container and stockpile counts, stocks rows under 19.27 as estimates and never exact proof of terminal cleanup, worn and held slot presentation, any announcement or miasma-style marker the evidence names cited to its owner, the surface letting the player distinguish deleted, residue and worthless-but-present terminals and never listing or offering for a job an item the row says no longer exists, a marker or count surviving terminal cleanup a defect"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, wear evidenced only as an inventory presentation marker on still-worn items with no raw wear token and its terminal fate unpinned, whether worn items vanish, persist as rags or satisfy jobs at any terminal stage printing as no-evidence until an item is aged past its terminal stage in a staged run, neither hazard silently preserved by omission nor silently fixed by a helpful default, the printed row the only lawful source"
			"unevidenced_labelling":
				behaviour = "contents spoilage and generic liquid evaporation print as no-evidence chains interim in every state with no classic terminal row and no interim fate presented as a classic family member, terminal states, thresholds, residue identity, reference transfer and slot reuse likewise unevidenced, the A_INV_WEAR verb bind and wear presentation marker never promoted into a wear-terminal rule"
	return {"ok": true, "classic": false, "reachable": reachable, "chain_census": "chain census interim as rowed, token-keyed, none classic", "terminal_state": "terminal state interim as rowed, project-chosen, none classic", "reference_cleanup": "reference cleanup interim as rowed, before terminal, none classic", "residue_identity": "residue identity interim as rowed, new identity, none classic", "id_slot_reuse": "id slot reuse interim as rowed, tombstoned, none classic", "interruption_arrest": "interruption arrest interim as rowed, never reversed, none classic", "observable_surface": "observable surface interim as rowed, estimates not proof, none classic", "hazard_labelling": "hazard labelling interim as rowed, no-evidence printed, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, no classic terminal, none classic", "persistence": "persistence interim, terminal fate, residue identity and tombstoned ID survive save and load, a reload neither resurrecting the original nor reusing its slot nor reviving released references", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed, terminal or classic, an unrowed chain gets no invented terminal fate", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(chain_without_terminal_row: bool, no_evidence_chain_built_classic: bool, terminal_leaves_dangling_reference: bool, residue_and_original_both_live: bool, threshold_baked_from_memory: bool, hazard_preserved_or_repaired_unlabelled: bool) -> Dictionary:
	var flags: Array = []
	if chain_without_terminal_row:
		flags.append("evidenced degradation chain with no terminal state row")
	if no_evidence_chain_built_classic:
		flags.append("no-evidence chain built or presented as classic")
	if terminal_leaves_dangling_reference:
		flags.append("terminal transition leaving a job, claim or container slot referencing the vanished item")
	if residue_and_original_both_live:
		flags.append("residue and original both live and countable without a printed row")
	if threshold_baked_from_memory:
		flags.append("terminal threshold or stage count baked from memory")
	if hazard_preserved_or_repaired_unlabelled:
		flags.append("faithful hazard preserved or repaired without its labelled ruling row")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
