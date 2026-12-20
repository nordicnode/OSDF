class_name ReportSymmetryForms
extends RefCounted
## Prompt 13.27 sole owner: report symmetry forms.
## Only evidenced routing is classic; attacker/defender
## recipient, party order, wound-side convention and
## mirrored text are interim rows, never classic.
## Host Prompt 13.26 cited, restated none; cites 13.11
## entitlement, 13.13 provenance, 13.22 identity, 70.39
## symmetry template, registers 140.24/444.21 by label;
## none restated. No live consumers rewired, no screen
## changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; attacker/defender
## named only in charge tokens :28-31
## COMBAT_CHARGE_DEFENDER_TUMBLES/KNOCKED_OVER and
## COMBAT_CHARGE_ATTACKER_TUMBLES/BOUNCE_BACK, all A_D:UCR;
## interface.txt :1099 D_REPORTS KEY:r, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17 flat
## listed rows, Enter: View report. No both-sides versus
## one-sided recipient rule, party-order or verb-direction
## rule, left/right wound-side convention, or mirrored
## combat text is evidenced.
## Interim rows candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-44.19-13-27-symmetry,
## VERIFY-124-01-F18-13-27-symmetry.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-124-01-F18-13-27-symmetry"
const SPEC_VERIFY := "VERIFY-44.19-13-27-symmetry"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "attacker_defender_charge_tokens_evidenced": true, "recipient_rule_evidenced": false, "party_order_rule_evidenced": false, "wound_side_convention_evidenced": false, "mirrored_text_evidenced": false, "perspective_flip_evidenced": false}
const SURFACES := ["report_recipient", "party_order_wording", "wound_side_naming", "mirrored_combat_text"]
const FORMS := ["both_sides", "one_sided", "perspective_flipped", "mirrored_text", "side_convention"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_recipient": ["both_sides", "one_sided"],
	"party_order_wording": ["both_sides", "one_sided", "perspective_flipped"],
	"wound_side_naming": ["mirrored_text", "side_convention"],
	"mirrored_combat_text": ["perspective_flipped", "mirrored_text", "side_convention"],
}
const HAZARDS := {
	"one_sided_report_rendered_for_both_parties": "repaired interim",
	"party_order_flips_without_verb_direction": "repaired interim",
	"wound_side_convention_switches_between_reports": "repaired interim",
	"reciprocal_merged_with_one_way": "repaired interim",
	"asymmetric_inverse_merged_with_exact_undo": "repaired interim",
	"mirrored_equivalence_assumed_without_row": "repaired interim",
}
## One census row interim: surface x direction form, full
## 70.39 tuple fields cited. Impossible combinations print
## as impossible; unknown surface/form is refused.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var forward := "impossible combination interim"
	var reverse := "impossible interim"
	var rendering := "impossible interim"
	if reachable:
		match form:
			"both_sides":
				forward = "attacker and defender each receive their rowed form interim, never a silent copy"
				reverse = "defender form rowed separately interim, reciprocal never merged with one-way"
				rendering = "each side rendered from its own perspective interim"
			"one_sided":
				forward = "exactly the named party receives the report interim"
				reverse = "no reverse delivery interim, stated in words, never rendered as both-sides"
				rendering = "named party only interim, other party no row"
			"perspective_flipped":
				forward = "attacker named first, verb direction follows that order interim"
				reverse = "defender named first with verb direction flipped to match interim, never a bare name swap"
				rendering = "flipped wording is a printed transformation interim"
			"mirrored_text":
				forward = "mirrored injury or combat produces rowed mirrored text interim"
				reverse = "unmirrored original keeps its own text interim, equivalence never assumed"
				rendering = "left and right swap only where rowed interim"
			"side_convention":
				forward = "left and right mean the wounded party's own sides interim, stated once"
				reverse = "viewer's sides never substituted interim, convention never switches between reports"
				rendering = "side named from wounded party interim on every surface"
	return {"ok": true, "classic": false, "reachable": reachable, "subject_surface_class": surface + " interim", "direction_form": form + " interim", "forward_rule_effect": forward, "reverse_rule_effect": reverse, "back_reference": "rowed per side interim, none stated in words where ruled", "reciprocal_obligation": "none interim unless both_sides rowed, never silent", "rendering_per_side": rendering, "sign_orientation_convention": "wounded party's left/right interim, mirrored only where rowed", "persistence": "survives save/load/retire/mode-transfer interim, stored reports never re-rendered from opposite perspective", "label": LABEL, "verify": VERIFY}
## Symmetry assessment interim: one-sided rendered for both,
## party flip without verb, side convention switching,
## reciprocal merged with one-way, asymmetric inverse merged
## with exact undo, or mirrored equivalence assumed is flagged.
static func assess(one_sided_both: bool, flip_verb_wrong: bool, side_switches: bool, reciprocal_merged: bool, inverse_exact_undo: bool, mirrored_assumed: bool) -> Dictionary:
	var flags: Array = []
	if one_sided_both:
		flags.append("one-sided report rendering for both parties")
	if flip_verb_wrong:
		flags.append("party order flipping without verb direction following")
	if side_switches:
		flags.append("wound side naming switching convention between reports")
	if reciprocal_merged:
		flags.append("reciprocal merged with one-way")
	if inverse_exact_undo:
		flags.append("asymmetric inverse merged with exact undo")
	if mirrored_assumed:
		flags.append("mirrored equivalence assumed without a row")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
