extends RefCounted
## Prompt 19.50 sole owner: livestock lifecycle state
## machine. Host 19.26 cited, restated none; neighbours
## 19.25/19.39/19.42/19.49 cited, not re-audited.
## Template owner 70.36 cited, never redefined;
## registers 140.21/444.18 by label only.
## Exact evidence: genuine interface.txt pins animal
## order keys (19.39 PET_BUTCHER/PET_GELD/training);
## ref46 animals surface shows per-animal rows and
## owner labels with no lifecycle, part-done or residue
## marker, so none is invented. No staged genuine
## scene pins guards, reversibility, interruption fate
## or residue, so every rule below is interim /
## project-chosen / non-classic, PARTIAL naming
## VERIFY-41.01-19-50-lifecycle.
const TEMPLATE_OWNER := "70.36"
const VERIFY_ID := "VERIFY-41.01-19-50-lifecycle"
const STATES: Array[String] = [
	"unborn_or_arriving", "juvenile", "adult",
	"trained", "gelded", "pet", "caged", "pastured",
	"marked", "slaughtered", "dead", "butchered",
	"decayed"]
# transition -> [from_states, successor, reversibility]
const TRANSITIONS := {
	"birth": [["unborn_or_arriving"], "juvenile",
		"absorbing: no reversal route"],
	"arrival": [["unborn_or_arriving"], "adult",
		"absorbing: no reversal route"],
	"growth": [["juvenile"], "adult",
		"absorbing: no reversal route"],
	"train": [["juvenile", "adult", "trained",
		"gelded", "pet", "pastured"], "trained",
		"reversible only by training_decay guard"],
	"training_decay": [["trained"], "adult",
		"reversible only by train guard"],
	"geld": [["juvenile", "adult", "trained",
		"pastured", "caged"], "gelded",
		"absorbing: no reversal route, fertility " + \
		"never restored"],
	"adopt": [["juvenile", "adult", "trained",
		"gelded"], "pet",
		"absorbing: no reversal route"],
	"pasture": [["juvenile", "adult", "trained",
		"gelded", "pet"], "pastured",
		"reversible only by pasture_remove guard"],
	"pasture_remove": [["pastured"], "adult",
		"reversible only by pasture guard"],
	"cage": [["juvenile", "adult", "trained",
		"gelded", "pet", "pastured"], "caged",
		"reversible only by cage_release guard"],
	"cage_release": [["caged"], "adult",
		"reversible only by cage guard"],
	"mark": [["juvenile", "adult", "trained",
		"gelded", "pastured", "caged"], "marked",
		"reversible only by unmark guard; marking " + \
		"changes no lifecycle state until exit fires"],
	"unmark": [["marked"], "adult",
		"reversible only by mark guard"],
	"slaughter": [["juvenile", "adult", "trained",
		"gelded", "pastured", "caged", "marked"],
		"slaughtered",
		"absorbing: no reversal route"],
	"butcher": [["slaughtered", "dead"], "butchered",
		"absorbing: no reversal route"],
	"death": [["juvenile", "adult", "trained",
		"gelded", "pet", "caged", "pastured",
		"marked"], "dead",
		"absorbing: no reversal route"],
	"decay": [["dead", "butchered"], "decayed",
		"absorbing: no reversal route"],
}
const SESSIONS: Array[String] = [
	"slaughter", "geld", "train"]
const INTERRUPT_POINTS: Array[String] = [
	"before_commit", "mid_session", "after_commit"]
const INTERRUPT_FATES: Array[String] = [
	"resume", "cancel", "abandon"]
const HAZARDS: Array = [
	["terminal_state_reversing",
		"repaired interim: gelding, slaughter, death, " + \
		"butchery and decay print no reversal route; " + \
		"every reversal attempt is refused and " + \
		"fertility is never restored"],
	["reversible_state_treated_as_absorbing",
		"repaired interim: training decay, cage " + \
		"release, pasture removal and unmarking " + \
		"reverse only by their rowed guards and " + \
		"never silently, and are never frozen"],
	["residue_vanishing_or_duplicating",
		"repaired interim: corpse, parts, bones, " + \
		"offspring, pet grief, history, orders and " + \
		"claims persist, transfer or clear only at " + \
		"the ledger moment; butchery mints parts " + \
		"exactly once and deleting a corpse cannot " + \
		"clear its claims early"],
	["interrupted_exit_restoring_whole_animal",
		"repaired interim: a mid-session slaughter, " + \
		"gelding or training interruption leaves the " + \
		"printed part-done state, never the whole " + \
		"pre-transition animal and never the " + \
		"completed successor early"],
]

static func _row(state: String, transition: String) \
		-> Dictionary:
	var spec: Array = TRANSITIONS[transition]
	var from_states: Array = spec[0]
	var impossible := ""
	if state not in from_states:
		impossible = "impossible: " + transition + \
			" does not admit state " + state
	return {
		"subject_host": "19.26 cited, restated none",
		"animal_state": state,
		"transition": transition,
		"predecessor": state,
		"successor": str(spec[1]) if impossible == "" \
			else "none: impossible combination",
		"entry_guard": _entry_guard(transition),
		"exit_guard": _exit_guard(transition),
		"reversibility": str(spec[2]),
		"interrupted_fate": _interrupted(transition),
		"residue_ledger": _residue(transition),
		"pending_orders_claims": _orders(transition),
		"training_level_decay": _training(transition),
		"save_load_mode": "state, timers and residue " + \
			"preserved as-of saved moment; decay " + \
			"does not advance and no pending exit " + \
			"completes on load or mode transfer",
		"feedback_surface": "animals row shows " + \
			"state only; no lifecycle, part-done or " + \
			"residue marker is presented",
		"verify_id": VERIFY_ID,
		"interim_label": "interim/project-chosen/" + \
			"non-classic PARTIAL naming " + VERIFY_ID + \
			" and template owner " + TEMPLATE_OWNER,
		"impossible": impossible,
	}

static func _entry_guard(t: String) -> String:
	match t:
		"birth", "arrival":
			return "unborn_or_arriving only"
		"growth":
			return "juvenile with printed age timer " + \
				"reached; never early, never skipped"
		"train":
			return "living, not caged or marked; " + \
				"trainer session admitted"
		"training_decay":
			return "trained with printed decay timer " + \
				"reached without refresher session"
		"geld":
			return "living male, not pet (19.29 " + \
				"cited), not already gelded"
		"adopt":
			return "living, not marked; adoption " + \
				"availability admitted"
		"pasture", "cage":
			return "living and reachable; assignment " + \
				"admitted"
		"pasture_remove", "cage_release", "unmark":
			return "currently in the reversible state"
		"mark":
			return "living, not pet; marking changes " + \
				"no state until the exit fires"
		"slaughter":
			return "living, not pet (19.29 cited); " + \
				"marked or direct order admitted"
		"butcher":
			return "slaughtered or dead corpse " + \
				"present, not yet butchered"
		"death":
			return "living; cause admitted outside " + \
				"this owner"
		"decay":
			return "dead or butchered with printed " + \
				"decay timer reached"
	return "none stated in words"

static func _exit_guard(t: String) -> String:
	match t:
		"train":
			return "session completes; level rises " + \
				"once at completion commit"
		"training_decay":
			return "timer fires once per decay step; " + \
				"level falls once, floor zero"
		"geld", "slaughter":
			return "session completes; successor " + \
				"only at completion commit, never " + \
				"early"
		"butcher":
			return "butchery completes; parts minted " + \
				"exactly once at commit"
		"decay":
			return "timer fires; bones residue " + \
				"remains, claims clear at this moment"
	return "transition commit fires once"

static func _interrupted(t: String) -> String:
	if t in SESSIONS:
		return "before_commit leaves animal whole " + \
			"with no residue; mid_session leaves " + \
			"printed part-done state (see " + \
			"interruption census); after_commit is " + \
			"the successor and cannot be cancelled"
	return "no interrupted state stated in words: " + \
		"transition is atomic at commit"

static func _residue(t: String) -> String:
	match t:
		"birth":
			return "offspring record persists; " + \
				"mother orders unchanged, offspring " + \
				"inherits none (19.26 cited)"
		"slaughter", "death":
			return "corpse persists; pet grief and " + \
				"history persist if pet; claims " + \
				"persist until butchery or decay; " + \
				"list presence clears at death moment"
		"butcher":
			return "corpse transfers to parts exactly " + \
				"once; bones persist; claims clear " + \
				"at butchery commit"
		"decay":
			return "soft residue clears at decay " + \
				"moment; bones and history persist; " + \
				"claims clear at decay if still held"
		"geld":
			return "fertility clears at commit and " + \
				"never returns; no other residue"
		"adopt":
			return "owner record persists; slaughter " + \
				"and geld orders clear at adoption " + \
				"(19.26 cited)"
	return "no residue stated in words"

static func _orders(t: String) -> String:
	match t:
		"slaughter", "death":
			return "pending orders cancel at death " + \
				"moment; claims persist per ledger"
		"adopt":
			return "slaughter/geld orders cancel; " + \
				"train/assign orders proceed as pet " + \
				"orders (19.26 cited)"
		"growth", "train", "training_decay", "geld":
			return "pending orders proceed unchanged"
		"mark":
			return "mark itself is the pending exit; " + \
				"no other order changes"
		"butcher", "decay":
			return "no live orders; claims clear per " + \
				"ledger moment"
	return "pending orders and claims unchanged"

static func _training(t: String) -> String:
	match t:
		"train":
			return "level +1 at completion commit; " + \
				"decay timer reset"
		"training_decay":
			return "level -1 per decay step, floor " + \
				"zero; at zero state returns to adult"
		"slaughter", "death", "butcher", "decay":
			return "training level clears with the " + \
				"animal; history residue persists"
	return "training level and decay timer unchanged"

static func census() -> Array:
	var rows: Array = []
	for state in STATES:
		for t in TRANSITIONS.keys():
			rows.append(_row(state, str(t)))
	for session in SESSIONS:
		for point in INTERRUPT_POINTS:
			for fate in INTERRUPT_FATES:
				rows.append(_interrupt_row(session,
					point, fate))
	return rows

static func _interrupt_row(session: String,
		point: String, fate: String) -> Dictionary:
	var part_done := "none: animal whole, no residue"
	var successor := "pre-transition state"
	var impossible := ""
	if point == "mid_session":
		match session:
			"slaughter":
				part_done = "wounded_part_done: alive, " + \
					"injured, not whole, not " + \
					"slaughtered"
			"geld":
				part_done = "gelding_part_done: " + \
					"fertility lost, not yet gelded, " + \
					"not whole"
			"train":
				part_done = "training_part_done: " + \
					"partial progress retained, level " + \
					"unchanged, not yet trained"
		match fate:
			"resume":
				successor = "session successor at " + \
					"completion commit"
			"cancel":
				successor = "part-done state stands; " + \
					"never restored whole"
			"abandon":
				successor = "part-done state stands " + \
					"with injury/progress residue"
	elif point == "after_commit":
		part_done = "none: successor already reached"
		if fate != "resume":
			impossible = "impossible: committed " + \
				session + " cannot be cancelled or " \
				+ "abandoned"
		successor = "session successor"
	else:
		match fate:
			"resume":
				successor = "session proceeds"
			"cancel", "abandon":
				successor = "pre-transition state, " + \
					"whole, no residue"
	return {
		"subject_host": "19.26 cited, restated none",
		"animal_state": "interruption:" + session,
		"transition": session + "@" + point + ":" + fate,
		"predecessor": "session in progress",
		"successor": successor,
		"entry_guard": "session admitted per " + \
			session + " row",
		"exit_guard": "completion commit only",
		"reversibility": "part-done state never " + \
			"reverses to whole; successor absorbing " + \
			"per session row",
		"interrupted_fate": part_done,
		"residue_ledger": "injury, fertility loss " + \
			"or training progress persists per " + \
			"part-done state; no parts, corpse or " + \
			"level minted early",
		"pending_orders_claims": "session order " + \
			"persists through part-done state; " + \
			"other orders unchanged",
		"training_level_decay": "level unchanged " + \
			"until completion commit",
		"save_load_mode": "part-done state, timers " + \
			"and residue preserved as-of saved " + \
			"moment; nothing completes on load",
		"feedback_surface": "animals row shows " + \
			"state only; no part-done marker",
		"verify_id": VERIFY_ID,
		"interim_label": "interim/project-chosen/" + \
			"non-classic PARTIAL naming " + VERIFY_ID + \
			" and template owner " + TEMPLATE_OWNER,
		"impossible": impossible,
	}

static func new_animal(id: int, sex: String) -> Dictionary:
	return {"id": id, "sex": sex,
		"state": "unborn_or_arriving",
		"training_level": 0, "decay_timer": 0,
		"age_timer": 0, "fertile": true,
		"pet": false, "orders": [], "claims": [],
		"residue": [], "part_done": ""}

static func _refuse(a: Dictionary, reason: String) \
		-> Dictionary:
	return {"ok": false, "reason": reason, "animal": a}

static func apply(a_in: Dictionary, transition: String,
		ctx: Dictionary = {}) -> Dictionary:
	var a: Dictionary = a_in.duplicate(true)
	if transition not in TRANSITIONS:
		return _refuse(a, "unknown_transition")
	var state := str(a.get("state", ""))
	var spec: Array = TRANSITIONS[transition]
	if state not in spec[0]:
		return _refuse(a, "guard_refused:" + state + \
			"->" + transition)
	match transition:
		"growth":
			if not bool(ctx.get("age_ready", false)):
				return _refuse(a, "age_timer_not_reached")
		"training_decay":
			if not bool(ctx.get("decay_ready", false)):
				return _refuse(a, "decay_timer_not_reached")
			a["training_level"] = maxi(0,
				int(a["training_level"]) - 1)
			if int(a["training_level"]) > 0:
				a["state"] = "trained"
				return {"ok": true, "animal": a,
					"successor": "trained"}
		"train":
			a["training_level"] = \
				int(a["training_level"]) + 1
			a["decay_timer"] = 0
			a["part_done"] = ""
		"geld":
			if str(a.get("sex", "")) != "male":
				return _refuse(a, "not_male")
			if bool(a.get("pet", false)):
				return _refuse(a, "pet_refused")
			a["fertile"] = false
			a["part_done"] = ""
		"slaughter":
			if bool(a.get("pet", false)):
				return _refuse(a, "pet_refused")
			a["part_done"] = ""
			_die(a, "corpse")
		"death":
			_die(a, "corpse")
		"adopt":
			a["pet"] = true
			a["orders"] = _without(a["orders"],
				["slaughter", "geld"])
			_add_residue(a, "owner_record")
		"butcher":
			if "parts" in a["residue"]:
				return _refuse(a, "already_butchered")
			a["residue"] = _without(a["residue"],
				["corpse"])
			_add_residue(a, "parts")
			_add_residue(a, "bones")
			a["claims"] = []
		"decay":
			if not bool(ctx.get("decay_ready", false)):
				return _refuse(a, "decay_timer_not_reached")
			a["residue"] = _only(a["residue"],
				["bones", "history", "pet_grief",
				"owner_record", "offspring"])
			_add_residue(a, "bones")
			a["claims"] = []
		"birth":
			_add_residue(a, "offspring")
	a["state"] = str(spec[1])
	return {"ok": true, "animal": a,
		"successor": str(spec[1])}

static func _without(values: Array,
		drop: Array) -> Array:
	var out: Array = []
	for v in values:
		if str(v) not in drop:
			out.append(v)
	return out

static func _only(values: Array,
		keep: Array) -> Array:
	var out: Array = []
	for v in values:
		if str(v) in keep:
			out.append(v)
	return out

static func _die(a: Dictionary, corpse: String) -> void:
	_add_residue(a, corpse)
	_add_residue(a, "history")
	if bool(a.get("pet", false)):
		_add_residue(a, "pet_grief")
	a["orders"] = []
	a["training_level"] = 0

static func _add_residue(a: Dictionary, r: String) -> void:
	if r not in a["residue"]:
		(a["residue"] as Array).append(r)

## Interrupt a session at a point; fate resume/cancel/
## abandon. Mid-session never restores whole and never
## mints the successor early.
static func interrupt(a_in: Dictionary, session: String,
		point: String, fate: String) -> Dictionary:
	var a: Dictionary = a_in.duplicate(true)
	if session not in SESSIONS or \
			point not in INTERRUPT_POINTS or \
			fate not in INTERRUPT_FATES:
		return _refuse(a, "unknown_interruption")
	if point == "before_commit":
		return {"ok": true, "animal": a,
			"part_done": "", "whole": true}
	if point == "after_commit":
		if fate != "resume":
			return _refuse(a,
				"committed_cannot_cancel")
		return {"ok": true, "animal": a,
			"part_done": "", "whole": false}
	# mid_session
	match session:
		"slaughter":
			a["part_done"] = "wounded_part_done"
			_add_residue(a, "injury")
		"geld":
			a["part_done"] = "gelding_part_done"
			a["fertile"] = false
		"train":
			a["part_done"] = "training_part_done"
			_add_residue(a, "training_progress")
	if fate == "resume":
		var done := apply(a, session,
			{"age_ready": true, "decay_ready": true})
		if not bool(done.get("ok", false)):
			return done
		return {"ok": true, "animal": done["animal"],
			"part_done": "", "whole": false,
			"successor": done.get("successor", "")}
	# cancel/abandon: part-done stands, never whole
	return {"ok": true, "animal": a,
		"part_done": str(a["part_done"]),
		"whole": false}

static func reverse_attempt(a: Dictionary,
		what: String) -> Dictionary:
	# Terminal branches print no reversal route.
	if what in ["fertility", "life", "corpse",
			"parts", "decay"] and \
			str(a.get("state", "")) in ["gelded",
				"slaughtered", "dead", "butchered",
				"decayed"]:
		return _refuse(a.duplicate(true),
			"no_reversal_route:" + what)
	return _refuse(a.duplicate(true),
		"no_reversal_route:" + what)

static func save_state(a: Dictionary) -> Dictionary:
	return a.duplicate(true)

static func load_state(saved: Dictionary) -> Dictionary:
	# Preserved as-of saved moment: no timer advance,
	# no pending exit completes.
	return saved.duplicate(true)
