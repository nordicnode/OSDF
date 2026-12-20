class_name AnnouncementEntitlement
extends RefCounted
## Prompt 12.31 — Who may hear it: announcement entitlement by
## witness and discovery. SOLE OWNER of per-family entitlement
## rows (fires on event/witness/discovery/never), missing-to-
## found-dead sequence, stale-hearing date/naming forms, and
## whole-response gating (line+BOX+pause+recenter together).
## Genuine pins announcements.txt: FEATURE_DISCOVERY:13,
## STRUCK_DEEP_METAL:14 BOX:P:R; STRUCK_MINERAL:15,
## STRUCK_ECONOMIC_MINERAL:16 display; AMBUSH_THIEF:67 P:R;
## BIRTH_CITIZEN:95 P:R, BIRTH_ANIMAL:96, BIRTH_WILD_ANIMAL:97
## display; STRANGE_MOOD:98 P:R; MADE_ARTIFACT:99,
## NAMED_ARTIFACT:100 BOX:P:R; CITIZEN_DEATH:119, PET_DEATH:120
## UCR_A no pause; CREATURE_STEALS_OBJECT:154, BODY_
## TRANSFORMATION:156 display; CITIZEN_MISSING:160,
## PET_MISSING:161 UCR_A; GUEST_ARRIVAL:308 display;
## CRIME_WITNESS_*:339-342 BOX:P:R. No label for found-dead,
## mood failure, livestock death, visitor departure, possession,
## insanity, siege. Which lines fire unwitnessed is unevidenced
## in shipped files: every fires-row below is interim. 12.2/12.3
## catalogue+tokens, 12.24 discovery predicate, 12.17 schema,
## 63.14 canonical table, 11.5/11.6 alert/flood, 13.11 combat
## reports, 28.14 gamelog, 6.14 fixture cited never restated.
## PARTIAL under VRF-12.31-announcement-entitlement.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VRF-12.31-announcement-entitlement"
const GENUINE := {
	"citizen_death_pause": false, "citizen_death_box": false,
	"birth_citizen_pause": true, "made_artifact_box": true,
	"crime_witness_box": true, "feature_discovery_box": true,
	"found_dead_label": false, "siege_label": false,
	"possession_label": false, "insanity_label": false,
	"entitlement_evidenced": false, "alert_letter_evidenced": false,
}
# family: [fires, witness_def, naming, genuine_tokens]
# fires: event_omniscient | witness | discovery |
#        missing_threshold | never_no_label | banner_not_announcement
const ROWS := {
	"CITIZEN_DEATH": ["discovery", "citizen_or_pet_sight_12_24_cited_victim_never_counts", "known_name_else_unknown_citizen", "A_D:D_D:UCR_A"],
	"CITIZEN_MISSING": ["missing_threshold", "absence_noticed_no_witness_needed", "known_name_last_seen_date", "A_D:D_D:UCR_A"],
	"PET_MISSING": ["missing_threshold", "absence_noticed_owner_or_citizen", "pet_name_owner_named", "A_D:D_D:UCR_A"],
	"BIRTH_CITIZEN": ["event_omniscient", "mother_known_ruled_omniscience", "parents_named", "A_D:D_D:P:R"],
	"BIRTH_ANIMAL": ["event_omniscient", "tame_animal_known_ruled_omniscience", "species_named", "A_D:D_D"],
	"BIRTH_WILD_ANIMAL": ["discovery", "citizen_sight_12_24_cited", "species_named", "A_D:D_D"],
	"STRANGE_MOOD": ["event_omniscient", "citizen_known_ruled_omniscience", "known_name", "A_D:D_D:P:R"],
	"CREATURE_STEALS_OBJECT": ["discovery", "citizen_sight_or_item_found_missing", "alias_if_unknown_identity", "A_D:D_D"],
	"AMBUSH_THIEF": ["discovery", "revealed_to_citizen_12_24_cited", "species_or_alias", "A_D:D_D:P:R"],
	"CRIME_WITNESS_HANDOFF": ["witness", "citizen_witness_perpetrator_never_counts", "alias_until_revealed", "A_D:D_D:BOX:P:R"],
	"CRIME_WITNESS_STOLEN": ["witness", "citizen_witness_perpetrator_never_counts", "alias_until_revealed", "A_D:D_D:BOX:P:R"],
	"CRIME_WITNESS_ITEM_MOVED": ["witness", "citizen_witness_perpetrator_never_counts", "alias_until_revealed", "A_D:D_D:BOX:P:R"],
	"CRIME_WITNESS_ITEM_MISSING": ["witness", "citizen_witness_perpetrator_never_counts", "alias_until_revealed", "A_D:D_D:BOX:P:R"],
	"PET_DEATH": ["discovery", "citizen_or_owner_sight", "pet_name_owner_named", "A_D:D_D:UCR_A"],
	"GUEST_ARRIVAL": ["event_omniscient", "arrival_known_ruled_omniscience", "claimed_name_alias_kept", "A_D:D_D"],
	"FEATURE_DISCOVERY": ["discovery", "miner_or_breach_discoverer", "feature_named_on_discovery", "A_D:D_D:BOX:P:R"],
	"STRUCK_MINERAL": ["discovery", "miner_who_struck_it", "mineral_named", "A_D:D_D"],
	"STRUCK_ECONOMIC_MINERAL": ["discovery", "miner_who_struck_it", "mineral_named", "A_D:D_D"],
	"STRUCK_DEEP_METAL": ["discovery", "miner_who_struck_it", "metal_named", "A_D:D_D:BOX:P:R"],
	"MADE_ARTIFACT": ["event_omniscient", "maker_known_ruled_omniscience", "artifact_and_maker_named", "A_D:D_D:BOX:P:R"],
	"NAMED_ARTIFACT": ["event_omniscient", "namer_known_ruled_omniscience", "artifact_named", "A_D:D_D:BOX:P:R"],
	"BODY_TRANSFORMATION": ["witness", "citizen_sight_victim_counts_if_citizen", "known_name_or_alias", "A_D:D_D"],
	"FOUND_DEAD": ["never_no_label", "corpse_discoverer", "reuses_CITIZEN_DEATH_VERIFY", "none"],
	"MOOD_FAILURE": ["never_no_label", "nobody", "reuses_named_label_VERIFY_12_26_cited", "none"],
	"LIVESTOCK_DEATH": ["never_no_label", "nobody", "reuses_PET_DEATH_VERIFY", "none"],
	"VISITOR_DEPARTURE": ["never_no_label", "nobody", "none", "none"],
	"POSSESSION": ["never_no_label", "nobody", "none", "none"],
	"INSANITY": ["never_no_label", "nobody", "none", "none"],
	"SIEGE": ["banner_not_announcement", "banner_surface_12_24_cited", "civ_named_on_banner", "none"],
}
static func row(family: String) -> Dictionary:
	if family not in ROWS:
		return {"ok": false, "reason": "unknown label family"}
	var r: Array = ROWS[family]
	return {"ok": true, "family": family, "fires": r[0],
		"witness": r[1], "naming": r[2], "tokens": r[3],
		"global_rule": false, "label": LABEL, "verify": VERIFY}
static func entitled(family: String, witnessed: bool,
		discovered: bool, threshold_reached: bool) -> Dictionary:
	# Entitlement gates the WHOLE response: an unentitled line
	# must not BOX, pause or recentre on the hidden event.
	var r := row(family)
	if not r["ok"]:
		return r
	var fire := false
	match r["fires"]:
		"event_omniscient":
			fire = true
		"witness":
			fire = witnessed
		"discovery":
			fire = witnessed or discovered
		"missing_threshold":
			fire = threshold_reached
		_:
			fire = false
	var toks: String = r["tokens"]
	return {"ok": true, "family": family, "fires": r["fires"],
		"entitled": fire,
		"line": fire and toks != "none",
		"box": fire and toks.contains("BOX"),
		"pause": fire and (toks.contains(":P") or toks.contains("BOX")),
		"recenter": fire and toks.contains(":R"),
		"banner": r["fires"] == "banner_not_announcement",
		"alert_letter": "verify_row_only_unevidenced",
		"label": LABEL, "verify": VERIFY}
static func missing_sequence(witnessed_death: bool,
		threshold_reached: bool, corpse_found: bool) -> Dictionary:
	# Sealed death: silence, then CITIZEN_MISSING at threshold,
	# then CITIZEN_DEATH on corpse discovery, dated as known:
	# missing line carries last-seen date, death line discovery
	# date with as-of grade, never backdated as current fact.
	var lines: Array = []
	if witnessed_death:
		lines.append("CITIZEN_DEATH_at_event")
	else:
		if threshold_reached:
			lines.append("CITIZEN_MISSING_at_threshold_last_seen_date")
		if corpse_found:
			lines.append("CITIZEN_DEATH_at_discovery_as_of_date")
	return {"ok": true, "lines": lines,
		"death_before_discovery": witnessed_death,
		"backdated": false, "label": LABEL, "verify": VERIFY}
static func stale_hearing(case_name: String) -> Dictionary:
	match case_name:
		"death_found_season_later":
			return {"ok": true, "case": case_name,
				"date_form": "discovery_date_as_of_grade_stale",
				"naming": "known_name", "label": LABEL, "verify": VERIFY}
		"theft_under_alias":
			return {"ok": true, "case": case_name,
				"date_form": "discovery_date",
				"naming": "alias_until_revealed_68_11_cited",
				"label": LABEL, "verify": VERIFY}
		"visitor_witness_leaves":
			return {"ok": true, "case": case_name,
				"date_form": "never_reported_no_line",
				"naming": "none", "label": LABEL, "verify": VERIFY}
		"sealed_breach_late":
			return {"ok": true, "case": case_name,
				"date_form": "breach_discovery_date_as_of_grade_stale",
				"naming": "known_name", "label": LABEL, "verify": VERIFY}
		"no_witness_no_evidence":
			return {"ok": true, "case": case_name,
				"date_form": "never_heard_legends_filter_63_14_cited",
				"naming": "none", "label": LABEL, "verify": VERIFY}
	return {"ok": false, "reason": "unknown stale case"}
static func census() -> Array:
	var out: Array = []
	for family in ROWS:
		out.append(row(family))
	for c in ["death_found_season_later", "theft_under_alias",
			"visitor_witness_leaves", "sealed_breach_late",
			"no_witness_no_evidence"]:
		var s := stale_hearing(c)
		s["family"] = "stale:" + c
		out.append(s)
	return out
