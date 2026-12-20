extends RefCounted
## Prompt 9.6 sole owner: designation authority over others'
## property. 9.4 rectangle geometry, 20.22 ownership-record
## fields, 14.36 transfer commit order, 6.14 fixture cited,
## never restated. Genuine pins: interface.txt D_DESIGNATE
## KEY:d, DESIGNATE_BITEM KEY:b, DESIGNATE_CLAIM KEY:c,
## DESIGNATE_UNCLAIM KEY:f, DESIGNATE_MELT KEY:m,
## DESIGNATE_DUMP KEY:d, DESIGNATE_HIDE KEY:h,
## DESIGNATE_DIG KEY:d. Authority verdicts over personal,
## foreign and estate property unevidenced. No live consumers
## rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VERIFY-33.16-designation-authority-title"]
const GENUINE := {
	"designate_key_d": true,
	"bitem_b_claim_c_unclaim_f": true,
	"melt_m_dump_d_hide_h_dig_d": true,
	"authority_over_others_evidenced": false,
	"warning_surface_evidenced": false,
	"confiscation_evidenced": false,
}
const FAMILIES := ["forbid", "reclaim", "dump", "remove_dump",
	"melt", "remove_melt", "hide", "unhide", "dig", "channel",
	"smooth_engrave", "chop", "gather", "traffic_burrow"]
const TITLES := ["communal", "personal", "foreign", "estate",
	"contested", "ownerless"]
const DESTRUCTIVE := ["dump", "melt"]
const MARKER := ["forbid", "reclaim", "hide", "unhide",
	"remove_dump", "remove_melt"]
const TERRAIN := ["dig", "channel", "smooth_engrave", "chop",
	"gather", "traffic_burrow"]

static func census() -> Array:
	var rows := []
	for f in FAMILIES:
		for t in TITLES:
			rows.append(table_row(f, t))
	return rows

## Interim authority verdict. Destruction of another's property
## is refused; foreign markers are refused, never confiscation;
## terrain work over claimed ground is contested with warning;
## contested title refuses everything, so no designation can
## launder it into communal stock.
static func verdict(family: String, title: String) -> String:
	if family not in FAMILIES or title not in TITLES:
		return "unknown"
	if title == "communal" or title == "ownerless":
		return "applied ordinary administration, interim"
	if title == "contested":
		return "refused, interim"
	if title == "foreign":
		if family in TERRAIN:
			return "applied but contested, interim"
		return "refused, interim"
	if title == "personal":
		if family in DESTRUCTIVE:
			return "refused, interim"
		if family in TERRAIN:
			return "applied but contested, interim"
		return "applied ordinary administration, interim"
	# estate: inheritance unresolved
	if family in DESTRUCTIVE:
		return "refused, interim"
	return "applied but contested, interim"

static func table_row(family: String, title: String) -> Dictionary:
	if family not in FAMILIES or title not in TITLES:
		return {"ok": false, "reason": "unknown family or title"}
	var v := verdict(family, title)
	var warning := "silent application, interim"
	if v.begins_with("refused"):
		warning = "refusal with printed reason naming " + \
			"owner class, interim"
	elif v.contains("contested"):
		warning = "warning naming affected owner class " + \
			"before confirming, interim"
	elif title == "personal":
		warning = "warning naming affected owner class, interim"
	return {
		"ok": true, "family": family, "title": title,
		"tuple": "20.22 ownership fields cited; 14.36 commit " +
			"order cited; 9.4 geometry cited; 6.14 fixture cited",
		"owner_before": title, "owner_after": title,
		"title_transfer": "none; designation never transfers " +
			"or launders title, interim",
		"verdict": v, "warning": warning,
		"reversal": "player may undo marker; prior title and " +
			"custody restored exactly if unexecuted; if " +
			"already dumped, melted or hauled, reversal " +
			"removes marker only, nothing resurrects, interim",
		"surface": "marker plus verdict class visible before " +
			"confirming; affected foreign/personal count " +
			"shown where warning appears; never shown as " +
			"ordinary communal stock, interim",
		"hazards": "repaired-interim: silent confiscation of " +
			"caravan goods, melt destroying a prisoner's " +
			"weapon without consequence, reclaiming estate " +
			"before inheritance resolves, refusal with no " +
			"stated reason are all repaired, interim",
		"label": LABEL, "verify": VERIFY_ROWS,
	}

## Mixed rectangle: ruled per target, never by majority class.
static func apply_rect(family: String, titles: Array) -> Dictionary:
	if family not in FAMILIES:
		return {"ok": false, "reason": "unknown family"}
	var out := []
	for t in titles:
		if t not in TITLES:
			return {"ok": false, "reason": "unknown title"}
		out.append(verdict(family, t))
	return {"ok": true, "verdicts": out}
