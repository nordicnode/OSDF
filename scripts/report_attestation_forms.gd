class_name ReportAttestationForms
extends RefCounted
## Prompt 13.67 sole owner: report attestation forms.
## Host Prompt 13.66 cited, restated none; cites
## delegation 83, authority 52; obligation 53,
## custody 61; identity 58, failure 47; absence 43,
## signalling 77, 70.79 attestation template,
## registers 140.64/444.61 by label; none restated.
## No live consumers rewired, no screen changed.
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
## Zero attest/verif/disput/revok/evidence tokens in
## genuine announcements, interface and d_init text
## (grep verified, 0 hits in all three). No attested
## subject, attestor, attestation kind, evidence
## basis, verification method, attestation expiry or
## revocation trigger, dispute handling, attestation
## display rule or attestation recording rule is
## evidenced for reports, and no classic report
## attestation behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-84-01-F19-13-67-attestation,
## VERIFY-164-01-F18-13-67-attestation, template 70.79.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-164-01-F18-13-67-attestation"
const SPEC_VERIFY := "VERIFY-84-01-F19-13-67-attestation"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "attested_subject_evidenced": false, "attestor_evidenced": false, "attestation_kind_evidenced": false, "evidence_basis_evidenced": false, "verification_method_evidenced": false, "attestation_expiry_or_revocation_trigger_evidenced": false, "dispute_handling_evidenced": false, "attestation_display_rule_evidenced": false, "attestation_recording_evidenced": false}
const SURFACES := ["report_lists", "announcement_entries", "combat_and_job_report_totals", "report_filters", "unread_markers", "export_totals"]
const FORMS := ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_lists": ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"],
	"announcement_entries": ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "attestation_display_rule", "attestation_recording"],
	"combat_and_job_report_totals": ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"],
	"report_filters": ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "dispute_handling", "attestation_display_rule", "attestation_recording"],
	"unread_markers": ["attested_subject", "attestor", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"],
	"export_totals": ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"],
}
const HAZARDS := {
	"verified_displayed_revoked_second_shares_verification": "repaired interim",
	"revoked_returns_no_attestation_after_reload_no_no_attestation_rowed": "repaired interim",
	"attested_unrowed_attestor": "repaired interim",
	"accepted_beyond_unrowed_evidence_basis": "repaired interim",
	"dispute_handling_invented_contrary_to_rows": "repaired interim",
	"no_attestation_collapsed_unattested": "repaired interim",
}
## One census row interim: surface x attestation form,
## full 70.79 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"attested_subject":
				behaviour = "the attested subject, a report entry, an announcement, a report category, an unread figure, a standing report list or no attested subject at all exactly as rowed and never assumed, is printed interim citing delegation (round 83) and authority (round 52), unattested distinct from attesting, attesting from attested, attested from verified, verified from disputed, disputed from revoking, revoking from revoked, revoked from expired, expired from no-attestation, attested from unattested, absence of an attested subject, an attestor, an attestation kind, an evidence basis, a verification method, an attestation expiry or revocation trigger, a dispute handling rule or an attestation display rule stated in words never left blank, a surface with no attestation at all printing its no-attestation row explicitly, a report list never displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification"
			"attestor":
				behaviour = "the attestor, the report definition, an announcement category, a filter state, an export state or no attestor as rowed and never assumed, is printed interim citing obligation (round 53) and custody (round 61), attesting only on the rowed rule, never by display accident or an unrowed attestor, a case never attested by an unrowed attestor"
			"attestation_kind":
				behaviour = "the attestation kind exactly as rowed and never a blended or unnamed kind is printed interim citing delegation (round 83) and identity (round 58), attested or verified presentation only where rowed, verified never presented as merely attested"
			"evidence_basis":
				behaviour = "the evidence basis exactly as rowed and never a blended or unnamed basis is printed interim citing authority (round 52) and failure (round 47), with no invented classic condition, evidence basis stated before a case counts as attested, a case never accepted beyond an unrowed evidence basis"
			"verification_method":
				behaviour = "the verification method exactly as rowed and never a blended or unnamed method is printed interim citing identity (round 58) and obligation (round 53), verified only by the rowed method, an unverified claim never presented as verified"
			"attestation_expiry_or_revocation_trigger":
				behaviour = "the attestation expiry or revocation trigger, what standing is kept or withdrawn, and when a case counts as revoked rather than revoking or expired rather than revoked are printed interim citing absence (round 43) and identity (round 58), with no invented trigger, revoked never presented as no-attestation, a revoked attestation never returning as merely no-attestation after save and load where no no-attestation state was rowed"
			"dispute_handling":
				behaviour = "the dispute handling rule, how a dispute is raised, heard and settled, and when a case counts as disputed rather than verified are printed interim citing obligation (round 53) and failure (round 47), dispute handling never invented contrary to rows, whether attested cases are held, suspended, re-verified, merged, released or left unattested stated, verified kept strictly apart from attested"
			"attestation_display_rule":
				behaviour = "the attestation display rule is printed interim citing signalling (round 77), whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden, stated, no-attestation never collapsed into unattested"
			"attestation_recording":
				behaviour = "attestation recording is printed interim citing custody (round 61), whether each attestation, verification, dispute, revocation and expiry event is recorded, where, and whether it survives save, load and destruction stated, no-attestation never carrying an attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger or dispute handling rule"
	return {"ok": true, "classic": false, "reachable": reachable, "attested_subject": "attested subject interim (report entry/announcement/report category/unread figure/standing report list/no attested subject as rowed), no attested subject stated in words where that is the ruling, unattested distinct from attesting, attested from verified, revoked from no-attestation", "attestor": "attestor interim (report definition/announcement category/filter state/export state/no attestor as rowed), no attestor stated in words where that is the ruling, case never attested by an unrowed attestor", "attestation_kind": "attestation kind interim exactly as rowed, no kind stated in words where that is the ruling, never a blended or unnamed kind, verified distinct from attested", "evidence_basis": "evidence basis interim exactly as rowed, no basis stated in words where that is the ruling, no invented classic condition, case never accepted beyond an unrowed evidence basis", "verification_method": "verification method interim exactly as rowed, no method stated in words where that is the ruling, never a blended or unnamed method, unverified never presented as verified", "attestation_expiry_or_revocation_trigger": "attestation expiry or revocation trigger interim, what standing is kept or withdrawn stated, revoked distinct from revoking, expired and no-attestation", "dispute_handling": "dispute handling interim, no rule stated in words where that is the ruling, dispute handling never invented contrary to rows, attested cases held/suspended/re-verified/merged/released/left unattested as rowed", "attestation_display_rule": "attestation display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-attestation never collapsed into unattested", "attestation_recording": "attestation recording interim, no record stated in words where that is the ruling, no-attestation never carrying an attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger or dispute handling rule", "persistence": "persistence across save, load, transform and transfer interim, attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling and attestation display state preserved or recomputation point printed, unattested/attested/revocation rowed transitions, a reload neither returning a revoked attestation as merely no-attestation where no no-attestation was rowed nor displaying verified for a revoked case, a contradicted row reopens its Check", "unknown_attestation": "unknown attestation interim, unknown represented unknown, never shown as unattested, attesting, attested, verified, disputed, revoking, revoked, expired or no-attestation, unrowed attestation gets no invented attestor, evidence basis or dispute ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Attestation assessment interim: verified for revoked,
## revoked returning no-attestation, unrowed attestor,
## beyond unrowed evidence, invented dispute handling,
## no-attestation collapsed flagged.
static func assess(verified_displayed_revoked_second_shares_verification: bool, revoked_returns_no_attestation_after_reload_no_no_attestation_rowed: bool, attested_unrowed_attestor: bool, accepted_beyond_unrowed_evidence_basis: bool, dispute_handling_invented_contrary_to_rows: bool, no_attestation_collapsed_unattested: bool) -> Dictionary:
	var flags: Array = []
	if verified_displayed_revoked_second_shares_verification:
		flags.append("a report list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification")
	if revoked_returns_no_attestation_after_reload_no_no_attestation_rowed:
		flags.append("a revoked report attestation returning as merely no-attestation after save and load where no no-attestation state was rowed")
	if attested_unrowed_attestor:
		flags.append("a case attested by an unrowed attestor")
	if accepted_beyond_unrowed_evidence_basis:
		flags.append("a case accepted beyond an unrowed evidence basis")
	if dispute_handling_invented_contrary_to_rows:
		flags.append("dispute handling invented contrary to rows")
	if no_attestation_collapsed_unattested:
		flags.append("no-attestation collapsed into unattested")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
