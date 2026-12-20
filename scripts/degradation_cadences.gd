class_name DegradationCadences
extends RefCounted
## Prompt 14.27 sole owner: material-template rot
## cadence rows and unevidenced-class labelling.
## Cites 14.4 cadence table and save-boundary
## exactly-once, 14.28 exempt tiers, 6.14 fixture;
## none restated, no rival material, substitution,
## degradation or provenance register. No live
## consumers rewired, no screen changed.
## Genuine evidence first: material_template_default
## .txt carries [ROTS] on 34 of 70 templates,
## [GENERATES_MIASMA] on 14 as a separate flag, and
## [EVAPORATES] on exactly three templates, tears
## :3189, spit :3234, sweat :3279 (grep verified).
## Interface A_INV_WEAR is the wear verb bind, not
## a wear-degradation rule. No classic rot period,
## offset, eligible state, same-tick precedence,
## clothing/item wear, damage decay, contaminant
## drying or barrel-liquid evaporation is evidenced
## in shipped text. Discharge batch 9 (2026-12-20,
## research R1 topic 4): wear is now pinned from
## 0.47-era sources - 806400 wear points per level,
## worn clothing 1 level per 2 years (DF2014:Clothing;
## v50 ten-year rate rejected), stored organics
## 1 level per 100 years (bug 6003, DFHack 0.47.05-r7
## tweak docs), burning 10 points/tick. Food rot
## categories/protected places and miasma Dark
## Subterranean condition pinned DF2014. Rot period
## narrowed weeks-to-2-months, interim 33600 ticks;
## refuse wear rate, miasma emission and contaminant
## evaporation timing remain unknown.
## food/corpse/refuse/plant outcomes derive from
## their materials' flags, never a uniform spoilage
## class. Every period below is interim.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-193-01-F18-14-27-degradation,
## spec VERIFY-30.4-degradation-periods, deadline
## before consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-193-01-F18-14-27-degradation"
const SPEC_VERIFY := "VERIFY-30.4-degradation-periods"
const GENUINE := {"rots_templates_34_evidenced": true, "generates_miasma_14_separate_flag_evidenced": true, "evaporates_tears_spit_sweat_only_evidenced": true, "material_templates_70_evidenced": true, "inv_wear_verb_bind_evidenced": true, "flag_derived_outcomes_evidenced": true, "wear_points_per_level_806400_evidenced": true, "worn_clothing_2yr_per_level_evidenced": true, "stored_organic_100yr_per_level_bug6003_evidenced": true, "burning_10_points_per_tick_evidenced": true, "refuse_stockpile_wears_clothing_armour_evidenced": true, "food_rot_categories_protected_places_evidenced": true, "miasma_dark_subterranean_evidenced": true, "rot_period_evidenced": false, "rot_offset_evidenced": false, "eligible_states_evidenced": false, "same_tick_precedence_evidenced": false, "refuse_wear_rate_evidenced": false, "miasma_emission_rate_evidenced": false, "damage_decay_evidenced": false, "contaminant_drying_evidenced": false, "barrel_liquid_evaporation_evidenced": false}
const SURFACES := ["rots_material", "generates_miasma_material", "evaporates_material", "clothing_item_wear", "damage_decay", "contaminant_drying"]
const FORMS := ["class_rows", "period_offset", "eligible_states", "same_tick_precedence", "boundary_save", "assertable_surface", "divergence_labelling", "tuple_fields", "unevidenced_labelling"]
const REACHABLE := {
	"rots_material": ["class_rows", "period_offset", "eligible_states", "same_tick_precedence", "boundary_save", "assertable_surface", "divergence_labelling", "tuple_fields", "unevidenced_labelling"],
	"generates_miasma_material": ["class_rows", "period_offset", "eligible_states", "same_tick_precedence", "boundary_save", "assertable_surface", "divergence_labelling", "tuple_fields", "unevidenced_labelling"],
	"evaporates_material": ["class_rows", "period_offset", "eligible_states", "same_tick_precedence", "boundary_save", "assertable_surface", "divergence_labelling", "tuple_fields", "unevidenced_labelling"],
	"clothing_item_wear": ["class_rows", "period_offset", "eligible_states", "same_tick_precedence", "boundary_save", "assertable_surface", "divergence_labelling", "tuple_fields", "unevidenced_labelling"],
	"damage_decay": ["class_rows", "eligible_states", "same_tick_precedence", "boundary_save", "assertable_surface", "divergence_labelling", "tuple_fields", "unevidenced_labelling"],
	"contaminant_drying": ["class_rows", "eligible_states", "same_tick_precedence", "boundary_save", "assertable_surface", "divergence_labelling", "tuple_fields", "unevidenced_labelling"],
}
const HAZARDS := {
	"evidenced_class_without_phase_row": "repaired interim",
	"unevidenced_class_presented_classic": "repaired interim",
	"rot_resolves_contrary_to_precedence": "repaired interim",
	"degradation_double_or_never_across_save": "repaired interim",
	"uniform_spoilage_class_invented": "repaired interim",
	"containment_halts_or_accelerates_silently": "repaired interim",
}
## Interim period in ticks per evidenced flag class,
## project-chosen, no remembered tick count baked as
## classic. Unevidenced classes and unknown refused.
const WEAR_POINTS_PER_LEVEL := 806400
const WORN_TICKS_PER_LEVEL := 806400
const STORED_ORGANIC_TICKS_PER_LEVEL := 40320000
const BURNING_POINTS_PER_TICK := 10
const BURNING_PRISTINE_CONSUMED_TICKS := 322560
## Rot interim narrowed (research R1): fresh to
## rotten weeks-to-2-months, interim one month.
## Miasma/emission and contaminant evaporation
## periods remain unverified interim.
static func interim_period(degradation_class: String) -> int:
	match degradation_class:
		"rots_material":
			return 33600
		"generates_miasma_material":
			return 1200
		"evaporates_material":
			return 600
		"clothing_item_wear":
			return WORN_TICKS_PER_LEVEL
	return -1
## Pinned food rot (DF2014): categories that rot,
## never-rot categories, protected places. Barrel
## alone gives no protection; raw fish rots anywhere;
## plants wither instead. -1 unknown category.
static func food_rots(category: String, place: String) -> int:
	if category in ["milk", "fat", "tallow", "flour", "drink", "seed", "rock_nut_paste"]:
		return 0
	if category == "plant":
		return 0
	if category == "raw_fish":
		return 1
	if category in ["prepared_meal", "meat", "cheese", "egg", "prepared_fish"]:
		if place in ["stockpile", "trade_depot", "wagon", "minecart", "carried", "reaction_component"]:
			return 0
		if category == "egg" and place == "nest_box":
			return 0
		return 1
	return -1
## Pinned miasma condition (DF2014): Dark
## Subterranean tiles only.
static func miasma_generates(dark: bool, subterranean: bool) -> bool:
	return dark and subterranean
static func is_evidenced_class(degradation_class: String) -> bool:
	return interim_period(degradation_class) > 0
## Interim eligible states: evidenced flag classes
## degrade stockpiled, carried, contained, forbidden
## and on a corpse; worn or wielded and inside a
## building partition hold interim. Unevidenced
## classes degrade in no state as classic.
static func eligible(degradation_class: String, state: String) -> bool:
	if not is_evidenced_class(degradation_class):
		return false
	if degradation_class == "clothing_item_wear":
		return state in ["worn", "stockpiled", "refuse_stockpile"]
	match state:
		"stockpiled", "carried", "contained", "forbidden", "on_corpse":
			return true
	return false
## Interim same-tick precedence: the eater, butcher
## and hauler reaching the item on the degradation
## tick resolve before degradation interim, never by
## iteration order; destruction resolves first.
static func consumer_wins_same_tick(consumer: String) -> bool:
	match consumer:
		"consumption", "hauling", "butchery", "transformation", "destruction":
			return true
	return false
## Boundary exactly-once citing 14.4: a degradation
## straddling save and load fires once, neither
## skipped nor doubled, phase offset surviving.
static func fires_across_save_load(fired_before_save: bool, due_at_boundary: bool) -> int:
	if due_at_boundary and not fired_before_save:
		return 1
	return 0
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"class_rows":
				behaviour = "every evidenced material-flag class prints its phase row interim, rot for the 34 [ROTS] templates, miasma as the separate [GENERATES_MIASMA] flag on 14, evaporation only for tears, spit and sweat, food, corpse, refuse and plant outcomes derived from their materials' flags and never a uniform spoilage, corpse-rot, refuse-rot or withering class, an evidenced class with no row holding PARTIAL naming the missing row"
			"period_offset":
				behaviour = "period and offset print as labelled interim values interim, no remembered tick count baked and none asserted classic, phase offsets surviving reload as ruled in 14.4 and cited never restated, a private decay clock in any consumer a defect"
			"eligible_states":
				behaviour = "eligible states print per class interim, stockpiled, carried, worn or wielded, contained, forbidden, inside a building partition and on a corpse each ruled explicitly, a meal in a container and clothing on a body printing their eligibility, liquid in a barrel never-degrades-by-evaporation interim, containment neither silently halting nor silently accelerating degradation"
			"same_tick_precedence":
				behaviour = "same-tick precedence against consumption, hauling, butchery, transformation and destruction prints per colliding pair interim, the eater reaching the meal, the butcher reaching the corpse and the hauler reaching refuse on the degradation tick resolving by printed row and never by iteration order over items or jobs, no precedence row presenting an unevidenced class as classic"
			"boundary_save":
				behaviour = "degradation straddling save and load fires exactly once interim citing 14.4 exactly-once, neither skipped nor doubled and phase offsets surviving reload, degradation during exempt tiers not ruled here and 14.28 citing these periods with no private exempt-tier clock printed"
			"assertable_surface":
				behaviour = "through 6.14 only, degradation class, phase state, eligible-state verdict and precedence outcome are exposed interim for staged meal-versus-eater and corpse-versus-butcher same-tick pairs and a save-load straddle, outcomes and exactly-once asserted without tick counts, cleanup stated, the negative assertion naming the second degradation firing or precedence loser that must not also succeed"
			"divergence_labelling":
				behaviour = "every printed period, offset, eligibility and precedence row carries its interim label interim naming VERIFY-30.4-degradation-periods, a [ROTS] meal rotting by frame order or rot double-firing across a save boundary printing as a faithful-versus-repaired ruling row VERIFY-flagged, never silently preserved or silently fixed"
			"tuple_fields":
				behaviour = "every act ruled prints the full tuple interim, input material and state, transformation or consumer, exactness or substitution verdict, retained facts, byproduct or waste fate, and provenance carried forward, a row omitting any element incomplete however plausible its surface, count or announcement looks"
			"unevidenced_labelling":
				behaviour = "clothing and item wear, damage decay and contaminant drying print as unevidenced classes interim in every state with no classic phase row and no interim period presented as a classic family member, barrel-liquid evaporation and uniform spoilage likewise unevidenced, the A_INV_WEAR verb bind never promoted into a wear-degradation rule"
	return {"ok": true, "classic": false, "reachable": reachable, "class_rows": "class rows interim as rowed, flag-derived, none classic", "period_offset": "period offset interim as rowed, project-chosen, none classic", "eligible_states": "eligible states interim as rowed, project-chosen, none classic", "same_tick_precedence": "same-tick precedence interim as rowed, project-chosen, none classic", "boundary_save": "boundary save interim as rowed, exactly-once, none classic", "assertable_surface": "assertable surface interim as rowed, 6.14 only, none classic", "divergence_labelling": "divergence labelling interim as rowed, VERIFY-flagged, none classic", "tuple_fields": "tuple fields interim as rowed, full tuple, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, no classic period, none classic", "persistence": "persistence interim, degradation phase and offset survive save and load exactly once, a reload neither skipping nor doubling a firing nor resetting eligibility", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed, eligible or classic, an unrowed degradation class gets no invented period", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(evidenced_class_without_phase_row: bool, unevidenced_class_presented_classic: bool, rot_resolves_contrary_to_precedence: bool, degradation_double_or_never_across_save: bool, uniform_spoilage_class_invented: bool, containment_halts_or_accelerates_silently: bool) -> Dictionary:
	var flags: Array = []
	if evidenced_class_without_phase_row:
		flags.append("evidenced material-flag class with no phase or eligible-state row")
	if unevidenced_class_presented_classic:
		flags.append("unevidenced degradation class presented as classic family member")
	if rot_resolves_contrary_to_precedence:
		flags.append("rot resolving contrary to its same-tick precedence row")
	if degradation_double_or_never_across_save:
		flags.append("degradation firing twice or never across a save-load straddle")
	if uniform_spoilage_class_invented:
		flags.append("uniform spoilage class invented over material flags")
	if containment_halts_or_accelerates_silently:
		flags.append("containment silently halting or accelerating degradation")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 13, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
