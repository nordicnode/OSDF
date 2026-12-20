class_name ReportEntitlement
extends RefCounted
## Prompt 13.11 sole owner: reports for unseen combat — generation, naming
## under alias, announcement zoom entitlement (no report zoom). Cites 13.10
## retention/flood (consumes generated set only), 55.90 assumed names, 68.11
## revelation, 12.24 witness definition, 63.14 canonical table, 16.5 unit
## panels, 11.5 alerts; none restated.
## Genuine evidence first: announcements.txt 339 tokens, header :6 UCR unit
## combat/hunting/sparring reports, :7 UCR_A appends to any active report and
## creates none, :17-59 COMBAT_* A_D:UCR family, :119 CITIZEN_DEATH
## A_D:D_D:UCR_A, :160 CITIZEN_MISSING A_D:D_D:UCR_A, :247 YOU_FEED_ON_SUCKEE
## A_D:D_D (no UCR: vampire feeding generates no report, announcement class
## only), :339-342 CRIME_WITNESS family BOX:P:R (crime witness announcements
## only); interface.txt :1099 D_REPORTS KEY:r, :2118 ANNOUNCE_ZOOM KEY:z,
## :2120 ANNOUNCE_ZOOM_2 KEY:x (announcement-log zoom binds only; no report
## zoom bind evidenced). Zero alias/assumed/vampire/unseen/entitlement tokens
## in genuine announcements/interface text: no classic generation trigger,
## witness definition, naming form, zoom entitlement, late-report or
## revelation-amendment class evidenced per combat class.
## Interim rows below candidate/project-chosen/non-classic, PARTIAL naming
## VRF-13.11-report-entitlement, VERIFY-108-01-F18-13-11-report-entitlement.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-108-01-F18-13-11-report-entitlement"
const GENUINE := {"token_count_339": true, "ucr_header": true, "ucr_a_header": true, "combat_ucr_family": true, "citizen_death_ucr_a": true, "citizen_missing_ucr_a": true, "feed_no_ucr": true, "crime_witness_family": true, "reports_bind": true, "announce_zoom_binds": true, "generation_trigger_evidenced": false, "witness_definition_evidenced": false, "naming_form_evidenced": false, "zoom_entitlement_evidenced": false, "late_report_evidenced": false, "revelation_amendment_evidenced": false, "report_zoom_evidenced": false}
## Interim entitlement table, one row per combat class. Generation is the
## first disclosure: a row's existence discloses combat involving its subject;
## rows print no timestamp/category/location, only Last Report Date footer
## (capture 17-reports, cited). Withheld reports consume no retention slots,
## displace nothing, and leak through no page-count/announcement count.
## Naming never exceeds knowledge: true identity unestablished is never named.
## Revelation leaves earlier reports standing stale interim (as-of knowledge),
## never silently rewritten. Zoom: announcement log only, never reports list.
const TABLE := {
	"fortress_military": {"generation": "on_event interim", "naming": "true name interim", "announcement_zoom": "allowed interim", "late_report": "n/a interim", "revelation": "stands interim"},
	"sparring": {"generation": "on_event interim", "naming": "true name interim", "announcement_zoom": "allowed interim", "late_report": "n/a interim", "revelation": "stands interim"},
	"hunting": {"generation": "on_event interim", "naming": "true name interim", "announcement_zoom": "allowed interim", "late_report": "n/a interim", "revelation": "stands interim"},
	"wildlife_unbreached_cavern": {"generation": "never_until_discovery interim", "naming": "unknown interim", "announcement_zoom": "refused_unseen interim", "late_report": "on_discovery interim", "revelation": "stands interim"},
	"invader_before_discovery": {"generation": "witnessed_only interim", "naming": "unknown interim", "announcement_zoom": "refused_unseen interim", "late_report": "on_discovery interim", "revelation": "stands interim"},
	"vampire_feeding": {"generation": "never_report_announcement_only interim", "naming": "unknown interim", "announcement_zoom": "refused_unseen interim", "late_report": "corpse_traces_only interim", "revelation": "stands interim"},
	"werebeast_attack": {"generation": "witnessed_only interim", "naming": "unknown_until_revealed interim", "announcement_zoom": "witnessed_only interim", "late_report": "on_discovery interim", "revelation": "stands interim"},
	"alias_agent_violence": {"generation": "witnessed_only interim", "naming": "assumed_name_quoted_tell interim", "announcement_zoom": "witnessed_only interim", "late_report": "on_discovery interim", "revelation": "stands_stale interim"},
	"crime_and_brawl": {"generation": "witnessed_only interim", "naming": "true_name_if_known interim", "announcement_zoom": "witnessed_only interim", "late_report": "witness_late interim", "revelation": "stands interim"},
	"sealed_area_combat": {"generation": "never_until_opened interim", "naming": "unknown interim", "announcement_zoom": "refused_unseen interim", "late_report": "on_opening interim", "revelation": "stands interim"},
}
static func row(combat_class: String) -> Dictionary:
	if not TABLE.has(combat_class):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var r: Dictionary = TABLE[combat_class].duplicate()
	r["ok"] = true
	r["combat_class"] = combat_class
	r["label"] = LABEL
	r["verify"] = VERIFY
	return r
static func generate(combat_class: String, witnessed: bool, discovered: bool) -> Dictionary:
	var r := row(combat_class)
	if not r["ok"]:
		return r
	var g := String(r["generation"])
	var made := false
	if g.begins_with("on_event"):
		made = true
	elif g.begins_with("witnessed_only"):
		made = witnessed
	elif g.begins_with("never_until"):
		made = discovered
	elif g.begins_with("never_report"):
		made = false
	# Withheld report: no retention slot, no displacement, no count leak.
	return {"ok": true, "report_generated": made, "announcement_only": combat_class == "vampire_feeding", "consumes_retention": made, "page_count_delta": 1 if made else 0, "announcement_count_delta": 0, "naming": r["naming"], "label": LABEL, "verify": VERIFY}
static func naming_form(combat_class: String, true_identity_established: bool) -> Dictionary:
	var r := row(combat_class)
	if not r["ok"]:
		return r
	var form := String(r["naming"])
	# Central leak guard: unestablished true identity is never named, whatever
	# the underlying combat record stores.
	if not true_identity_established and form.begins_with("true name"):
		form = "unknown interim"
	return {"ok": true, "naming": form, "names_true_identity": true_identity_established and form.begins_with("true"), "label": LABEL, "verify": VERIFY}
static func announcement_zoom(combat_class: String, witnessed: bool, discovered: bool) -> Dictionary:
	var r := row(combat_class)
	if not r["ok"]:
		return r
	var z := String(r["announcement_zoom"])
	var allowed := z.begins_with("allowed") or (z.begins_with("witnessed_only") and witnessed) or discovered and z.begins_with("witnessed_only")
	if z.begins_with("refused_unseen"):
		allowed = discovered
	return {"ok": true, "zoom_allowed": allowed, "surface": "announcement_log_only interim", "label": LABEL, "verify": VERIFY}
static func report_zoom(_combat_class: String) -> Dictionary:
	# Reports list offers Enter: View report only; no zoom bind evidenced.
	# Any report zoom would be a labelled repair, not a classic entitlement.
	return {"ok": true, "zoom_allowed": false, "surface": "reports_list_no_zoom interim", "label": LABEL, "verify": VERIFY}
static func late_report(combat_class: String, evidence: String) -> Dictionary:
	var r := row(combat_class)
	if not r["ok"]:
		return r
	var known := evidence in ["corpse_wounds", "blood_trail", "witness_late", "interrogation", "revelation_on_death", "opening", "discovery"]
	if not known:
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var made := String(r["late_report"]) != "n/a interim" and combat_class != "vampire_feeding"
	return {"ok": true, "late_report_generated": made, "announcement_traces_only": combat_class == "vampire_feeding", "naming": r["naming"], "label": LABEL, "verify": VERIFY}
static func reveal(combat_class: String, earlier_naming: String) -> Dictionary:
	var r := row(combat_class)
	if not r["ok"]:
		return r
	# Earlier reports stand as stale knowledge interim; never silently
	# rewritten to the true identity on revelation.
	return {"ok": true, "earlier_report": "stands_stale interim", "naming_kept": earlier_naming, "silently_rewritten": false, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"classes": TABLE.size(), "genuine_pins": 10, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
