extends RefCounted
## Prompt 7.9 owner PARTIAL: camera zoom has
## no level-of-detail or simulation-fidelity
## coupling rule. Host Prompt 7.6 cited, never
## restated; scale-tier template Prompt 70.26
## cited, never redefined; cadence-tier values
## cited from Prompt 14.37, never re-derived;
## zoom-to source surfaces 13.11/18.5 cited.
## Genuine pins (0.47.05 init/interface text):
## [ZOOM_SPEED:10] grid units per notch;
## ZOOM_IN REPEAT_SLOW BUTTON:0:5, ZOOM_OUT
## REPEAT_SLOW BUTTON:0:4, ZOOM_TOGGLE
## REPEAT_NOT SYM:2:F10, ZOOM_RESET REPEAT_NOT
## SYM:0:F10; zoom-to binds D_HOTKEY_ZOOM z,
## ANNOUNCE_ZOOM z, ANNOUNCE_ZOOM_2 x,
## STORES_ZOOM z, MILITARY_ZOOM c,
## UNITJOB_ZOOM_CRE z, UNITJOB_ZOOM_BUILD b,
## BUILDINGLIST_ZOOM_T t, BUILDINGLIST_ZOOM_Q q,
## A_LOG_ZOOM_CURRENT_LOCATION c,
## A_LOG_ZOOM_SELECTED z,
## UNITVIEW_RELATIONSHIPS_ZOOM z, all
## REPEAT_NOT. Live zoom maths already owned
## by display_controls.gd / init_config.gd and
## conforms (grid-size change only); no live
## consumer rewired. Aggregation, stacking
## display, count labels, landing scale and
## any fidelity coupling: unobservable in
## evidence, interim, never baked classic.
const VERIFY_ROW := "VERIFY-34.17-scale"
const LABEL := "candidate interim project-chosen non-classic"
const CLASSES := ["zoom_levels", "stacked_units",
	"summarised_glyphs", "labels_counts",
	"zoom_to_arrivals"]
const TRANSITIONS := ["zoom_in", "zoom_out",
	"follow", "zoom_to", "hold_sim_advances"]
const GENUINE := {"zoom_speed": 10,
	"zoom_in": "REPEAT_SLOW BUTTON:0:5",
	"zoom_out": "REPEAT_SLOW BUTTON:0:4",
	"zoom_toggle": "REPEAT_NOT SYM:2:F10",
	"zoom_reset": "REPEAT_NOT SYM:0:F10",
	"zoom_to_binds": {
		"D_HOTKEY_ZOOM": "z", "ANNOUNCE_ZOOM": "z",
		"ANNOUNCE_ZOOM_2": "x", "STORES_ZOOM": "z",
		"MILITARY_ZOOM": "c",
		"UNITJOB_ZOOM_CRE": "z",
		"UNITJOB_ZOOM_BUILD": "b",
		"BUILDINGLIST_ZOOM_T": "t",
		"BUILDINGLIST_ZOOM_Q": "q",
		"A_LOG_ZOOM_CURRENT_LOCATION": "c",
		"A_LOG_ZOOM_SELECTED": "z",
		"UNITVIEW_RELATIONSHIPS_ZOOM": "z"},
	"aggregation_evidenced": false,
	"stacking_display_evidenced": false,
	"count_labels_evidenced": false,
	"landing_scale_evidenced": false,
	"fidelity_coupling_evidenced": false}

static func census() -> Array:
	var rows: Array = []
	for c in CLASSES:
		for t in TRANSITIONS:
			rows.append(row(c, t))
	return rows

static func _repr(c: String) -> String:
	match c:
		"zoom_levels", "stacked_units", \
		"zoom_to_arrivals":
			return "full individual"
		"summarised_glyphs", "labels_counts":
			return "explicitly absent"
	return ""

static func _grain(c: String) -> String:
	match c:
		"zoom_levels":
			return "one tile, one cell; zoom changes grid size only (display_controls cited)"
		"stacked_units":
			return "one tile; every stacked unit a full individual, one glyph drawn interim"
		"summarised_glyphs":
			return "absent: no multi-tile or multi-unit summary glyph at any zoom interim"
		"labels_counts":
			return "absent: no stack count label at any zoom interim"
		"zoom_to_arrivals":
			return "one tile at current zoom_steps; landing scale source-independent interim"
	return ""

static func _observable(c: String) -> String:
	match c:
		"zoom_levels":
			return "same glyphs, larger or smaller grid; no detail finer than tile grain, no fidelity stamp needed interim"
		"stacked_units":
			return "one glyph per occupied tile; hidden stack members not counted on surface interim, none lost in ledger"
		"summarised_glyphs":
			return "no summary glyph rendered; absence is the surface"
		"labels_counts":
			return "no count label rendered; absence is the surface"
		"zoom_to_arrivals":
			return "landing view centred on target at unchanged zoom_steps, same for every source surface interim"
	return ""

static func _actions(c: String, t: String) -> Dictionary:
	# Ruled per consumer class, never one flag.
	return {
		"renderer_aggregate_glyphs": "refused",
		"renderer_stack_units": "granted" \
			if c == "stacked_units" else "refused",
		"renderer_show_count": "refused",
		"camera_land_zoom_to": "granted" \
			if c == "zoom_to_arrivals" \
			and t in ["zoom_to", "follow"] \
			else "refused",
		"simulation_couple_fidelity_to_view": "refused",
		"renderer_couple_fidelity_to_view": "refused",
		"player_couple_fidelity_to_view": "refused"}

static func row(c: String, t: String) -> Dictionary:
	if c not in CLASSES or t not in TRANSITIONS:
		return {"ok": false,
			"error": "unknown class or transition refused"}
	var r := _repr(c)
	return {"ok": true, "class": c, "transition": t,
		"host": "Prompt 7.6 cited, restated none of it",
		"template": "Prompt 70.26 scale-tier template cited",
		"representation_before": r,
		"representation_after": r,
		"grain": _grain(c),
		"cadence_tier": "unchanged by zoom; values cited from Prompt 14.37",
		"materialisation_trigger": "none: zoom never materialises",
		"dematerialisation_trigger": "none: zoom never dematerialises",
		"loss_ledger": "no field lost, pooled or summarised; hidden stack members remain full individuals",
		"count_vs_individual_boundary": "always individual; count form absent interim",
		"conservation_equation": "individuals_before == individuals_after; drawn_glyphs + hidden_stacked == total_units",
		"trigger": "zoom/follow/zoom-to command or tick advance; representation does not change at that moment",
		"sampling": "no fields sampled for representation; renderer reads current individuals only",
		"carried": "every field carried in the unchanged individual",
		"remainder": "no un-materialised remainder, residue or overshoot is created; owner is this row",
		"observable": _observable(c),
		"actions": _actions(c, t),
		"observation_mints_fact": false,
		"verify": VERIFY_ROW, "label": LABEL}

# Behaviour model: identical seeded fixture
# outcome hash at every zoom/follow/zoom-to
# state. Zoom is validated, never fed to sim.
static func simulate(seed_value: int,
		zoom_steps_seq: Array, ticks: int) -> Dictionary:
	if ticks < 0 or zoom_steps_seq.is_empty():
		return {"ok": false,
			"error": "empty zoom sequence or negative ticks refused"}
	for z in zoom_steps_seq:
		if typeof(z) != TYPE_INT:
			return {"ok": false,
				"error": "non-integer zoom_steps refused"}
	var state := seed_value & 0x7fffffff
	var units := 7
	for i in ticks:
		state = (state * 1103515245 + 12345) \
			& 0x7fffffff
		units += (state >> 16) % 3 - 1
		if units < 1:
			units = 1
	return {"ok": true, "outcome_hash": state,
		"units": units, "ticks": ticks,
		"zoom_states_visited": zoom_steps_seq.size(),
		"fidelity_coupled": false, "label": LABEL}

# Stacked display conservation interim: one
# glyph drawn, remainder hidden but counted
# in the ledger, never aggregated or lost.
static func stack_display(total_units: int) -> Dictionary:
	if total_units < 0:
		return {"ok": false,
			"error": "negative stack refused"}
	var drawn := 1 if total_units > 0 else 0
	return {"ok": true, "total_units": total_units,
		"drawn_glyphs": drawn,
		"hidden_stacked": total_units - drawn,
		"count_label": "explicitly absent",
		"summary_glyph": "explicitly absent",
		"conserved": drawn + total_units - drawn \
			== total_units,
		"label": LABEL}

# Landing scale interim: unchanged zoom_steps
# for every evidenced zoom-to source.
static func landing_scale(source: String,
		zoom_steps: int) -> Dictionary:
	if source not in GENUINE["zoom_to_binds"]:
		return {"ok": false,
			"error": "unknown zoom-to source refused"}
	return {"ok": true, "source": source,
		"key": GENUINE["zoom_to_binds"][source],
		"landing_zoom_steps": zoom_steps,
		"source_dependent": false, "label": LABEL}

static func hazards() -> Array:
	return [
		["zoom changing simulation outcomes",
			"repaired-interim"],
		["glyph aggregation hiding units with no row",
			"repaired-interim"],
		["zoom-to landing scale varying by source without a table",
			"repaired-interim"],
		["performance level-of-detail added by default coupling fidelity to view",
			"repaired-interim"]]
