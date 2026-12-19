extends RefCounted
## Prompt 19.20 sole owner: stock knowledge channel -- who
## counts, how updates propagate, record age.
## Exact-classic correction over spec premise: there is NO
## stale ledger, NO transaction-report propagation delay, NO
## record-age or confidence display in classic 0.47.05.
## Counts are LIVE (19.16) at current bookkeeper precision
## (19.7), uncertainty is the ? form only (19.18), stocks
## furniture has no age/tier field (19.11 crop-20/ref49),
## aggregate identity is 19.19. What the bookkeeper does:
## desired accuracy 1-5 set beside the position on the
## nobles screen (ref44: bookkeeper row, VACANT olive, no
## numbers while vacant; wiki lead for 1-5), a meager
## office is required above the lowest level, and the
## bookkeeper must work (Update Stockpile Records, record
## keeper skill) to attain AND maintain precision; first
## assignment is a long full listing, maintenance is short
## (wiki lead, qualitative only). Precision deteriorates
## as items/wealth change (19.16). Inventing age stamps,
## confidence bands or hauler reports would make a veteran
## tell instantly, so those spec forms are struck, not
## shipped. Rates/fate rows below are interim, candidate,
## project-chosen, non-classic behind the register row;
## consumers report PARTIAL naming it, never pass.
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const Scope19 = preload("res://scripts/stocks_scope_staleness.gd")
const Form19 = preload("res://scripts/stocks_uncertainty_form.gd")
const REGISTER_IDS := ["VERIFY-29.17-bookkeeper-precision"]
const OPEN_IDS := REGISTER_IDS
# level, who counts, counting act, office, covers
const TIER_ROWS := [
	[1, "nobody required", "none: lowest accuracy is the default",
		"none", "all counted classes (19.16 scope)"],
	[2, "appointed bookkeeper", "Update Stockpile Records work",
		"meager office", "all counted classes (19.16 scope)"],
	[3, "appointed bookkeeper", "Update Stockpile Records work",
		"meager office", "all counted classes (19.16 scope)"],
	[4, "appointed bookkeeper", "Update Stockpile Records work",
		"meager office", "all counted classes (19.16 scope)"],
	[5, "appointed bookkeeper", "Update Stockpile Records work",
		"meager office", "all counted classes (19.16 scope)"],
]
# Full tuple per act: event, source, channel, range/occlusion,
# audience, delay, failure/comprehension form, count effect.
# Player-omniscient rows are a labelled ruling, not classic
# fact smuggled in: the live count IS the classic surface.
const CHANNEL_ROWS := [
	["create_workshop", "workshop job", "live count, no report",
		"fortress-wide, occlusion none", "player (omniscient ruling)",
		"none", "precision may deteriorate with change volume",
		"white +qty immediately"],
	["haul_move", "hauler", "live count, no report",
		"fortress-wide, occlusion none", "player (omniscient ruling)",
		"none", "none: location is not a count fact",
		"unchanged"],
	["consume_trade_out", "consumer/depot", "live count, no report",
		"fortress-wide, occlusion none", "player (omniscient ruling)",
		"none", "precision may deteriorate with change volume",
		"white -qty immediately"],
	["destroy_rot", "world", "live count, no report",
		"fortress-wide, occlusion none", "player (omniscient ruling)",
		"none", "precision may deteriorate with change volume",
		"white/red -qty immediately"],
	["forbid_unforbid", "player designation", "live count",
		"fortress-wide, occlusion none", "player (omniscient ruling)",
		"none", "none", "white<->red immediately (19.7)"],
	["steal_undiscovered", "thief, undiscovered", "live count",
		"fortress-wide, occlusion none", "player (omniscient ruling)",
		"none", "no discovery gate on the count itself",
		"white -qty immediately; theft case is justice, not stocks"],
	["off_map_unseen", "off-map/unrevealed", "19.16 scope gate",
		"excluded until revealed/on map", "player",
		"until reveal/arrival", "not counted, not zoomable (19.16)",
		"none until scope event"],
	["records_work", "bookkeeper in office",
		"Update Stockpile Records", "office; grasp required (lead)",
		"player via ? dropping", "work duration, interim",
		"no office/bookkeeper: no precision gain",
		"precision +1 step toward desired, counts unchanged"],
]
# fate, precision, counts, refresh path
const FATE_ROWS := [
	["no_bookkeeper", "floor level 1, cannot rise",
		"live at current precision", "appoint + office + work"],
	["bookkeeper_dead_absent", "held, then deteriorates to floor 1",
		"live at current precision", "successor + office + work"],
	["successor_appointed", "inherits current level, not exactness",
		"live; appointment alone refreshes nothing",
		"successor records work"],
	["desired_raised", "unchanged until worked",
		"live at old precision", "records work in office"],
	["desired_lowered", "falls to desired (interim)",
		"live at lower precision", "none needed"],
]
const HAZARD_ROW := {"form": "instant fortress-wide live count, "
	+ "incl. undiscovered theft of in-scope stock",
	"ruling": "faithful classic omniscience, preserved, "
	+ "never silently repaired into a stale ledger",
	"verify": "VERIFY-29.17-bookkeeper-precision"}
const DISPLAY_ROW := {"age": "", "confidence": "",
	"tier_on_stocks": "", "uncertainty": "? form only (19.18)",
	"desired_accuracy": "nobles screen 1-5 beside bookkeeper "
	+ "(lead; ref44 vacant shows no numbers)"}
static func tier_row(level: int) -> Array:
	return TIER_ROWS[clampi(level, 1, 5) - 1]
static func channel_row(event: String) -> Array:
	for r in CHANNEL_ROWS:
		if r[0] == event:
			return r
	return []
static func fate_row(fate: String) -> Array:
	for r in FATE_ROWS:
		if r[0] == fate:
			return r
	return []
static func new_state(level: int = 1, desired: int = 1,
		bookkeeper: bool = false, office: bool = false) -> Dictionary:
	return {"level": clampi(level, 1, 5),
		"desired": clampi(desired, 1, 5),
		"bookkeeper": bookkeeper, "office": office,
		"white": 0, "red": 0, "changed": 0}
static func display(state: Dictionary) -> Dictionary:
	# No age/confidence/tier stamp exists to render; the ?
	# form at current precision is the whole signal (19.18).
	var f: Dictionary = Form19.form_for(int(state["white"]),
		int(state["level"]))
	return {"white_display": f["display"], "form": f["form"],
		"red_display": Stocks19.count_display(int(state["red"]),
			int(state["level"])) if int(state["red"]) > 0 else "",
		"age": "", "confidence": "", "tier_on_stocks": ""}
static func apply_event(state: Dictionary, event: String,
		qty: int = 1) -> Dictionary:
	# Mechanical channel: every in-scope change moves the
	# live count at once; only precision deteriorates with
	# change volume (19.16 step, interim rate) and only
	# records work by a living bookkeeper in an office
	# raises it. Appointment/death move no count.
	var s := state.duplicate()
	var ok := true
	var reason := ""
	match event:
		"create_workshop", "trade_in":
			s["white"] = int(s["white"]) + qty
			s["changed"] = int(s["changed"]) + qty
		"haul_move":
			pass
		"consume_trade_out", "steal_undiscovered":
			var take: int = mini(qty, int(s["white"]))
			s["white"] = int(s["white"]) - take
			s["changed"] = int(s["changed"]) + take
		"destroy_rot":
			var take_w: int = mini(qty, int(s["white"]))
			s["white"] = int(s["white"]) - take_w
			s["red"] = maxi(0, int(s["red"]) - (qty - take_w))
			s["changed"] = int(s["changed"]) + qty
		"forbid":
			var take_f: int = mini(qty, int(s["white"]))
			s["white"] = int(s["white"]) - take_f
			s["red"] = int(s["red"]) + take_f
		"unforbid":
			var take_u: int = mini(qty, int(s["red"]))
			s["red"] = int(s["red"]) - take_u
			s["white"] = int(s["white"]) + take_u
		"off_map_unseen":
			pass
		"records_work":
			if not bool(s["bookkeeper"]):
				ok = false; reason = "no_bookkeeper"
			elif int(s["desired"]) > 1 and not bool(s["office"]):
				ok = false; reason = "office_required"
			else:
				var step: Dictionary = Scope19.precision_step(
					int(s["level"]), int(s["desired"]), 0, true)
				s["level"] = int(step["level"])
				s["changed"] = 0
		"appoint_bookkeeper":
			s["bookkeeper"] = true
		"bookkeeper_dead_absent", "remove_bookkeeper":
			s["bookkeeper"] = false
		"set_desired":
			s["desired"] = clampi(qty, 1, 5)
			if int(s["level"]) > int(s["desired"]):
				s["level"] = int(s["desired"])
		"deteriorate":
			var step2: Dictionary = Scope19.precision_step(
				int(s["level"]), int(s["desired"]),
				int(s["changed"]), false)
			s["level"] = int(step2["level"])
			s["changed"] = 0
		_:
			ok = false; reason = "unknown_event"
	var out := display(s)
	out["ok"] = ok
	out["reason"] = reason
	out["state"] = s
	return out
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS}
static func validate() -> Array:
	var e := []
	if TIER_ROWS.size() != 5:
		e.append("tiers5")
	for i in range(5):
		if int(TIER_ROWS[i][0]) != i + 1:
			e.append("tier order")
	if CHANNEL_ROWS.size() != 8:
		e.append("channel8")
	for r in CHANNEL_ROWS:
		if r.size() != 8:
			e.append("tuple8 " + str(r[0]))
		for cell in r:
			if str(cell) == "":
				e.append("empty tuple cell " + str(r[0]))
	if FATE_ROWS.size() != 5:
		e.append("fate5")
	if Stocks19.LEVELS.size() != 5:
		e.append("precision cited 19.7")
	if str(DISPLAY_ROW["age"]) != "" \
			or str(DISPLAY_ROW["confidence"]) != "":
		e.append("invented age/confidence display")
	return e
