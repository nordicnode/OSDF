extends RefCounted
## Prompt 9.8 sole owner: overlapping designation precedence
## and cancellation hierarchy. 9.6 authority host, 9.7 batch,
## 9.4 geometry, 70.27 precedence template, registers
## 140.15/444.12, 6.14 fixture cited, never restated.
## Genuine pins: interface.txt D_DESIGNATE, DESIGNATE_DIG/
## RAMP/CHANNEL/SMOOTH/ENGRAVE and DESIGNATE_CLAIM/UNCLAIM/
## MELT/NO_MELT/DUMP/NO_DUMP/HIDE/NO_HIDE binds exist as
## two menus (tile designations vs building/item submenu).
## Winner, loser fate, forbid shield scope/duration and
## simultaneous-rectangle order unevidenced. No live
## consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VERIFY-35.20-precedence"]
const GENUINE := {
	"tile_designate_binds": true,
	"bitem_submenu_binds": true,
	"two_menus_not_flat": true,
	"winner_evidenced": false,
	"loser_fate_evidenced": false,
	"forbid_shield_evidenced": false,
	"simultaneous_order_evidenced": false,
}
## Tile claimants share one tile slot; item claimants are
## flags on one item. Forbid is the exemption claimant.
const TILE := ["dig", "channel", "ramp", "smooth", "engrave"]
const ITEM := ["forbid", "dump", "melt"]
const CLAIMANTS := ["dig", "channel", "ramp", "smooth",
	"engrave", "forbid", "dump", "melt"]

static func census() -> Array:
	var rows := []
	for a in CLAIMANTS:
		for b in CLAIMANTS:
			rows.append(table_row(a, b))
	return rows

## Interim composition rule (total, derivable from table):
## tile vs tile: later application wins, loser designation
## and its already-created job cancelled with reason.
## item vs item: flags coexist except forbid shields dump
## and melt: while forbidden, dump/melt jobs are suppressed
## and new dump/melt designation refused; shield ends the
## tick reclaim (unforbid) applies, flags then effective.
## dump vs melt coexist as flags, dump job first (tie-break
## printed, not check order). tile vs item: impossible
## conflict, different resources, both stand.
static func resolve(first: String, second: String) -> Dictionary:
	if first not in CLAIMANTS or second not in CLAIMANTS:
		return {"ok": false, "reason": "unknown claimant"}
	if first == second:
		return {"ok": true, "outcome": "idempotent",
			"winner": first, "loser_fate": "none, same claim",
			"job_fate": "existing job stands, no duplicate"}
	var ft := first in TILE
	var st := second in TILE
	if ft and st:
		return {"ok": true, "outcome": "winner_cancels_loser",
			"winner": second, "loser": first,
			"loser_fate": "cancelled with reason displaced",
			"job_fate": "loser job cancelled same tick, " +
				"never executes displaced designation"}
	if ft != st:
		return {"ok": true, "outcome": "impossible_conflict",
			"winner": "both stand",
			"loser_fate": "none, different resources",
			"job_fate": "both jobs stand"}
	# item vs item
	if "forbid" in [first, second]:
		var other := second if first == "forbid" else first
		return {"ok": true, "outcome": "forbid_shields",
			"winner": "forbid", "shielded": other,
			"loser_fate": other + " flag retained but " +
				"suppressed while forbidden; new " + other +
				" designation refused",
			"job_fate": "existing " + other + " job " +
				"suppressed, resumes only after reclaim",
			"shield": "scope this item only, begins at " +
				"forbid tick, expires at reclaim tick, " +
				"ceiling one shield, never stacks"}
	return {"ok": true, "outcome": "coexist",
		"winner": "both flags stand",
		"loser_fate": "none; printed tie-break dump " +
			"job before melt job",
		"job_fate": "both jobs queued, dump first"}

static func table_row(a: String, b: String) -> Dictionary:
	var r := resolve(a, b)
	if not r["ok"]:
		return r
	return {
		"ok": true, "first": a, "second": b,
		"tuple": "70.27 precedence template cited; 9.6 " +
			"host cited; 9.7/9.4 neighbours cited; " +
			"registers 140.15/444.12 by label; 6.14 cited",
		"claimants": a + " then " + b,
		"rank": "tile slot: later wins; item: forbid " +
			"shield over dump/melt; dump before melt; " +
			"interim",
		"composition": str(r["outcome"]) + ", winner " +
			str(r["winner"]) + ", interim",
		"exemption": "forbid shield scope one item, " +
			"duration forbid-to-reclaim, ceiling one, " +
			"interim",
		"tie_break": "printed: application order tile, " +
			"dump-before-melt item; never iteration or " +
			"check order, interim",
		"loser_fate": str(r["loser_fate"]) + ", interim",
		"job_fate": str(r["job_fate"]) + ", interim",
		"evaluation": "at application tick, winner " +
			"visible to loser same tick; simultaneous " +
			"rectangles resolve per tile by this table, " +
			"order-independent across tiles, interim",
		"feedback": "surviving marker shown, displaced " +
			"job leaves listing with reason, shield " +
			"visible wherever item state shown, interim",
		"hazards": "repaired-interim: mutually exclusive " +
			"designations coexisting, job executing a " +
			"displaced designation, forbid failing to " +
			"shield dump/melt are all repaired, interim",
		"label": LABEL, "verify": VERIFY_ROWS,
	}
