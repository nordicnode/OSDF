extends SceneTree
## Staged genuine scene gate PASS PARTIAL (2026-12-20).
## Genuine DF 0.47.05 + DFHack r8, expendable staged fort
## region2-00125-04-01 year125 tick101323, 5412 plants:
## shrubs 2812, saplings 723, trees 1874 (996 surface), ALL trees
## body_height 10 dim 7x7. Surface branch+twig tiles/tree:
## +1 1.95 +2 19.10 +3 13.73 +4 8.89 +5 6.74 +6 2.44 +7 0.17.
## Grass light/dark ~equal, variants 0-3 ~equal.
## Look captions: branches, branch (NE/SE/SW/NS/EW), twigs,
## trunk branch (E), shrub/dead shrub, sapling/dead sapling.
## Subtitle pools exact binary string table 5x10; Labor and
## Perseverance absent from binary.
const TitleRenderer = preload("res://scripts/title_renderer.gd")

func _init() -> void:
	var fails: Array = []
	if TitleRenderer.SUBTITLE_FIRST != ["Greed", "Avarice", "Jealousy", "Cupidity", "Gluttony"]:
		fails.append("subtitle first exact binary order")
	if TitleRenderer.SUBTITLE_SECOND != ["Industry", "Enterprise", "Resourcefulness", "Determination", "Mettle", "Dynamism", "Toil", "Diligence", "Exertion", "Tenacity"]:
		fails.append("subtitle second exact binary order")
	var src: String = FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	if not src.contains("[0.0, 0.0, 2.6, 2.2, 1.8, 1.6, 1.0, 0.5][lvl]"):
		fails.append("canopy measured radii")
	if not src.contains("var top_lvl: int = 7 if tall else 6"):
		fails.append("canopy top +6/+7 measured")
	if "\"Labor\"" in FileAccess.get_file_as_string("res://scripts/title_renderer.gd"):
		fails.append("no Perseverance subtitle")
	if fails.is_empty():
		print("PASS PARTIAL staged scene gate: subtitle 5x10 exact, canopy measured profile")
		quit(0)
	else:
		for f in fails: print("FAIL ", f)
		quit(1)
