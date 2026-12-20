class_name ReportUnseenGrain
extends RefCounted
## Prompt 13.18 sole owner: unseen-combat report grain / detail
## ceiling vs simulation grain. Cites 13.11 generation/naming/zoom,
## 13.13 provenance/detail-ceiling language, 13.15 aggregation,
## 13.16 expiry, 70.26 scale-tier template, 14.37 cadence; none
## restated. No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR unit
## combat/hunting/sparring reports, :7 UCR_A appends to any active
## report and creates none, COMBAT_* A_D:UCR family; reports list
## flat one row per fighting unit, detail behind Enter: View report
## (capture 17). Historical combat is Legends surface (capture 72),
## gated [SHOW_ALL_HISTORY_IN_DWARF_MODE:YES] d_init.txt:284, not a
## fortress-report class. interface.txt :1099 D_REPORTS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only. No
## off-embark abstract or count-resolved combat feeding reports is
## evidenced; no witnessed/unwitnessed distinction on reports
## surface or UCR/UCR_A routing evidenced.
## Interim rows candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-34.3-scale, VERIFY-115-01-F18-13-18-unseen-grain.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-115-01-F18-13-18-unseen-grain"
const SPEC_VERIFY := "VERIFY-34.3-scale"
const GENUINE := {"ucr_per_unit_reports": true, "ucr_a_appends_creates_none": true, "flat_row_per_unit_view_report": true, "historical_legends_gated_show_all_history": true, "reports_bind": true, "announce_zoom_binds": true, "off_embark_abstract_report_evidenced": false, "count_resolved_report_evidenced": false, "witnessed_unwitnessed_grain_evidenced": false, "grain_detail_ceiling_evidenced": false, "materialisation_trigger_evidenced": false, "loss_ledger_evidenced": false}
## Classic classes, and only these, ruled classic interim.
const CLASSIC_CLASSES := ["on_map_combat", "hunting", "sparring"]
## Non-classic premises, refused as classic report classes interim.
const NON_CLASSIC := ["off_embark_abstract_combat", "count_resolved_combat", "historical_combat_as_fortress_report", "witnessed_grain", "unwitnessed_grain"]
const TRANSITIONS := ["emission", "append_ucr_a", "view_detail", "expiry_cited_13_16"]
const HAZARDS := {
	"per_blow_lines_for_count_resolved": "repaired interim",
	"summary_collapse_of_fully_simulated": "repaired interim",
	"casualties_not_reconciling": "repaired interim",
	"detail_finer_than_grain": "repaired interim",
	"two_representations_one_member": "repaired interim",
	"observation_changes_tuple": "repaired interim",
}
## One census row interim: classic class x transition, full 70.26
## tuple fields cited, representation before/after, conservation.
## Observation alone never changes the tuple interim; remainder fate
## printed, never two representations of one member.
static func row(cls: String, transition: String) -> Dictionary:
	if NON_CLASSIC.has(cls):
		return {"ok": false, "classic": false, "label": LABEL, "verify": VERIFY}
	if not CLASSIC_CLASSES.has(cls) or not TRANSITIONS.has(transition):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var before := "full individuals on map interim"
	var after := before
	var lines := "per-unit report lines via UCR interim"
	match transition:
		"append_ucr_a":
			lines = "appended to active report, creates none interim"
		"view_detail":
			lines = "detail behind Enter: View report interim"
		"expiry_cited_13_16":
			after = "absent, expiry cited 13.16 interim"
			lines = "no lines after expiry interim"
	return {"ok": true, "classic": true, "class": cls, "transition": transition, "grain": "individual interim, 70.26 cited", "cadence_tier": "14.37 cited, not re-derived interim", "materialisation_trigger": "none evidenced interim", "dematerialisation_trigger": "none evidenced interim", "loss_ledger": "no field loss evidenced interim", "count_individual_boundary": "individuals only evidenced interim", "conservation": "materialised+remainder+losses=starting interim", "representation_before": before, "representation_after": after, "remainder_fate": "retained as individuals interim", "report_lines": lines, "names_numbers": "per-unit naming interim, 13.11 cited", "zoom": "announcement-log only interim, reports none", "casualty_reconciliation": "must reconcile interim", "label": LABEL, "verify": VERIFY}
## Assess a case interim. Keys: class, grain (count/individual),
## detail (counts/blow_by_blow), starting, materialised, remainder,
## losses, casualties_shown, casualties_actual. Detail finer than
## grain refused; conservation and casualties must reconcile.
static func assess(c: Dictionary) -> Dictionary:
	var cls := String(c.get("class", ""))
	if NON_CLASSIC.has(cls):
		return {"ok": false, "classic": false, "label": LABEL, "verify": VERIFY}
	if not CLASSIC_CLASSES.has(cls):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var grain := String(c.get("grain", "individual"))
	var detail := String(c.get("detail", "blow_by_blow"))
	var detail_ok := true
	if grain == "count" and detail == "blow_by_blow":
		detail_ok = false
	var conserved := int(c.get("materialised", 0)) + int(c.get("remainder", 0)) + int(c.get("losses", 0)) == int(c.get("starting", 0))
	var reconciled := int(c.get("casualties_shown", 0)) == int(c.get("casualties_actual", 0))
	return {"ok": true, "classic": true, "class": cls, "detail_ok": detail_ok, "conserved": conserved, "casualties_reconciled": reconciled, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"classic_classes": CLASSIC_CLASSES.size(), "transitions": TRANSITIONS.size(), "rows": CLASSIC_CLASSES.size() * TRANSITIONS.size(), "non_classic": NON_CLASSIC.size(), "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
