extends RefCounted
## Prompt 19.5: status anatomy + Stocks exact keys, sole owner.
## Exact evidence: ref45 tabs Animals Kitchen Stone Stocks Justice
## (no A-J letters, no Main tab, no Health without chief, wealth
## broker message, food ? counts); ref49 stocks grouped list,
## count column + red unusable column, imprecise olive ? counts,
## footer Tab: Mode, z: Zoom, v: View, m/f/d/h. Spec A-J letter
## scheme and braces form struck, not shipped. Health position
## before Justice, Justice gating, single-item row form and
## navigation wrap interim behind VRF-19.5-status-anatomy.
const Shell = preload("res://scripts/status_stocks_shell.gd")
const Health = preload("res://scripts/health_screen.gd")
const FLAG_KEYS := ["m", "f", "d", "h"]
static func tabs(creatures: Array) -> Array:
	var out := [{"id": "", "label": ""},
		{"id": "animals", "label": "Animals"},
		{"id": "kitchen", "label": "Kitchen"},
		{"id": "stone", "label": "Stone"},
		{"id": "stocks", "label": "Stocks"}]
	if Health.tab_visible(creatures):
		out.append({"id": "health", "label": "Health"})
	out.append({"id": "justice", "label": "Justice"})
	return out
static func tab_labels(creatures: Array) -> Array:
	var out := []
	for t in tabs(creatures):
		if str(t["label"]) != "": out.append(str(t["label"]))
	return out
static func next_tab(creatures: Array, current: int, step: int) -> int:
	var n := tabs(creatures).size()
	return (current + step % n + n) % n
static func grouped_rows(items: Array, precision: int = 0) -> Array:
	return Shell.stocks_rows(items, precision)
static func single_rows(items: Array, category_label: String) -> Array:
	# 19.19 identity owner: one row per stable ID, same-name
	# items distinct, named/artifact own rows, stack qty kept.
	const Ident19 = preload("res://scripts/stocks_aggregate_identity.gd")
	return Ident19.single_rows(items, category_label)
static func toggle_mode(mode: String) -> String:
	return "single" if mode != "single" else "grouped"
static func zoom_view_allowed(mode: String) -> bool:
	return mode == "single"
static func apply_flag(items: Array, ids: Array, key: String) -> Dictionary:
	if key not in FLAG_KEYS or ids.is_empty():
		return {"ok": false, "reason": "bad_key_or_empty"}
	var flag: String = Shell.FLAGS[key]
	var all_set := true
	for it in items:
		if int(it.get("id", 0)) in ids and not bool(it.get(flag, false)):
			all_set = false
	var target := not all_set
	var changed := 0
	for it in items:
		if int(it.get("id", 0)) in ids:
			it[flag] = target
			changed += 1
	return {"ok": changed > 0, "flag": flag, "value": target, "changed": changed}
static func count_kind(display: String, forbidden: bool = false) -> String:
	if forbidden: return "red"
	if display == "None": return "grey"
	if display.ends_with("?"): return "olive"
	return "white"
static func wealth_state(items: Array, creatures: Array) -> Dictionary:
	return Shell.wealth(items, creatures)
static func stock_channel(state: Dictionary, event: String,
		qty: int = 1) -> Dictionary:
	# 19.20 knowledge channel owner: live counts, precision
	# deteriorates/restores, no age or confidence stamp.
	const Chan19 = preload("res://scripts/stock_knowledge_channel.gd")
	return Chan19.apply_event(state, event, qty)
static func title_counts(items: Array) -> Dictionary:
	# 19.28 title owner: communal white/wealth only, personal/
	# foreign/estate/mood/contested red, row rights per title.
	const Title19 = preload("res://scripts/stocks_title_scope.gd")
	return Title19.count_by_title(items)
static func grain_counts(state: Dictionary) -> Dictionary:
	# 19.32 grain owner: counted set is loaded-embark
	# individuals (caravan on embark red); transit, pool and
	# other-site excluded, live recount, no as-of stamp.
	const Grain19 = preload("res://scripts/stocks_spatial_temporal_grain.gd")
	return Grain19.counted_units(state)

static func count_measurement(cls: String, internal: int) -> Dictionary:
	# 19.34 measurement owner: display floor derivation,
	# remainder carried in stack, bound zero, PARTIAL
	# naming VERIFY-36.1-measurement.
	const Meas19 = preload("res://scripts/stocks_count_measurement.gd")
	return {"display": Meas19.display_value(cls, internal),
		"remainder": Meas19.display_remainder(cls, internal),
		"verify_row": Meas19.REGISTER_IDS[0]}

static func precision_range(n: int, level: int) -> Dictionary:
	# 19.35 range owner: exact preimage of displayed figure,
	# containment by construction, PARTIAL naming
	# VERIFY-36.2-measurement.
	const Range19 = preload("res://scripts/bookkeeper_precision_ranges.gd")
	return Range19.range_for(n, level)

static func count_snapshot_census() -> Dictionary:
	# 19.44 snapshot owner: one as-of phase per
	# presentation, in-transit single owner, category
	# sum equals total, refresh at tick boundary only,
	# PARTIAL naming VERIFY-39.01-19-44-concurrency.
	const Snap19 = preload("res://scripts/stocks_count_snapshot.gd")
	return {"rows": Snap19.census().size(),
		"verify_row": Snap19.REGISTER_IDS[0],
		"status": Snap19.consumer_status()["status"]}
static func count_snapshot(items: Array, tick: int = 0) -> Dictionary:
	const Snap19 = preload("res://scripts/stocks_count_snapshot.gd")
	return Snap19.open_stocks(Snap19.new_state(items, tick))["presentation"]

static func knowledge_consumers_census() -> Dictionary:
	# 19.47 knowledge owner: display/manager read the
	# displayed precision figure over live truth, dwarf
	# choice/trade/cancellation read live eligible truth,
	# local belief governs nothing, PARTIAL naming
	# VERIFY-40.01-19-47-knowledge.
	const Know19 = preload("res://scripts/stock_knowledge_consumers.gd")
	return {"rows": Know19.census().size(),
		"verify_row": Know19.REGISTER_IDS[0],
		"status": Know19.consumer_status()["status"]}
static func knowledge_decide(state: Dictionary,
		consumer: String, need: int = 1) -> Dictionary:
	const Know19 = preload("res://scripts/stock_knowledge_consumers.gd")
	return Know19.decide(state, consumer, need)
