class_name ReportInheritanceForms
extends RefCounted
## Prompt 13.68 sole owner: report inheritance forms.
## Host Prompt 13.67 cited, restated none; cites
## attestation 84, custody 61; provenance 48,
## delegation 83; identity 58, failure 47; absence 43,
## signalling 77, 70.80 inheritance template,
## registers 140.65/444.62 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :188
## FORT_POSITION_SUCCESSION A_D:D_D:BOX:P:R (a fort
## position succession announcement exists; it is not
## a report inheritance rule); interface.txt :1099
## D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero inherit/predecessor/contest tokens in genuine
## announcements, interface and d_init text (grep
## verified, 0 hits in all three); the only succession
## token is FORT_POSITION_SUCCESSION above and the
## only claim tokens are MOOD_BUILDING_CLAIMED and
## DESIGNATE_CLAIM/UNCLAIM, none a report rule. No
## inherited subject, predecessor, successor,
## inheritance kind, succession trigger, share or
## division rule, contest handling, succession
## display rule or succession recording rule is
## evidenced for reports, and no classic report
## inheritance behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-85-01-F19-13-68-inheritance,
## VERIFY-165-01-F18-13-68-inheritance, template 70.80.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-165-01-F18-13-68-inheritance"
const SPEC_VERIFY := "VERIFY-85-01-F19-13-68-inheritance"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "fort_position_succession_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "inherited_subject_evidenced": false, "predecessor_evidenced": false, "successor_evidenced": false, "inheritance_kind_evidenced": false, "succession_trigger_evidenced": false, "share_or_division_rule_evidenced": false, "contest_handling_evidenced": false, "succession_display_rule_evidenced": false, "succession_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "report_categories_and_filters", "read_and_unread_report_entries", "historical_report_entries", "exported_report_entries"]
const FORMS := ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording"],
	"report_categories_and_filters": ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "succession_display_rule", "succession_recording"],
	"read_and_unread_report_entries": ["inherited_subject", "predecessor", "successor", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording"],
	"historical_report_entries": ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording"],
	"exported_report_entries": ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "contest_handling", "succession_display_rule", "succession_recording"],
}
const HAZARDS := {
	"succeeded_displayed_revoked_second_shares_succession": "repaired interim",
	"revoked_returns_no_succession_after_reload_no_no_succession_rowed": "repaired interim",
	"inherited_unrowed_successor": "repaired interim",
	"accepted_beyond_unrowed_share_or_division_rule": "repaired interim",
	"contest_outcome_invented_contrary_to_rows": "repaired interim",
	"no_succession_collapsed_unclaimed": "repaired interim",
}
## One census row interim: surface x inheritance form,
## full 70.80 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"inherited_subject":
				behaviour = "the inherited subject, a report entry, an announcement record, a report category, a filter result, an exported report or no inherited subject at all exactly as rowed and never assumed, is printed interim citing attestation (round 84) and custody (round 61), unclaimed distinct from claiming, claiming from inherited, inherited from succeeded, succeeded from contested, contested from revoking, revoking from revoked, revoked from lapsed, lapsed from no-succession, inherited from unclaimed, absence of an inherited subject, a predecessor, a successor, an inheritance kind, a succession trigger, a share or division rule, contest handling or a succession display rule stated in words never left blank, a surface with no succession at all printing its no-succession row explicitly, a report list never displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession"
			"predecessor":
				behaviour = "the predecessor, an earlier report entry, a previous announcement record, a superseded category or filter, a prior export entry or no predecessor as rowed and never assumed, is printed interim citing provenance (round 48) and delegation (round 83), succession only from the rowed predecessor, never by display accident"
			"successor":
				behaviour = "the successor, a later report entry, a succeeding announcement record, a replacement category or filter, a retained export entry or no successor as rowed and never assumed, is printed interim citing custody (round 61) and identity (round 58), claiming only on the rowed rule, never by an unrowed successor, a case never inherited by an unrowed successor"
			"inheritance_kind":
				behaviour = "the inheritance kind exactly as rowed and never a blended or unnamed kind is printed interim citing attestation (round 84) and identity (round 58), succeeded presentation only where rowed, succeeded never presented as merely inherited"
			"succession_trigger":
				behaviour = "the succession trigger, what share or standing is kept, divided or withdrawn, and when a case counts as claiming, inherited or succeeded are printed interim citing delegation (round 83) and failure (round 47), with no invented classic condition, trigger stated before a case counts as inherited"
			"share_or_division_rule":
				behaviour = "the share or division rule exactly as rowed and never a blended or unnamed rule is printed interim citing custody (round 61) and absence (round 43), a case never accepted beyond an unrowed share or division rule"
			"contest_handling":
				behaviour = "the contest handling rule, how a contest is raised, heard and settled, and when a case counts as contested rather than merely inherited are printed interim citing attestation (round 84) and failure (round 47), contest outcomes never invented contrary to rows, whether inherited cases are held, divided, prioritised, merged, released or left unclaimed stated, succeeded kept strictly apart from inherited, revoked strictly apart from no-succession"
			"succession_display_rule":
				behaviour = "the succession display rule is printed interim citing signalling (round 77), whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden, stated, no-succession never collapsed into unclaimed"
			"succession_recording":
				behaviour = "succession recording is printed interim citing provenance (round 48), whether each claiming, inheritance, succession, contest, revocation and lapse event is recorded, where, and whether it survives save and load stated, no-succession never carrying an inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule or contest handling rule"
	return {"ok": true, "classic": false, "reachable": reachable, "inherited_subject": "inherited subject interim (report entry/announcement record/report category/filter result/exported report/no inherited subject as rowed), no inherited subject stated in words where that is the ruling, unclaimed distinct from claiming, inherited from succeeded, revoked from no-succession", "predecessor": "predecessor interim (earlier report entry/previous announcement record/superseded category or filter/prior export entry/no predecessor as rowed), no predecessor stated in words where that is the ruling, succession only from the rowed predecessor", "successor": "successor interim (later report entry/succeeding announcement record/replacement category or filter/retained export entry/no successor as rowed), no successor stated in words where that is the ruling, case never inherited by an unrowed successor", "inheritance_kind": "inheritance kind interim exactly as rowed, no kind stated in words where that is the ruling, never a blended or unnamed kind, succeeded distinct from inherited", "succession_trigger": "succession trigger interim, no trigger stated in words where that is the ruling, no invented classic condition, claiming/inherited/succeeded stated before counting", "share_or_division_rule": "share or division rule interim exactly as rowed, no rule stated in words where that is the ruling, case never accepted beyond an unrowed share or division rule", "contest_handling": "contest handling interim, no rule stated in words where that is the ruling, contest outcomes never invented contrary to rows, inherited cases held/divided/prioritised/merged/released/left unclaimed as rowed", "succession_display_rule": "succession display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-succession never collapsed into unclaimed", "succession_recording": "succession recording interim, no record stated in words where that is the ruling, no-succession never carrying an inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule or contest handling rule", "persistence": "persistence across save, load, transform and transfer interim, inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling and succession display state preserved or recomputation point printed, unclaimed/inherited/revocation rowed transitions, a reload neither returning a revoked inheritance as merely no-succession where no no-succession was rowed nor displaying succeeded for a revoked case, a contradicted row reopens its Check", "unknown_inheritance": "unknown inheritance interim, unknown represented unknown, never shown as unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed or no-succession, unrowed inheritance gets no invented successor, share or contest ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Inheritance assessment interim: succeeded for revoked,
## revoked returning no-succession, unrowed successor,
## beyond unrowed share, invented contest outcome,
## no-succession collapsed flagged.
static func assess(succeeded_displayed_revoked_second_shares_succession: bool, revoked_returns_no_succession_after_reload_no_no_succession_rowed: bool, inherited_unrowed_successor: bool, accepted_beyond_unrowed_share_or_division_rule: bool, contest_outcome_invented_contrary_to_rows: bool, no_succession_collapsed_unclaimed: bool) -> Dictionary:
	var flags: Array = []
	if succeeded_displayed_revoked_second_shares_succession:
		flags.append("a report list displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession")
	if revoked_returns_no_succession_after_reload_no_no_succession_rowed:
		flags.append("a revoked report inheritance returning as merely no-succession after save and load where no no-succession state was rowed")
	if inherited_unrowed_successor:
		flags.append("a case inherited by an unrowed successor")
	if accepted_beyond_unrowed_share_or_division_rule:
		flags.append("a case accepted beyond an unrowed share or division rule")
	if contest_outcome_invented_contrary_to_rows:
		flags.append("a contest outcome invented contrary to rows")
	if no_succession_collapsed_unclaimed:
		flags.append("no-succession collapsed into unclaimed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
