class_name MainMenuCatalogue
extends RefCounted
## Prompt 8.6 sole owner. Transcribed from genuine DF 0.47.05 capture
## df-screenshots/11-fortress-main-menu-minimap.png (paused, SIEGE) + native
## pixel census: keys LGREEN (0,255,0), labels LGRAY (192,192,192),
## unavailable DGRAY (128,128,128), colon separator. 31 entries, no L row.
## Supersedes Prompt 1 "b: Build" and Prompt 6.5 21-row completeness claim.
## Space running label "Pause" not in paused capture: VRF-8.6-space-running-label.
const ROWS: Array = [
 [1,"a","View Announcements","always"],[2,"b","Building","always"],[3,"r","Reports","always"],
 [4,"c","Civilizations/World Info","always"],[5,"d","Designations","always"],[6,"o","Set Order","always"],
 [7,"u","Unit List","always"],[8,"j","Job List","always"],[9,"m","Military","always"],
 [10,"s","Squads","always"],[11,"N","Points/Routes/Notes","always"],[12,"w","Make Burrows","always"],
 [13,"h","Hauling","always"],[14,"p","Stockpiles","always"],[15,"i","Zones","always"],
 [16,"q","Set Building Tasks/Prefs","always"],[17,"R","View Rooms/Buildings","always"],
 [18,"t","View Items in Buildings","always"],[19,"v","View Units","always"],[20,"H","Hot Keys","always"],
 [21,"l","Locations and Occupations","always"],[22,"n","Nobles and Administrators","always"],
 [23,"z","Status","always"],[24,"k","Look","always"],[25,"Tab","Move this menu/map","always"],
 [26,"?","Help","always"],[27,"ESC","Options","always"],[28,";","Movies","always"],
 [29,"D","Depot Access","greyed without depot"],[30,"Space","Resume","paused; Pause running (VERIFY)"],
 [31,".","One-Step","always"]]
static func count() -> int: return ROWS.size()
static func has_key(k: String) -> bool:
 for r in ROWS: if r[1] == k: return true
 return false
