class_name LookDisclosure
extends RefCounted
## Prompt 15.5 sole owner: look-panel disclosure table.
## No genuine staged 0.47.05 capture exists for engraving/statue/coin
## image text, sealed-container contents, or temperature readout, so
## every row is interim candidate project-chosen non-classic behind
## VRF-15.5-look-disclosure (verify-decision, knowledge-class,
## deadline before Prompt 16). Consumers report PARTIAL naming it.
## Interim ruling: loo[k] displays, it does not teach. Viewing marks
## no knowledge state (63.7/63.14 cited, not decided by panel code);
## hidden figures/sites and sealed contents are withheld, never
## summarised helpfully. Fluid depth exact n/7 cites shipped 15.4.
## Mouse hover parity (9.3): same rows, hover teaches no more.
const SURFACE := "loo[k] panel"
const KNOWER := "player"
# Schema per 12.17/63.14: entity, knower, surface, trigger, grade,
# as_of, naming, presentation, knowledge_change.
const IMAGE_ROWS := [
	{"carrier": "engraving", "presentation": "description, hidden figure/site withheld", "naming": "unknown-form for hidden", "knowledge_change": "none"},
	{"carrier": "statue", "presentation": "description, hidden figure/site withheld", "naming": "unknown-form for hidden", "knowledge_change": "none"},
	{"carrier": "coin", "presentation": "description, hidden figure/site withheld", "naming": "unknown-form for hidden", "knowledge_change": "none"},
	{"carrier": "artifact_decoration", "presentation": "description, hidden figure/site withheld", "naming": "unknown-form for hidden", "knowledge_change": "none"},
	{"carrier": "book_illustration", "presentation": "description citing 65.10, hidden withheld", "naming": "unknown-form for hidden", "knowledge_change": "none"},
	{"carrier": "memorial_slab", "presentation": "text citing 68.11, hidden withheld", "naming": "unknown-form for hidden", "knowledge_change": "none"},
]
const PRECISION_ROWS := [
	{"quantity": "fluid_depth", "presentation": "exact n/7", "knowledge_change": "none"},
	{"quantity": "fluid_type", "presentation": "exact when revealed", "knowledge_change": "none"},
	{"quantity": "temperature", "presentation": "qualitative, exact hidden", "knowledge_change": "none"},
	{"quantity": "contaminant_type", "presentation": "exact type, coverage qualitative", "knowledge_change": "none"},
	{"quantity": "snow_mud_blood", "presentation": "exact identity", "knowledge_change": "none"},
	{"quantity": "tile_material_ore", "presentation": "exact revealed, hidden unrevealed-adjacent", "knowledge_change": "none"},
	{"quantity": "wear_damage_quality", "presentation": "exact tags citing 15.4", "knowledge_change": "none"},
]
const CONTAINER_ROWS := [
	{"case": "open_container", "presentation": "contents listed", "knowledge_change": "none"},
	{"case": "closed_container", "presentation": "contents hidden", "knowledge_change": "none"},
	{"case": "ruin_or_unbreached_container", "presentation": "contents hidden", "knowledge_change": "none"},
	{"case": "worn_carried", "presentation": "listed", "knowledge_change": "none"},
	{"case": "artifact_identity", "presentation": "name shown, creator hidden until knowledge route", "knowledge_change": "none"},
	{"case": "written_work", "presentation": "title/author citing 65.10, secret-bearing hidden when sealed", "knowledge_change": "none"},
	{"case": "visitor_invader_dead_container", "presentation": "closed contents hidden, open listed", "knowledge_change": "none"},
]
static func image_text(carrier: String, description: String, hidden_names: Array) -> String:
	var out := description
	for n in hidden_names:
		out = out.replace(str(n), "a figure")
	return out
static func container_contents(is_open: bool, contents: Array) -> Array:
	return contents.duplicate() if is_open else []
static func temperature_text(exact_degrees: int) -> String:
	return "warm" if exact_degrees > 10000 else "cool"
static func hover_text(carrier: String, description: String, hidden_names: Array) -> String:
	return image_text(carrier, description, hidden_names)
static func knowledge_change_on_view(_carrier: String) -> String:
	return "none"
static func validate() -> Array:
	var e: Array = []
	if IMAGE_ROWS.size() != 6: e.append("image rows")
	if PRECISION_ROWS.size() != 7: e.append("precision rows")
	if CONTAINER_ROWS.size() != 7: e.append("container rows")
	for rows in [IMAGE_ROWS, PRECISION_ROWS, CONTAINER_ROWS]:
		for r in rows:
			if r.get("knowledge_change", "") != "none": e.append("knowledge change")
	if image_text("engraving", "Zuglar the Hidden burns the site", ["Zuglar the Hidden"]).contains("Zuglar"): e.append("hidden leak")
	if not container_contents(false, ["secret book"]).is_empty(): e.append("sealed leak")
	if container_contents(true, ["rope"]).size() != 1: e.append("open contents")
	if temperature_text(12000).contains("12000"): e.append("temp exact leak")
	if hover_text("engraving", "Zuglar falls", ["Zuglar"]).contains("Zuglar"): e.append("hover leak")
	return e
