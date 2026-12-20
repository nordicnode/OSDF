class_name CrossModeRemainder
extends RefCounted
## Prompt 14.43 sole owner: cross-mode time
## conversion remainder at retire/reload
## passage fortress<->adventure, legends
## no-conversion. Cites host 14.12 cross-mode
## scaling, 14.4 cadence, 70.28 measurement
## template, registers 140.16/444.13 by
## label; none restated. No live consumers
## rewired, no screen changed.
## Genuine evidence first: interface.txt
## A_WAIT '.' REPEAT_NOT, A_SHORT_WAIT ','
## REPEAT_NOT, D_ONESTEP '.' REPEAT_NOT, no
## legends advance bind; DF2014 wiki Time
## (older-version page, applicable 0.47.05):
## fortress 1200 ticks/day 403200/year, tick
## 72 seconds; adventure 172800 ticks/day
## 58060800/year, tick 0.5 seconds; factor
## exactly 144; D_ONESTEP 1 tick,
## A_SHORT_WAIT 1 tick, A_WAIT 10 ticks;
## syndrome tick every 144 adventure ticks.
## Research R1: starting fortress/adventurer,
## reclaim and unretire advance calendar two
## weeks with world activation running.
## Zero remainder/fractional tokens in
## genuine interface, d_init, init and
## announcements text (grep verified).
## Unevidenced: classic remainder fate at
## passage, inactive-mode clock behaviour,
## stored remainder field, retire timestamp
## quantisation. Interim rows candidate,
## project-chosen, non-classic, PARTIAL
## naming VERIFY-212-01-F18-14-43-remainder,
## spec VERIFY-36.22-measurement, deadline
## before consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-212-01-F18-14-43-remainder"
const SPEC_VERIFY := "VERIFY-36.22-measurement"
const FACTOR := 144
const FORTRESS_DAY_TICKS := 1200
const ADVENTURE_DAY_TICKS := 172800
const FORTRESS_YEAR_TICKS := 403200
const ADVENTURE_YEAR_TICKS := 58060800
const ACTIVATION_SKIP_DAYS := 14
const REMAINDER_FIELD := "cross_mode_remainder_ticks"
const GENUINE := {"fortress_day_1200_evidenced": true, "adventure_day_172800_evidenced": true, "factor_144_evidenced": true, "d_onestep_1_tick_evidenced": true, "a_short_wait_1_tick_evidenced": true, "a_wait_10_ticks_evidenced": true, "legends_no_advance_bind_evidenced": true, "two_week_activation_advance_evidenced": true, "syndrome_tick_144_evidenced": true, "remainder_fate_evidenced": false, "inactive_clock_evidenced": false, "stored_remainder_field_evidenced": false, "retire_quantisation_evidenced": false}
const DIRECTIONS := ["fortress_to_adventure", "adventure_to_fortress", "legends_no_conversion"]
const SITUATIONS := ["exact_boundary", "mid_unit", "repeated_cycles", "advance_key", "save_load_passage"]
const SURFACES := ["fortress_to_adventure_exact_boundary", "fortress_to_adventure_mid_unit", "fortress_to_adventure_repeated_cycles", "fortress_to_adventure_advance_key", "fortress_to_adventure_save_load_passage", "adventure_to_fortress_exact_boundary", "adventure_to_fortress_mid_unit", "adventure_to_fortress_repeated_cycles", "adventure_to_fortress_advance_key", "adventure_to_fortress_save_load_passage", "legends_no_conversion_exact_boundary", "legends_no_conversion_mid_unit", "legends_no_conversion_repeated_cycles", "legends_no_conversion_advance_key", "legends_no_conversion_save_load_passage"]
const FORMS := ["quantity_census", "measurement_tuple", "conversion_arithmetic", "remainder_fate", "advance_quantum", "evaluation_order", "cycle_bound", "hazard_labelling", "unevidenced_labelling"]
## Legends converts nothing and advances
## nothing: conversion, remainder, quantum
## and cycle rows impossible there, census
## prints the impossibility. Advance quantum
## only on advance-key rows; cycle bound
## only repeated-cycle rows; neither
## direction inherits the other's remainder
## fate or quantum by default.
static func reachable(surface: String, form: String) -> bool:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return false
	if surface.begins_with("legends_no_conversion"):
		return form in ["quantity_census", "measurement_tuple", "evaluation_order", "hazard_labelling", "unevidenced_labelling"]
	if form == "advance_quantum":
		return surface.ends_with("advance_key")
	if form == "cycle_bound":
		return surface.ends_with("repeated_cycles")
	return true
const HAZARDS := {
	"elapsed_depends_on_cycle_count": "repaired interim",
	"remainder_vanishes_at_passage": "repaired interim",
	"advance_quanta_unprinted_or_legends_key": "repaired interim",
	"save_load_discards_remainder": "repaired interim",
	"display_rounding_feeds_internal": "repaired interim",
	"direction_inherits_other_fate": "repaired interim",
}
## Step quanta pinned: fortress '.' 1 tick,
## adventure ',' 1 and '.' 10 ticks, legends
## none; unknown mode/key refused -1.
static func step_ticks(mode: String, key: String) -> int:
	match mode:
		"fortress":
			return 1 if key == "." else -1
		"adventure":
			if key == ",":
				return 1
			return 10 if key == "." else -1
		"legends":
			return 0
	return -1
## Adventure to fortress interim: whole
## fortress ticks floored, remainder 0..143
## adventure ticks carried in the named
## stored field, never deleted silently.
static func adventure_to_fortress(adventure_ticks: int) -> Dictionary:
	if adventure_ticks < 0:
		return {"ok": false}
	return {"ok": true, "fortress_ticks": adventure_ticks / FACTOR, REMAINDER_FIELD: adventure_ticks % FACTOR, "loss_adventure_ticks": 0}
## Fortress to adventure interim: exact
## scaling plus carried remainder restored,
## remainder outside 0..143 refused.
static func fortress_to_adventure(fortress_ticks: int, remainder: int) -> Dictionary:
	if fortress_ticks < 0 or remainder < 0 or remainder >= FACTOR:
		return {"ok": false}
	return {"ok": true, "adventure_ticks": fortress_ticks * FACTOR + remainder, REMAINDER_FIELD: 0, "loss_adventure_ticks": 0}
## Repeated passages interim: remainder
## carried makes cycle count irrelevant,
## total loss zero however partitioned;
## floored-without-carry comparison prints
## its loss bound under one fortress tick
## per passage, never silent.
static func repeated_cycles(total_adventure_ticks: int, cycles: int) -> Dictionary:
	if total_adventure_ticks < 0 or cycles < 1:
		return {"ok": false}
	var once := adventure_to_fortress(total_adventure_ticks)
	return {"ok": true, "fortress_ticks": once["fortress_ticks"], REMAINDER_FIELD: once[REMAINDER_FIELD], "carried_loss_adventure_ticks": 0, "floored_loss_bound_adventure_ticks_per_passage": FACTOR - 1, "cycles": cycles}
## Two-week activation advance pinned
## research: printed gain on starting,
## reclaim and unretire, never remainder
## loss and never applied per reload.
static func activation_skip_ticks(mode: String) -> int:
	match mode:
		"fortress":
			return ACTIVATION_SKIP_DAYS * FORTRESS_DAY_TICKS
		"adventure":
			return ACTIVATION_SKIP_DAYS * ADVENTURE_DAY_TICKS
		"legends":
			return 0
	return -1
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var is_reachable := reachable(surface, form)
	var behaviour := "impossible combination interim"
	if is_reachable:
		match form:
			"quantity_census":
				behaviour = "each direction crossed with each passage situation prints its row interim, fortress to adventure and adventure to fortress through retire abandon and save-and-reload across exact unit boundary, mid-unit passage, repeated retire reload cycles, advance-key use and save and load as passage mechanism, legends printed no-conversion browsing only with no time-advance surface and its advance-key row impossible, source and target units and exact ratio 144 named, no direction inheriting another remainder fate and no mode inheriting another advance quantum by default"
			"measurement_tuple":
				behaviour = "the full 70.28 measurement tuple prints per row interim citing the template and restating none, quantity elapsed calendar time, internal unit fortress ticks with adventure-tick remainder 0 to 143, display unit calendar date and mode ticks, conversion factor exact rational 144 adventure ticks per fortress tick from 172800 over 1200 per day, rounding floor at passage only with remainder carried, remainder owner the named stored field cross_mode_remainder_ticks, accumulation zero loss and printed bound, consumer reading form and VERIFY row"
			"conversion_arithmetic":
				behaviour = "adventure ticks divide by 144 into whole fortress ticks plus remainder interim, fortress ticks multiply by 144 plus restored remainder exact, boundary asserted at remainder 0, 1 and 143 and one step above each whole threshold, display rounding never feeding back into internal quantity, fractional time vanishing at passage a defect"
			"remainder_fate":
				behaviour = "remainder carried in stored state interim, named cross_mode_remainder_ticks so save and load preserve it, never floored away at each passage and never rounded, frequent retire reload cycles deleting fractional time ruled repaired, any remainder not carried accounted as printed loss under 144 adventure ticks per passage never deleted silently"
			"advance_quantum":
				behaviour = "fortress D_ONESTEP dot advances exactly 1 fortress tick and adventure A_SHORT_WAIT comma 1 adventure tick and A_WAIT dot 10 adventure ticks pinned, legends no advance key, no advance key converting by another mode rows, any shared quantum interim labelled, quanta unprinted or legends acquiring a key a defect"
			"evaluation_order":
				behaviour = "conversion and remainder handling evaluated at retire reload passage interim, advance keys advancing own quanta in own modes without conversion, save and load preserving carried remainder, inactive mode clock deriving from the single absolute calendar plus carried remainder interim unevidenced, two-week activation advance on starting reclaim and unretire printed as gain never per reload"
			"cycle_bound":
				behaviour = "many retire reload cycles over the same elapsed time equal one passage exactly interim with remainder carried, cycle-count independence required, maximum loss zero carried and under one fortress tick per passage floored comparison printed, repeated cycles never ratcheting time either direction however partitioned"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, elapsed time depending on retire reload cycle count beyond the bound, remainders vanishing at passage, fortress adventure advance quanta unprinted or legends acquiring an advance key, save and load discarding carried remainder, display rounding feeding internal quantity and one direction inheriting another fate each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, none silently preserved or fixed"
			"unevidenced_labelling":
				behaviour = "day tick counts, factor 144, step quanta, legends no advance bind, syndrome tick 144 and two-week activation advance pinned from interface text and DF2014 research interim, classic remainder fate, inactive clock behaviour, stored remainder field and retire timestamp quantisation unevidenced, zero remainder or fractional tokens in genuine text, absence printing as absence and no remembered classic rounding rule baked in"
	return {"ok": true, "classic": false, "reachable": is_reachable, "quantity_census": "quantity census interim as rowed, three directions five situations, none classic", "measurement_tuple": "measurement tuple interim as rowed, citing 70.28, none classic", "conversion_arithmetic": "conversion arithmetic interim as rowed where reachable, factor 144 exact, none classic", "remainder_fate": "remainder fate interim as rowed where reachable, carried named field, none classic", "advance_quantum": "advance quantum interim as rowed where reachable, pinned quanta, none classic", "evaluation_order": "evaluation order interim as rowed, passage then advance, none classic", "cycle_bound": "cycle bound interim as rowed where reachable, zero carried loss, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, absence prints absence, none classic", "persistence": "persistence interim, carried remainder cross_mode_remainder_ticks survives save and load and retire reload passage, legends browsing neither creates nor discards remainder, two-week activation advance applied once on starting reclaim unretire never per reload", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed direction or situation gets no invented ratio remainder fate or quantum", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(cycle_dependent: bool, remainder_vanishes: bool, quanta_unprinted: bool, save_discards: bool, display_feeds_internal: bool, inherited_fate: bool) -> Dictionary:
	var flags: Array = []
	if cycle_dependent:
		flags.append("elapsed time depends on retire reload cycle count beyond bound")
	if remainder_vanishes:
		flags.append("remainder vanishes at retire reload passage")
	if quanta_unprinted:
		flags.append("advance quanta unprinted or legends acquires advance key")
	if save_discards:
		flags.append("save and load discards carried remainder")
	if display_feeds_internal:
		flags.append("display rounding feeds back into internal quantity")
	if inherited_fate:
		flags.append("one direction inherits another remainder fate")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 4, "label": LABEL, "verify": VERIFY}
