class_name FrameStateBasis
extends RefCounted
## Prompt 4.16 sole owner: frame state basis Prompt 4
## leaves unruled. Cites 4.5 draw order, 4.15 phase,
## 24.5 tileset swap, 70.31 concurrency tuple,
## 140.19/444.16 registers, 14.5 order key; none
## restated, no rival vocabulary minted.
## Genuine evidence (audit-b-4-6): graphics layer
## serialised — g_src/enabler.cpp:285 async_loop,
## 313 render case, 316 swap_arrays, 319 render_things,
## 337 mainloop same loop never parallel; input pauses
## sim first enabler.cpp:435-437 pause_async_loop;
## init.txt FPS_CAP:100 G_FPS_CAP:50 separate caps.
## Those sub-rows genuine-pinned. Per-element basis
## inside closed viewscreen render, exactly-once in
## move/death, announcement-vs-map tick agreement
## unpinned: interim candidate project-chosen
## non-classic behind VERIFY-39.17-4-16-concurrency.
## Live Godot _process/_input/_draw are main-thread
## serialised, conforming in form; no consumer rewired
## to cite this owner yet. PARTIAL.
const VERIFY_ROW := "VERIFY-39.17-4-16-concurrency"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const GENUINE := "genuine-pinned g_src/enabler.cpp + init.txt caps"
const CLASSES := ["terrain", "entities", "overlays",
	"announcements", "minimap", "menu_text",
	"animation_phase", "tileset_atlas"]
const BOUNDARIES := ["within_tick", "tick_boundary",
	"graphical_frame_no_tick", "multiple_ticks",
	"pause_step", "save_load"]
const HAZARDS := [
	["one_frame_mixing_two_ticks", "repaired-interim"],
	["entity_drawn_twice_or_not_at_all_in_move", "repaired-interim"],
	["announcement_state_ahead_of_map_state", "repaired-interim"],
	["mid_frame_input_alters_composing_frame", "repaired-interim"],
	["tileset_swap_mixes_atlases_in_frame", "repaired-interim"],
]

static func census() -> Array:
	var rows: Array = []
	for c in CLASSES:
		for b in BOUNDARIES:
			rows.append(row(c, b))
	return rows

static func row(cls: String, boundary: String) -> Dictionary:
	if not CLASSES.has(cls) or not BOUNDARIES.has(boundary):
		return {}
	var impossible := ""
	if cls == "tileset_atlas" and boundary == "within_tick":
		impossible = "impossible: atlas swap lands only at frame boundary, cited 24.5"
	return {
		"operation_reader_host": "frame composition reads " + cls + "; host Prompt 4 cited restated none",
		"actors_systems": "simulation tick writer, frame composer, input queue",
		"processing_order_key": "phase then subsystem then stable id, cited 14.5; random tie-break cited 70.30",
		"read_basis": "tick-start snapshot, named snapshot tick N, never live",
		"state_basis_words": "snapshot tick N for " + cls + " at " + boundary,
		"atomic_unit": "one whole frame composition",
		"observable_intermediates": "no observable intermediate, stated in words",
		"simultaneous_claim": "no competing claim inside composition; tick writer waits, loser fate deferred to tick N+1",
		"deferred_queue": "input and tileset swap enqueue mid-frame, execute at next frame boundary, chain bound one frame",
		"exactly_once": "entity drawn exactly once per frame; scope across pause save load activation stated",
		"permutation_invariance": "permuting entity list or cell scan order changes no frame except 4.5 stated dependence",
		"animation_phase_basis": "phase of snapshot tick N, agreeing with position, cited 4.15",
		"input_effective_tick": "next tick after composing frame, never current frame",
		"visible_internal_boundary": "no tick marker beyond genuine surfaces; internal basis queue order never shown; interim never presented classic",
		"impossible": impossible,
		"verify": VERIFY_ROW,
		"label": GENUINE if cls in ["terrain", "entities"] and boundary == "tick_boundary" else INTERIM,
	}

static func hazards() -> Array:
	return HAZARDS.duplicate(true)

## Freeze one snapshot tick; later live mutation of the
## source cannot alter the composing frame.
static func compose(snapshot: Dictionary) -> Dictionary:
	return snapshot.duplicate(true)

## Exactly-once: stable-id order, duplicates refused by
## keeping first occurrence only, permutation invariant.
static func draw_list(entity_ids: Array) -> Array:
	var seen := {}
	var out: Array = []
	var sorted := entity_ids.duplicate()
	sorted.sort()
	for id in sorted:
		if not seen.has(id):
			seen[id] = true
			out.append(id)
	return out

static func input_effective_tick(composing_tick: int) -> int:
	return composing_tick + 1

static func tileset_effective_frame(composing_frame: int) -> int:
	return composing_frame + 1
