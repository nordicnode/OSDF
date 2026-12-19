extends RefCounted
## Prompt 19.6 sole owner: [z] status main screen tabs/navigation/counts.
## Exact evidence ref45-status: banner Outpost <fort>, "<group>" left,
## "<date>, <season>" right; tabs Animals Kitchen Stone Stocks Justice
## (Health absent, no chief); Created Wealth:/Trade Information: broker
## appraisal message; Food Stores: total? Meat/Fish/Plant Seeds/Drink/
## Other with None or N?; Population: exact + profession columns.
## Spec A-J/G-J selectable screens struck: no such entries in classic.
## Justice gate interim VRF-366-justice-tab-gate (>=1 sheriff/captain).
## Health gate cited 19.4 (chief count == 1). Navigation Left/Right and
## Tab/Shift+Tab wrap; no letter-jump (interface.txt D_STATUS z only).
const Health19 = preload("res://scripts/health_screen.gd")
const BASE_TABS: Array[String] = ["animals", "kitchen", "stone", "stocks"]
const TAB_LABELS := {"animals": "Animals", "kitchen": "Kitchen",
	"stone": "Stone", "stocks": "Stocks", "health": "Health",
	"justice": "Justice"}
const BROKER_MSG: Array[String] = ["You need a broker with",
	"the appraisal skill."]
const FOOD_ROWS: Array = [["Meat", "Seeds"], ["Fish", "Drink"],
	["Plant", "Other"]]

static func justice_official_count(creatures: Array) -> int:
	var n := 0
	for c in creatures:
		var t := str(c.get("noble_title", "")).to_lower()
		if str(c.get("species", "")) == "dwarf" \
				and str(c.get("faction", "")) == "fortress" \
				and t in ["sheriff", "captain of the guard"] \
				and not bool(c.get("dead", false)):
			n += 1
	return n

static func tabs(creatures: Array) -> Array[String]:
	var out: Array[String] = []
	out.append_array(BASE_TABS)
	if Health19.tab_visible(creatures):
		out.append("health")
	if justice_official_count(creatures) >= 1:
		out.append("justice")
	return out

static func tab_labels(creatures: Array) -> Array[String]:
	var out: Array[String] = []
	for t in tabs(creatures):
		out.append(str(TAB_LABELS[t]))
	return out

## Wrap navigation; absent tabs never landed on. step +-1.
static func navigate(creatures: Array, current: String, step: int) -> String:
	var ts := tabs(creatures)
	var i := ts.find(current)
	if i < 0:
		i = 0
	return ts[(i + step + ts.size()) % ts.size()]

## Letter keys A-J do nothing on main [z] (exact: no such entries).
static func letter_jump(_key: String) -> String:
	return ""

static func count_display(n: int) -> String:
	# Food stores estimate form ref45: None at 0, else N? (no broker
	# precision); population/wealth exact integers, no abbreviation.
	return "None" if n <= 0 else "%d?" % n

static func wealth_display(total_value: float, has_broker: bool) -> String:
	if not has_broker:
		return BROKER_MSG[0] + " " + BROKER_MSG[1]
	return str(int(floor(total_value)))
