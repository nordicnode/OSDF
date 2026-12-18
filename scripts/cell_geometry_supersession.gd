class_name CellGeometrySupersession
extends RefCounted
## Prompt 6.11 sole supersession/audit owner. Geometry itself owned by
## FortressLayoutTable (6.12/6.13); this module records supersession and
## the zoom lifetime row, citing owners, never duplicating figures.
## Rectangular 8x12 supersedes square cells; no square mode/toggle exists.
## Tree density: no 8-percent clamp (dense forest band 22-35, BiomeTable).
## Announcement rows read from FortressLayoutTable arrangement table.
## Implied ~12:17 ratio at 1600x900: tune-to-feel BAND, not a constant;
## zero occurrences in code/data (audited 6.11), none derived from it.
## Hidden debug key DELETED (not documented as deviation): staged Tables
## 1-16 + determinism test were behind it; disposition: tables REMOVED
## from player keys, reachable only via Prompt 6.14 --df-fixture route;
## determinism test REMOVED from player keys (headless gates instead).
## Nothing classic was behind it; classic-visible surfaces unchanged.
const ZOOM_LIFETIME := {"owner":"TerminalGrid.zoom_step","lifetime":"session","save":"never serialised","load":"session value kept, world identical","restart":"resets to 1","retire":"session value kept","arrangement_switch":"unchanged","cite":"9.2 owner table by citation"}
const RATIO_CLASSIFICATION := "tune-to-feel band, not a constant"
const DEBUG_DISPOSITION := [
 {"item":"staged Tables 1-16","disposition":"removed from player keys; Prompt 6.14 fixture route only"},
 {"item":"determinism test","disposition":"removed from player keys; headless gates"},
 {"item":"embark/palette/glyph overlays","disposition":"removed from player keys; fixture/gate only"},
]
static func identity(w:int,h:int,arr:int)->Dictionary:
 var g:Dictionary=FortressLayoutTable.compute_geometry(w,h,arr)
 return g
static func announcement_rows(arr:int)->int:
 return int(FortressLayoutTable.get_arrangement_spec(arr).get("announcement_rows",0))
