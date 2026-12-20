class_name ReportAttributionWording
extends RefCounted
## Prompt 13.25 sole owner: report attribution wording.
## Only evidenced UCR_A death-announcement routing has rows;
## killer/cause-of-death/responsible-party naming, blame and
## witness basis in reports are labelled unevidenced and no
## causality tuple is asserted as classic. Host Prompt 13.24
## cited, restated none; cites 13.11 entitlement, 13.13
## provenance, 13.17 property crime, 70.37 causality
## template, registers 140.22/444.19 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; death announcements
## :118 ADV_CREATURE_DEATH, :119 CITIZEN_DEATH, :120
## PET_DEATH all A_D:D_D:UCR_A; genuine witness is crime-only
## :339-342 CRIME_WITNESS_* A_D:D_D:BOX:P:R; interface.txt
## :1099 D_REPORTS KEY:r; capture 17 report rows of the form
## the <unit> is fighting!, Enter: View report. Zero blame,
## killer, cause-of or responsible tokens in genuine
## announcements/interface/d_init text (grep verified, witness
## only in the four crime types); no killer/cause naming,
## witness basis, hearsay, environmental, unknown-cause or
## supersession form is evidenced for reports.
## Interim rows candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-42.19-13-25-causality,
## VERIFY-122-01-F18-13-25-attribution-wording.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-122-01-F18-13-25-attribution-wording"
const SPEC_VERIFY := "VERIFY-42.19-13-25-causality"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "death_announcements_ucr_a_evidenced": true, "crime_witness_only_evidenced": true, "killer_naming_evidenced": false, "cause_of_death_naming_evidenced": false, "responsible_party_naming_evidenced": false, "blame_evidenced": false, "witness_basis_evidenced": false, "hearsay_form_evidenced": false, "environmental_form_evidenced": false, "unknown_cause_form_evidenced": false, "supersession_form_evidenced": false}
## Only evidenced routing gets rows. The refused list is
## printed so no builder presents invented causal claims or
## witness bases as classic report behaviour.
const DEATH_TYPES := ["adv_creature_death", "citizen_death", "pet_death"]
const ROUTINGS := ["associated_active_report", "no_active_report_no_create"]
const REFUSED_CLAIMS := ["killer", "cause_of_death", "responsible_party", "blame", "witness_basis", "hearsay", "environmental_cause", "unknown_cause", "explicit_no_cause", "supersession"]
const HAZARDS := {
	"killer_named_beyond_witness_basis": "repaired interim",
	"unknown_cause_worded_as_no_cause": "repaired interim",
	"correction_silently_rewrites_attribution": "repaired interim",
	"hearsay_upgraded_to_direct_blame": "repaired interim",
	"environmental_death_worded_as_agents_deed": "repaired interim",
	"ucr_a_creates_report": "repaired interim",
}
## One census row interim: evidenced death type x evidenced
## UCR_A routing, full 70.37 tuple fields cited. Refused
## claims return ok=false: no causality row is built for them.
static func row(death_type: String, routing: String) -> Dictionary:
	if REFUSED_CLAIMS.has(death_type) or REFUSED_CLAIMS.has(routing):
		return {"ok": false, "classic": false, "refused_unevidenced_claim": death_type + "/" + routing, "label": LABEL, "verify": VERIFY}
	if not DEATH_TYPES.has(death_type) or not ROUTINGS.has(routing):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	return {"ok": true, "classic": false, "effect_class": death_type + " announcement, " + routing + " interim", "direct_cause": "none named interim, killer/cause naming unevidenced", "indirect_causes": "none named interim", "environmental_cause": "none worded interim, environmental form unevidenced", "intervening_agents_chain_break": "no chain evidenced interim", "chain_length_cutoff": "no chain shown interim", "counterfactual_multi_cause": "none evidenced interim", "no_cause_unknown_marking": "neither form evidenced interim, never conflated interim", "credit_blame_liability": "no recipient evidenced interim, no blame interim", "attribution_persistence_correction_decay": "no attribution evidenced interim, correction never silent rewrite interim", "save_load_mode_fate": "routing only interim, reload creates no report interim", "label": LABEL, "verify": VERIFY}
## Attribution assessment interim: only evidenced routing may
## be presented; presenting an invented claim or witness
## basis as classic, unknown worded as no-cause, silent
## rewrite, hearsay upgraded, environmental death worded as
## an agent's deed, or UCR_A creating a report is flagged.
static func assess(presented_claims: Array, unknown_as_no_cause: bool, silent_rewrite: bool, hearsay_upgraded: bool, environmental_as_deed: bool, ucr_a_creates: bool) -> Dictionary:
	var flags: Array = []
	for s in presented_claims:
		if REFUSED_CLAIMS.has(String(s)):
			flags.append("unevidenced causal claim presented as classic: " + String(s))
		elif not DEATH_TYPES.has(String(s)) and not ROUTINGS.has(String(s)):
			flags.append("unknown attribution claim: " + String(s))
	if unknown_as_no_cause:
		flags.append("unknown cause worded as explicit no-cause")
	if silent_rewrite:
		flags.append("correction silently rewrites attribution")
	if hearsay_upgraded:
		flags.append("hearsay or partial witness upgraded to direct blame")
	if environmental_as_deed:
		flags.append("environmental death worded as an agent's deed")
	if ucr_a_creates:
		flags.append("UCR_A creates a report instead of only associating")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"death_types": DEATH_TYPES.size(), "routings": ROUTINGS.size(), "rows": DEATH_TYPES.size() * ROUTINGS.size(), "refused_claims": REFUSED_CLAIMS.size(), "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
