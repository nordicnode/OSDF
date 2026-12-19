class_name TemporalSideChannels
extends RefCounted
## Prompt 4.17 sole owner: renderer temporal side
## channels under ignorance. Host 4.11 draw order cited
## restated none; 4.12 minimap, 4.15 phase, 6.8 noise
## cited; knowledge template 70.34 cited never
## redefined, registers 140.20/444.17 cited by label.
## Genuine evidence (audit-b-4-6): captures prove the
## surfaces exist (minimap, overlay total Idlers: 17)
## but a single frame cannot show whether a hidden
## entity contributes to blink, phase, colour cycle,
## overlay total, minimap pulse or frame timing; no
## pulse/blink logic in genuine init/interface/g_src
## outside macro REC/PLAY (4.15). Minimap pulse
## existence itself unevidenced, not disproven. Every
## row candidate interim project-chosen non-classic
## behind VERIFY-40.16-4-17-knowledge; 70.34 not yet
## landed, rows labelled interim. No live consumer
## rewired; consumers cite this owner. PARTIAL.
const VERIFY_ROW := "VERIFY-40.16-4-17-knowledge"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const CHANNELS := ["blink", "animation_phase",
	"colour_cycle", "overlay_total", "minimap_pulse",
	"frame_timing"]
const CLASSES := ["undiscovered_ambusher",
	"undiscovered_thief", "undiscovered_snatcher",
	"creature_unrevealed",
	"corpse_item_contaminant_unrevealed",
	"hidden_tile_contents"]
const VIEWS := ["map", "overlay", "minimap",
	"announcement_and_totals"]
const HAZARDS := [
	["hidden_presence_inferable_unrowed_channel",
		"repaired-interim"],
	["channels_disagree_triangulating_hidden",
		"repaired-interim"],
	["frame_timing_varies_with_hidden_count",
		"repaired-interim"],
	["entitled_phase_modulated_by_hidden_neighbour",
		"repaired-interim"],
]

static func census() -> Array:
	var rows: Array = []
	for ch in CHANNELS:
		for cls in CLASSES:
			for v in VIEWS:
				rows.append(row(ch, cls, v))
	return rows

static func row(channel: String, cls: String,
		view: String) -> Dictionary:
	if not CHANNELS.has(channel) or not CLASSES.has(cls) \
			or not VIEWS.has(view):
		return {}
	var impossible := ""
	if channel == "minimap_pulse" and view != "minimap":
		impossible = "impossible: pulse channel renders " \
			+ "only in minimap view; existence itself " \
			+ "unevidenced genuine (interim)"
	if channel == "overlay_total" and view == "minimap":
		impossible = "impossible: overlay totals are not " \
			+ "a minimap surface, cited 4.12 (interim)"
	return {
		"subject_fact_host": channel + " of " + cls
			+ "; host Prompt 4.11 cited restated none",
		"knower_set": "player unknown; individual dwarf, "
			+ "fortress, civilisation, external reader "
			+ "no temporal surface (interim)",
		"per_knower_state": "player unknown until "
			+ "discovery moment cited 4.11; no believed-"
			+ "true/false temporal state (interim)",
		"learning_channel": "discovery or revelation "
			+ "moment only, cited 4.11; temporal channel "
			+ "itself teaches nothing (interim)",
		"display_action_ceiling": view
			+ " shows entitled content alone; ceiling "
			+ "per 70.34 terms (interim)",
		"leakage_verdict": "closed: masked with the glyph; "
			+ "no faithful leak rowed (interim)",
		"masking_verdict": "masked with the glyph",
		"inference_permitted": "no position inference, "
			+ "no count inference, stated in words",
		"consistency_rule": "map, overlay and minimap "
			+ "agree: same hidden entity contributes to "
			+ "none, no triangulation (interim)",
		"propagation_rumour": "no propagation, stated in "
			+ "words; hops none, distortion none, delay "
			+ "none, carrier none",
		"persistence_decay": "no temporal record persists; "
			+ "nothing to decay or forget (interim)",
		"correction_channel": "discovery moment corrects "
			+ "unknown to known; no stale or false-belief "
			+ "action permitted before it (interim)",
		"save_load_transfer": "no temporal side-channel "
			+ "state saved, loaded or transferred; phase "
			+ "basis cited 4.15/4.16 (interim)",
		"feedback_surface": "entitled entities blink, "
			+ "cycle and total as rowed; overlay total "
			+ "states entitled basis; interim never "
			+ "presented classic, no leak labelled "
			+ "because none rowed",
		"impossible": impossible,
		"verify": VERIFY_ROW,
		"label": INTERIM,
	}

static func hazards() -> Array:
	return HAZARDS.duplicate(true)

## Masked channels compute from entitled content alone.
## Hidden arguments are deliberately unused: sampling
## them would be a visible defect, and varying hidden
## count or position changes nothing observable.
static func overlay_total(entitled_count: int,
		_hidden_count: int) -> int:
	return entitled_count

static func blink_on(graphical_tick: int,
		_hidden_count: int) -> bool:
	return graphical_tick % 100 >= 50

static func phase_offset(snapshot_tick: int,
		_hidden_neighbours: int) -> int:
	return snapshot_tick % 100

static func colour_cycle_step(snapshot_tick: int,
		_hidden_count: int) -> int:
	return snapshot_tick % 16

static func minimap_pulse_on(graphical_tick: int,
		_hidden_count: int) -> bool:
	return graphical_tick % 100 >= 50

## Frame-cost class is a function of entitled work
## alone; hidden count never moves the class.
static func frame_cost_class(entitled_cells: int,
		_hidden_count: int) -> int:
	return entitled_cells / 1000
