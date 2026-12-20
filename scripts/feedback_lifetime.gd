class_name FeedbackLifetime
extends RefCounted
## Prompt 14.25 sole owner: minimum perceivable
## feedback lifetime (extends 14.3). Cites 14.3
## same-tick visibility, 11.7 alert clear semantics,
## 11.8 BOX staleness, announcement pause settings,
## 6.14 fixture; none restated, no rival timing,
## announcement or indicator register, no new
## feedback class invented. No live consumers
## rewired, no screen changed.
## Genuine evidence first: zero lifetime/perceiv/
## minimum-display tokens in genuine 0.47.05
## interface, d_init, init and announcements text
## (grep verified, 0 hits all four). Genuine pins:
## announcements header BOX pauses the game, P
## pauses, R recenters, D_D displayed at the
## bottom; init FPS_CAP:100, G_FPS_CAP:50, 0
## uncapped; interface D_ANNOUNCE and
## CLOSE_MEGA_ANNOUNCEMENT binds exist. No classic
## minimum display lifetime, mint-and-resolve
## composition, speed interaction or dismissal
## guarantee is evidenced; every duration below is
## interim, never asserted classic.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-191-01-F18-14-25-feedback,
## spec VRF-14.25-feedback-lifetime, deadline before
## consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-191-01-F18-14-25-feedback"
const SPEC_VERIFY := "VRF-14.25-feedback-lifetime"
const GENUINE := {"box_pauses_game_evidenced": true, "pause_flag_evidenced": true, "recenter_flag_evidenced": true, "bottom_display_flag_evidenced": true, "fps_cap_100_evidenced": true, "g_fps_cap_50_evidenced": true, "minimum_lifetime_evidenced": false, "mint_resolve_composition_evidenced": false, "speed_interaction_evidenced": false, "dismissal_guarantee_evidenced": false, "staleness_floor_evidenced": false, "perceivability_measure_evidenced": false}
const SURFACES := ["announcement_ticker_line", "alert_letter", "box_announcement", "transient_marker", "pause_on_event_feedback"]
const FORMS := ["lifetime_table", "lifetime_measure", "mint_resolve_composition", "speed_pause_interaction", "dismissal_fate", "staleness_boundary", "assertable_surface", "divergence_labelling", "log_record_preservation"]
const REACHABLE := {
	"announcement_ticker_line": ["lifetime_table", "lifetime_measure", "mint_resolve_composition", "speed_pause_interaction", "dismissal_fate", "staleness_boundary", "assertable_surface", "divergence_labelling", "log_record_preservation"],
	"alert_letter": ["lifetime_table", "lifetime_measure", "mint_resolve_composition", "speed_pause_interaction", "staleness_boundary", "assertable_surface", "divergence_labelling", "log_record_preservation"],
	"box_announcement": ["lifetime_table", "lifetime_measure", "mint_resolve_composition", "dismissal_fate", "staleness_boundary", "assertable_surface", "divergence_labelling", "log_record_preservation"],
	"transient_marker": ["lifetime_table", "lifetime_measure", "mint_resolve_composition", "speed_pause_interaction", "dismissal_fate", "staleness_boundary", "assertable_surface", "divergence_labelling"],
	"pause_on_event_feedback": ["lifetime_table", "lifetime_measure", "mint_resolve_composition", "speed_pause_interaction", "dismissal_fate", "staleness_boundary", "assertable_surface", "divergence_labelling", "log_record_preservation"],
}
const HAZARDS := {
	"minted_cleared_inside_minimum": "repaired interim",
	"speed_cancels_perceivability": "repaired interim",
	"covering_modal_counts_as_shown": "repaired interim",
	"suppression_rewrites_history": "repaired interim",
	"staleness_or_clear_reruled_here": "repaired interim",
	"unrowed_class_no_guarantee_by_omission": "repaired interim",
}
## Interim minimum rendered frames per class,
## project-chosen, no duration asserted classic.
## BOX and pause-on-event hold until dismissed or
## unpaused, minimum one rendered frame.
static func minimum_frames(feedback_class: String) -> int:
	match feedback_class:
		"announcement_ticker_line":
			return 50
		"alert_letter":
			return 50
		"transient_marker":
			return 25
		"box_announcement", "pause_on_event_feedback":
			return 1
	return -1
## Last frame feedback must remain perceivable:
## resolve frame, or mint plus minimum minus one,
## whichever is later. Unknown class refused.
static func held_until_frame(feedback_class: String, mint_frame: int, resolve_frame: int) -> int:
	var minimum := minimum_frames(feedback_class)
	if minimum < 0:
		return -1
	return maxi(resolve_frame, mint_frame + minimum - 1)
static func perceivable(feedback_class: String, mint_frame: int, last_rendered_frame: int) -> bool:
	var minimum := minimum_frames(feedback_class)
	if minimum < 0:
		return false
	return last_rendered_frame - mint_frame + 1 >= minimum
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"lifetime_table":
				behaviour = "every feedback class prints a minimum on-screen lifetime or a printed no-minimum ruling interim, ticker line and alert letter fifty rendered frames, transient marker twenty-five, BOX and pause-on-event held until dismissed or unpaused with a one-frame floor, no duration asserted classic and a class with no row holds PARTIAL naming the missing row, never no guarantee by omission"
			"lifetime_measure":
				behaviour = "the minimum is measured interim in rendered frames the player could actually see, not simulation ticks or wall-clock alone, so raising game speed or frame rate caps never shortens perceivability below the printed floor, frames covered by another modal never counted as shown"
			"mint_resolve_composition":
				behaviour = "a condition minted and resolved inside one tick or inside the printed minimum still produces its feedback for the full minimum interim, one verdict per class, suppression only by printed rule stating what the log, reports and legends still record, on-screen suppression never silently rewriting the historical record"
			"speed_pause_interaction":
				behaviour = "speeding up never shortens real-time perceivability below the minimum interim, pausing extends it, pause-on-event settings cited from their owners and never restated, the interaction row asserted under pause-on-event in the Check"
			"dismissal_fate":
				behaviour = "player dismissal, scrolling or opening another screen cancels the guarantee only where tabled interim, dismissal of a BOX is the player's own act and ends its hold, a covering modal never silently cancelling perceivability for classes beneath it"
			"staleness_boundary":
				behaviour = "feedback held for its minimum after its condition resolved never presents as current state beyond the 11.8 staleness ruling interim, alert letters held by lifetime follow 11.7 clear semantics with the lifetime as a printed floor, not a second clearing rule, where lifetime and staleness conflict the table prints which wins per class rather than render order deciding"
			"assertable_surface":
				behaviour = "through 6.14 only, mint tick, resolve tick, first and last rendered frame per feedback instance, and speed and pause state are exposed interim so the Check measures perceivable lifetime directly, cleanup stated, the negative assertion naming the fixture event string that must not appear in the play world, gamelog, legends or records"
			"divergence_labelling":
				behaviour = "every printed minimum carries its interim label interim naming VRF-14.25-feedback-lifetime, no duration presented as classic, a no-minimum ruling printed as a ruling and never smuggled in by omitting the class"
			"log_record_preservation":
				behaviour = "whatever the on-screen lifetime verdict, the announcement log, reports and legends record the event exactly as their owners rule interim, lifetime holding or suppression on screen never adding, removing or retargeting the historical record the player can later consult"
	return {"ok": true, "classic": false, "reachable": reachable, "lifetime_table": "lifetime table interim as rowed, minimum rendered frames project-chosen, none classic", "lifetime_measure": "lifetime measure interim as rowed, minimum rendered frames project-chosen, none classic", "mint_resolve_composition": "mint resolve composition interim as rowed, minimum rendered frames project-chosen, none classic", "speed_pause_interaction": "speed pause interaction interim as rowed, minimum rendered frames project-chosen, none classic", "dismissal_fate": "dismissal fate interim as rowed, minimum rendered frames project-chosen, none classic", "staleness_boundary": "staleness boundary interim as rowed, minimum rendered frames project-chosen, none classic", "assertable_surface": "assertable surface interim as rowed, minimum rendered frames project-chosen, none classic", "divergence_labelling": "divergence labelling interim as rowed, minimum rendered frames project-chosen, none classic", "log_record_preservation": "log record preservation interim as rowed, minimum rendered frames project-chosen, none classic", "persistence": "persistence interim, a feedback instance held for its minimum across save and load keeps its mint frame accounting exactly once, a reload neither restarting the minimum as a fresh event nor clearing it early", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed, guaranteed or no-minimum, an unrowed feedback class gets no invented duration", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(minted_cleared_inside_minimum: bool, speed_cancels_perceivability: bool, covering_modal_counts_as_shown: bool, suppression_rewrites_history: bool, staleness_or_clear_reruled_here: bool, unrowed_class_no_guarantee_by_omission: bool) -> Dictionary:
	var flags: Array = []
	if minted_cleared_inside_minimum:
		flags.append("feedback minted and cleared inside its printed minimum")
	if speed_cancels_perceivability:
		flags.append("game speed or frame rate silently cancelling perceivability")
	if covering_modal_counts_as_shown:
		flags.append("lifetime satisfied only while another modal covers the feedback")
	if suppression_rewrites_history:
		flags.append("on-screen suppression rewriting log, reports or legends history")
	if staleness_or_clear_reruled_here:
		flags.append("11.7 clear semantics or 11.8 staleness re-ruled here instead of cited")
	if unrowed_class_no_guarantee_by_omission:
		flags.append("feedback class with no row left with no lifetime guarantee by omission")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
