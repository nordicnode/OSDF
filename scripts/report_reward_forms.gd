class_name ReportRewardForms
extends RefCounted
## Prompt 13.72 sole owner: report reward forms.
## Host Prompt 13.71 cited, restated none; cites
## sanction 88, exemption 87; appeal 86;
## authority 52, obligation 53; identity 58;
## failure 47, absence 43; signalling 77,
## 70.84 reward template, registers
## 140.69/444.66 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report reward rule); interface.txt :1099
## D_REPORTS KEY:r, :1113 D_PETITIONS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17
## flat listed rows, duplicates uncollapsed, Enter:
## View report; capture 16 announcement repeat-collapse
## x395/x20 (announcements surface only, exact count
## shown). Zero reward/nominat/forfeit/incentive/
## prize/bonus tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits
## in all three). No rewarded subject, rewarding
## authority, reward trigger, reward kind, amount or
## value, reward timing, forfeiture rule, reward
## display rule or reward recording rule is evidenced
## for reports, and no classic report reward
## behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-89-01-F19-13-72-reward,
## VERIFY-169-01-F18-13-72-reward, template 70.84.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-169-01-F18-13-72-reward"
const SPEC_VERIFY := "VERIFY-89-01-F19-13-72-reward"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "rewarded_subject_evidenced": false, "rewarding_authority_evidenced": false, "reward_trigger_evidenced": false, "reward_kind_evidenced": false, "amount_or_value_evidenced": false, "reward_timing_evidenced": false, "forfeiture_rule_evidenced": false, "reward_display_rule_evidenced": false, "reward_recording_evidenced": false}
const SURFACES := ["report_and_announcement_entries", "report_filters_and_categories", "combat_hunting_sparring_report_lists", "report_detail_and_zoom_entries"]
const FORMS := ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_and_announcement_entries": ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording"],
	"report_filters_and_categories": ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule"],
	"combat_hunting_sparring_report_lists": ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "reward_display_rule", "reward_recording"],
	"report_detail_and_zoom_entries": ["rewarded_subject", "rewarding_authority", "reward_trigger", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording"],
}
const HAZARDS := {
	"live_reward_displayed_forfeited_second_shares_payment": "repaired interim",
	"declined_returns_no_reward_after_reload_none_rowed": "repaired interim",
	"rewarded_unrowed_authority": "repaired interim",
	"accepted_beyond_unrowed_trigger": "repaired interim",
	"amount_outcome_invented_contrary_to_rows": "repaired interim",
	"no_reward_collapsed_unrewarded": "repaired interim",
}
## One census row interim: surface x reward form,
## full 70.84 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"rewarded_subject":
				behaviour = "the rewarded subject, a report entry, an announcement, a filter result, a detail entry, a category total or no rewarded subject at all exactly as rowed and never assumed, is printed interim citing sanction (round 88) and exemption (round 87), unrewarded distinct from nominated, nominated from rewarded, rewarded from paid, paid from deferred, deferred from forfeited, forfeited from revoked, revoked from declined, declined from no-reward, rewarded from unrewarded, absence of a rewarded subject, a rewarding authority, a reward trigger, a reward kind, an amount or value, a reward timing, a forfeiture rule or a reward display rule stated in words never left blank, a surface with no reward at all printing its no-reward row explicitly, a report list never displaying a live reward for a case whose rowed reward was forfeited while a second case silently shares that payment"
			"rewarding_authority":
				behaviour = "the rewarding authority, the rewarding report category, filter state, announcement designation, detail state or no authority as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), reward only from the rowed authority, never by display accident, a case never rewarded by an unrowed authority"
			"reward_trigger":
				behaviour = "the reward trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing obligation (round 53) and failure (round 47), trigger stated before a case counts as nominated or rewarded, a case never accepted beyond unrowed trigger"
			"reward_kind":
				behaviour = "the reward kind exactly as rowed and never a blended or unnamed kind is printed interim citing exemption (round 87) and authority (round 52), nominated, rewarded and paid presentation only where rowed, forfeited never presented as merely deferred"
			"amount_or_value":
				behaviour = "the amount or value exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), amount outcomes never invented contrary to rows, rewarded kept strictly apart from nominated, declined strictly apart from no-reward"
			"reward_timing":
				behaviour = "the reward timing, what happens on deferral, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated are printed interim citing obligation (round 53) and absence (round 43), whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing stated"
			"forfeiture_rule":
				behaviour = "the forfeiture rule exactly as rowed is printed interim citing failure (round 47) and absence (round 43), forfeiture only on the rowed rule, whether declined and revoked cases are held, re-examined, prioritised, divided, merged, released or left unrewarded stated"
			"reward_display_rule":
				behaviour = "the reward display rule is printed interim citing signalling (round 77), whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden, stated, no-reward never collapsed into unrewarded"
			"reward_recording":
				behaviour = "reward recording is printed interim citing appeal (round 86), whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event is recorded, where, and whether it survives save, load and transfer stated, no-reward never carrying a rewarded subject, rewarding authority, reward trigger, reward kind, amount or value, reward timing or forfeiture rule"
	return {"ok": true, "classic": false, "reachable": reachable, "rewarded_subject": "rewarded subject interim (report entry/announcement/filter result/detail entry/category total/no rewarded subject as rowed), no rewarded subject stated in words where that is the ruling, unrewarded distinct from nominated, rewarded from paid, forfeited from deferred, declined from no-reward", "rewarding_authority": "rewarding authority interim (report category/filter state/announcement designation/detail state/no authority as rowed), no authority stated in words where that is the ruling, case never rewarded by an unrowed authority", "reward_trigger": "reward trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never accepted beyond unrowed trigger", "reward_kind": "reward kind interim exactly as rowed, no kind stated in words where that is the ruling, never a blended or unnamed kind, forfeited distinct from deferred", "amount_or_value": "amount or value interim exactly as rowed, no amount stated in words where that is the ruling, amount outcomes never invented contrary to rows", "reward_timing": "reward timing interim, no timing stated in words where that is the ruling, paid/deferred/forfeited/revoked/rewarded stated before counting", "forfeiture_rule": "forfeiture rule interim exactly as rowed, no rule stated in words where that is the ruling, forfeiture only on the rowed rule", "reward_display_rule": "reward display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-reward never collapsed into unrewarded", "reward_recording": "reward recording interim, no record stated in words where that is the ruling, no-reward never carrying a rewarded subject, rewarding authority, reward trigger, reward kind, amount or value, reward timing or forfeiture rule", "persistence": "persistence across save, load and transfer interim, rewarded subject, rewarding authority, reward trigger, reward kind, amount or value, reward timing, forfeiture rule and reward display state preserved or recomputation point printed, unrewarded/rewarded/forfeiture rowed transitions, a reload neither returning a declined reward as merely no-reward where none was rowed nor displaying a live reward for a forfeited case, a contradicted row reopens its Check", "unknown_reward": "unknown reward interim, unknown represented unknown, never shown as unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined or no-reward, unrowed reward gets no invented authority, trigger or amount ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Reward assessment interim: live for forfeited,
## declined returning no-reward, unrowed authority,
## beyond unrowed trigger, invented amount outcome,
## no-reward collapsed flagged.
static func assess(live_reward_displayed_forfeited_second_shares_payment: bool, declined_returns_no_reward_after_reload_none_rowed: bool, rewarded_unrowed_authority: bool, accepted_beyond_unrowed_trigger: bool, amount_outcome_invented_contrary_to_rows: bool, no_reward_collapsed_unrewarded: bool) -> Dictionary:
	var flags: Array = []
	if live_reward_displayed_forfeited_second_shares_payment:
		flags.append("a report list displaying a live reward for a case whose rowed reward was forfeited while a second case silently shares that payment")
	if declined_returns_no_reward_after_reload_none_rowed:
		flags.append("a declined report reward returning as merely no-reward after save and load where no no-reward state was rowed")
	if rewarded_unrowed_authority:
		flags.append("a case rewarded by an unrowed authority")
	if accepted_beyond_unrowed_trigger:
		flags.append("a case accepted beyond unrowed trigger")
	if amount_outcome_invented_contrary_to_rows:
		flags.append("an amount outcome invented contrary to rows")
	if no_reward_collapsed_unrewarded:
		flags.append("no-reward collapsed into unrewarded")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
