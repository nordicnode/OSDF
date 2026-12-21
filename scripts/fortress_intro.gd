class_name FortressIntro
extends RefCounted

## Embark welcome screen ("fortressintro" / "A Dwarven Outpost").
## Mikey spotted it missing 2026-12-20; genuine behaviour pinned from:
## - Genuine 0.47.05 capture shots/visual-audit3/g08-embarked.png
##   (1920x1080, 200x75 grid): grey frame full grid, title
##   "A Dwarven Outpost" black on light grey centred in top frame,
##   white justified body from col 1 row 1, no footer line.
## - Capture script cap_genuine_embark2.py: Return dismisses to the
##   fortress, which arrives *PAUSED* (g09-paused.png, Space: Resume).
## - Exact template: DF bug tracker 0010762 quoted text and
##   forumdwarves extraction (Bay12 forum topic 130582) with vars
##   YOURCIV native name, LOCAL_LARGE_PREDATOR plural, YOURFORT
##   native + translated names. "Spring" is hard-coded even when
##   embark is not in Spring (bug 0010762) -- replicated, not fixed.
## Interim (VERIFY row): civ/fort native-vs-translated split (our sim
## carries one fortress name and a group name), predator choice by
## biome, Esc/Space dismissal, reclaim/unretire firing.

const TITLE := "A Dwarven Outpost"
const VERIFY_ID := "VERIFY-208-01-embark-welcome"

const GENUINE := {
	"title_evidenced": true,
	"body_template_evidenced": true,
	"frame_layout_evidenced": true,
	"enter_dismisses_evidenced": true,
	"arrives_paused_evidenced": true,
	"spring_hardcoded_evidenced": true,
	"esc_space_dismiss_evidenced": false,
	"reclaim_unretire_fires_evidenced": false,
	"predator_selection_evidenced": false,
	"native_translated_split_evidenced": false,
}

# Interim predator plural by embark biome key; genuine picks the
# local large predator of the embark region (hyenas in the capture).
const PREDATOR_BY_BIOME := {
	"temperate_grassland": "wolves",
	"dense_forest": "wolves",
	"savanna": "hyenas",
	"desert": "dingoes",
	"tundra": "wolves",
	"swamp": "alligators",
	"mountain": "cougars",
	"ocean": "dingoes",
}
const DEFAULT_PREDATOR := "wolves"


static func predator_for_biome(biome_key: String) -> String:
	return str(PREDATOR_BY_BIOME.get(biome_key, DEFAULT_PREDATOR))


static func paragraphs(civ_name: String, predator_plural: String,
		fort_native: String, fort_translated: String) -> Array[String]:
	var civ := civ_name.strip_edges()
	if civ.is_empty():
		civ = "the Mountainhomes"
	var pred := predator_plural.strip_edges()
	if pred.is_empty():
		pred = DEFAULT_PREDATOR
	var fort := fort_native.strip_edges()
	if fort.is_empty():
		fort = "the outpost"
	var translated := fort_translated.strip_edges()
	if translated.is_empty():
		translated = fort
	return [
		"You have arrived.  After a journey from the Mountainhomes into the forbidding wilderness beyond, your harsh trek has finally ended. Your party of seven is to make an outpost for the glory of all of %s." % civ,
		"There are almost no supplies left, but with stout labor comes sustenance. Whether by bolt, plow or hook, provide for your dwarves. You are expecting a supply caravan just before winter entombs you, but it is Spring now. Enough time to delve secure lodgings, ere the %s get hungry. A new chapter of dwarven history begins here at this place, %s, \"%s\". Strike the earth!" % [pred, fort, translated],
	]


## Word-wrap with full justification (genuine body is justified:
## inter-word spacing stretches so lines fill the frame width).
## Last line of each paragraph stays left-aligned natural spacing.
static func wrap_justified(text: String, width: int, justify_width: int = -1) -> Array[String]:
	# Genuine capture: wraps at cols-10, justifies to cols-4
	# (200-col g08 breaks: para1 "glory of", para2 "winter"
	# => wrap exactly 190; justified lines fill 196).
	if justify_width < 0:
		justify_width = width
	var out: Array[String] = []
	if width <= 0:
		return out
	var words := text.split(" ", false)
	var lines: Array = []
	var cur: Array[String] = []
	var cur_len := 0
	for w in words:
		var add := w.length() if cur.is_empty() else w.length() + 1
		if cur_len + add > width and not cur.is_empty():
			lines.append(cur)
			cur = [w]
			cur_len = w.length()
		else:
			cur.append(w)
			cur_len += add
	if not cur.is_empty():
		lines.append(cur)
	for i in range(lines.size()):
		var ws: Array = lines[i]
		if i == lines.size() - 1 or ws.size() < 2:
			out.append(" ".join(ws))
			continue
		var chars := 0
		for w in ws:
			chars += str(w).length()
		var gaps := ws.size() - 1
		var spaces := justify_width - chars
		var base := spaces / gaps
		var extra := spaces % gaps
		var line := ""
		for j in range(ws.size()):
			if j > 0:
				var n := base + (1 if j <= extra else 0)
				line += " ".repeat(maxi(1, n))
			line += str(ws[j])
		out.append(line)
	return out


static func body_lines(civ_name: String, predator_plural: String,
		fort_native: String, fort_translated: String, width: int,
		justify_width: int = -1) -> Array[String]:
	var out: Array[String] = []
	for p in paragraphs(civ_name, predator_plural, fort_native, fort_translated):
		out.append_array(wrap_justified(p, width, justify_width))
	return out


## Enter is genuine-evidenced; Esc/Space interim (labelled).
static func is_dismiss_key(keycode: int) -> bool:
	return keycode == KEY_ENTER or keycode == KEY_KP_ENTER \
		or keycode == KEY_ESCAPE or keycode == KEY_SPACE
