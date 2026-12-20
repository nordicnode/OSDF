class_name ReportPropagationForms
extends RefCounted
## Prompt 13.49 sole owner: report propagation forms.
## Host Prompt 13.48 cited, restated none; cites
## causality 42 and custody 61 (source/medium),
## topology 51 and granularity 63 (direction/reach),
## measurement 36 and feedback 65 (speed/attenuation),
## boundary 45 and capacity 56 (barrier/amplification),
## lifecycle 41 and absence 43 (extinction),
## provenance 48 (recording), 70.61 propagation
## template, registers 140.46/444.43 by label; none
## restated. No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D; interface.txt :1099
## D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero propagat/attenuat/extinct/diffus/amplif/latent/
## contained/barrier tokens in genuine announcements,
## interface and d_init text (grep verified; spread hits
## are :329 RUMOR_SPREAD announcement and d_init :45-46
## WALKING_SPREADS_SPATTER_DWF/ADV, neither a report
## propagation rule). No propagating subject, source,
## medium, spread rule, direction/reach, speed,
## attenuation, barrier, amplification, extinction or
## propagation recording rule is evidenced for reports,
## and no classic report propagation behaviour exists
## to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-66-01-F19-13-49-propagation,
## VERIFY-146-01-F18-13-49-propagation, template 70.61.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-146-01-F18-13-49-propagation"
const SPEC_VERIFY := "VERIFY-66-01-F19-13-49-propagation"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "propagating_subject_evidenced": false, "source_origin_evidenced": false, "medium_carrier_evidenced": false, "spread_rule_evidenced": false, "direction_reach_evidenced": false, "speed_rate_evidenced": false, "attenuation_decay_evidenced": false, "barrier_blocking_evidenced": false, "amplification_evidenced": false, "extinction_end_condition_evidenced": false, "propagation_recording_evidenced": false}
const SURFACES := ["report_generation", "announcement_display", "combat_and_sparring_report_retention", "report_filtering", "report_persistence"]
const FORMS := ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_generation": ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"],
	"announcement_display": ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"],
	"combat_and_sparring_report_retention": ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"],
	"report_filtering": ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "extinction_end_condition", "propagation_recording"],
	"report_persistence": ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"],
}
const HAZARDS := {
	"one_event_propagates_every_category_single_promised": "repaired interim",
	"filtered_dismissed_reappears_reannounces_after_load": "repaired interim",
	"spread_resumes_after_load_extinct_source": "repaired interim",
	"latency_mistaken_extinction_dormant_discarded": "repaired interim",
	"blocked_presented_propagating_latent_extinct_contained_extinct": "repaired interim",
	"speed_attenuation_invented_amplification_collapsed_attenuation": "repaired interim",
}
## One census row interim: surface x propagation form,
## full 70.61 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"propagating_subject":
				behaviour = "the propagating subject, a report entry, an announcement flag or a retained record, is printed interim, propagating distinct from contained, contained from blocked, blocked from attenuating, attenuating from amplifying, amplifying from diffusing, diffusing from directed, directed from extinct, extinct from latent, latent from no-propagation, contained from extinct, blocked from propagating, absence of a source, a medium, a barrier or an extinction path stated in words never left blank, a surface with no propagation rowed explicitly rather than omitted"
			"source_origin":
				behaviour = "the source or origin, drawn from a reported event, a generated announcement or a loaded report set as rowed, is printed interim citing causality (round 42) and custody (round 61), spread never seeded from an unrowed source, spread never resuming after save and load from a source already rowed extinct"
			"medium_carrier":
				behaviour = "the medium or carrier, drawn from the report list, the announcement display, a saved record set or a filter view as rowed, is printed interim citing causality (round 42) and custody (round 61), spread never travelling through an unrowed medium, one event never propagating into every report category while its row promised a single category"
			"spread_rule":
				behaviour = "the spread rule, contact, adjacency, flow, airborne, social or signal as rowed, is printed interim, a filtered or dismissed report never reappearing and re-announcing itself after load contrary to rows"
			"direction_reach":
				behaviour = "direction and reach, how far spread travels and in what direction, are printed interim citing topology (round 51) and granularity (round 63), a reload never silently extending live spread beyond its rowed reach"
			"speed_rate":
				behaviour = "speed or rate, how fast spread advances, is printed interim citing measurement (round 36) and feedback (round 65), speed never invented contrary to rows"
			"attenuation_decay":
				behaviour = "attenuation or decay with distance or time is printed interim citing measurement (round 36) and feedback (round 65), attenuation never invented contrary to rows and never collapsed into amplification"
			"barrier_blocking":
				behaviour = "barrier or blocking, what holds spread back and what happens on meeting each rowed barrier, is printed interim citing boundary (round 45) and capacity (round 56), blocked never presented as propagating, contained spread held in place without ending it and never presented as extinct"
			"amplification":
				behaviour = "amplification, what strengthens spread and by how much, is printed interim citing boundary (round 45) and capacity (round 56), amplification never collapsed into attenuation"
			"extinction_end_condition":
				behaviour = "the extinction or end condition is printed interim citing lifecycle (round 41) and absence (round 43), latent never presented as extinct, latency never mistaken for extinction so a dormant subject is discarded while its row promised later spread, a reload never restarting extinct spread"
			"propagation_recording":
				behaviour = "propagation recording is printed interim citing provenance (round 48), whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives and how long it is retained stated, no-propagation never carrying a source, medium, spread, speed, attenuation, barrier, amplification or extinction ruling"
	return {"ok": true, "classic": false, "reachable": reachable, "propagating_subject": "propagating subject interim (report entry/announcement flag/retained record), no subject stated in words where that is the ruling, propagating distinct from contained, latent from extinct, no-propagation from latent", "source_origin": "source/origin interim (reported event/generated announcement/loaded report set as rowed), no source stated in words where that is the ruling", "medium_carrier": "medium/carrier interim (report list/announcement display/saved record set/filter view as rowed), no medium stated in words where that is the ruling", "spread_rule": "spread rule interim (contact/adjacency/flow/airborne/social/signal as rowed), no spread rule stated in words where that is the ruling", "direction_reach": "direction/reach interim, no reach stated in words where that is the ruling, diffusing distinct from directed", "speed_rate": "speed/rate interim, no speed stated in words where that is the ruling", "attenuation_decay": "attenuation/decay with distance or time interim, attenuating distinct from amplifying, no attenuation stated in words where that is the ruling", "barrier_blocking": "barrier/blocking interim, blocked distinct from propagating, contained distinct from extinct, no barrier stated in words where that is the ruling", "amplification": "amplification interim, amplifying distinct from attenuating, no amplification stated in words where that is the ruling", "extinction_end_condition": "extinction/end condition interim, extinct distinct from latent and from contained, no extinction path stated in words where that is the ruling", "propagation_recording": "propagation recording interim, no record stated in words where that is the ruling, no-propagation never carrying a source, medium, spread, speed, attenuation, barrier, amplification or extinction ruling", "persistence": "persistence across save, load, transform and transfer interim, source identity, current reach, accumulated attenuation, latency and barrier state preserved or recomputation, discard or reseed point printed, origin, spread, block and extinct rowed transitions, a reload neither restarting extinct spread nor silently extending live spread beyond its rowed reach, a contradicted row reopens its Check", "unknown_propagation": "unknown propagation interim, unknown represented unknown, never shown as propagating, contained, extinct or no-propagation, unrowed propagation gets no invented source, medium, speed or attenuation ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Propagation assessment interim: one event into every
## category, filtered or dismissed reappearing after
## load, spread resuming from an extinct source,
## latency mistaken for extinction, blocked as
## propagating or latent/contained as extinct, speed
## or attenuation invented or amplification collapsed
## into attenuation flagged.
static func assess(one_event_propagates_every_category_single_promised: bool, filtered_dismissed_reappears_reannounces_after_load: bool, spread_resumes_after_load_extinct_source: bool, latency_mistaken_extinction_dormant_discarded: bool, blocked_presented_propagating_latent_extinct_contained_extinct: bool, speed_attenuation_invented_amplification_collapsed_attenuation: bool) -> Dictionary:
	var flags: Array = []
	if one_event_propagates_every_category_single_promised:
		flags.append("one event propagating into every report category while its row promised a single category")
	if filtered_dismissed_reappears_reannounces_after_load:
		flags.append("a filtered or dismissed report reappearing and re-announcing itself after load")
	if spread_resumes_after_load_extinct_source:
		flags.append("spread resuming after save and load from a source already rowed extinct")
	if latency_mistaken_extinction_dormant_discarded:
		flags.append("latency mistaken for extinction so a dormant subject is discarded while its row promised later spread")
	if blocked_presented_propagating_latent_extinct_contained_extinct:
		flags.append("blocked presented as propagating, latent as extinct, or contained as extinct")
	if speed_attenuation_invented_amplification_collapsed_attenuation:
		flags.append("speed or attenuation invented contrary to rows, or amplification collapsed into attenuation")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 11, "label": LABEL, "verify": VERIFY}
