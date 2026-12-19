extends RefCounted
## Prompt 19.52 sole owner: food and seed decay
## lifecycle. Host 19.8 cited, restated none;
## neighbours 19.21/19.24/19.36/19.45 cited, not
## re-audited. Template owner 70.36 cited, never
## redefined; registers 140.21/444.18 by label only.
## Exact evidence: genuine 0.47.05 init/help text
## pins no rot, miasma, freshness or seed-viability
## string, timer or guard, and the 19.8 food surface
## shows Food Stores counts with no freshness, rot,
## miasma or viability marker, so none is invented.
## No staged genuine scene pins transition guards,
## reversibility, interruption fate or residue, so
## every rule below is interim / project-chosen /
## non-classic, PARTIAL naming
## VERIFY-41.03-19-52-lifecycle.
const TEMPLATE_OWNER := "70.36"
const VERIFY_ID := "VERIFY-41.03-19-52-lifecycle"
const CLASSES: Array[String] = [
	"meal", "ingredient", "drink", "seed"]
const STATES: Array[String] = [
	"fresh", "ageing", "rotten", "disposed",
	"consumed", "viable", "dormant", "dead"]
const FOOD_STATES: Array[String] = [
	"fresh", "ageing", "rotten", "disposed",
	"consumed"]
const SEED_STATES: Array[String] = [
	"viable", "dormant", "dead", "disposed",
	"consumed"]
# transition -> [from_states, successor, reversibility]
const TRANSITIONS := {
	"age": [["fresh"], "ageing",
		"forward only: ageing has no reversal " + \
		"route to fresh by hauling, storage or " + \
		"any other guard"],
	"rot": [["ageing"], "rotten",
		"absorbing: rotten never returns to " + \
		"fresh or ageing by hauling, storage " + \
		"or cooking; exit only by dispose or " + \
		"destroy"],
	"eat": [["fresh", "ageing"], "consumed",
		"absorbing: eaten stock has no reversal " + \
		"route; rotten stock is refused, never " + \
		"eaten back to fresh"],
	"cook_use": [["fresh", "ageing", "viable",
			"dormant"], "consumed",
		"absorbing: cooking consumes the stack " + \
		"exactly once (19.21/19.24 cited); " + \
		"rotten and dead stock is refused"],
	"dispose": [["fresh", "ageing", "rotten",
			"viable", "dormant", "dead"],
		"disposed",
		"absorbing: disposed stock leaves no " + \
		"edible residue and never re-enters " + \
		"food or seed counts"],
	"destroy": [["rotten", "disposed", "dead"],
		"disposed",
		"absorbing: destruction clears refuse " + \
		"residue at the named moment and has " + \
		"no reversal route"],
	"seed_age_store": [["viable"], "dormant",
		"reversible only by germinate guard in " + \
		"ground; dormancy and death are " + \
		"distinct successors"],
	"seed_age_ground": [["viable", "dormant"],
		"dormant",
		"reversible only by germinate guard; " + \
		"continued ageing exits only by " + \
		"seed_die, dispose or cook_use"],
	"germinate": [["dormant"], "viable",
		"reversible only by seed_age_store or " + \
		"seed_age_ground guards; dead seed " + \
		"never germinates"],
	"seed_die": [["viable", "dormant"], "dead",
		"absorbing: dead seed never germinates, " + \
		"never returns to viable or dormant; " + \
		"exit only by dispose or destroy"],
}
const INTERRUPT_ACTIONS: Array[String] = [
	"eating", "cooking", "disposal"]
const INTERRUPT_POINTS: Array[String] = [
	"before_commit", "mid_action", "after_commit"]
const HAZARDS: Array = [
	["rotten_food_returning_to_fresh",
		"repaired interim: rot is absorbing, " + \
		"hauling, storage and cooking reversal " + \
		"attempts are refused and change nothing"],
	["dead_seed_germinating",
		"repaired interim: seed death is " + \
		"absorbing, germinate from dead is " + \
		"refused and changes nothing"],
	["disposal_leaving_edible_residue",
		"repaired interim: disposal clears food " + \
		"and seed counts and kitchen permissions " + \
		"at the disposal moment, leaving only " + \
		"rowed refuse residue"],
	["partial_consumption_resetting_stack",
		"repaired interim: part-consumption " + \
		"reduces quantity only; remainder keeps " + \
		"state, freshness age and contaminant " + \
		"exactly, never whole or fresh"],
]

static func _state_impossible(cls: String,
		state: String) -> String:
	if cls == "seed" and not (state in SEED_STATES):
		return "impossible: seed has no " + state + \
			" state; seed states are viable, " + \
			"dormant, dead, disposed, consumed"
	if cls != "seed" and not (state in FOOD_STATES):
		return "impossible: " + cls + " has no " + \
			state + " state; food states are " + \
			"fresh, ageing, rotten, disposed, " + \
			"consumed"
	return ""

static func _class_impossible(cls: String,
		state: String, transition: String) -> String:
	var si := _state_impossible(cls, state)
	if si != "":
		return si
	if cls == "drink" and transition in ["age", "rot"]:
		return "impossible interim: sealed drink " + \
			"does not age or rot in store"
	if cls == "seed" and transition == "eat":
		return "impossible interim: seed is not " + \
			"eaten directly; cook_use destroys " + \
			"it (19.24 cited)"
	if cls != "seed" and transition in \
			["seed_age_store", "seed_age_ground",
			"germinate", "seed_die"]:
		return "impossible: " + transition + \
			" fires only for seed"
	if cls == "seed" and transition in ["age", "rot"]:
		return "impossible: seed viability ages " + \
			"by seed_age guards, never food rot"
	return ""

static func _entry_guard(t: String) -> String:
	match t:
		"age":
			return "guard: freshness timer class " + \
				"expires against fresh state only"
		"rot":
			return "guard: decay timer class " + \
				"expires against ageing state only"
		"eat":
			return "guard: eater takes fresh or " + \
				"ageing stock; rotten refused"
		"cook_use":
			return "guard: kitchen job claims " + \
				"permitted fresh, ageing, viable " + \
				"or dormant stock (19.45 cited)"
		"dispose":
			return "guard: dump or refuse order " + \
				"against any undisposed state"
		"destroy":
			return "guard: destruction of rotten, " + \
				"disposed or dead stock exactly once"
		"seed_age_store":
			return "guard: viability timer class " + \
				"expires in store against viable"
		"seed_age_ground":
			return "guard: viability timer class " + \
				"expires in ground against viable " + \
				"or dormant"
		"germinate":
			return "guard: dormant seed in ground " + \
				"under rowed season conditions"
		"seed_die":
			return "guard: viability timer class " + \
				"expires past dormancy"
	return "guard: none stated"

static func _exit_guard(t: String) -> String:
	match t:
		"age":
			return "exit only by rot, eat, " + \
				"cook_use or dispose"
		"rot":
			return "exit only by dispose or destroy"
		"eat", "cook_use":
			return "no exit: absorbing, no " + \
				"reversal route"
		"dispose":
			return "exit only by destroy clearing " + \
				"refuse residue"
		"destroy":
			return "no exit: absorbing, no " + \
				"reversal route"
		"seed_age_store", "seed_age_ground":
			return "exit only by germinate, " + \
				"seed_die, cook_use or dispose"
		"germinate":
			return "exit only by seed_age_store, " + \
				"seed_age_ground, seed_die, " + \
				"cook_use or dispose"
		"seed_die":
			return "exit only by dispose or destroy"
	return "exit: none stated"

static func _interrupted(t: String) -> String:
	if t in ["eat", "cook_use", "dispose"]:
		return "interruption leaves the printed " + \
			"part-done stack per interrupt rows; " + \
			"pre-transition stack is never " + \
			"restored whole"
	return "no interrupted state: transition is " + \
		"atomic at its guard"

static func _residue(cls: String, t: String) -> String:
	match t:
		"age":
			return "residue: freshness age persists; " + \
				"no residue class minted"
		"rot":
			return "residue: miasma persists while " + \
				"rotten stock is undisposed " + \
				"indoors, clears at disposal; " + \
				"kitchen permissions clear at rot; " + \
				"edible count clears at rot"
		"eat":
			if cls == "ingredient":
				return "residue: returned seed " + \
					"persists as its own stack " + \
					"(19.24 cited); eaten quantity " + \
					"clears at eating"
			return "residue: no residue stated in " + \
				"words; eaten quantity clears at " + \
				"eating"
		"cook_use":
			return "residue: product and any " + \
				"returned seed persist under " + \
				"19.21/19.24; consumed quantity " + \
				"clears at cooking"
		"dispose":
			return "residue: refuse persists until " + \
				"destroy; miasma clears at " + \
				"disposal; food and seed counts " + \
				"and kitchen permissions clear at " + \
				"disposal; no edible residue"
		"destroy":
			return "residue: refuse clears at " + \
				"destruction; history persists; " + \
				"counts already clear stay clear"
		"seed_age_store", "seed_age_ground":
			return "residue: viability age persists; " + \
				"seed count persists while dormant"
		"germinate":
			return "residue: viability age persists; " + \
				"no residue class minted"
		"seed_die":
			return "residue: dead seed persists " + \
				"until dispose or destroy; seed " + \
				"count clears at death; kitchen " + \
				"permissions clear at death"
	return "no residue stated in words"

static func _counts_permissions(t: String) -> String:
	match t:
		"age":
			return "counts and kitchen permissions " + \
				"persist unchanged"
		"rot":
			return "edible count and kitchen " + \
				"permissions clear at rot"
		"eat", "cook_use":
			return "count reduces by consumed " + \
				"quantity at commit; remainder " + \
				"permissions persist"
		"dispose", "destroy":
			return "counts and kitchen permissions " + \
				"clear at disposal, never restored"
		"seed_age_store", "seed_age_ground", \
				"germinate":
			return "seed count and permissions " + \
				"persist while viable or dormant"
		"seed_die":
			return "seed count and kitchen " + \
				"permissions clear at death"
	return "counts unchanged stated in words"

static func census() -> Array:
	var rows: Array = []
	for cls in CLASSES:
		for state in STATES:
			for t in TRANSITIONS.keys():
				var spec: Array = TRANSITIONS[t]
				var impossible := ""
				if not (state in spec[0]):
					impossible = "impossible: " + t + \
						" does not fire from " + state
				var ci := _class_impossible(cls,
					state, t)
				if ci != "":
					impossible = ci
				rows.append({
					"subject_host": "19.8",
					"item_class": cls,
					"stack_state": state,
					"transition": t,
					"predecessor": state,
					"successor": spec[1] if \
						impossible == "" else \
						"none: impossible",
					"entry_guard": _entry_guard(t),
					"exit_guard": _exit_guard(t),
					"reversibility": spec[2],
					"interrupted_fate": _interrupted(t),
					"residue_ledger": _residue(cls, t),
					"counts_permissions":
						_counts_permissions(t),
					"stack_quantity":
						"quantity carried whole " + \
						"except eat and cook_use " + \
						"reduce by consumed amount; " + \
						"part-consumption never " + \
						"resets remainder",
					"save_load_mode":
						"state, quantity, freshness " + \
						"and viability age, " + \
						"contaminant and residue " + \
						"preserved as-of saved " + \
						"moment without refreshing " + \
						"or rotting stock",
					"feedback_surface":
						"food surface shows counts " + \
						"only; no freshness, rot, " + \
						"miasma or viability marker " + \
						"invented",
					"impossible": impossible,
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen " + \
						"non-classic PARTIAL naming " + \
						"template owner 70.36",
				})
	for action in INTERRUPT_ACTIONS:
		for point in INTERRUPT_POINTS:
			rows.append(_interrupt_row(action, point))
	return rows

static func _interrupt_row(action: String,
		point: String) -> Dictionary:
	var fate := ""
	var residue := ""
	match point:
		"before_commit":
			fate = "nothing consumed or disposed, " + \
				"stack unchanged whole"
			residue = "residue: no part-done state"
		"mid_action":
			fate = "part-done stack left printed: " + \
				"quantity reduced by the part " + \
				"already taken, remainder keeps " + \
				"state, freshness age and " + \
				"contaminant; resumption finishes, " + \
				"abandonment keeps part-done stack"
			residue = "residue: part-done stack " + \
				"persists; taken quantity clears"
		"after_commit":
			fate = "transition applied exactly " + \
				"once, interruption cannot " + \
				"unapply it"
			residue = "residue: successor state and " + \
				"its ledger persist"
	return {
		"subject_host": "19.8",
		"item_class": "all",
		"stack_state": "fresh_or_ageing",
		"transition": "interrupt_" + action,
		"predecessor": "fresh_or_ageing",
		"successor": "part_done_or_successor",
		"entry_guard": "guard: interruption at " + \
			point + " of " + action,
		"exit_guard": "exit by resumption or " + \
			"abandonment keeping part-done stack",
		"reversibility": "part-done stack never " + \
			"reverses to whole or fresh",
		"interrupted_fate": fate,
		"residue_ledger": residue,
		"counts_permissions":
			"counts follow taken quantity only; " + \
			"remainder permissions persist",
		"stack_quantity":
			"reduced by part taken, never reset",
		"save_load_mode":
			"part-done stack preserved as-of " + \
			"saved moment",
		"feedback_surface":
			"counts only; no part-done marker " + \
			"invented",
		"impossible": "",
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic " + \
			"PARTIAL naming template owner 70.36",
	}

static func new_stack(id: int, cls: String,
		qty: int) -> Dictionary:
	return {
		"id": id, "item_class": cls,
		"state": "viable" if cls == "seed" \
			else "fresh",
		"qty": qty, "age_ticks": 0,
		"contaminant": "", "residue": [],
		"miasma": false, "history": [],
		"permissions": {"cook": true, "brew": true},
		"list_presence": "stock",
	}

static func edible_count(s: Dictionary) -> int:
	if str(s["item_class"]) == "seed":
		return 0
	if str(s["state"]) in ["fresh", "ageing"]:
		return int(s["qty"])
	return 0

static func seed_count(s: Dictionary) -> int:
	if str(s["item_class"]) != "seed":
		return 0
	if str(s["state"]) in ["viable", "dormant"]:
		return int(s["qty"])
	return 0

static func _refuse(s: Dictionary,
		reason: String) -> Dictionary:
	return {"ok": false, "reason": reason,
		"stack": s}

static func _add_residue(s: Dictionary,
		r: String) -> void:
	if not (r in s["residue"]):
		s["residue"].append(r)

static func _clear_permissions(s: Dictionary) -> void:
	s["permissions"] = {"cook": false, "brew": false}

static func apply(s_in: Dictionary,
		transition: String,
		opts: Dictionary = {}) -> Dictionary:
	var s: Dictionary = s_in.duplicate(true)
	if not TRANSITIONS.has(transition):
		return _refuse(s_in, "unknown_transition")
	var spec: Array = TRANSITIONS[transition]
	var cls := str(s["item_class"])
	var state := str(s["state"])
	if _class_impossible(cls, state,
			transition) != "":
		return _refuse(s_in, "impossible_for_class")
	if not (state in spec[0]):
		return _refuse(s_in,
			"guard_not_met:" + state)
	if transition == "germinate" and \
			not bool(opts.get("in_ground", false)):
		return _refuse(s_in, "not_in_ground")
	if transition == "destroy" and \
			"refuse" not in s["residue"] and \
			state != "rotten" and state != "dead":
		return _refuse(s_in, "nothing_to_destroy")
	s["state"] = spec[1]
	s["history"].append(transition)
	match transition:
		"age", "seed_age_store", "seed_age_ground":
			s["age_ticks"] = int(s["age_ticks"]) + \
				int(opts.get("ticks", 1))
		"rot":
			s["miasma"] = bool(opts.get("indoors",
				true))
			if bool(s["miasma"]):
				_add_residue(s, "miasma")
			_clear_permissions(s)
		"eat", "cook_use":
			if cls == "ingredient":
				_add_residue(s, "returned_seed")
			if transition == "cook_use":
				_add_residue(s, "product")
			s["qty"] = 0
			s["list_presence"] = "consumed"
			_clear_permissions(s)
		"dispose":
			s["miasma"] = false
			s["residue"].erase("miasma")
			_add_residue(s, "refuse")
			s["list_presence"] = "refuse"
			_clear_permissions(s)
		"destroy":
			s["miasma"] = false
			s["residue"].erase("miasma")
			s["residue"].erase("refuse")
			s["qty"] = 0
			s["list_presence"] = "destroyed"
			_clear_permissions(s)
		"seed_die":
			_add_residue(s, "dead_seed")
			_clear_permissions(s)
	return {"ok": true, "stack": s,
		"successor": spec[1]}

static func part_consume(s_in: Dictionary,
		amount: int) -> Dictionary:
	# Partial consumption reduces quantity only;
	# remainder keeps state, age and contaminant.
	var s: Dictionary = s_in.duplicate(true)
	if amount <= 0:
		return _refuse(s_in, "nonpositive_amount")
	if amount > int(s["qty"]):
		return _refuse(s_in, "exceeds_quantity")
	if str(s["state"]) not in ["fresh", "ageing",
			"viable", "dormant"]:
		return _refuse(s_in,
			"guard_not_met:" + str(s["state"]))
	s["qty"] = int(s["qty"]) - amount
	s["history"].append("part_consume")
	if int(s["qty"]) == 0:
		s["state"] = "consumed"
		s["list_presence"] = "consumed"
		_clear_permissions(s)
	return {"ok": true, "stack": s,
		"taken": amount}

static func interrupt(s_in: Dictionary,
		action: String, point: String,
		amount: int, fate: String) -> Dictionary:
	var s: Dictionary = s_in.duplicate(true)
	if not (action in INTERRUPT_ACTIONS):
		return _refuse(s_in, "unknown_action")
	if not (point in INTERRUPT_POINTS):
		return _refuse(s_in, "unknown_point")
	if not (fate in ["resume", "abandon"]):
		return _refuse(s_in, "unknown_fate")
	match point:
		"before_commit":
			pass # stack unchanged whole
		"mid_action":
			if amount <= 0 or \
					amount >= int(s["qty"]):
				return _refuse(s_in,
					"part_amount_out_of_range")
			s["qty"] = int(s["qty"]) - amount
			_add_residue(s, "part_done_" + action)
			# state, age, contaminant carried
		"after_commit":
			s["qty"] = 0
			s["state"] = "disposed" if \
				action == "disposal" else "consumed"
			s["list_presence"] = str(s["state"])
			_clear_permissions(s)
	s["history"].append("interrupt:" + action +
		":" + point + ":" + fate)
	return {"ok": true, "stack": s}

static func reverse_attempt(s: Dictionary,
		target: String) -> Dictionary:
	# Absorbing outcomes have no reversal route.
	if str(s["state"]) in ["rotten", "dead",
			"disposed", "consumed"]:
		return _refuse(s, "absorbing_no_reversal_route")
	return _refuse(s, "no_reversal_route_to_" + target)

static func save_state(s: Dictionary) -> Dictionary:
	return JSON.parse_string(JSON.stringify(s))

static func load_state(saved: Dictionary) -> Dictionary:
	var s: Dictionary = saved.duplicate(true)
	for k in ["id", "qty", "age_ticks"]:
		s[k] = int(s[k])
	return s
