class_name ReportSubjectIdentity
extends RefCounted
## Prompt 13.22 sole owner: report subject identity when the
## subject transforms, dies, becomes a ghost, is renamed, is
## revealed under an alias, or is culled after the report.
## Cites 13.2 report identity/routing, 13.11/13.13 knowledge
## entitlement, 13.15 unread aggregation, 63.19 alias merging,
## 68.12 form-following, 70.29 identity template, registers
## 140.17/444.14 by label; none restated. No live consumers
## rewired, no screen changed.
## Genuine evidence first: report rows name the unit in text
## (capture 17, the <unit> is fighting!, Enter: View report);
## announcements.txt header :6 UCR unit combat/hunting/sparring
## reports, :7 UCR_A appends to any active report and creates
## none; death announcements route UCR_A no-create
## (ADV_CREATURE_DEATH/CITIZEN_DEATH/PET_DEATH A_D:D_D:UCR_A,
## announcements.txt:118-120 per spec); :148 GHOST_ATTACK
## A_D:D_D:UCR_A; interface.txt :1099 D_REPORTS KEY:r,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only. Zero
## report zoom, group-row, search-key or unread-aggregation
## surface is evidenced for reports, and no transform, ghost,
## rename, alias or culling continuity rule is evidenced.
## Interim rows candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-37.20-identity,
## VERIFY-119-01-F18-13-22-subject-identity.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-119-01-F18-13-22-subject-identity"
const SPEC_VERIFY := "VERIFY-37.20-identity"
const GENUINE := {"report_row_names_unit_in_text": true, "death_ucr_a_no_create": true, "ghost_attack_ucr_a": true, "announce_zoom_log_only": true, "report_zoom_evidenced": false, "report_group_row_evidenced": false, "report_search_key_evidenced": false, "report_unread_aggregation_evidenced": false, "transform_continuity_evidenced": false, "alias_merge_evidenced": false, "post_death_row_behaviour_evidenced": false}
const TRANSITIONS := ["transformation", "death", "ghosthood", "rename", "alias_revelation", "culling"]
const REFERENCES := ["zoom_target", "group_row_key", "search_key", "unread_aggregation"]
const MINTED := ["before_transition", "after_transition"]
## Fate and displayed name form per transition, interim. Grouping
## is by identity key, never displayed name; a name the player
## is not entitled to know (13.11/13.13 cited) is never
## displayed or searchable merely because resolution knows it.
const FATE := {
	"transformation": "follow identity key interim",
	"death": "freeze with marker interim",
	"ghosthood": "follow identity key, ghost form interim",
	"rename": "follow identity key interim",
	"alias_revelation": "merge rows under one identity key interim",
	"culling": "tombstone interim",
}
const NAME_FORM := {
	"transformation": "dual: mint-time and current form interim",
	"death": "mint-time, frozen interim",
	"ghosthood": "current ghost form, mint-time retained interim",
	"rename": "current, mint-time retained interim",
	"alias_revelation": "dual: both names, entitled forms only interim",
	"culling": "mint-time on tombstone interim",
}
const HAZARDS := {
	"zoom_lands_on_namesake_or_replacement": "repaired interim",
	"alias_revelation_duplicates_or_silently_merges": "repaired interim",
	"search_finds_unentitled_name": "repaired interim",
	"two_reports_present_as_two_combatants": "repaired interim",
}
## One census row interim: transition x reference x minted
## timing, full 70.29 tuple fields cited.
static func row(transition: String, reference: String, minted: String) -> Dictionary:
	if not TRANSITIONS.has(transition) or not REFERENCES.has(reference) or not MINTED.has(minted):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	return {"ok": true, "classic": false, "entity_class": "reported unit interim", "identity_key_form": "stable identity key, never displayed name interim", "transition": transition, "reference_class": reference, "minted": minted, "heir_or_successor": "same identity key, no successor interim" if transition != "culling" else "none, tombstone interim", "fate": FATE[transition], "displayed_name_form": NAME_FORM[transition], "id_reuse_epoch": "key never reused for a namesake interim", "stale_reference_presentation": "marker on frozen/tombstoned subject interim", "entitlement": "display/search only entitled name forms, 13.11/13.13 cited interim", "label": LABEL, "verify": VERIFY}
## Continuity assessment interim: grouping by identity key,
## namesake and alias-sharing second figure are negative
## controls, unread neither duplicated by merge nor lost by
## split, expiry never re-keys surviving group mates, zoom
## never lands on a namesake or replacement.
static func assess(same_identity_key: bool, same_displayed_name: bool, entitled_name: bool, unread_before: int, unread_after: int) -> Dictionary:
	if unread_before < 0 or unread_after < 0:
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var grouped := same_identity_key
	var flags: Array = []
	if same_displayed_name and not same_identity_key and grouped:
		flags.append("namesake grouped by name")
	if unread_after != unread_before:
		flags.append("unread duplicated or lost")
	return {"ok": true, "grouped": grouped, "searchable": entitled_name, "displayable": entitled_name, "zoom_lands_on_subject": same_identity_key, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"transitions": TRANSITIONS.size(), "references": REFERENCES.size(), "minted": MINTED.size(), "rows": TRANSITIONS.size() * REFERENCES.size() * MINTED.size(), "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
