class_name ReportAuthorityForms
extends RefCounted
## Prompt 13.35 sole owner: report authority forms.
## Host Prompt 13.34 cited, restated none; cites 13.11
## entitlement, 13.16 expiry cleanup, 13.23 metadata
## ceiling, 70.47 authority template, registers
## 140.32/444.29 by label; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none, header BOX/P/R
## flags pause and recenter the game; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture 16
## announcement repeat-collapse x395/x20 (announcements
## surface only, exact count shown). Zero authority/
## suppress/dismiss/delegate/revoke tokens in genuine
## announcements, interface and d_init text (grep verified;
## refuse hits are ORDERS_REFUSE/STOCKPILE_REFUSE keybinds,
## override hit is worldgen feature finder). No report
## holder/source/scope, grant/delegation/revocation,
## contested control, override/refusal or transfer rule is
## evidenced for reports. Interim rows
## candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-52.19-13-35-authority,
## VERIFY-132-01-F18-13-35-authority, template 70.47.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-132-01-F18-13-35-authority"
const SPEC_VERIFY := "VERIFY-52.19-13-35-authority"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "announcement_repeat_collapse_evidenced": true, "holder_source_scope_evidenced": false, "grant_delegation_revocation_evidenced": false, "contested_control_evidenced": false, "override_refusal_evidenced": false, "transfer_on_death_appointment_absence_evidenced": false, "player_simulation_boundary_evidenced": false, "forbidden_allowed_toggles_evidenced": false}
const SURFACES := ["announcements", "combat_reports", "job_cancellation_reports", "report_display_zoom"]
const FORMS := ["holder_source_scope", "grant_delegation_revocation", "contested_control", "override_refusal", "transfer_death_appointment_absence", "player_simulation_boundary", "forbidden_allowed_toggles"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcements": ["holder_source_scope", "grant_delegation_revocation", "contested_control", "override_refusal", "transfer_death_appointment_absence", "player_simulation_boundary", "forbidden_allowed_toggles"],
	"combat_reports": ["holder_source_scope", "grant_delegation_revocation", "contested_control", "override_refusal", "transfer_death_appointment_absence", "player_simulation_boundary"],
	"job_cancellation_reports": ["holder_source_scope", "grant_delegation_revocation", "contested_control", "override_refusal", "player_simulation_boundary", "forbidden_allowed_toggles"],
	"report_display_zoom": ["holder_source_scope", "grant_delegation_revocation", "contested_control", "override_refusal", "transfer_death_appointment_absence", "player_simulation_boundary"],
}
const HAZARDS := {
	"announcement_overrides_pause_display_silently": "repaired interim",
	"report_zoom_seizes_player_view_unrowed": "repaired interim",
	"suppression_revokes_reported_authority": "repaired interim",
	"granted_presented_as_delegated": "repaired interim",
	"revoked_presented_as_expired": "repaired interim",
	"unknown_holder_presented_authorised": "repaired interim",
}
## One census row interim: surface x authority form,
## full 70.47 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"holder_source_scope":
				behaviour = "who may issue, suppress, dismiss or act on the report, and the holder, source, scope and duration of that authority, is printed interim, granted distinct from delegated and unknown holder never presented authorised"
			"grant_delegation_revocation":
				behaviour = "grant, delegation, revocation and expiry acts and actors are printed interim, a delegation always carries its revocation or expiry row, revoked distinct from expired"
			"contested_control":
				behaviour = "contested-control resolution is printed interim citing round 35 for which rule wins, contested distinct from overridden, joint changes compose row-by-row never ordering accident"
			"override_refusal":
				behaviour = "override and refusal handling and reporters are printed interim, simulation announcements override player pause or display settings only as rowed and never silently, overridden distinct from refused and refused distinct from no-authority"
			"transfer_death_appointment_absence":
				behaviour = "transfer on death, appointment and absence, with observers, is printed interim citing round 47 for mid-act revocation recovery, a revoked or expired delegation stops acting only as rowed"
			"player_simulation_boundary":
				behaviour = "the player-versus-simulation boundary is printed interim, display authority and simulation authority are separate grants and neither implies the other, a report zoom seizes the player view only as rowed"
			"forbidden_allowed_toggles":
				behaviour = "forbidden and allowed toggles as authority acts are printed interim, suppressing a report revokes only its display as rowed and never silently revokes the underlying job or announcement authority it reports on"
	return {"ok": true, "classic": false, "reachable": reachable, "holder_source_scope": "authority site and act owner, holder kinds and source player, office, ownership, delegation or simulation interim, no authority holder recorded stated in words where that is the ruling, granted distinct from delegated", "grant_delegation_revocation": "scope and duration, grant, delegation and revocation acts and actors interim, no grant, delegation or revocation act stated in words where that is the ruling, revoked distinct from expired", "contested_control": "contested-control resolution interim citing round 35, no contested-control resolution stated in words where that is the ruling, contested distinct from overridden", "override_refusal": "override and refusal handling and reporters interim, no refusal or override handling stated in words where that is the ruling, overridden distinct from refused, refused distinct from no-authority", "transfer_death_appointment_absence": "transfer on death, appointment and absence and observers interim citing round 47, no transfer stated in words where that is the ruling", "player_simulation_boundary": "player-versus-simulation boundary interim, display and simulation authority separate grants, neither implies the other", "forbidden_allowed_toggles": "forbidden and allowed toggles as authority acts interim, suppression revokes display only as rowed, never the reported authority silently", "persistence": "persistence across save, load, retire, transform, transfer and mode-transfer interim, holder, scope and duration preserved or recomputation point printed, who decides authority state, when relative to the act it gates, and what record survives for audit, named per row", "unknown_representation": "unknown and unmapped holder representation interim, unknown represented unknown, never presented authorised, unrowed authority gets no invented holder, grant or transfer", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Authority assessment interim: silent override, zoom
## seizure, suppression revoking authority, granted as
## delegated, revoked as expired, unknown authorised flagged.
static func assess(silent_override: bool, zoom_seizure: bool, suppression_revokes: bool, granted_as_delegated: bool, revoked_as_expired: bool, unknown_authorised: bool) -> Dictionary:
	var flags: Array = []
	if silent_override:
		flags.append("announcement overriding player pause or display settings silently")
	if zoom_seizure:
		flags.append("report zoom seizing the player view unrowed")
	if suppression_revokes:
		flags.append("suppression of a report silently revoking the authority it reports on")
	if granted_as_delegated:
		flags.append("granted authority presented as delegated")
	if revoked_as_expired:
		flags.append("revoked authority presented as expired")
	if unknown_authorised:
		flags.append("unknown or unmapped holder presented authorised")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
