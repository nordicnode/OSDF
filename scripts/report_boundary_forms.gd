class_name ReportBoundaryForms
extends RefCounted
## Prompt 13.28 sole owner: report boundary forms.
## Host Prompt 13.27 cited, restated none; cites 13.10
## retention flood, 13.14 unique protection, 13.19/13.20
## counts/precedence, 70.40 boundary template, registers
## 140.25/444.22 by label; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## Enter: View report, duplicates uncollapsed; capture 16
## announcement repeat-collapse x395/x20, not saturating
## below 395 (announcements surface only). Zero coalesc/
## spam/severity/threshold/retention tokens in genuine
## announcements/interface/d_init text (grep verified).
## No report coalescing count, spam cap, severity cutoff,
## retention limit or exact-at-threshold behaviour is
## evidenced for reports.
## Interim rows candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-45.19-13-28-boundary,
## VERIFY-125-01-F18-13-28-boundary, template 70.40.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-125-01-F18-13-28-boundary"
const SPEC_VERIFY := "VERIFY-45.19-13-28-boundary"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_repeat_collapse_evidenced": true, "report_coalescing_count_evidenced": false, "spam_cap_evidenced": false, "severity_cutoff_evidenced": false, "retention_limit_evidenced": false, "exact_at_threshold_evidenced": false}
const SURFACES := ["coalescing_count", "spam_cap", "severity_cutoff", "retention_limit"]
const FORMS := ["inclusive_edge", "exclusive_edge", "cap", "saturation", "overflow_drop", "overflow_merge", "overflow_suppress"]
const THRESHOLDS := {"coalescing_count": "2 identical consecutive reports interim", "spam_cap": "20 reports per window interim", "severity_cutoff": "severity 1 interim unit", "retention_limit": "220 reports interim, 13.10 cited"}
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"coalescing_count": ["inclusive_edge", "saturation", "overflow_merge"],
	"spam_cap": ["cap", "overflow_drop", "overflow_merge", "overflow_suppress"],
	"severity_cutoff": ["inclusive_edge", "exclusive_edge"],
	"retention_limit": ["cap", "overflow_drop"],
}
const HAZARDS := {
	"threshold_count_report_vanishes": "repaired interim",
	"threshold_count_report_duplicates": "repaired interim",
	"retention_overflow_drops_newest_unrowed": "repaired interim",
	"severity_cutoff_excludes_exact_value_unrowed": "repaired interim",
	"off_by_one_at_threshold": "repaired interim",
	"silent_truncation_or_wraparound": "repaired interim",
}
## One census row interim: surface x boundary form, full
## 70.40 tuple fields cited, below/at/above separate.
## Impossible combinations print impossible; unknown refused.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var below := "impossible combination interim"
	var at := "impossible interim"
	var above := "impossible interim"
	var overflow := "impossible interim"
	if reachable:
		match surface:
			"coalescing_count":
				below = "single report shown singly interim"
				at = "report reaching exactly the count shown merged with exact count interim, never vanished or duplicated"
				above = "further identical reports raise the displayed count exactly interim, no saturation below evidenced announcement x395"
				overflow = "merged into counted row interim, discarded quantity zero, multiplicity preserved"
			"spam_cap":
				below = "reports admitted singly interim"
				at = "report exactly at the cap admitted interim, inclusive edge stated"
				above = "excess reports follow the rowed overflow fate interim, never silently truncated"
				overflow = "dropped, merged or suppressed only as rowed per form interim, discarded quantity counted, suppression announced interim"
			"severity_cutoff":
				below = "below cutoff excluded interim" if form == "inclusive_edge" else "below cutoff excluded interim"
				at = "exactly at cutoff included interim" if form == "inclusive_edge" else "exactly at cutoff excluded interim, exclusive edge printed never assumed"
				above = "above cutoff included interim, no intermediate rounding across the line"
				overflow = "no overflow interim stated in words"
			"retention_limit":
				below = "all reports retained and readable interim"
				at = "report exactly at the limit retained interim, inclusive edge stated"
				above = "overflow drops oldest interim, retained range is the newest reports, newest never dropped unrowed"
				overflow = "oldest dropped interim, discarded quantity counted, gap in retained range shown interim"
	return {"ok": true, "classic": false, "reachable": reachable, "subject_value_class": surface + " interim", "boundary_form": form + " interim, inclusive/exclusive and cliff/gradient distinct", "threshold_value_unit": THRESHOLDS[surface], "behaviour_below": below, "behaviour_at": at, "behaviour_above": above, "approach_from_below": "accumulation reaches threshold interim, at behaviour as rowed", "approach_from_above": "expiry falling back below un-merges or re-admits interim exactly as rowed, never assumed", "boundary_ownership": "this owner interim, single owner, never double-counted", "overflow_fate_discarded": overflow, "rounding": "no rounding interim stated in words, counts exact, no wraparound", "persistence": "coalesced counts, suppression state and retained ranges survive save/load/retire/mode-transfer interim, dropped never resurrected, suppressed never re-announced, merged never recounted separate", "label": LABEL, "verify": VERIFY}
## Boundary assessment interim: threshold vanishing/duplicating,
## retention dropping newest, severity excluding exact unrowed,
## off-by-one, silent truncation/wraparound flagged.
static func assess(vanishes: bool, duplicates: bool, drops_newest: bool, excludes_exact: bool, off_by_one: bool, silent_truncate: bool) -> Dictionary:
	var flags: Array = []
	if vanishes:
		flags.append("threshold-count report vanishing")
	if duplicates:
		flags.append("threshold-count report duplicating")
	if drops_newest:
		flags.append("retention overflow dropping newest unrowed")
	if excludes_exact:
		flags.append("severity cutoff excluding exact value unrowed")
	if off_by_one:
		flags.append("off-by-one at threshold")
	if silent_truncate:
		flags.append("silent truncation or wraparound")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
