class_name UnitListGeometry
extends RefCounted
## Prompt 17.3 sole owner: [u] category/column/mood/footer geometry.
## Exact evidence ref53 + unitlist-capture 03-06 (genuine 0.47.05,
## 80x25 census): frame cols 0/79, content x=2, tab row 2 labels
## "Citizens (26)" x2, "Pets/Livestock (18)" x18, "Others (35)" x40,
## "Dead/Missing (6)" x54 (gap 3), active white inactive light grey,
## row3 blank, entries from row4, name x2, job/status x40, selected
## light-grey bar black text, NO mood glyph on any tab, footer rows
## 21/22 keys x=2,15,32,47,62 / 2,32,47,62 green keys.
## Spec interim tab/column/mood/footer forms struck, not shipped.
## Empty-category string uncaptured: interim behind VRF empty row.
const CONTENT_X := 2
const TAB_ROW := 2
const TAB_GAP := 3
const LIST_TOP := 4
const JOB_X_80 := 40
const EMPTY_TEXT := "No units in this category."
const FOOTER_X := [[2, 15, 32, 47, 62], [2, 32, 47, 62]]
const VRF_CATEGORY := "VRF-17.3-category-presentation"
const VRF_COLUMN := "VRF-17.3-column-map"
const VRF_MOOD := "VRF-17.3-mood-indicator"
const VRF_EMPTY := "VRF-17.3-empty-string"
const VRF_FOOTER := "VRF-17.3-footer-keys"

static func tab_starts(labels: Array, pw: int) -> Array[int]:
	var gap := TAB_GAP
	var total := 0
	for l in labels: total += str(l).length()
	while gap > 1 and CONTENT_X + total + gap * (labels.size() - 1) > pw - 1:
		gap -= 1
	var out: Array[int] = []
	var x := CONTENT_X
	for l in labels:
		out.append(x)
		x += str(l).length() + gap
	return out

static func job_x(pw: int) -> int:
	# Exact 40 at 80 cols; large-grid scaling uncaptured (column row).
	return JOB_X_80 if pw <= 80 else clampi(int(round(float(pw) * 0.50)), 36, maxi(36, pw - 20))

static func footer_rows(ph: int) -> Array[int]:
	return [ph - 4, ph - 3]

static func mood_glyph(_c: Dictionary, _tab: int) -> String:
	return ""  # captured: no mood mark on any tab

static func validate() -> Array[String]:
	var errs: Array[String] = []
	var starts := tab_starts(["Citizens (26)", "Pets/Livestock (18)", "Others (35)", "Dead/Missing (6)"], 80)
	if starts != [2, 18, 40, 54]: errs.append("tab starts %s" % str(starts))
	if job_x(80) != 40 or LIST_TOP != 4: errs.append("columns")
	if footer_rows(25) != [21, 22]: errs.append("footer rows")
	return errs
