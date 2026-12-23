class_name HotkeysScreen
extends RefCounted
## Prompt 7.5 sole owner: Hot Keys screen furniture, PINNED from quoted
## 0.47.05 capture df-screenshots/42-hot-keys.png (vanilla, GRAPHICS:NO,
## 80x25): right-column panel between map and minimap, NO title row,
## 16 rows name | Zoom/None | F-key, stacked footer. This DISCHARGES the
## six VRF-7.5 rows as replicate; the spec interim full-screen form is
## contradicted by evidence and does not ship. Slots/order/defaults cited
## Prompt 7.2, rename max/charset cited Prompt 7.4, selector CHR-LIST 8.7.
const TITLE := "" # pinned: no title
const SLOT_COUNT := 16
const NAME_OFFSET := 0
const NAME_WIDTH := 10 # hard-truncate, no ellipsis/wrap (pinned column gap)
const MODE_OFFSET := 11 # "Zoom" LCYAN when set, "None" DGRAY when unset
const KEY_OFFSET := 16 # F1..F8, Shift+F1..Shift+F8, LGREEN
const FOOTER := ["c: Clear", "n: Change Name", "z: Zoom Here", "ESC: Back"]
const INDICATOR := "" # pinned none: all 16 visible
const SEARCH := "" # pinned none
static func key_label(slot: int) -> String:
	return ("F%d" % (slot + 1)) if slot < 8 else ("Shift+F%d" % (slot - 7))
static func display_name(raw: String, slot: int) -> String:
	var n := raw.strip_edges()
	if n.is_empty() or n == "Location %d" % (slot + 1):
		n = "Hotkey %d" % (slot + 1) # pinned unnamed form, never blank
	return n.left(NAME_WIDTH)
static func mode_label(is_set: bool) -> String:
	return "Zoom" if is_set else "None"
