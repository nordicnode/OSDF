class_name ReportGroupExpansion
extends RefCounted
## Prompt 13.19 sole owner: report group rows / count-to-individual
## expansion contract. Cites 13.12 group-row forms, 13.15 unread
## aggregation, 13.16 member expiry, 70.26 scale-tier template;
## none restated. No live consumers rewired, no screen changed.
## Genuine evidence first: classic reports list (r) is flat, one row
## per report, duplicates uncollapsed, no group rows, no unread
## aggregation, no expansion (capture 17; menu row r: Reports with
## no count, capture 11). Only evidenced count is announcement
## repeat-collapse x395/x20 (capture 16), not saturating below
## 395. announcements.txt header :6 UCR, :7 UCR_A appends/creates
## none; interface.txt :1097 D_ANNOUNCE KEY:a, :1099 D_REPORTS
## KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only.
## Zero group/expand/unread report tokens in genuine text (only
## SETUP_NAME_GROUP :233 embark, BUILDING_EXPAND_CONTRACT :2391).
## Interim rows candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-34.4-scale, VERIFY-116-01-F18-13-19-group-expansion.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-116-01-F18-13-19-group-expansion"
const SPEC_VERIFY := "VERIFY-34.4-scale"
const GENUINE := {"reports_flat_one_row_per_report": true, "duplicates_uncollapsed": true, "announcement_repeat_collapse_xn": true, "collapse_not_saturating_below_395": true, "reports_bind_r_no_count": true, "announce_zoom_binds": true, "report_group_rows_evidenced": false, "report_group_count_evidenced": false, "report_expansion_evidenced": false, "unread_aggregation_evidenced": false, "count_saturation_evidenced": false, "live_query_vs_stored_counter_evidenced": false}
## Classic surfaces, and only these, ruled classic interim.
const CLASSIC_SURFACES := ["reports_flat", "announcements_repeat_collapse"]
## Non-classic premises, refused as classic report behaviour.
const NON_CLASSIC := ["report_group_row", "report_group_count", "report_expansion", "report_unread_aggregation", "silent_count_saturation"]
const TRANSITIONS := ["grouping", "expansion", "member_expiry", "individual_reading", "arrival_while_expanded", "count_display_flood"]
const HAZARDS := {
	"group_count_disagrees_with_members": "repaired interim",
	"expansion_materialises_different_set": "repaired interim",
	"silent_count_saturation": "repaired interim",
	"two_representations_one_member": "repaired interim",
	"observation_changes_tuple": "repaired interim",
}
## One census row interim: classic surface x transition, full
## 70.26 tuple fields cited, representation before/after,
## conservation. Impossible transitions print as impossible.
## Reports grouping/expansion/unread are impossible classic;
## announcement xN is the only evidenced count interim.
static func row(surface: String, transition: String) -> Dictionary:
	if NON_CLASSIC.has(surface):
		return {"ok": false, "classic": false, "label": LABEL, "verify": VERIFY}
	if not CLASSIC_SURFACES.has(surface) or not TRANSITIONS.has(transition):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var verdict := "classic interim"
	var before := "full individuals interim"
	var after := before
	var count_source := "none, reports have no count interim"
	if surface == "reports_flat":
		match transition:
			"grouping", "expansion", "arrival_while_expanded":
				verdict = "impossible classic, flat list interim"
			"member_expiry":
				after = "absent, expiry cited 13.16 interim"
			"individual_reading":
				after = "full individual, Enter: View report interim"
			"count_display_flood":
				verdict = "impossible classic, no count interim"
	else:
		count_source = "announcement repeat-collapse xN interim"
		match transition:
			"grouping":
				after = "count row xN, members retained interim"
			"expansion":
				verdict = "impossible classic, no expansion evidenced interim"
			"member_expiry":
				after = "count decremented, expiry cited 13.16 interim"
			"individual_reading":
				verdict = "impossible classic, log rows only interim"
			"arrival_while_expanded":
				verdict = "impossible classic, no expanded state interim"
			"count_display_flood":
				after = "xN exact, no saturation below 395 interim"
	return {"ok": true, "classic": true, "surface": surface, "transition": transition, "verdict": verdict, "grain": "individual interim, 70.26 cited", "cadence_tier": "70.26 cited, not re-derived interim", "materialisation_trigger": "none evidenced interim", "dematerialisation_trigger": "none evidenced interim", "loss_ledger": "no field loss evidenced interim", "count_individual_boundary": "individuals only, announcement xN count interim", "conservation": "materialised+remainder+losses=starting interim", "representation_before": before, "representation_after": after, "remainder_fate": "retained, never two representations interim", "count_source": count_source, "ordering_stability": "list order interim", "display_cap": "none evidenced, x395 exact interim", "label": LABEL, "verify": VERIFY}
## Assess a case interim. Keys: surface, shown_count,
## expandable_members, starting, materialised, remainder, losses,
## duplicate_rows, distinct_reports. Count must equal members,
## duplicates stay uncollapsed, conservation must hold.
static func assess(c: Dictionary) -> Dictionary:
	var surface := String(c.get("surface", ""))
	if NON_CLASSIC.has(surface):
		return {"ok": false, "classic": false, "label": LABEL, "verify": VERIFY}
	if not CLASSIC_SURFACES.has(surface):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var count_matches := int(c.get("shown_count", 0)) == int(c.get("expandable_members", 0))
	var uncollapsed := int(c.get("duplicate_rows", 0)) == int(c.get("distinct_reports", 0))
	var conserved := int(c.get("materialised", 0)) + int(c.get("remainder", 0)) + int(c.get("losses", 0)) == int(c.get("starting", 0))
	var saturated := surface == "announcements_repeat_collapse" and int(c.get("shown_count", 0)) < int(c.get("expandable_members", 0))
	return {"ok": true, "classic": true, "surface": surface, "count_matches_members": count_matches, "duplicates_uncollapsed": uncollapsed, "conserved": conserved, "silent_saturation": saturated, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"classic_surfaces": CLASSIC_SURFACES.size(), "transitions": TRANSITIONS.size(), "rows": CLASSIC_SURFACES.size() * TRANSITIONS.size(), "non_classic": NON_CLASSIC.size(), "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
