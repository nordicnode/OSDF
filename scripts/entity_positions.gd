extends RefCounted
## Entity positions/assignments owner (nobles & administrators).
##
## Genuine 0.47.05 values measured live via DFHack staged scenarios
## (nobles-positions / bookkeeper-records / monarch-succession,
## 2026-12-21, base fort 7 citizens): the fortress group owns 13
## positions with 12 assignments (MILITIA_CAPTAIN number=-1 gets an
## assignment per squad, none at embark), next_position_id=23,
## next_assignment_id=12, exactly one filled assignment at embark
## (EXPEDITION_LEADER), 6 positions requiring rooms. The civ owns
## 9 positions; MONARCH precedence=1 mandate_max=5 with a filled
## assignment whose incumbent is an offsite historical figure.
## Precedence values cross-check R19 PRECEDENCE (discharge batch 26).
##
## PARTIAL, named: civ assignments beyond the monarch (genuine 29,
## 25 filled) are not modelled -- OSDF has no civ histfig store yet,
## so only the monarch assignment exists. responsibilities /
## assignments_by_type derivation is not simulated: the genuine base
## set {RECEIVE_DIPLOMATS, MEET_WORKERS, MILITARY_GOALS}=1 each is
## seeded as entity state and appointment did not add
## MANAGE_PRODUCTION in genuine staging either. Room-requirement
## satisfaction/unhappiness, mandate issue by office, succession
## choice and the nobles-screen fill/replace UI flow are not
## simulated yet; appointment, population gates, precedence,
## vacancy on death and persistence are live.

# id, code, name, precedence, number, mandate_max,
# required_bedroom, required_dining, required_office,
# required_tomb, requires_population
const GROUP_POSITIONS := [
	[4, "MILITIA_COMMANDER", "militia commander", 120, 1, 0, 0, 0, 0, 0, 0],
	[5, "MILITIA_CAPTAIN", "militia captain", 200, -1, 0, 0, 0, 0, 0, 0],
	[6, "SHERIFF", "sheriff", 130, 1, 0, 100, 100, 100, 0, 0],
	[7, "CAPTAIN_OF_THE_GUARD", "captain of the guard", 105, 1, 0, 250, 250, 250, 0, 50],
	[8, "EXPEDITION_LEADER", "expedition leader", 110, 1, 0, 0, 0, 0, 0, 0],
	[9, "MAYOR", "mayor", 60, 1, 1, 500, 500, 500, 0, 50],
	[10, "MANAGER", "manager", 160, 1, 0, 0, 0, 1, 0, 0],
	[11, "CHIEF_MEDICAL_DWARF", "chief medical dwarf", 165, 1, 0, 0, 0, 0, 0, 0],
	[12, "BROKER", "broker", 170, 1, 0, 0, 0, 0, 0, 0],
	[13, "BOOKKEEPER", "bookkeeper", 180, 1, 0, 0, 0, 1, 0, 0],
	[19, "CHAMPION", "champion", 65, 1, 0, 0, 0, 0, 0, 0],
	[20, "HAMMERER", "hammerer", 150, 1, 0, 0, 0, 0, 0, 0],
	[21, "DUNGEON_MASTER", "dungeon master", 108, 1, 0, 250, 250, 250, 0, 50],
]

# id, code, name, precedence, mandate_max, land_holder
# (number/room requirements for civ positions were not probed;
# not invented here.)
const CIV_POSITIONS := [
	[0, "MONARCH", "king", 1, 5, 0],
	[1, "GENERAL", "general", 50, 0, 0],
	[2, "LIEUTENANT", "lieutenant", 100, 0, 0],
	[3, "CAPTAIN", "captain", 190, 0, 0],
	[14, "OUTPOST_LIAISON", "outpost liaison", 80, 0, 0],
	[15, "DIPLOMAT", "diplomat", 70, 0, 0],
	[16, "DUKE", "duke", 20, 3, 3],
	[17, "COUNT", "count", 30, 2, 2],
	[18, "BARON", "baron", 40, 1, 1],
]

# Genuine group assignment order: assignment id -> position_id.
const GROUP_ASSIGNMENT_POSITION_IDS := [21, 20, 19, 13, 12, 11, 10, 9, 8, 7, 6, 4]

const GROUP_NEXT_POSITION_ID := 23
const GROUP_NEXT_ASSIGNMENT_ID := 12

# Bookkeeper records precision tiers are owned by Prompt 19.7
# (stocks_categories LEVELS 1..5 Lowest..Highest); cited here.
# Desired/current start at the lowest tier. The rate at which a
# bookkeeper raises current precision toward desired, and its
# deterioration as stock changes, are interim behind VERIFY:
# genuine staging located no precision field and generated no
# UpdateStockpileRecords job (job_type 198, skill 77
# RECORD_KEEPING) without an office.
const RECORD_KEEPING_SKILL_ID := 77
const UPDATE_STOCKPILE_RECORDS_JOB_TYPE := 198
const PRECISION_MIN := 1
const PRECISION_MAX := 5
const PRECISION_TICKS_PER_LEVEL := 600


static func _group_position_record(row: Array) -> Dictionary:
	return {
		"id": int(row[0]), "code": str(row[1]), "name": str(row[2]),
		"precedence": int(row[3]), "number": int(row[4]),
		"mandate_max": int(row[5]),
		"required_bedroom": int(row[6]), "required_dining": int(row[7]),
		"required_office": int(row[8]), "required_tomb": int(row[9]),
		"requires_population": int(row[10]),
	}


static func _civ_position_record(row: Array) -> Dictionary:
	return {
		"id": int(row[0]), "code": str(row[1]), "name": str(row[2]),
		"precedence": int(row[3]), "mandate_max": int(row[4]),
		"land_holder": int(row[5]),
		"required_bedroom": 0, "required_dining": 0,
		"required_office": 0, "required_tomb": 0,
		"requires_population": 0,
	}


## Fresh embark state. leader_creature_id fills EXPEDITION_LEADER
## (the one filled group assignment genuine embark shows);
## monarch_name is the offsite civ incumbent (no local unit).
static func make_state(leader_creature_id: int, monarch_name: String) -> Dictionary:
	var group_positions: Array = []
	for row in GROUP_POSITIONS:
		group_positions.append(_group_position_record(row))
	var assignments: Array = []
	for i in GROUP_ASSIGNMENT_POSITION_IDS.size():
		var pid: int = int(GROUP_ASSIGNMENT_POSITION_IDS[i])
		var filled: bool = pid == 8 and leader_creature_id > 0
		assignments.append({
			"id": i, "position_id": pid,
			"creature_id": leader_creature_id if filled else -1,
			"histfig_name": "",
			"squad_id": -1,
		})
	var civ_positions: Array = []
	for row in CIV_POSITIONS:
		civ_positions.append(_civ_position_record(row))
	return {
		"group": {
			"positions": group_positions,
			"assignments": assignments,
			"next_position_id": GROUP_NEXT_POSITION_ID,
			"next_assignment_id": GROUP_NEXT_ASSIGNMENT_ID,
			"assignments_by_type": {
				"RECEIVE_DIPLOMATS": 1, "MEET_WORKERS": 1,
				"MILITARY_GOALS": 1,
			},
		},
		"civ": {
			"positions": civ_positions,
			"assignments": [{
				"id": 0, "position_id": 0, "creature_id": -1,
				"histfig_name": monarch_name, "squad_id": -1,
			}],
			"next_position_id": 22,
			"next_assignment_id": 1,
			"assignments_by_type": {},
		},
		"bookkeeper": {
			"desired_precision": PRECISION_MIN,
			"current_precision": PRECISION_MIN,
			"precision_work_ticks": 0,
		},
	}


static func scope_state(state: Dictionary, scope: String) -> Dictionary:
	var s: Variant = state.get(scope, {})
	return s if s is Dictionary else {}


static func position_by_code(state: Dictionary, scope: String, code: String) -> Dictionary:
	for p in scope_state(state, scope).get("positions", []):
		if str(p.get("code", "")) == code:
			return p
	return {}


static func position_by_id(state: Dictionary, scope: String, pid: int) -> Dictionary:
	for p in scope_state(state, scope).get("positions", []):
		if int(p.get("id", -1)) == pid:
			return p
	return {}


static func assignment_for_code(state: Dictionary, scope: String, code: String) -> Dictionary:
	var pos := position_by_code(state, scope, code)
	if pos.is_empty():
		return {}
	for a in scope_state(state, scope).get("assignments", []):
		if int(a.get("position_id", -1)) == int(pos["id"]):
			return a
	return {}


static func filled_count(state: Dictionary, scope: String) -> int:
	var n := 0
	for a in scope_state(state, scope).get("assignments", []):
		if int(a.get("creature_id", -1)) >= 0 or str(a.get("histfig_name", "")) != "":
			n += 1
	return n


static func positions_requiring_rooms(state: Dictionary, scope: String) -> int:
	var n := 0
	for p in scope_state(state, scope).get("positions", []):
		if int(p.get("required_bedroom", 0)) > 0 \
				or int(p.get("required_dining", 0)) > 0 \
				or int(p.get("required_office", 0)) > 0 \
				or int(p.get("required_tomb", 0)) > 0:
			n += 1
	return n


## Positions sorted by precedence (lowest number = highest rank),
## the nobles-screen / succession ordering.
static func positions_by_precedence(state: Dictionary, scope: String) -> Array:
	var out: Array = []
	for p in scope_state(state, scope).get("positions", []):
		out.append(p)
	out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return int(a.get("precedence", 9999)) < int(b.get("precedence", 9999)))
	return out


## Appoint a local creature to a group position. Enforces the
## genuine requires_population gate (mayor/captain of the guard/
## dungeon master need pop 50). Replacing an incumbent returns
## the displaced creature id. One creature may hold several
## positions, as in genuine DF.
static func appoint(state: Dictionary, code: String, creature_id: int,
		population: int, force: bool = false) -> Dictionary:
	var pos := position_by_code(state, "group", code)
	if pos.is_empty():
		return {"ok": false, "reason": "unknown_position"}
	if creature_id <= 0:
		return {"ok": false, "reason": "unknown_creature"}
	var need: int = int(pos.get("requires_population", 0))
	if need > 0 and population < need and not force:
		return {"ok": false, "reason": "requires_population",
			"requires_population": need, "population": population}
	var asg := assignment_for_code(state, "group", code)
	if asg.is_empty():
		# number=-1 positions (militia captain) gain an assignment
		# on demand, mirroring per-squad assignment creation.
		if int(pos.get("number", 1)) != -1:
			return {"ok": false, "reason": "no_assignment"}
		var grp := scope_state(state, "group")
		asg = {"id": int(grp.get("next_assignment_id", 0)),
			"position_id": int(pos["id"]), "creature_id": -1,
			"histfig_name": "", "squad_id": -1}
		grp["next_assignment_id"] = int(grp.get("next_assignment_id", 0)) + 1
		(grp["assignments"] as Array).append(asg)
	var displaced: int = int(asg.get("creature_id", -1))
	asg["creature_id"] = creature_id
	asg["histfig_name"] = ""
	return {"ok": true, "assignment_id": int(asg["id"]),
		"position_id": int(pos["id"]), "code": code,
		"displaced_creature_id": displaced if displaced != creature_id else -1}


static func vacate(state: Dictionary, code: String) -> Dictionary:
	var asg := assignment_for_code(state, "group", code)
	if asg.is_empty():
		return {"ok": false, "reason": "no_assignment"}
	var prev: int = int(asg.get("creature_id", -1))
	asg["creature_id"] = -1
	asg["histfig_name"] = ""
	return {"ok": true, "code": code, "displaced_creature_id": prev}


## Vacate every group assignment held by a creature (death /
## departure). Returns the vacated codes.
static func vacate_creature(state: Dictionary, creature_id: int) -> Array:
	var codes: Array = []
	for a in scope_state(state, "group").get("assignments", []):
		if int(a.get("creature_id", -1)) == creature_id and creature_id > 0:
			var pos := position_by_id(state, "group", int(a.get("position_id", -1)))
			a["creature_id"] = -1
			a["histfig_name"] = ""
			if not pos.is_empty():
				codes.append(str(pos.get("code", "")))
	return codes


static func codes_held_by(state: Dictionary, creature_id: int) -> Array:
	var codes: Array = []
	if creature_id <= 0:
		return codes
	for a in scope_state(state, "group").get("assignments", []):
		if int(a.get("creature_id", -1)) == creature_id:
			var pos := position_by_id(state, "group", int(a.get("position_id", -1)))
			if not pos.is_empty():
				codes.append(str(pos.get("code", "")))
	return codes


## Highest-ranking (lowest precedence) position a creature holds,
## or {} when it holds none. Drives noble title display.
static func highest_position_held(state: Dictionary, creature_id: int) -> Dictionary:
	var best: Dictionary = {}
	for code in codes_held_by(state, creature_id):
		var pos := position_by_code(state, "group", str(code))
		if best.is_empty() or int(pos.get("precedence", 9999)) < int(best.get("precedence", 9999)):
			best = pos
	return best


## Concurrent mandate cap from the highest office held
## (mayor/baron 1, count 2, duke 3, monarch 5, others 0).
static func mandate_cap(state: Dictionary, creature_id: int) -> int:
	var cap := 0
	for code in codes_held_by(state, creature_id):
		var pos := position_by_code(state, "group", str(code))
		cap = maxi(cap, int(pos.get("mandate_max", 0)))
	return cap
