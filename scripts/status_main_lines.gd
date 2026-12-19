extends RefCounted
## Prompt 19.13 sole owner: [z] main-screen line table.
## Exact evidence ref45-status genuine 0.47.05 overrides spec candidate
## lines: banner 'Outpost <fort>, "<group>"' left, '<date>, <season>'
## right; tabs Animals/Kitchen/Stone/Stocks/Justice (19.6); left column
## Created Wealth:/Trade Information: + broker appraisal message (or
## appraised value), Food Stores: block (19.8); Population: exact +
## profession columns. Struck, never shipped: 3 identity lines, Wealth:
## ?, Food:/Drink: N units, G Date/H Wealth/I Import-Export/J Food and
## all A-J entries (19.6 letter_jump inert).
const Food19 = preload("res://scripts/status_food_stores.gd")
const Main19 = preload("res://scripts/status_main_screen.gd")
const LINES := [
	["banner_left", "Outpost {fort}, \"{group}\"", "banner"],
	["banner_right", "{date}, {season}", "banner"],
	["created_wealth", "Created Wealth:", "left"],
	["trade_information", "Trade Information:", "left"],
	["broker_msg_1", "You need a broker with", "left"],
	["broker_msg_2", "the appraisal skill.", "left"],
	["food_stores", "Food Stores:", "left"],
	["population", "Population:", "middle"],
]
const STRUCK := ["G Date", "H Wealth", "I Import/Export", "J Food",
	"Wealth: ?", "Food: {n} units", "Drink: {n} units"]
static func banner_left(fort: String, group: String) -> String:
	if group.is_empty(): return " Outpost %s " % fort
	return " Outpost %s, \"%s\" " % [fort, group]
static func banner_right(date: String, season: String) -> String:
	return " %s, %s " % [date, season]
static func population_line(n: int) -> String:
	return "Population: %d" % maxi(0, n)
## Appraised wealth exact full integer (19.6); unappraised is broker
## message, never ?/estimate/abbreviation.
static func wealth_lines(total: float, has_broker: bool) -> Array:
	if not has_broker: return [Main19.BROKER_MSG[0], Main19.BROKER_MSG[1]]
	return [str(int(floor(total)))]
## Unit semantics cite 19.8 summary: stack_count units, so barrel of 25
## drink contributes 25, stack of 10 edible contributes 10; display
## precision/None/? cite 19.7 via 19.8, no unit word on screen.
static func food_drink_units(items: Array) -> Dictionary:
	var s := Food19.summary(items, 5)
	return {"drink": int(s["drink"]), "food": int(s["total"]) - int(s["seeds"]) - int(s["drink"]),
		"total": int(s["total"]), "display": Food19.summary(items, 1)["display"]}
static func labels() -> Array:
	var out := []
	for r in LINES: out.append(str(r[1]))
	return out
