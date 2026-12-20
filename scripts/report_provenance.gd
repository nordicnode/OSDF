class_name ReportProvenance
extends RefCounted
## Prompt 13.13 sole owner: combat-report provenance class and detail ceiling
## by witness configuration. Cites 13.11 generation/naming-under-alias/zoom
## entitlement, 13.2 report routing, 12.33 perception channels; none restated.
## Genuine evidence first: announcements.txt 339 tokens, header :6 UCR unit
## combat/hunting/sparring reports, :7 UCR_A appends to any active report and
## creates none, :17-59 COMBAT_* A_D:UCR family, :329 RUMOR_SPREAD A_D:D_D
## (rumour is announcement-log provenance, no UCR, not a report class),
## :339-342 CRIME_WITNESS family A_D:D_D:BOX:P:R (crime witness announcement
## path only); interface.txt :1099 D_REPORTS KEY:r, :2118 ANNOUNCE_ZOOM KEY:z,
## :2120 ANNOUNCE_ZOOM_2 KEY:x (announcement-log zoom binds only; no report
## zoom bind evidenced). Zero provenance/detail-ceiling/naming-source tokens
## in genuine announcements/interface text: no classic provenance class,
## detail ceiling, naming source or zoom consequence evidenced per witness
## configuration; wholly unwitnessed combat behaviour unevidenced.
## Interim rows below candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-29.7-unseen-combat-reports, VERIFY-110-01-F18-13-13-provenance.
## Omniscient narration is granted to no row: that is a printed
## faithful-versus-repaired ruling (withheld/repaired interim), never
## presented as classic fact. Wholly unwitnessed combat prints its class
## explicitly and generates no report interim, never defaulting silently to
## full narration. Report content never exceeds its provenance ceiling:
## blows behind walls, internal injuries and pre-arrival sequences a witness
## could not have perceived are capped by row. Naming never exceeds the
## knowledge the provenance carries (13.11 alias forms cited).
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-110-01-F18-13-13-provenance"
const SPEC_VERIFY := "VERIFY-29.7-unseen-combat-reports"
const GENUINE := {"token_count_339": true, "ucr_header": true, "ucr_a_header": true, "combat_ucr_family": true, "rumor_spread_announcement_only": true, "crime_witness_family": true, "reports_bind": true, "announce_zoom_binds": true, "provenance_class_evidenced": false, "detail_ceiling_evidenced": false, "naming_source_evidenced": false, "zoom_consequence_evidenced": false, "unwitnessed_behaviour_evidenced": false, "report_zoom_evidenced": false}
## Detail ceiling scale interim: 0 existence only, 1 outcome only,
## 2 participants and outcome, 3 full blow-by-blow.
const DETAIL := {"existence_only": 0, "outcome_only": 1, "participants_and_outcome": 2, "full_blow_by_blow": 3}
## Full tuple per row: source, channel, range/occlusion, perceiver, delay,
## failure form, plus provenance class, detail ceiling, naming source and
## announcement-log zoom consequence (reports offer no zoom).
const TABLE := {
	"citizen_participant": {"provenance": "participant_memory interim", "detail_ceiling": "full_blow_by_blow interim", "naming_source": "known_to_participant interim", "announcement_zoom": "allowed interim", "source": "surviving citizen participant interim", "channel": "participant memory interim", "range_occlusion": "own perception interim", "perceiver": "fortress interim", "delay": "on report interim", "failure_form": "participant dies before reporting interim"},
	"surviving_witness_only": {"provenance": "witness_account interim", "detail_ceiling": "participants_and_outcome interim", "naming_source": "learned_from_witness interim", "announcement_zoom": "allowed interim", "source": "surviving witness interim", "channel": "witness account interim", "range_occlusion": "witness line of sight interim", "perceiver": "fortress interim", "delay": "on witness report interim", "failure_form": "unperceived blows capped interim"},
	"crime_witness_path": {"provenance": "witness_account interim", "detail_ceiling": "participants_and_outcome interim", "naming_source": "learned_from_witness interim", "announcement_zoom": "allowed interim", "source": "crime witness interim", "channel": "crime/interrogation witness path interim", "range_occlusion": "witness line of sight interim", "perceiver": "fortress interim", "delay": "on witness handoff interim", "failure_form": "unwitnessed acts withheld interim"},
	"witness_died_no_survivor": {"provenance": "corpse_evidence_reconstruction interim", "detail_ceiling": "outcome_only interim", "naming_source": "reconstructed_from_evidence interim", "announcement_zoom": "evidence_site_only interim", "source": "corpses and physical evidence interim", "channel": "later reconstruction interim", "range_occlusion": "discovered evidence only interim", "perceiver": "fortress interim", "delay": "on discovery interim", "failure_form": "no evidence, no report interim"},
	"corpse_evidence_only": {"provenance": "corpse_evidence_reconstruction interim", "detail_ceiling": "outcome_only interim", "naming_source": "reconstructed_from_evidence interim", "announcement_zoom": "evidence_site_only interim", "source": "corpses and physical evidence interim", "channel": "later reconstruction interim", "range_occlusion": "discovered evidence only interim", "perceiver": "fortress interim", "delay": "on discovery interim", "failure_form": "unidentified attacker unnamed interim"},
	"wholly_unwitnessed": {"provenance": "none_no_report interim", "detail_ceiling": "existence_only interim", "naming_source": "none interim", "announcement_zoom": "refused_unseen interim", "source": "none interim", "channel": "none interim", "range_occlusion": "no citizen perception interim", "perceiver": "none interim", "delay": "never interim", "failure_form": "withheld until evidence or discovery interim"},
	"omniscient_narration": {"provenance": "not_granted_repaired_ruling interim", "detail_ceiling": "existence_only interim", "naming_source": "none interim", "announcement_zoom": "refused_unseen interim", "source": "none interim", "channel": "none interim", "range_occlusion": "n/a interim", "perceiver": "none interim", "delay": "never interim", "failure_form": "never presented as classic fact interim"},
}
static func row(configuration: String) -> Dictionary:
	if not TABLE.has(configuration):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var r: Dictionary = TABLE[configuration].duplicate()
	r["ok"] = true
	r["configuration"] = configuration
	r["label"] = LABEL
	r["verify"] = VERIFY
	return r
static func render(configuration: String, requested_detail: String, attacker_identified_by_provenance: bool) -> Dictionary:
	var r := row(configuration)
	if not r["ok"] or not DETAIL.has(requested_detail):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var ceiling_name := String(r["detail_ceiling"]).trim_suffix(" interim")
	var ceiling: int = DETAIL[ceiling_name]
	var granted: int = mini(DETAIL[requested_detail], ceiling)
	var exists := configuration != "wholly_unwitnessed" and configuration != "omniscient_narration"
	# Naming never exceeds provenance knowledge: an attacker no channel
	# identified is never named, whatever the underlying record stores.
	var names_attacker := exists and attacker_identified_by_provenance and granted >= 2
	return {"ok": true, "report_exists": exists, "provenance": r["provenance"], "detail_granted": granted, "detail_capped": granted < DETAIL[requested_detail], "names_attacker": names_attacker, "naming_source": r["naming_source"], "label": LABEL, "verify": VERIFY}
static func announcement_zoom(configuration: String) -> Dictionary:
	var r := row(configuration)
	if not r["ok"]:
		return r
	var z := String(r["announcement_zoom"])
	# Zoom never confirms facts the provenance row withheld, and never
	# reveals undiscovered terrain/creatures beyond the entry's knowledge.
	return {"ok": true, "zoom_allowed": z.begins_with("allowed") or z.begins_with("evidence_site_only"), "zoom_scope": z, "surface": "announcement_log_only interim", "reveals_undiscovered": false, "label": LABEL, "verify": VERIFY}
static func report_zoom(_configuration: String) -> Dictionary:
	# Reports offer no zoom; any report zoom is a labelled repair, not classic.
	return {"ok": true, "zoom_allowed": false, "surface": "reports_list_no_zoom interim", "label": LABEL, "verify": VERIFY}
static func rumour() -> Dictionary:
	# RUMOR_SPREAD A_D:D_D: announcement-log provenance only, never a report
	# provenance class.
	return {"ok": true, "surface": "announcement_log_only interim", "report_provenance": false, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"configurations": TABLE.size(), "genuine_pins": 8, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
