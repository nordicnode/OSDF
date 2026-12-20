class_name ReportDelegationProxyForms
extends RefCounted
## Prompt 13.77 sole owner: report delegation and
## proxy forms (70.89 tuple; distinct from the 13.66
## delegation owner and its 70.78 tuple).
## Host Prompt 13.76 cited, restated none; cites
## guarantee 93, commitment 92; consent 91,
## reciprocity 90; reward 89, sanction 88;
## exemption 87, appeal 86; authority 52,
## obligation 53; identity 58, failure 47;
## absence 43, signalling 77, 70.89 delegation
## template, registers 140.74/444.71 by label;
## none restated. No live consumers rewired,
## no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report delegation rule); interface.txt
## :1099 D_REPORTS KEY:r, :1113 D_PETITIONS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface
## only, exact count shown). Zero delegat/proxy/
## proxied/revok/accountab tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three). No delegated
## subject, delegator, delegate, delegation trigger,
## delegation scope, delegation duration, revocation
## rule, delegation display rule or delegation
## recording rule is evidenced for reports, and no
## classic report delegation behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-94-01-F19-13-77-delegation,
## VERIFY-174-01-F18-13-77-delegation, template 70.89.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-174-01-F18-13-77-delegation"
const SPEC_VERIFY := "VERIFY-94-01-F19-13-77-delegation"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "delegated_subject_evidenced": false, "delegator_evidenced": false, "delegate_evidenced": false, "delegation_trigger_evidenced": false, "delegation_scope_evidenced": false, "delegation_duration_evidenced": false, "revocation_rule_evidenced": false, "delegation_display_rule_evidenced": false, "delegation_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_hunting_reports", "unit_and_item_reports", "report_categories_and_filters", "zoom_and_follow_entries"]
const FORMS := ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"],
	"combat_and_hunting_reports": ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"],
	"unit_and_item_reports": ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "revocation_rule", "delegation_display_rule", "delegation_recording"],
	"report_categories_and_filters": ["delegated_subject", "delegator", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"],
	"zoom_and_follow_entries": ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule"],
}
const HAZARDS := {
	"exercised_delegation_displayed_void_second_shares_delegation": "repaired interim",
	"expired_delegation_returns_undelegated_after_reload_none_rowed": "repaired interim",
	"delegated_unrowed_delegator_or_delegate": "repaired interim",
	"exercised_beyond_unrowed_scope": "repaired interim",
	"delegation_outcome_invented_contrary_to_rows": "repaired interim",
	"no_delegation_collapsed_undelegated": "repaired interim",
}
## One census row interim: surface x delegation form,
## full 70.89 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"delegated_subject":
				behaviour = "the delegated subject, a report entry, an announcement category, a combat report, a filter state, a zoom target or no delegated subject at all exactly as rowed and never assumed, is printed interim citing guarantee (round 93) and commitment (round 92), undelegated distinct from offered, offered from delegated, delegated from conditional, conditional from active, active from exercised, exercised from expired, expired from revoked, revoked from void, void from no-delegation, delegated from undelegated, absence of a delegated subject, a delegator, a delegate, a delegation trigger, a delegation scope, a delegation duration, a revocation rule or a delegation display rule stated in words never left blank, a surface with no delegation at all printing its no-delegation row explicitly, a report list never displaying exercised delegation for a case whose rowed delegation was void while a second case silently shares that delegation"
			"delegator":
				behaviour = "the delegator, the delegating report category, announcement state, filter designation, follow context or no delegator as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), delegation only from the rowed delegator, never by display accident, a case never delegated by an unrowed delegator to an unrowed delegate"
			"delegate":
				behaviour = "the delegate, the receiving report view, category, filter context, zoom context or no delegate as rowed and never assumed, is printed interim citing authority (round 52) and identity (round 58), delegate only where rowed, exercised never presented for a void delegation"
			"delegation_trigger":
				behaviour = "the delegation trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as offered or delegated, a case never exercised beyond unrowed scope"
			"delegation_scope":
				behaviour = "the delegation scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), offered, delegated and conditional presentation only where rowed, void never presented as merely conditional"
			"delegation_duration":
				behaviour = "the delegation duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), delegation outcomes never invented contrary to rows, delegated kept strictly apart from offered, void strictly apart from no-delegation"
			"revocation_rule":
				behaviour = "the revocation rule, what happens on exercise, expiry, revocation and voiding, and when a case counts as expired rather than revoked, revoked rather than void, exercised rather than expired, active rather than conditional, or delegated rather than merely offered are printed interim citing failure (round 47) and absence (round 43), whether the delegated case is restored, narrowed, exercised or left standing, and whether exercised and void cases are held, re-examined, prioritised, divided, merged, exercised or left undelegated, stated"
			"delegation_display_rule":
				behaviour = "the delegation display rule is printed interim citing signalling (round 77), whether undelegated, offered, delegated, conditional, active, exercised, expired, revoked, void and no-delegation states are distinguishable, and whether delegator, delegate, delegation trigger, delegation scope, delegation duration and revocation rule are shown or hidden, stated, no-delegation never collapsed into undelegated, expired never shown as no-delegation"
			"delegation_recording":
				behaviour = "delegation recording is printed interim citing commitment (round 92), whether each offer, delegation, condition, activation, exercise, expiry, revocation and voiding event is recorded, where, and whether it survives save, load and transfer stated, no-delegation never carrying a delegated subject, delegator, delegate, delegation trigger, delegation scope, delegation duration or revocation rule"
	return {"ok": true, "classic": false, "reachable": reachable, "delegated_subject": "delegated subject interim (report entry/announcement category/combat report/filter state/zoom target/no delegated subject as rowed), no delegated subject stated in words where that is the ruling, undelegated distinct from offered, delegated from conditional, void from no-delegation", "delegator": "delegator interim (report category/announcement state/filter designation/follow context/no delegator as rowed), no delegator stated in words where that is the ruling, case never delegated by an unrowed delegator", "delegate": "delegate interim (receiving report view/category/filter context/zoom context/no delegate as rowed), no delegate stated in words where that is the ruling, case never delegated to an unrowed delegate", "delegation_trigger": "delegation trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never exercised beyond unrowed scope", "delegation_scope": "delegation scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional", "delegation_duration": "delegation duration interim exactly as rowed, no duration stated in words where that is the ruling, delegation outcomes never invented contrary to rows", "revocation_rule": "revocation rule interim, no revocation stated in words where that is the ruling, expired/revoked/void/exercised/active/conditional/delegated/offered stated before counting", "delegation_display_rule": "delegation display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-delegation never collapsed into undelegated, expired never shown as no-delegation", "delegation_recording": "delegation recording interim, no record stated in words where that is the ruling, no-delegation never carrying a delegated subject, delegator, delegate, delegation trigger, delegation scope, delegation duration or revocation rule", "persistence": "persistence across save, load and transfer interim, delegated subject, delegator, delegate, delegation trigger, delegation scope, delegation duration, revocation rule and delegation display state preserved or recomputation point printed, undelegated/delegated/exercise rowed transitions, a reload neither returning an expired delegation as merely undelegated where none was rowed nor displaying exercised delegation for a void case, a contradicted row reopens its Check", "unknown_delegation": "unknown delegation interim, unknown represented unknown, never shown as undelegated, offered, delegated, conditional, active, exercised, expired, revoked, void or no-delegation, unrowed delegation gets no invented delegator, delegate or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Delegation assessment interim: exercised for void,
## expired returning undelegated, unrowed delegator or
## delegate, beyond unrowed scope, invented outcome,
## no-delegation collapsed flagged.
static func assess(exercised_delegation_displayed_void_second_shares_delegation: bool, expired_delegation_returns_undelegated_after_reload_none_rowed: bool, delegated_unrowed_delegator_or_delegate: bool, exercised_beyond_unrowed_scope: bool, delegation_outcome_invented_contrary_to_rows: bool, no_delegation_collapsed_undelegated: bool) -> Dictionary:
	var flags: Array = []
	if exercised_delegation_displayed_void_second_shares_delegation:
		flags.append("a report list displaying exercised delegation for a case whose rowed delegation was void while a second case silently shares that delegation")
	if expired_delegation_returns_undelegated_after_reload_none_rowed:
		flags.append("an expired report delegation returning as merely undelegated after save and load where no undelegated state was rowed")
	if delegated_unrowed_delegator_or_delegate:
		flags.append("a case delegated by an unrowed delegator to an unrowed delegate")
	if exercised_beyond_unrowed_scope:
		flags.append("a case exercised beyond unrowed scope")
	if delegation_outcome_invented_contrary_to_rows:
		flags.append("a delegation outcome invented contrary to rows")
	if no_delegation_collapsed_undelegated:
		flags.append("no-delegation collapsed into undelegated")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
