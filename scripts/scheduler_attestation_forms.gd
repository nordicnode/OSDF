class_name SchedulerAttestationForms
extends RefCounted
## Prompt 14.90 sole owner: interim
## scheduler attestation forms,
## attested subject and attestor,
## attestation kind, evidence,
## verification, expiry, dispute,
## display and recording.
## Cites host 14.89, neighbours
## delegation 83, authority 52,
## obligation 53, custody 61,
## identity 58, failure 47,
## absence 43, signalling 77,
## template 70.79, registers
## 140.64/444.61 by label; none
## restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_BURROWS and
## MANAGER_NEW_ORDER; announcements
## pin CANCEL_JOB and QUOTA_FILLED
## A_D:D_D. Research R1 pins job
## auction every 100 ticks
## staggered, heap cap 2000,
## priority 1-7 strict. Research
## R16 pins manager precedence 160,
## manager binds 7, condition binds
## 11, standing-order binds 42, and
## job-list x removes the worker
## (x is not c cancel); burrow and
## manager surfaces are pinned as
## surfaces only, never as classic
## attestation. Zero attestation,
## attestor, attested, verified,
## dispute or expiry vocabulary is
## claimed for genuine scheduler
## behaviour (grep of genuine
## interface, d_init, init and
## announcements, 2026-12-20).
## Interim candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-263-01-F18-14-90-attestation,
## spec VERIFY-84-01-F20-14-90-attestation,
## deadline before consumers rely.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-263-01-F18-14-90-attestation"
const SPEC_VERIFY := "VERIFY-84-01-F20-14-90-attestation"
const GENUINE := {"joblist_bind_evidenced": true, "burrows_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "manager_precedence_binds_evidenced": true, "job_list_x_removes_worker_evidenced": true, "standing_order_binds_evidenced": true, "attested_subject_evidenced": false, "attestor_evidenced": false, "attestation_kind_evidenced": false, "evidence_basis_evidenced": false, "verification_method_evidenced": false, "expiry_revocation_trigger_evidenced": false, "dispute_handling_evidenced": false, "attestation_display_rule_evidenced": false, "attestation_recording_evidenced": false}
const SURFACES := ["scheduled_job_lists", "order_priority_totals", "workshop_hauling_queues", "repeat_entries", "cancellation_completion_lists"]
const ATTESTATION_FORMS := ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "expiry_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"]
const FORMS := ["attestation_census", "attestation_tuple", "attestation_evidence_rule", "expiry_dispute_boundary", "hazard_labelling", "attestation_surface"]
const VARIANTS := ["unattested", "attesting", "attested", "verified", "disputed", "revoking", "revoked", "expired", "no_attestation"]
static func reachable(surface: String, attestation_form: String) -> bool:
	if not SURFACES.has(surface) or not ATTESTATION_FORMS.has(attestation_form):
		return false
	if surface == "order_priority_totals" and attestation_form == "dispute_handling":
		return false
	if surface == "cancellation_completion_lists" and attestation_form == "verification_method":
		return false
	return true
const HAZARDS := {
	"verified_shown_revoked_second_shares_verification": "repaired interim",
	"revoked_returning_no_attestation_after_reload": "repaired interim",
	"attested_by_unrowed_attestor": "repaired interim",
	"accepted_beyond_unrowed_evidence_basis": "repaired interim",
	"dispute_handling_invented_contrary_rows": "repaired interim",
	"verified_presented_as_merely_attested": "repaired interim",
	"revoked_presented_as_no_attestation": "repaired interim",
	"no_attestation_collapsed_into_unattested": "repaired interim",
}
## Interim attestation: a case is
## attested only by rowed attestor
## in rowed kind on rowed evidence
## basis; unmet evidence refused
## stated, never attested by
## display accident.
static func attest(attestor_rowed: bool, kind_rowed: bool, evidence_rowed: bool, within_evidence: bool) -> String:
	if not attestor_rowed:
		return "attestation_refused_no_rowed_attestor_nothing_attested_stated"
	if not kind_rowed:
		return "attestation_refused_no_rowed_kind_nothing_attested_stated"
	if not evidence_rowed:
		return "attestation_refused_no_rowed_evidence_basis_nothing_attested_stated"
	if not within_evidence:
		return "refused_beyond_rowed_evidence_basis_stated_never_attested"
	return "attested_rowed_attestor_kind_evidence_stated_never_verified_or_unattested"
## Interim verified/disputed
## presentation: only attested
## cases verify, only rowed
## method; verified never merely
## attested, disputed never verified.
static func present(state: String, method_rowed: bool, dispute_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if state != "attested":
		return "presentation_refused_state_" + state + "_stated_never_verified"
	if dispute_rowed:
		return "disputed_rowed_dispute_stated_never_verified_or_attested"
	if not method_rowed:
		return "presentation_refused_no_rowed_verification_method_case_held_attested_stated_never_verified"
	return "verified_rowed_verification_method_stated_never_merely_attested"
## Interim revocation/expiry: only
## attested, verified, disputed or
## revoking revokes, only rowed
## trigger; floor revoked, never
## shown as no-attestation or
## unattested. Expired apart from
## revoked.
static func revoke(state: String, trigger_rowed: bool, complete: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["attested", "verified", "disputed", "revoking"].has(state):
		return "revocation_refused_state_" + state + "_stated_never_revoked"
	if not trigger_rowed:
		return "revocation_refused_no_rowed_trigger_case_held_stated_never_revoking"
	if complete:
		return "revoked_rowed_revocation_complete_stated_never_no_attestation_or_unattested"
	return "revoking_rowed_trigger_stated_never_revoked"
static func expire(state: String, expiry_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ["attested", "verified", "disputed"].has(state):
		return "expiry_refused_state_" + state + "_stated_never_expired"
	if not expiry_rowed:
		return "expiry_refused_no_rowed_expiry_case_held_stated_never_expired"
	return "expired_rowed_expiry_stated_never_revoked_or_no_attestation"
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_attested_subject_absence_stated_never_blank"
		"no_attestor":
			return "no_attestor_absence_stated_nothing_attested"
		"no_kind":
			return "no_attestation_kind_absence_stated_nothing_attested"
		"no_evidence":
			return "no_evidence_basis_absence_stated_nothing_attested"
		"no_verification":
			return "no_verification_method_absence_stated_never_verified"
		"no_expiry_trigger":
			return "no_expiry_revocation_trigger_absence_stated_never_revoked_or_expired"
		"no_dispute":
			return "no_dispute_handling_absence_stated_never_invented"
		"no_display_rule":
			return "no_attestation_display_rule_absence_stated_never_shown"
		"no_attestation":
			return "no_attestation_surface_row_stated_never_unattested"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unattested":
			return "unattested_stated_never_attesting"
		"attesting":
			return "attesting_stated_never_attested"
		"attested":
			return "attested_stated_never_verified"
		"verified":
			return "verified_stated_never_disputed_or_merely_attested"
		"disputed":
			return "disputed_stated_never_revoking"
		"revoking":
			return "revoking_stated_never_revoked"
		"revoked":
			return "revoked_stated_never_expired_or_no_attestation"
		"expired":
			return "expired_stated_never_no_attestation"
		"no_attestation":
			return "no_attestation_stated_never_unattested"
	return "refused"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"attestation_census":
			behaviour = "every surface scheduled job lists order and priority totals workshop and hauling queues repeat entries and cancellation totals and completion lists crossed with every attestation form in the 70.79 tuple interim, forty-five combinations forty-three reachable two impossible printed impossible, order and priority totals print no dispute handling of their own and cancellation and completion lists print no verification method, unattested attesting attested verified disputed revoking revoked expired and no-attestation variants distinct, absence stated never blank, no-attestation row explicit never unattested"
		"attestation_tuple":
			behaviour = "the full 70.79 attestation tuple prints per row interim citing template restating none, attested subject attestor attestation kind evidence basis verification method expiry or revocation trigger dispute handling display rule recording, subjects scheduled entry order queue figure repeat entry standing schedule list, attestors schedule definition order state queue assignment repeat category exactly as rowed, neighbours delegation authority obligation custody identity failure absence signalling cited by label, absent fields stated, variants distinct"
		"attestation_evidence_rule":
			behaviour = "attestation and evidence rows state interim what is attested by which attestor in which kind on which evidence basis and by which verification method and what expiry trigger and dispute handling decide unattesting attesting attested verified disputed revoking revoked expired, attesting only rowed rule never display accident or unrowed attestor, verified only where rowed, genuine job-list burrow manager binds heap-capped auction strict priority manager precedence printed"
		"expiry_dispute_boundary":
			behaviour = "expiry dispute rows state interim trigger what standing is kept or withdrawn how dispute raised heard settled and revoked rather than revoking expired rather than revoked disputed rather than verified, no invented classic condition, attested cases held suspended re-verified merged released or left unattested exactly as stated, verified apart from attested revoked apart from no-attestation, boundary absences stated, save load transform transfer preserve tuple or recomputation point, revoked never returns merely no-attestation where none rowed"
		"hazard_labelling":
			behaviour = "hazard rows explicit interim, verified shown for revoked case while second silently shares verification and revoked returning merely no-attestation after save load where no no-attestation rowed and unrowed attestor or evidence basis and dispute handling invented and verified as merely attested revoked as no-attestation no-attestation as unattested ruled repaired candidate project-chosen non-classic, genuine announcements printed not ruled away"
		"attestation_surface":
			behaviour = "each row states subject attestor kind evidence verification expiry dispute display recording full 70.79 tuple and variant interim, verified distinguishable from attested revoked from no-attestation no-attestation from unattested, unknown shows unknown, no surface presents interim as classic"
	return {"ok": true, "classic": false, "reachable": true, "attestation_census": "attestation census interim, five surfaces nine forms forty-three reachable two impossible, none classic", "attestation_tuple": "attestation tuple interim citing 70.79, none classic", "attestation_evidence_rule": "attestation evidence interim rowed attestor only, none classic", "expiry_dispute_boundary": "expiry dispute interim, verified never merely attested, none classic", "hazard_labelling": "hazard labelling interim repaired, none classic", "attestation_surface": "attestation surface interim unknown never attested, none classic", "persistence": "persistence interim tuple carried pause save load retire transform transfer re-judged load, never unrowed attestor evidence dispute invented verified as attested revoked as no-attestation no-attestation as unattested", "unknown_surface": "unknown surface interim represented unknown never attested unattested or classic", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(a: bool, b: bool, c: bool, d: bool, e: bool, f: bool, g: bool, h: bool) -> Dictionary:
	var flags: Array = []
	if a: flags.append("verified shown revoked second shares verification")
	if b: flags.append("revoked returned no-attestation after reload none rowed")
	if c: flags.append("attested by unrowed attestor")
	if d: flags.append("accepted beyond unrowed evidence basis")
	if e: flags.append("dispute handling invented contrary to rows")
	if f: flags.append("verified presented as merely attested")
	if g: flags.append("revoked presented as no-attestation")
	if h: flags.append("no-attestation collapsed into unattested")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in ATTESTATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "attestation_forms": ATTESTATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * ATTESTATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * ATTESTATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
