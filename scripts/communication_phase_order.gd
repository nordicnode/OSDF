class_name CommunicationPhaseOrder
extends RefCounted
## Prompt 14.26 sole owner: intra-tick phase order,
## same-tick visibility and preemption for
## communication acts. Cites 14.3 hazard matrix,
## 14.8 player-input quantisation, 12.33 channel
## and range rows, 6.14 fixture; none restated, no
## rival channel, range, language or knowledge
## register. No live consumers rewired, no screen
## changed.
## Genuine evidence first: zero speech/telepath/
## same-tick/phase-order/preempt tokens in genuine
## 0.47.05 interface, d_init, init and
## announcements text (grep verified, 0 hits all
## four). Genuine pins: announcements header BOX
## pauses the game, P pauses, R recenters, D_D
## displayed at the bottom, UCR/UCR_A report
## routing; interface D_ANNOUNCE, D_REPORTS,
## D_PETITIONS and ANNOUNCE_ZOOM binds exist. No
## classic intra-tick phase order, same-tick
## visibility, preemption, input phase or speech
## range timing is evidenced; every phase below
## is interim, never asserted classic.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-192-01-F18-14-26-speech,
## spec VERIFY-29.12-same-tick-speech, deadline
## before consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-192-01-F18-14-26-speech"
const SPEC_VERIFY := "VERIFY-29.12-same-tick-speech"
const GENUINE := {"box_pauses_game_evidenced": true, "pause_flag_evidenced": true, "recenter_flag_evidenced": true, "bottom_display_flag_evidenced": true, "ucr_routing_evidenced": true, "announce_binds_evidenced": true, "phase_order_evidenced": false, "same_tick_visibility_evidenced": false, "preemption_evidenced": false, "input_phase_evidenced": false, "speech_range_timing_evidenced": false, "omniscience_evidenced": false}
const SURFACES := ["player_order", "speech", "alarm", "demand", "announcement", "report_delivery"]
const FORMS := ["phase_table", "same_tick_visibility", "preemption_rows", "input_quantisation", "determinism_hash", "assertable_surface", "divergence_labelling", "tuple_fields", "omniscience_ruling"]
const REACHABLE := {
	"player_order": ["phase_table", "same_tick_visibility", "preemption_rows", "input_quantisation", "determinism_hash", "assertable_surface", "divergence_labelling", "tuple_fields", "omniscience_ruling"],
	"speech": ["phase_table", "same_tick_visibility", "preemption_rows", "determinism_hash", "assertable_surface", "divergence_labelling", "tuple_fields", "omniscience_ruling"],
	"alarm": ["phase_table", "same_tick_visibility", "preemption_rows", "input_quantisation", "determinism_hash", "assertable_surface", "divergence_labelling", "tuple_fields", "omniscience_ruling"],
	"demand": ["phase_table", "same_tick_visibility", "preemption_rows", "input_quantisation", "determinism_hash", "assertable_surface", "divergence_labelling", "tuple_fields", "omniscience_ruling"],
	"announcement": ["phase_table", "same_tick_visibility", "preemption_rows", "determinism_hash", "assertable_surface", "divergence_labelling", "tuple_fields", "omniscience_ruling"],
	"report_delivery": ["phase_table", "same_tick_visibility", "preemption_rows", "determinism_hash", "assertable_surface", "divergence_labelling", "tuple_fields", "omniscience_ruling"],
}
const HAZARDS := {
	"act_resolves_contrary_to_phase_row": "repaired interim",
	"same_tick_ordering_nondeterministic": "repaired interim",
	"interim_order_presented_classic": "repaired interim",
	"telepathy_or_omniscience_by_default": "repaired interim",
	"preemption_left_to_subsystem_race": "repaired interim",
	"player_input_phase_privilege_unrowed": "repaired interim",
}
## Interim phase index per act class, project-chosen
## order, no phase asserted classic. Unknown refused.
static func phase_index(act_class: String) -> int:
	match act_class:
		"player_order":
			return 10
		"demand":
			return 20
		"speech":
			return 30
		"alarm":
			return 40
		"announcement":
			return 50
		"report_delivery":
			return 60
	return -1
## Interim same-tick visibility: an act is visible
## same-tick only to strictly later phases; the
## player sees announcement/report delivery in its
## own phase. Unknown class never visible.
static func visible_same_tick(source_class: String, observer_class: String) -> bool:
	var source_phase := phase_index(source_class)
	var observer_phase := phase_index(observer_class)
	if source_phase < 0 or observer_phase < 0:
		return false
	if observer_class == "player_order":
		return source_class == "announcement" or source_class == "report_delivery"
	return source_phase < observer_phase
## Interim preemption: speech begun before the
## speaker dies or the hearer leaves range does not
## complete; an order to a dwarf who dies that tick
## does not land; announcement and report delivery
## already minted survive the subject's death.
static func act_completes(act_class: String, preempting_event: String) -> bool:
	if phase_index(act_class) < 0:
		return false
	match preempting_event:
		"speaker_dies", "speaker_unconscious", "speaker_departs":
			return act_class == "announcement" or act_class == "report_delivery" or act_class == "alarm"
		"target_dies":
			return act_class != "player_order"
		"hearer_leaves_range":
			return act_class != "speech"
		"none":
			return true
	return false
## Determinism hash of the interim phase order, so a
## lawful-but-different ordering fails loudly.
static func order_hash(order: Array) -> int:
	var h := 5381
	for act_class in order:
		h = ((h * 33) ^ phase_index(String(act_class))) & 0x7fffffff
	return h
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"phase_table":
				behaviour = "every communication act class prints its interim phase within the tick, player order then demand then speech then alarm then announcement then report delivery, citing the 14.3 matrix without restating it, no phase asserted classic and an act class with no row holds PARTIAL naming the missing row, never resolving by implementer accident"
			"same_tick_visibility":
				behaviour = "an act resolved in its phase is visible same-tick only to acts in strictly later phases interim, alarm versus siege arrival and demand versus mandate expiry each printing which side sees the other first, the player seeing announcement and report delivery in their own phase and nothing earlier by omniscience"
			"preemption_rows":
				behaviour = "death, unconsciousness, departure and leaving channel range preempt by printed row interim citing 12.33 ranges, speech begun before the speaker dies does not complete, an order to a dwarf who dies that tick does not land, a hearer moving out of range mid-act does not receive it, minted announcement and report delivery surviving the subject's death, never a race between subsystems"
			"input_quantisation":
				behaviour = "a player order enters the act table at its printed phase interim citing 14.8 quantisation, pausing, speed changes or input during a phase never reordering it against deaths, alarms or demands, player input gaining no phase privilege beyond its row and replaying the same inputs reproducing the same ordering exactly"
			"determinism_hash":
				behaviour = "the interim phase order is hashed in determinism checks interim, so a lawful-but-different ordering fails loudly instead of passing silently, the hash exposed through 6.14 with act phases, visibility outcomes and preemption results for staged same-tick pairs"
			"assertable_surface":
				behaviour = "through 6.14 only, act phases, same-tick visibility outcomes, preemption results and the order hash are exposed interim for staged order-versus-death, alarm-versus-arrival and hearer-leaving-range pairs, cleanup stated, the negative assertion naming the fixture speech string that must not appear in the play world, gamelog, legends or records"
			"divergence_labelling":
				behaviour = "every printed phase, visibility and preemption row carries its interim label interim naming VERIFY-29.12-same-tick-speech, no ordering presented as classic without a quoted pin, player-omniscient-by-design printed as an explicit ruling where ruled and never smuggled as classic fact"
			"tuple_fields":
				behaviour = "every act ruled prints the full tuple interim, speaker or source, channel, range and occlusion, eligible perceiver or audience, delay, and comprehension or failure form, a row omitting any element incomplete however plausible its announcement, report or knowledge outcome looks, channel and range cited from 12.33 and never redefined"
			"omniscience_ruling":
				behaviour = "instant fortress-wide revelation, omniscient narration and perfect transmission print as faithful-versus-repaired ruling rows interim, VERIFY-flagged while classic behaviour is unevidenced, never silently preserved, silently fixed, or defaulted to telepathy or omniscience"
	return {"ok": true, "classic": false, "reachable": reachable, "phase_table": "phase table interim as rowed, project-chosen order, none classic", "same_tick_visibility": "same-tick visibility interim as rowed, project-chosen order, none classic", "preemption_rows": "preemption rows interim as rowed, project-chosen order, none classic", "input_quantisation": "input quantisation interim as rowed, project-chosen order, none classic", "determinism_hash": "determinism hash interim as rowed, project-chosen order, none classic", "assertable_surface": "assertable surface interim as rowed, project-chosen order, none classic", "divergence_labelling": "divergence labelling interim as rowed, project-chosen order, none classic", "tuple_fields": "tuple fields interim as rowed, project-chosen order, none classic", "omniscience_ruling": "omniscience ruling interim as rowed, project-chosen order, none classic", "persistence": "persistence interim, a communication act pending across save and load keeps its phase, visibility and preemption accounting exactly once, a reload neither reordering it against same-tick deaths nor delivering it twice", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed, visible or completed, an unrowed act class gets no invented phase", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(act_resolves_contrary_to_phase_row: bool, same_tick_ordering_nondeterministic: bool, interim_order_presented_classic: bool, telepathy_or_omniscience_by_default: bool, preemption_left_to_subsystem_race: bool, player_input_phase_privilege_unrowed: bool) -> Dictionary:
	var flags: Array = []
	if act_resolves_contrary_to_phase_row:
		flags.append("communication act resolving in a phase contrary to its row")
	if same_tick_ordering_nondeterministic:
		flags.append("same-tick ordering nondeterministic across replays")
	if interim_order_presented_classic:
		flags.append("interim order presented as classic ordering without a pin")
	if telepathy_or_omniscience_by_default:
		flags.append("telepathy or omniscience defaulted silently instead of ruled")
	if preemption_left_to_subsystem_race:
		flags.append("preemption outcome left to a race between subsystems")
	if player_input_phase_privilege_unrowed:
		flags.append("player input gaining phase privilege beyond its printed row")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
