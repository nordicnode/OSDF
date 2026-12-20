class_name ReportEquivalenceForms
extends RefCounted
## Prompt 13.32 sole owner: report equivalence forms.
## Host Prompt 13.31 cited, restated none; cites 13.15
## speaker unread, 13.19 group counts, 13.29 aggregation,
## 70.44 equivalence template, registers 140.29/444.26
## by label; none restated. No live consumers rewired,
## no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture 16
## announcement repeat-collapse x395/x20 (announcements
## surface only, exact count shown). Zero equivalen/
## fungib/counts-as/substitut/interchangeab/coalesc tokens
## in genuine announcements, interface and d_init text
## (grep verified, 0 hits in all three). No equivalence
## class, counts-as rule, fungibility distinction,
## near-equivalence differing fields, substitution cost/
## loss, equivalence-breaking surface or equivalence
## persistence is evidenced for reports. Interim rows
## candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-49.19-13-32-equivalence,
## VERIFY-129-01-F18-13-32-equivalence, template 70.44.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-129-01-F18-13-32-equivalence"
const SPEC_VERIFY := "VERIFY-49.19-13-32-equivalence"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_repeat_collapse_evidenced": true, "equivalence_class_evidenced": false, "counts_as_rule_evidenced": false, "fungibility_evidenced": false, "near_equivalence_evidenced": false, "substitution_cost_loss_evidenced": false, "equivalence_breaking_evidenced": false, "equivalence_persistence_evidenced": false}
const SURFACES := ["announcement_generation", "report_coalescing", "combat_event_reports", "error_warning_surfacing"]
const FORMS := ["equivalence_class_fungibility", "counts_as_rule", "substitution_cost_loss", "near_vs_exact_equivalence", "equivalence_breaking_event", "equivalence_persistence"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_generation": ["equivalence_class_fungibility", "counts_as_rule", "substitution_cost_loss", "near_vs_exact_equivalence", "equivalence_breaking_event"],
	"report_coalescing": ["equivalence_class_fungibility", "counts_as_rule", "substitution_cost_loss", "near_vs_exact_equivalence", "equivalence_breaking_event", "equivalence_persistence"],
	"combat_event_reports": ["equivalence_class_fungibility", "counts_as_rule", "substitution_cost_loss", "near_vs_exact_equivalence", "equivalence_breaking_event", "equivalence_persistence"],
	"error_warning_surfacing": ["equivalence_class_fungibility", "counts_as_rule", "substitution_cost_loss", "near_vs_exact_equivalence", "equivalence_breaking_event"],
}
const HAZARDS := {
	"distinct_events_coalesced_one_report": "repaired interim",
	"summary_presented_full_record": "repaired interim",
	"warning_suppressed_rowed_field_changed": "repaired interim",
	"detail_loss_hidden_unchanged_line": "repaired interim",
	"near_equivalent_presented_exact": "repaired interim",
	"equivalence_extended_purpose_transitive": "repaired interim",
}
## One census row interim: surface x equivalence form,
## full 70.44 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"equivalence_class_fungibility":
				behaviour = "each announcement and report belongs to a printed equivalence class interim, fungible repeat units distinct from individual event reports, class membership never inferred from identical wording alone"
			"counts_as_rule":
				behaviour = "two announcements count as the same event interim only when actor, cause, target, place, outcome and tick as rowed all match, scope and purpose printed, display equivalence never thereby retention, search or citation equivalence"
			"substitution_cost_loss":
				behaviour = "a coalesced line or summary substitutes for the full reports interim only with per-substitution cost and lost actor, cause or outcome detail printed, full reports recoverable behind the summary or their loss stated, substitute never presented as the original"
			"near_vs_exact_equivalence":
				behaviour = "near-equivalent repeats name their differing fields interim and stay distinct from exact equivalents, a single differing rowed field makes a repeat a new non-equivalent report, near never displayed exact"
			"equivalence_breaking_event":
				behaviour = "equivalence breaks the moment a repeated event differs in any rowed field interim, the break is visible rather than absorbed, repeated warnings escalate rather than coalesce where a rowed field changed"
			"equivalence_persistence":
				behaviour = "save, load, retire, transform, transfer and mode-transfer preserve each equivalence class, counts-as scope and substitution term interim exactly as rowed, or print the breaking point, unknown equivalence stays unknown never back-filled from resemblance"
	return {"ok": true, "classic": false, "reachable": reachable, "thing_equivalence_classes": surface + " thing and equivalence classes interim, report, announcement, event, actor, cause, outcome, summary and display identities with coalesced-count and severity markers", "counts_as_rule": "counts-as rule with scope and purpose interim, no counts-as rule stated in words where that is the ruling, symmetry and transitivity stated per row citing round 44", "fungible_vs_individual": "fungible-versus-individual status interim, fungible units distinct from individual things, no fungibility distinction stated in words where that is the ruling", "exact_vs_near": "exact-versus-near-equivalence with differing fields interim, exact distinct from near-equivalent, non-equivalent distinct from interchangeable", "substitution_cost_loss": "substitution rules with per-substitution cost/loss interim, no substitution cost/loss stated in words where that is the ruling, lost detail named", "equivalence_breaking": "equivalence-breaking events and detection interim, broken equivalence distinct from persisting equivalence, no equivalence-breaking surface stated in words where that is the ruling", "equivalence_persistence": "equivalence persistence across save/load/retire/transform/transfer/mode-transfer interim, no equivalence persistence stated in words where that is the ruling", "unknown_representation": "non-equivalence and unknown-equivalence representation interim, unknown equivalence never shown as established interchangeability, unrowed equivalence shows no invented counts-as claim", "persistence": "rowed equivalence survives save/load interim exactly as rowed, broken never resurrected as persisting, summary never re-presented as full record", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Equivalence assessment interim: distinct coalesced,
## summary as full, suppressed repeat, hidden detail loss,
## near as exact, extended equivalence flagged.
static func assess(distinct_coalesced: bool, summary_as_full: bool, suppressed_field_changed: bool, detail_loss_hidden: bool, near_as_exact: bool, extended_without_row: bool) -> Dictionary:
	var flags: Array = []
	if distinct_coalesced:
		flags.append("distinct events coalesced into one report")
	if summary_as_full:
		flags.append("summary presented as the full record")
	if suppressed_field_changed:
		flags.append("repeated warning suppressed as duplicate when a rowed field changed")
	if detail_loss_hidden:
		flags.append("detail loss hidden behind an unchanged display line")
	if near_as_exact:
		flags.append("near-equivalent presented as exact equivalence")
	if extended_without_row:
		flags.append("equivalence extended to a further purpose or through an intermediate without its own row")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
