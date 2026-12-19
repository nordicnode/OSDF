class_name UnitListShell
extends RefCounted
## Prompt 17 sole owner: unit list (u) shell.
## Exact evidence ref 53-unit-list (genuine 0.47.05): tabs
## Citizens (n) / Pets/Livestock (n) / Others (n) / Dead/Missing (n),
## profession-coloured name rows, current-job column (No Job yellow),
## grey highlight bar on selection, two-row footer below. interface.txt
## D_UNITLIST u. Rows stay in live-record (arrival) order; there is no
## reordering control on this screen (v50 behaviour, not built).
## Category boundary, mood indicator form and footer job-verb details
## interim behind VRF-17 rows; 17.1 keys, 17.2 rows, 17.3 columns,
## 17.4 row strings, 17.5 entitlement refine this shell.
const TAB_NAMES := ["Citizens", "Pets/Livestock", "Others", "Dead/Missing"]
const FOOTER := [["v", "View Unit"], ["z", "Go to Unit"], ["b", "Go to Bld"],
	["m", "Manager"], ["x", "Remove Worker"], ["r", "Set Job Repeat"],
	["j", "View Job"], ["s", "Suspend Job"], ["c", "Cancel Job"]]
const VRF_CATEGORY := "VRF-17-category-boundary"
const VRF_MOOD := "VRF-17-mood-indicator"
const VRF_FOOTER := "VRF-17-footer-job-verbs"

static func tab_label(tab: int, count: int) -> String:
	return "%s (%d)" % [TAB_NAMES[clampi(tab, 0, 3)], count]

static func categorize(c: Dictionary) -> int:
	if bool(c.get("deceased", false)) or bool(c.get("missing", false)) or bool(c.get("dead", false)):
		return 3
	var prof := str(c.get("profession", ""))
	if int(c.get("owner_id", 0)) > 0 or bool(c.get("tame", false)) \
			or bool(c.get("livestock", false)) or str(c.get("ai_mode", "")) == "livestock" \
			or prof in ["Animal", "Livestock"] or not str(c.get("training_level", "")).is_empty():
		return 1
	var fac := str(c.get("faction", ""))
	if bool(c.get("citizen", false)) or bool(c.get("resident", false)) \
			or ((fac == "fortress" or fac.is_empty()) and str(c.get("species", "")) == "dwarf"):
		return 0
	return 2

## Live records each opening, arrival order preserved. Citizens, pets and
## dead/missing are known to the fortress; Others appear only when their
## tile is revealed (undiscovered others entitlement is 17.5).
static func units_for_tab(creatures: Array, deceased: Array, tab: int, revealed: Dictionary) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	if tab == 3:
		for dc in deceased:
			out.append(dc)
		for c in creatures:
			if categorize(c) == 3 and not _has_id(out, int(c.get("id", -1))):
				out.append(c)
		return out
	for c in creatures:
		if categorize(c) != tab:
			continue
		if tab == 2 and not bool(revealed.get(int(c.get("id", -1)), false)):
			continue
		out.append(c)
	return out

static func _has_id(rows: Array, cid: int) -> bool:
	for r in rows:
		if int(r.get("id", -2)) == cid:
			return true
	return false

static func row_status(c: Dictionary, tab: int) -> String:
	if tab == 3:
		return "Missing" if bool(c.get("missing", false)) and not bool(c.get("deceased", false)) else "Dead"
	if tab == 1:
		var bits: Array[String] = []
		var sp := str(c.get("species", ""))
		if not sp.is_empty():
			bits.append(sp.capitalize())
		if int(c.get("owner_id", 0)) > 0:
			bits.append("Pet")
		var tr := str(c.get("training_level", ""))
		if not tr.is_empty():
			bits.append(tr)
		return " ".join(bits) if not bits.is_empty() else "Animal"
	if tab == 2:
		if bool(c.get("hostile", false)) or str(c.get("faction", "")) == "invader":
			return "Hostile"
		var fac := str(c.get("faction", ""))
		if fac in ["visitor", "guest"]:
			return "Guest"
		var st := str(c.get("state", ""))
		return st if not st.is_empty() and st != "Idle" else "Visitor"
	var state := str(c.get("state", ""))
	return "No Job" if state.is_empty() or state == "Idle" else state

static func row(c: Dictionary, tab: int) -> Dictionary:
	return {"id": int(c.get("id", 0)), "tab": tab,
		"name": str(c.get("name", "")), "profession": str(c.get("profession", "")),
		"status": row_status(c, tab), "mood": int(c.get("mood", -1)),
		"species": str(c.get("species", "")), "owner_id": int(c.get("owner_id", 0)),
		"training": str(c.get("training_level", "")),
		"hostile": bool(c.get("hostile", false)),
		"guest": str(c.get("faction", "")) in ["visitor", "guest"],
		"x": int(c.get("x", 0)), "y": int(c.get("y", 0)), "z": int(c.get("z", 0))}

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if TAB_NAMES.size() != 4 or FOOTER.size() != 9:
		errs.append("tabs/footer size")
	if tab_label(0, 26) != "Citizens (26)" or tab_label(3, 6) != "Dead/Missing (6)":
		errs.append("tab labels")
	return errs
