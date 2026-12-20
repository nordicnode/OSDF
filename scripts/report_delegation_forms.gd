class_name ReportDelegationForms
extends RefCounted
## Prompt 13.66 sole owner: report delegation forms.
## Host Prompt 13.65 cited, restated none; cites
## substitution 82, authority 52; obligation 53,
## custody 61; identity 58, failure 47; absence 43,
## signalling 77, 70.78 delegation template,
## registers 140.63/444.60 by label; none restated.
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
## Zero delegat/proxy/proxied/revok/accountab/
## delegator tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits
## in all three). No delegated subject, delegator,
## delegate or proxy, delegation kind, scope of
## delegated power, revocation trigger, accountability
## rule, delegation display rule or delegation
## recording rule is evidenced for reports, and no
## classic report delegation behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-83-01-F19-13-66-delegation,
## VERIFY-163-01-F18-13-66-delegation, template 70.78.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-163-01-F18-13-66-delegation"
const SPEC_VERIFY := "VERIFY-83-01-F19-13-66-delegation"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "delegated_subject_evidenced": false, "delegator_evidenced": false, "delegate_or_proxy_evidenced": false, "delegation_kind_evidenced": false, "scope_of_delegated_power_evidenced": false, "revocation_trigger_evidenced": false, "accountability_rule_evidenced": false, "delegation_display_rule_evidenced": false, "delegation_recording_evidenced": false}
const SURFACES := ["report_lists", "announcement_entries", "combat_and_job_report_totals", "report_filters", "unread_markers", "export_totals"]
const FORMS := ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_lists": ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"],
	"announcement_entries": ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "delegation_display_rule", "delegation_recording"],
	"combat_and_job_report_totals": ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"],
	"report_filters": ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "accountability_rule", "delegation_display_rule", "delegation_recording"],
	"unread_markers": ["delegated_subject", "delegator", "delegate_or_proxy", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"],
	"export_totals": ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"],
}
const HAZARDS := {
	"delegate_displayed_revoked_second_shares_delegate": "repaired interim",
	"revoked_returns_direct_after_reload_no_direct_rowed": "repaired interim",
	"delegated_unrowed_delegator": "repaired interim",
	"accepted_beyond_unrowed_scope": "repaired interim",
	"accountability_invented_contrary_to_rows": "repaired interim",
	"no_delegation_collapsed_direct": "repaired interim",
}
## One census row interim: surface x delegation form,
## full 70.78 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"delegated_subject":
				behaviour = "the delegated subject, a report entry, an announcement, a report category, an unread figure, a standing report list or no delegated subject at all exactly as rowed and never assumed, is printed interim citing substitution (round 82) and authority (round 52), direct distinct from delegated, delegated from proxied, proxied from shared, shared from revoking, revoking from revoked, revoked from refused, refused from expired, expired from no-delegation, delegated from direct, absence of a delegated subject, a delegator, a delegate or proxy, a delegation kind, a scope of delegated power, a revocation trigger, an accountability rule or a delegation display rule stated in words never left blank, a surface with no delegation at all printing its no-delegation row explicitly, a report list never displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate"
			"delegator":
				behaviour = "the delegator, the report definition, a filter state, a category state, an export rule or no delegator as rowed and never assumed, is printed interim citing obligation (round 53) and custody (round 61), delegating only on the rowed rule, never by display accident or an unrowed delegator, a case never delegated by an unrowed delegator"
			"delegate_or_proxy":
				behaviour = "the delegate or proxy exactly as rowed and never a blended or unnamed delegate is printed interim citing authority (round 52) and identity (round 58), proxied or shared presentation only where rowed, proxied never presented as direct"
			"delegation_kind":
				behaviour = "the delegation kind exactly as rowed and never a blended or unnamed kind is printed interim citing substitution (round 82), delegated, proxied or shared only at its rowed kind, shared kept strictly apart from proxied"
			"scope_of_delegated_power":
				behaviour = "the scope of delegated power exactly as rowed and never a blended or unnamed scope is printed interim citing authority (round 52) and failure (round 47), with no invented classic condition, scope stated before a case counts as delegated, a case never accepted beyond an unrowed scope of delegated power"
			"revocation_trigger":
				behaviour = "the revocation trigger, what power is kept or withdrawn, and when a case counts as revoked rather than revoking are printed interim citing absence (round 43) and identity (round 58), with no invented trigger, revoked never presented as no-delegation, a revoked delegation never returning as merely direct after save and load where no direct state was rowed"
			"accountability_rule":
				behaviour = "the accountability rule deciding each case before it counts as delegated, proxied, shared, revoking, revoked, refused or expired is printed interim citing obligation (round 53) and failure (round 47), accountability never invented contrary to rows, whether delegated cases are held, shared, prioritised, merged, released or left direct stated, proxied kept strictly apart from direct"
			"delegation_display_rule":
				behaviour = "the delegation display rule is printed interim citing signalling (round 77), whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden, stated, no-delegation never collapsed into direct"
			"delegation_recording":
				behaviour = "delegation recording is printed interim citing custody (round 61), whether each delegation, proxy act, sharing, refusal, revocation and expiry event is recorded, where, and whether it survives save, load and destruction stated, no-delegation never carrying a delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger or accountability rule"
	return {"ok": true, "classic": false, "reachable": reachable, "delegated_subject": "delegated subject interim (report entry/announcement/report category/unread figure/standing report list/no delegated subject as rowed), no delegated subject stated in words where that is the ruling, direct distinct from delegated, revoked from no-delegation, delegated from direct", "delegator": "delegator interim (report definition/filter state/category state/export rule/no delegator as rowed), no delegator stated in words where that is the ruling, case never delegated by an unrowed delegator", "delegate_or_proxy": "delegate or proxy interim exactly as rowed, no delegate stated in words where that is the ruling, never a blended or unnamed delegate, proxied distinct from direct", "delegation_kind": "delegation kind interim exactly as rowed, no kind stated in words where that is the ruling, never a blended or unnamed kind, shared distinct from proxied", "scope_of_delegated_power": "scope of delegated power interim exactly as rowed, no scope stated in words where that is the ruling, no invented classic condition, case never accepted beyond an unrowed scope", "revocation_trigger": "revocation trigger interim, what power is kept or withdrawn stated, revoked distinct from revoking and from no-delegation", "accountability_rule": "accountability rule interim, no rule stated in words where that is the ruling, accountability never invented contrary to rows, delegated cases held/shared/prioritised/merged/released/left direct as rowed", "delegation_display_rule": "delegation display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-delegation never collapsed into direct", "delegation_recording": "delegation recording interim, no record stated in words where that is the ruling, no-delegation never carrying a delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger or accountability rule", "persistence": "persistence across save, load, transform and transfer interim, delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule and delegation display state preserved or recomputation point printed, direct/delegated/revocation rowed transitions, a reload neither returning a revoked delegation as merely direct where no direct was rowed nor displaying a delegate for a revoked case, a contradicted row reopens its Check", "unknown_delegation": "unknown delegation interim, unknown represented unknown, never shown as direct, delegated, proxied, shared, revoking, revoked, refused, expired or no-delegation, unrowed delegation gets no invented delegator, scope or accountability ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Delegation assessment interim: delegate for revoked,
## revoked returning direct, unrowed delegator, beyond
## unrowed scope, invented accountability,
## no-delegation collapsed flagged.
static func assess(delegate_displayed_revoked_second_shares_delegate: bool, revoked_returns_direct_after_reload_no_direct_rowed: bool, delegated_unrowed_delegator: bool, accepted_beyond_unrowed_scope: bool, accountability_invented_contrary_to_rows: bool, no_delegation_collapsed_direct: bool) -> Dictionary:
	var flags: Array = []
	if delegate_displayed_revoked_second_shares_delegate:
		flags.append("a report list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate")
	if revoked_returns_direct_after_reload_no_direct_rowed:
		flags.append("a revoked report delegation returning as merely direct after save and load where no direct state was rowed")
	if delegated_unrowed_delegator:
		flags.append("a case delegated by an unrowed delegator")
	if accepted_beyond_unrowed_scope:
		flags.append("a case accepted beyond an unrowed scope of delegated power")
	if accountability_invented_contrary_to_rows:
		flags.append("accountability invented contrary to rows")
	if no_delegation_collapsed_direct:
		flags.append("no-delegation collapsed into direct")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
