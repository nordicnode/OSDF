class_name PanelReversibilityForms
extends RefCounted

## Prompt 16.37 sole owner: panel
## reversibility forms -- room and zone
## designation undo, acted-on point of no
## return, designation restoration
## exactness, the reversibility layer
## only. Distinct file and class
## PanelReversibilityForms from Prompt
## 16.36 PanelCapacityForms
## (panel_capacity_forms.gd) and every
## earlier panel owner 16 to 16.35 named
## in that file and its predecessors,
## whose owners stay untouched and are
## re-validated preserved in the gate; no
## earlier panel designated-area
## reversibility-form owner existed.
##
## Cited never restated: host Prompt 16.36
## exactly as the spec states for 16.37,
## the single reversibility record
## template 70.52 (reversible subject and
## action, reversal mode undo, rollback,
## restore, compensate, repair, recreate
## or redo, point of no return, reversal
## window and deadline, who or what may
## reverse, exact versus approximate
## state restoration, side effects
## retained versus undone, partial
## reversal, reversal of reversal,
## reversal recording, boundary
## persistence, unknown and unmapped
## reversibility representation, VERIFY
## status per row), subordinate registers
## 140.37 and 444.34 by label only, and
## fixture contract 6.14. This insert
## mints no rival reversibility vocabulary
## and prints only its own rows
## instantiating the 70.52 template;
## built before 70.52 lands, its rows
## print labelled interim and the build
## reports PARTIAL naming 70.52.
##
## No faithful quirk -- goods hauled
## under interim settings teleported back
## on undo, a removed designation
## restored with bounds no row preserved,
## an absent prior occupant silently
## replaced in a restored assignment, or
## value gained during interim use erased
## by designation undo -- is silently
## preserved or fixed; each of the exactly
## 4 hazards is ruled repaired interim
## below, labelled interim, project-chosen
## and non-classic, and no 5th hazard is
## invented. PARTIAL naming the 1 open row
## VERIFY-57-01-F22-16-37-reversibility
## (owner Prompt 16.37, type EVIDENCE,
## deadline before consumers rely on this
## insert): classic 0.47.05 designation
## undo, acted-on point of no return,
## bounds and settings exactness and
## re-designation identity rules for every
## row below are unpinned, no remembered
## classic behaviour and no invented
## classic undo behaviour are baked in,
## every interim row is interim,
## project-chosen and non-classic, and
## while the row is open this prompt and
## its consumers report PARTIAL naming it,
## never pass. Owner not yet wired into
## any live panel system.

const PROMPT_OWNER := "16.37"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-57-01-F22-16-37-reversibility"
const VRF_IDS: Array[String] = [VRF_ID]
const SURFACES: Array[String] = [
	"room_zone_designation_removal",
	"stockpile_workshop_settings",
	"bed_seat_table_assignment",
	"panel_resizing_redesignation"]
const FORMS: Array[String] = [
	"reversible_subject",
	"reversal_mode",
	"point_of_no_return",
	"reversal_window",
	"reverser",
	"exactness_restoration",
	"side_effects_retained",
	"partial_reversal",
	"reversal_of_reversal",
	"reversal_recording"]
const STEPS: Array[String] = [
	"standing", "on_change",
	"across_boundary"]
const MATRIX := {
	"room_zone_designation_removal": {
		"reversible_subject": "subject_designation", "reversal_mode": "mode_designation",
		"point_of_no_return": "noreturn_designation", "reversal_window": "window_designation",
		"reverser": "reverser_designation", "exactness_restoration": "exactness_designation",
		"side_effects_retained": "retained_designation", "partial_reversal": "partial_designation",
		"reversal_of_reversal": "redo_designation", "reversal_recording": "recording_designation"
	},
	"stockpile_workshop_settings": {
		"reversible_subject": "subject_settings", "reversal_mode": "mode_settings",
		"point_of_no_return": "noreturn_settings", "reversal_window": "window_settings",
		"reverser": "reverser_settings", "exactness_restoration": "exactness_settings",
		"side_effects_retained": "retained_settings", "partial_reversal": "partial_settings",
		"reversal_of_reversal": "redo_settings", "reversal_recording": "recording_settings"
	},
	"bed_seat_table_assignment": {
		"reversible_subject": "subject_assignment", "reversal_mode": "mode_assignment",
		"point_of_no_return": "noreturn_assignment", "reversal_window": "window_assignment",
		"reverser": "reverser_assignment", "exactness_restoration": "exactness_assignment",
		"side_effects_retained": "retained_assignment", "partial_reversal": "partial_assignment",
		"reversal_of_reversal": "redo_assignment", "reversal_recording": "recording_assignment"
	},
	"panel_resizing_redesignation": {
		"reversible_subject": "subject_resizing", "reversal_mode": "mode_resizing",
		"point_of_no_return": "noreturn_resizing", "reversal_window": "window_resizing",
		"reverser": "reverser_resizing", "exactness_restoration": "exactness_resizing",
		"side_effects_retained": "retained_resizing", "partial_reversal": "partial_resizing",
		"reversal_of_reversal": "redo_resizing", "reversal_recording": "recording_resizing"
	}}
const SURFACE_ROWS := {
	"room_zone_designation_removal": {
		"identity": "reversibility identity interim: 1 room or zone designation or removal by room, zone, bounds, settings and assignee identity, before and after",
		"subject": "subject interim: the designation, removal or setting changed is the reversible subject and action, named with its bounds; no reversible subject in words where no reversal is rowed",
		"mode": "mode interim: undo, rollback, restore, compensate, repair, recreate or redo prints as rowed, or no mode in words; re-designating the same tiles prints redo or a new designation as rowed, never assumed either way",
		"noreturn": "point of no return interim: the acted-on point prints where occupants, stored goods or records have acted on the designation, or no point of no return in words; past that point reversal is refused or compensated as rowed",
		"window": "window interim: the reversal window and deadline print as rowed, or no window in words; an expired-window designation is never reversible and no window is invented",
		"reverser": "reverser interim: who or what may reverse prints as rowed, or no reverser in words; no-reversal rows carry no mode, window or reverser invented",
		"exactness": "exactness interim: restoration matches prior bounds, settings and assignees exactly only where a row preserved them; a removed designation restored with bounds no row preserved is rejected, and approximate restoration prints approximate, never exact",
		"retained": "retained interim: hauled goods, moved occupants, value and quality changes and records retained or undone print as rowed; goods hauled under interim settings teleported back on undo is rejected, and value gained during interim use erased by designation undo is rejected",
		"partial": "partial interim: a designation that partially restores prints which bounds, settings and assignees restored and which did not; partially-reversible distinct from reversible and irreversible",
		"redo": "redo interim: reversal of reversal and re-designation after removal print redo or a new designation as rowed; double reversal is ruled explicitly, never silently toggled",
		"recording": "recording interim: designation, removal, reversal, refusal, expiry, compensation, restoration and redo record with bounds, settings, assignees and acted-on state",
		"display": "reversibility display interim: the panel states designation, bounds, settings, assignees, acted-on state, mode, exactness, retained goods and reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal state"
	},
	"stockpile_workshop_settings": {
		"identity": "reversibility identity interim: 1 stockpile or workshop setting change by pile, workshop, settings and stored-good identity, before and after",
		"subject": "subject interim: the setting changed is the reversible subject and action, named with prior and interim settings; no reversible subject in words where no reversal is rowed",
		"mode": "mode interim: undo, rollback, restore, compensate, repair, recreate or redo prints as rowed per setting, or no mode in words; setting changes reverse independently only as rowed",
		"noreturn": "point of no return interim: the acted-on point prints once goods have been hauled or work done under interim settings, or no point of no return in words; settings restoration cannot recover what acted-on use consumed, as rowed",
		"window": "window interim: the reversal window and deadline print as rowed, or no window in words; an expired-window setting change is never reversible",
		"reverser": "reverser interim: who or what may reverse the setting prints as rowed, or no reverser in words; no-reversal rows carry no mode, window or reverser invented",
		"exactness": "exactness interim: restored settings match prior settings exactly only where a row preserved them; approximate restoration prints approximate, and compensated distinct from exactly restored",
		"retained": "retained interim: goods already hauled under interim settings stay put as rowed; goods hauled under interim settings teleported back on undo is rejected, and value gained during interim use erased by undo is rejected",
		"partial": "partial interim: settings that partially reverse print which settings restored and which did not; partially-reversible distinct from reversible and irreversible",
		"redo": "redo interim: re-applying interim settings after reversal prints redo or a new setting change as rowed; double reversal is ruled explicitly",
		"recording": "recording interim: setting change, reversal, refusal, expiry, compensation, restoration and redo record with prior and interim settings and hauled goods",
		"display": "reversibility display interim: the panel states designation, bounds, settings, assignees, acted-on state, mode, exactness, retained goods and reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal state"
	},
	"bed_seat_table_assignment": {
		"identity": "reversibility identity interim: 1 bed, seat or table assignment or unassignment by furnishing, room, prior assignee and substitute identity",
		"subject": "subject interim: the assignment or unassignment is the reversible subject and action, named with prior and current assignee; no reversible subject in words where no reversal is rowed",
		"mode": "mode interim: undo, rollback, restore, compensate, repair, recreate or redo prints as rowed, or no mode in words; unassigning restores the prior assignee only as rowed",
		"noreturn": "point of no return interim: the acted-on point prints where the prior occupant moved, died or took another room, or no point of no return in words; past that point restoration is approximate, compensated or refused as rowed",
		"window": "window interim: the reversal window and deadline print as rowed, or no window in words; an expired-window assignment is never reversible",
		"reverser": "reverser interim: who or what may reverse the assignment prints as rowed, or no reverser in words; no-reversal rows carry no mode, window or reverser invented",
		"exactness": "exactness interim: a restored assignment matches the prior assignee exactly only where that occupant is present and rowed; an absent prior occupant silently replaced in a restored assignment is rejected, and a substitute assignment prints approximate, never exact",
		"retained": "retained interim: moved occupants, value and quality changes and records retained or undone print as rowed; value gained during interim use erased by undo is rejected",
		"partial": "partial interim: an assignment that partially restores prints which furnishing and assignee restored and which did not; partially-reversible distinct from reversible and irreversible",
		"redo": "redo interim: re-assigning after unassignment prints redo or a new assignment as rowed; double reversal is ruled explicitly",
		"recording": "recording interim: assignment, unassignment, reversal, refusal, expiry, compensation, restoration and redo record with prior and current assignee and absence ruling",
		"display": "reversibility display interim: the panel states designation, bounds, settings, assignees, acted-on state, mode, exactness, retained goods and reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal state"
	},
	"panel_resizing_redesignation": {
		"identity": "reversibility identity interim: 1 panel-driven resizing or re-designation by room, zone, bounds before and after and assignee identity",
		"subject": "subject interim: the resize or re-designation is the reversible subject and action, named with bounds before and after; no reversible subject in words where no reversal is rowed",
		"mode": "mode interim: undo, rollback, restore, compensate, repair, recreate or redo prints as rowed, or no mode in words; re-designating the same tiles prints redo or a new designation as rowed",
		"noreturn": "point of no return interim: the acted-on point prints once occupants, stored goods or records have acted on the resized bounds, or no point of no return in words",
		"window": "window interim: the reversal window and deadline print as rowed, or no window in words; an expired-window resize is never reversible",
		"reverser": "reverser interim: who may reverse a change others already acted on prints as rowed, or no reverser in words; no-reversal rows carry no mode, window or reverser invented",
		"exactness": "exactness interim: restored bounds match prior bounds exactly only where a row preserved them; a removed designation restored with bounds no row preserved is rejected, approximate restoration prints approximate",
		"retained": "retained interim: value and quality changes from interim use are retained as rowed; value gained during interim use erased by designation undo is rejected, and goods hauled under interim settings teleported back on undo is rejected",
		"partial": "partial interim: a resize that partially reverses tile by tile prints which tiles restored and which did not; partially-reversible distinct from reversible and irreversible",
		"redo": "redo interim: reversal of reversal and re-designation after removal print redo or a new designation as rowed; double reversal is ruled explicitly, never silently toggled",
		"recording": "recording interim: resizing, re-designation, reversal, refusal, expiry, compensation, restoration and redo record with bounds, tiles, value and quality changes",
		"display": "reversibility display interim: the panel states designation, bounds, settings, assignees, acted-on state, mode, exactness, retained goods and reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal state"
	}
}
const FORM_ROWS := {
	"reversible_subject": {
		"template_form": "reversible subject and action interim in 70.52 terms: what may reverse, distinct from mode",
		"behaviour": "behaviour interim: every row names its subject or no reversible subject in words; no-reversal carries no mode, window or reverser; reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal each print as themselves"},
	"reversal_mode": {
		"template_form": "reversal mode interim in 70.52 terms: undo, rollback, restore, compensate, repair, recreate or redo, distinct from exactness",
		"behaviour": "behaviour interim: mode prints as rowed or no mode in words; compensated distinct from exactly restored and redo distinct from a new designation unless rowed; reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal each print as themselves"},
	"point_of_no_return": {
		"template_form": "point of no return interim in 70.52 terms: where acted-on use ends reversal, distinct from window",
		"behaviour": "behaviour interim: the acted-on point prints as rowed or no point of no return in words; irreversible and expired-window variants are never reversed; reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal each print as themselves"},
	"reversal_window": {
		"template_form": "reversal window and deadline interim in 70.52 terms: how long reversal stays open, distinct from point of no return",
		"behaviour": "behaviour interim: window prints as rowed or no window in words; expired-window distinct from reversible and no-reversal, and no window is invented; reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal each print as themselves"},
	"reverser": {
		"template_form": "who or what may reverse interim in 70.52 terms: the authorised reverser, distinct from subject",
		"behaviour": "behaviour interim: reverser prints as rowed or no reverser in words; a change others acted on reverses only by its rowed reverser; reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal each print as themselves"},
	"exactness_restoration": {
		"template_form": "exact versus approximate state restoration interim in 70.52 terms: bounds, settings and assignees matched, distinct from compensation",
		"behaviour": "behaviour interim: exact restoration needs a row preserving prior bounds, settings and assignees; a removed designation restored with bounds no row preserved is rejected and an absent prior occupant silently replaced is rejected; reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal each print as themselves"},
	"side_effects_retained": {
		"template_form": "side effects retained versus undone interim in 70.52 terms: hauled goods, moved occupants, value, quality and records, distinct from mode",
		"behaviour": "behaviour interim: retained effects print as rowed; goods hauled under interim settings teleported back on undo is rejected and value gained during interim use erased by undo is rejected; reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal each print as themselves"},
	"partial_reversal": {
		"template_form": "partial reversal interim in 70.52 terms: part restored, part not, distinct from compensation",
		"behaviour": "behaviour interim: partial reversal prints which bounds, settings, tiles and assignees restored; partially-reversible distinct from reversible, irreversible and compensated; reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal each print as themselves"},
	"reversal_of_reversal": {
		"template_form": "reversal of reversal interim in 70.52 terms: redo and double reversal, distinct from a new designation",
		"behaviour": "behaviour interim: redo prints as rowed and double reversal is ruled explicitly; redo distinct from restored and from a new designation unless rowed; reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal each print as themselves"},
	"reversal_recording": {
		"template_form": "reversal recording interim in 70.52 terms: the surviving record of subject, mode, window, exactness and retained effects, distinct from display",
		"behaviour": "behaviour interim: every reversal, refusal, expiry, partial reversal, compensation, restoration and redo records subject, mode, point of no return, window, reverser, exactness and retained effects; reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal each print as themselves"}
}
const UNKNOWN := "unknown and unmapped interim: a subject, mode, point of no return, window, reverser, exactness, retained-effects, partial-reversal or redo fact that is unmapped prints unknown reversibility with the missing fact named, distinct from no-reversal, where no reversal is rowed, and from irreversible; unknown reversibility is never shown as a general undo or reversible and gets no invented mode, window or reverser"
const BOUNDARY := "boundary persistence interim: save, load, retire, transform, transfer and mode transfer preserve subject, mode, point of no return, window, reverser, exactness, retained effects, partial reversal, redo and recording state exactly as rowed, or print the recomputation point; no boundary silently reverses, restores, compensates, redoes, expires or invents a reversal"
const JOINT := "joint reversibility interim: joint changes compose row-by-row per surface, form and step, and overlapping rooms, zones, piles, workshops and assignments each print their own subject, mode, exactness and retained-effects ruling with order and intermediate state, never ordering accident, and no reversal silently reverses, restores or redoes another designation"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a subject, mode, window, exactness or retained-effects claim only"
const COMPUTER := "decision and audit record interim: the designated-area owner decides reversibility state at designation, removal, setting change, assignment, resizing, reversal, refusal, expiry, partial reversal, compensation, restoration and redo commit, before any act it gates; the surviving record names the subject, mode, point of no return, window, reverser, exactness, retained goods, occupants, value and quality, partial outcome, redo ruling, observers and boundary outcome, so a disputed undo is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"goods_hauled_interim_teleported_back_undo": "repaired",
	"removed_designation_restored_bounds_no_row": "repaired",
	"absent_prior_occupant_silently_replaced_restored": "repaired",
	"value_gained_interim_erased_undo": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"reversible", "irreversible",
	"partially_reversible", "compensated",
	"restored", "redo", "expired_window",
	"no_reversal"]


static func reversibility_row(surface: String,
		form: String, step: String) -> Dictionary:
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if step not in STEPS:
		return {"standing": "rejected_unknown_step",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var behaviour := str(f["behaviour"])
	if step == "standing":
		behaviour += "; step standing interim: subject, mode, point of no return, window, reverser, exactness, retained effects, partial reversal and redo state prints as rowed"
	elif step == "on_change":
		behaviour += "; step on change interim: reversing, refusing, expiring, partially reversing, compensating, restoring, redoing and recording are rowed change events decided before any act they gate"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve reversibility state exactly as rowed or print the recomputation point, and never silently reverse, restore, compensate, redo, expire or invent a reversal at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"designated_area_identity": str(s["identity"]),
		"standing": standing,
		"reversibility_form": str(f["template_form"]),
		"reversible_subject": str(s["subject"]),
		"reversal_mode": str(s["mode"]),
		"point_of_no_return": str(s["noreturn"]),
		"reversal_window": str(s["window"]),
		"reverser": str(s["reverser"]),
		"exactness_restoration": str(s["exactness"]),
		"side_effects_retained": str(s["retained"]),
		"partial_reversal": str(s["partial"]),
		"reversal_of_reversal": str(s["redo"]),
		"reversal_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_reversibility": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed reversibility shows no invented mode, window or reverser, where a row grants no surface no surface prints in words, and no surface presents interim as classic, compensated as exactly restored, expired-window as reversible, or unmapped reversibility as a general undo",
		"template_cited": "70.52",
		"host_cited": "16.36",
		"parallel_registers_cited": "140.37 and 444.34 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged reversible, irreversible, partially-reversible, compensated, restored, redo, expired-window and no-reversal designations, settings, assignments and resizings taken through reversal, refusal, expiry, partial reversal, compensation, restoration, redo and boundary steps as negative controls for each other",
			"negative_assertions": [
				"goods hauled under interim settings are teleported back on undo",
				"a removed designation is restored with bounds no row preserved",
				"an absent prior occupant is silently replaced in a restored assignment",
				"value gained during interim use is erased by designation undo",
				"reversible collapses with irreversible, partially-reversible with compensated, restored with redo, or expired-window with no-reversal without a row",
				"an irreversible or expired-window variant is reversed, or compensated prints as exactly restored",
				"a no-reversal row carries a mode, window or reverser",
				"exact restoration prints without a row preserving prior bounds, settings and assignees, or approximate prints as exact",
				"unknown reversibility prints as a general undo or reversible, or invented classic undo behaviour is printed",
				"rival vocabulary against 70.52, host 16.36 restated, a row lacks 70.52 fields, or an interim reversibility rule is presented as classic"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs

static func census() -> Dictionary:
	var counts := {}
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var standing := str(reversibility_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var by_prefix := {}
	for standing in counts:
		var prefix := str(standing).split("_")[0]
		by_prefix[prefix] = int(by_prefix.get(prefix, 0)) + int(counts[standing])
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() * STEPS.size(),
		"subject_rows": int(by_prefix.get("subject", 0)),
		"mode_rows": int(by_prefix.get("mode", 0)),
		"noreturn_rows": int(by_prefix.get("noreturn", 0)),
		"window_rows": int(by_prefix.get("window", 0)),
		"reverser_rows": int(by_prefix.get("reverser", 0)),
		"exactness_rows": int(by_prefix.get("exactness", 0)),
		"retained_rows": int(by_prefix.get("retained", 0)),
		"partial_rows": int(by_prefix.get("partial", 0)),
		"redo_rows": int(by_prefix.get("redo", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 10 \
			or int(c["steps"]) != 3 or int(c["rows"]) != 120 \
			or int(c["subject_rows"]) != 12 \
			or int(c["mode_rows"]) != 12 \
			or int(c["noreturn_rows"]) != 12 \
			or int(c["window_rows"]) != 12 \
			or int(c["reverser_rows"]) != 12 \
			or int(c["exactness_rows"]) != 12 \
			or int(c["retained_rows"]) != 12 \
			or int(c["partial_rows"]) != 12 \
			or int(c["redo_rows"]) != 12 \
			or int(c["recording_rows"]) != 12 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := reversibility_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["reversibility_form"]).is_empty() \
						or not str(r["reversible_subject"]).contains("subject") \
						or not str(r["reversal_mode"]).contains("mode") \
						or not str(r["point_of_no_return"]).contains("point of no return") \
						or not str(r["reversal_window"]).contains("window") \
						or not str(r["reverser"]).contains("reverser") \
						or not str(r["exactness_restoration"]).contains("exact") \
						or not str(r["side_effects_retained"]).contains("retained") \
						or not str(r["partial_reversal"]).contains("partial") \
						or not str(r["reversal_of_reversal"]).contains("redo") \
						or not str(r["reversal_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never shown as a general undo") \
						or not str(r["joint_reversibility"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented mode, window or reverser") \
						or str(r["template_cited"]) != "70.52" \
						or str(r["host_cited"]) != "16.36" \
						or str(r["parallel_registers_cited"]) != "140.37 and 444.34 by label only" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var pile := reversibility_row("stockpile_workshop_settings", "side_effects_retained", "standing")
	if not str(pile["side_effects_retained"]).contains("goods hauled under interim settings teleported back on undo is rejected") \
			or not str(pile["side_effects_retained"]).contains("stay put"):
		errs.append("hauled goods teleport")
	var desig := reversibility_row("room_zone_designation_removal", "exactness_restoration", "standing")
	if not str(desig["exactness_restoration"]).contains("a removed designation restored with bounds no row preserved is rejected"):
		errs.append("restored bounds")
	var bed := reversibility_row("bed_seat_table_assignment", "exactness_restoration", "standing")
	if not str(bed["exactness_restoration"]).contains("an absent prior occupant silently replaced in a restored assignment is rejected"):
		errs.append("absent occupant")
	var resize := reversibility_row("panel_resizing_redesignation", "side_effects_retained", "standing")
	if not str(resize["side_effects_retained"]).contains("value gained during interim use erased by designation undo is rejected"):
		errs.append("value erased")
	var boundary := reversibility_row("room_zone_designation_removal", "reversal_mode", "across_boundary")
	if not str(boundary["behaviour"]).contains("never silently reverse, restore, compensate, redo, expire or invent"):
		errs.append("boundary reversibility")
	if str(reversibility_row("nope", "reversible_subject", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(reversibility_row("room_zone_designation_removal", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(reversibility_row("room_zone_designation_removal", "reversible_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 4:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

