extends RefCounted
## Prompt 19.15 sole owner: seed/food counting cascade, kitchen
## permission defaults+inheritance, no-warning ruling, FOOD_WARNING
## agreement. Shells stay 19.1/19.8; threshold stays 12.18 (cited
## by value: low=max(5,2C) fire at/below, re-arm max(10,3C), once
## per shortage, NO drink warning); starvation stays 158.11.
## Composition (19.8 ref45 arithmetic): Food Stores total INCLUDES
## Seeds, and Seeds is its own printed row, so seed component is
## distinguishable, never silently mixed. Interim/project-chosen
## behind VRF-19.15-seed-counts. Threshold F interim = edible
## meat+fish+plant+other, excluding seeds and drink.
## Defaults cite 19.1 interim table; dangerous defaults named:
## seeds default cookable (destroys seed stock), plants default
## brewable even when last edible food. VRF-19.15-permission-defaults.
## No-warning interim: classic proceeds in silence for brewing
## last food and cooking seed stock; NO confirmation/toast/refusal
## invented. Loss-class VRF-19.15-no-warning; consumers PARTIAL.
const Kitchen19 = preload("res://scripts/kitchen_permissions.gd")
const Food19 = preload("res://scripts/status_food_stores.gd")
const COMPOSITION_RULE := "total=meat+fish+plant+seeds+drink+other; Seeds printed as own row; threshold F=meat+fish+plant+other (seeds+drink excluded) interim"
const DEFAULT_ROWS := [
	["Vegetables/fruit/leaves", true, true, "brewable even if last edible food: dangerous default named"],
	["Seeds", true, false, "cookable by default: cooking destroys seed stock, dangerous default named"],
	["Drinks", false, true, ""],
	["Meat/fish/other", true, false, ""],
	["Tallow", false, false, ""],
]
const NO_WARNING := {"brew_last_food": "proceeds_in_silence",
	"cook_seed_stock": "proceeds_in_silence", "confirmation": false,
	"toast": false, "refusal": false, "loss_class": true,
	"vrf": "VRF-19.15-no-warning", "interim": true}
static func counts(items: Array, level: int = 5) -> Dictionary:
	var s: Dictionary = Food19.summary(items, level)
	s["threshold_f"] = int(s["meat"]) + int(s["fish"]) \
		+ int(s["plant"]) + int(s["other"])
	s["seed_component"] = int(s["seeds"])
	s["composition"] = COMPOSITION_RULE
	return s
static func cookable_pool(items: Array, perms: Dictionary) -> int:
	var n := 0
	for it in items:
		if it is Dictionary and Food19.included(it) \
				and Kitchen19.permitted(perms, it, "cook"):
			n += maxi(1, int(it.get("stack_count", it.get("count", 1))))
	return n
static func inherit(perms: Dictionary, it: Dictionary,
		route: String) -> Dictionary:
	# Arrival/harvest/trade/stockpile: existing definition state
	# wins; new definition takes class default. Never per-item flip.
	var before: Dictionary = perms.duplicate(true)
	var e: Dictionary = Kitchen19.ensure_permission(perms, it)
	return {"route": route, "definition_id": e["definition_id"],
		"cook": e["cook"], "brew": e["brew"],
		"was_existing": before.has(str(e["definition_id"]))}
static func serialize(perms: Dictionary) -> String:
	return JSON.stringify(perms)
static func deserialize(text: String) -> Dictionary:
	var v = JSON.parse_string(text)
	return v if v is Dictionary else {}
static func warning_step(state: Dictionary, f: int, citizens: int) -> Dictionary:
	# 12.18 cited by value; drink level never consulted.
	var low := maxi(5, citizens * 2)
	var rearm := maxi(10, citizens * 3)
	var armed := bool(state.get("armed", true))
	var fired := false
	if f <= low and armed:
		armed = false; fired = true
	elif f >= rearm and not armed:
		armed = true
	return {"armed": armed, "fired": fired, "low": low,
		"rearm": rearm, "f": f, "drink_warning": false}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": ["VRF-19.15-seed-counts",
		"VRF-19.15-permission-defaults", "VRF-19.15-no-warning"]}
static func validate() -> Array:
	var e := []
	if DEFAULT_ROWS.size() != 5: e.append("default rows")
	if bool(NO_WARNING["confirmation"]): e.append("invented confirmation")
	return e
