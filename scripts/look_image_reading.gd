class_name LookImageReading
extends RefCounted
## Prompt 15.8 sole owner: image-reading entitlement.
## Genuine pins d_init.txt 0.47.05: ENGRAVINGS_START_OBSCURED:NO
## :271, SHOW_ALL_HISTORY_IN_DWARF_MODE:YES :284. Omniscient
## engraving-history display dwarf mode default config is classic,
## preserved, no reader/knowledge gate. Other rows interim
## candidate project-chosen non-classic behind
## VERIFY-29.13-image-literacy. PARTIAL naming it.
## 15.5/54.6/65.12/62.8 cited, none restated.
const CLASSES := ["engraving", "statue", "slab", "decorated_item", "artifact_image"]
const DEFAULTS := {"show_all_history": true, "engravings_obscured": false}
# reader: none/player/entitled_dwarf; recognition per config.
const ROWS := [
	{"class": "engraving", "reader": "none", "language": "source", "default_subject": "identified", "config_off_subject": "generic", "classic_default": true},
	{"class": "statue", "reader": "player", "language": "source", "default_subject": "identified", "config_off_subject": "generic", "classic_default": false},
	{"class": "slab", "reader": "entitled_dwarf", "language": "source", "default_subject": "identified_if_read", "config_off_subject": "generic", "classic_default": false},
	{"class": "decorated_item", "reader": "player", "language": "source", "default_subject": "identified", "config_off_subject": "generic", "classic_default": false},
	{"class": "artifact_image", "reader": "player", "language": "source", "default_subject": "identified", "config_off_subject": "generic", "classic_default": false},
]
const FAILURE_FORMS := ["no_reader", "unable_language", "subject_withheld", "damaged_incomplete"]
static func row(cls: String) -> Dictionary:
	for r in ROWS:
		if r["class"] == cls: return r
	return {}
static func render(cls: String, subject: String, text: String, config: Dictionary, reader_present: bool, reader_knows_language: bool, damaged: bool) -> Dictionary:
	# Returns rendered form + tuple; never leaks withheld subject/text.
	var r := row(cls)
	if r.is_empty(): return {"form": "unrowed", "subject": "", "text": ""}
	if damaged:
		return {"form": "damaged_incomplete", "subject": "a damaged image", "text": "", "why_told": true}
	var show_history: bool = config.get("show_all_history", true)
	var obscured: bool = config.get("engravings_obscured", false)
	# Classic default: engraving history omniscient, no gate.
	if cls == "engraving" and show_history and not obscured:
		return {"form": "identified", "subject": subject, "text": text, "reader": "none", "classic": true}
	if cls == "engraving" and (not show_history or obscured):
		return {"form": "subject_withheld", "subject": "an engraving", "text": "", "why_told": false}
	if r["reader"] == "entitled_dwarf":
		if not reader_present:
			return {"form": "no_reader", "subject": "an inscribed slab", "text": "", "why_told": true}
		if not reader_knows_language:
			return {"form": "unable_language", "subject": "an inscribed slab", "text": "uncomprehended inscription", "why_told": true}
	if not show_history:
		return {"form": "subject_withheld", "subject": "an image", "text": "", "why_told": false}
	return {"form": "identified", "subject": subject, "text": text, "reader": r["reader"], "classic": false}
static func validate() -> Array:
	var e: Array = []
	if ROWS.size() != 5: e.append("rows")
	if FAILURE_FORMS.size() != 4: e.append("failures")
	# Default engraving: history shown, no reader present.
	var d := render("engraving", "Urist the Founder", "history text", {}, false, false, false)
	if d["subject"] != "Urist the Founder" or d["text"] != "history text": e.append("classic default gate")
	# Config-off + obscured: withheld, no leak.
	var off := render("engraving", "Urist the Founder", "history text", {"show_all_history": false, "engravings_obscured": true}, true, true, false)
	if off["subject"].contains("Urist") or off["text"] != "": e.append("config off leak")
	# Unknown-language slab: uncomprehended, no translated sense.
	var slab := render("slab", "Secret Subject", "secret text", {}, true, false, false)
	if slab["text"].contains("secret") or slab["subject"].contains("Secret"): e.append("slab leak")
	if render("slab", "S", "t", {}, false, false, false)["form"] != "no_reader": e.append("no reader form")
	if render("statue", "S", "t", {}, false, false, true)["form"] != "damaged_incomplete": e.append("damaged form")
	if render("nope", "S", "t", {}, true, true, false)["form"] != "unrowed": e.append("unrowed")
	return e
