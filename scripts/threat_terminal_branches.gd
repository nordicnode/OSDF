class_name ThreatTerminalBranches
extends RefCounted
## Prompt 12.62 - Threat terminal
## branches: flight, surrender,
## capture, annihilation, return and
## residue. SOLE OWNER of lifecycle
## layer host 12.24 leaves unruled;
## host cited, restated none.
## Neighbours 12.2, 21.25 cited,
## never re-ruled. Template 70.36
## cited, never redefined. Registers
## 140.21/444.18 by label only.
## Genuine evidence first:
## interface.txt:1354
## CIV_MISSION_FREE_CAPTIVES and
## :1376 CIV_MISSION_DEMAND_SURRENDER
## are the only surrender/captive
## binds, both CIV_MISSION mission
## orders, no on-map threat surrender,
## capture or settlement surface;
## announcements.txt 339 tokens, no
## siege, surrender, captured, fled
## or departed class, siege is a
## banner/header state (capture 11
## SIEGE word cited by spec);
## :64-78 AMBUSH family A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :145/
## :146 NIGHT_ATTACK_STARTS/ENDS BOX
## only, :159 UNDEAD_ATTACK BOX:P:R.
## Absorbing partition, residue,
## interrupted-departure fate, return
## eligibility and predicate clearing
## moment unevidenced; claims,
## grudges and any siege predicate
## are unpinned internal state, not
## evidenced classic objects.
## PARTIAL VERIFY-41.18-12-62-lifecycle.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-41.18-12-62-lifecycle"
const GENUINE := {
	"civ_mission_free_captives_bind": true,
	"civ_mission_demand_surrender_bind": true,
	"surrender_captives_civ_mission_only": true,
	"token_count_339": true,
	"no_siege_announcement_class": true,
	"no_surrender_announcement_class": true,
	"no_captured_announcement_class": true,
	"no_fled_departed_announcement_class": true,
	"siege_banner_header_state": true,
	"ambush_family_token": true,
	"megabeast_arrival_box_token": true,
	"night_attack_box_only": true,
	"undead_attack_box_token": true,
	"on_map_surrender_evidenced": false,
	"on_map_capture_settlement_evidenced": false,
	"absorbing_partition_evidenced": false,
	"residue_ledger_evidenced": false,
	"interrupted_departure_evidenced": false,
	"return_eligibility_evidenced": false,
	"predicate_clearing_moment_evidenced": false,
	"claims_grudges_classic_objects_evidenced": false,
}
const CLASSES := ["siege_force",
	"ambush_party", "megabeast"]
const BRANCHES := ["flight", "surrender",
	"capture", "annihilation",
	"settlement", "return"]
const IMPOSSIBLE := ["surrender", "capture",
	"settlement"]
const PARTITION := {
	"flight": "return-eligible interim: departure is not absorbing, force may re-enter only through rowed arrival guard, never resuming old branch interim",
	"surrender": "no-evidence/impossible interim: no on-map surrender branch, no successor state, surrender evidenced only as CIV_MISSION_DEMAND_SURRENDER bind interim",
	"capture": "no-evidence/impossible interim: no on-map capture branch for a threat force, captives evidenced only as CIV_MISSION_FREE_CAPTIVES bind interim",
	"annihilation": "absorbing interim: no reversal route stated in words, annihilated force never returns, return eligibility forbidden interim",
	"settlement": "no-evidence/impossible interim: no on-map settlement branch, no successor state interim",
	"return": "re-entry interim: returning threat enters through rowed arrival guard as a new arrival, old branch, predicate and residue never resumed interim",
}
const RESIDUE := {
	"flight": "corpses and dropped gear already on map remain interim; no prisoners created interim; announcements none evidenced, no fled line invented interim; SIEGE header clears when last siege member exits interim; claims grudges predicate unpinned internal state, predicate does not persist on departed force interim",
	"surrender": "impossible interim: no surrender residue, no prisoners, gear, claims or announcement created interim",
	"capture": "impossible interim: no capture residue, no prisoners created by this branch interim",
	"annihilation": "corpses and dropped gear of every member remain on map interim; no prisoners interim; announcements only evidenced death/combat classes, no annihilation line invented interim; SIEGE header clears at last member death interim; claims grudges predicate unpinned internal state, predicate cleared interim",
	"settlement": "impossible interim: no settlement residue interim",
	"return": "prior corpses gear residue unchanged interim; returning members bring only their own gear interim; arrival announcements only evidenced classes interim; SIEGE header set anew by new arrival interim; no old predicate resumed interim",
}
const INTERRUPTIONS := {
	"leader_killed_mid_flight": "successor flight_continues_without_leader interim: remaining members keep departing, leader corpse and gear residue on map, never back in pre-departure threat whole, never two branches at once interim",
	"surrender_interrupted": "impossible interim: no surrender branch to interrupt, no part-done surrender state stranded interim",
	"capture_broken_off": "impossible interim: no capture branch to break off, no part-done capture state stranded interim",
	"departure_blocked": "successor flight_suspended_on_map interim: members remain on map in flight intent, SIEGE header persists while siege members remain, resumes departure when guard clears, residue unchanged interim",
	"return_interrupted": "successor return_aborted_off_map interim: no partial arrival, no member materialised twice, residue unchanged interim",
}
const HAZARDS := {
	"departed_holds_siege_predicate": "repaired interim: predicate and SIEGE header clear at last member exit or death, departed force holds neither; faithful candidate classic departed force holding predicate VERIFY-flagged",
	"surrender_capture_residue_vanishes": "repaired interim: surrender and capture are impossible branches creating no residue to vanish, printed not silent; faithful candidate classic surrender/capture residue VERIFY-flagged",
	"annihilated_force_returns": "repaired interim: annihilation is absorbing, no reversal route, return forbidden; faithful candidate classic annihilated force returning VERIFY-flagged",
}

static func row(cls: String, branch: String) -> Dictionary:
	if not CLASSES.has(cls) or not BRANCHES.has(branch):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var impossible := IMPOSSIBLE.has(branch)
	return {"ok": true, "key": cls + "__" + branch,
		"threat_class": cls, "branch": branch,
		"impossible": impossible,
		"entity_state_census": cls + " threat entity and " + branch + " terminal branch interim; host 12.24 cited restated none interim",
		"entry_guard": _guard(branch),
		"exit_guard": _exit_guard(branch),
		"partition": PARTITION[branch],
		"interrupted_fate": "interrupted departure lands in named successor per interruption table interim, never pre-departure whole, never two branches interim",
		"residue_ledger": RESIDUE[branch],
		"save_load_fate": "branch predicate and residue states preserved distinctly interim; reload never clears siege, releases prisoners or resurrects annihilated force interim",
		"surface": _surface(cls, branch),
		"template": "70.36 cited, never redefined interim; host 12.24 cited; 12.2/21.25 neighbours; registers 140.21/444.18 by label",
		"label": LABEL, "verify": VERIFY}

static func _guard(branch: String) -> String:
	match branch:
		"flight":
			return "entry guard interim: surviving members reach map edge departing, branch entered per member, force branch complete at last exit interim"
		"annihilation":
			return "entry guard interim: every member dead on map, no survivor off map interim"
		"return":
			return "entry guard interim: rowed arrival guard only, new arrival never resumed branch interim"
		_:
			return "no entry guard interim: branch impossible, no transition enters it interim"

static func _exit_guard(branch: String) -> String:
	match branch:
		"flight":
			return "exit guard interim: return through arrival guard only interim"
		"annihilation":
			return "no reversal route stated in words interim: absorbing, return forbidden interim"
		"return":
			return "exit guard interim: new arrival then ordinary threat branches interim"
		_:
			return "no exit guard interim: impossible branch has no successor interim"

static func _surface(cls: String, branch: String) -> String:
	if IMPOSSIBLE.has(branch):
		return "no surface interim: " + branch + " branch absent for " + cls + ", interim never presented as classic interim"
	return "surface interim: " + cls + " reached " + branch + ", predicate and residue per row, return eligibility per partition interim"

static func census() -> Dictionary:
	return {"rows": CLASSES.size() * BRANCHES.size(),
		"impossible": CLASSES.size() * IMPOSSIBLE.size(),
		"interruptions": INTERRUPTIONS.size(),
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func observe(cls: String, branch: String) -> Dictionary:
	var r := row(cls, branch)
	if not r["ok"]:
		return r
	return {"ok": true, "threat_class": cls,
		"branch": branch,
		"impossible": r["impossible"],
		"absorbing": branch == "annihilation",
		"return_eligible": branch == "flight",
		"predicate_holds": false,
		"residue_created": branch == "flight" \
			or branch == "annihilation" \
			or branch == "return",
		"label": LABEL, "verify": VERIFY}

static func interrupt(name: String) -> Dictionary:
	if not INTERRUPTIONS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "interruption": name,
		"successor": INTERRUPTIONS[name],
		"impossible": name == "surrender_interrupted" \
			or name == "capture_broken_off",
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
