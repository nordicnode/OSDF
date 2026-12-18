class_name ProfessionColours
extends RefCounted
## Prompt 5.3 sole resolver. Eventual owners: Prompts 142/142.5/142.7 (profession
## names/colours/tables) supersede 5.1/4.3 tables; Prompt 142.6 owns status flashing
## outright. Rows below are current implementation, interim candidate/non-classic
## where unpinned, PARTIAL while VRF-5.3 rows open. Data: data/init/profession_colours.txt
const ROW_COUNT := 16
# group | surface | fg slot | bg slot  (14 groups + deceased + current-job text)
const ROWS: Array = [
 ["Miners","map glyph + unit list",7,0],["Woodworkers","map glyph + unit list",14,0],
 ["Stoneworkers","map glyph + unit list",15,0],["Rangers","map glyph + unit list",2,0],
 ["Metalsmiths","map glyph + unit list",8,0],["Jewelers","map glyph + unit list",10,0],
 ["Craftsdwarfs","map glyph + unit list",9,0],["Fishery","map glyph + unit list",1,0],
 ["Farmers","map glyph + unit list",6,0],["Engineers","map glyph + unit list",12,0],
 ["Administrators","map glyph + unit list",5,0],["Peasants","map glyph + unit list",3,0],
 ["Children","map glyph + unit list",4,0],["Monarchs","map glyph + unit list",13,0],
 ["Deceased","unit list text",13,0],["CurrentJobText","current-job text surface",11,0]]
const FLASH_PERIOD := 10 # VRF-5.3-status-flash-period interim
const FLASH_STATUS_TICKS := 5 # VRF-5.3-status-flash-duty-cycle: status 0-4, creature 5-9
# status | glyph | fg | precedence rank (exactly1 shown, highest rank, lowest index ties)
# VRF-5.3-status-flash-precedence interim; catalogue cited 142.6, colours unpinned
const FLASH_ROWS: Array = [
 ["berserk","!",12,100],["tantrum","!",12,90],["strange_mood","!",13,80],
 ["on_fire","glyph",12,95],["unconscious","X",15,70],["stunned","X",15,60],
 ["injured_major","+",12,65],["injured_minor","+",14,40],["hungry","down",6,30],
 ["thirsty","down",9,35],["drowsy","down",8,25],["sleeping","Z",15,20],
 ["no_job","?",15,10],["no_destination","?",14,15]]
const DISCREPANCIES: Array[String] = [
 "142.7 category set 19 vs 20 (Doctor disputed) vs 5.3 16 rows: DISPUTED, both recorded, resolve 0.47.05 transcription before 142.7",
 "142.7 extra categories Other Jobs/Military/Broker/Miscellaneous/Performance/Scholar absent from 16-row table: DISPUTED flagged, no invented colour",
 "Deceased LMAGENTA equals Monarchs LMAGENTA, not distinct from every living group: DISPUTED flagged VRF-5.3-deceased-distinct",
 "Military professions LGREEN? live LGRAY/Archer GREEN in PROFESSION_COLORS, no Military row in 16: DISPUTED under category-set row"]
static func row_for(group: String) -> Dictionary:
 for r in ROWS:
  if r[0] == group: return {"group":r[0],"surface":r[1],"fg":r[2],"bg":r[3]}
 return {}
static func resolve(unit: Dictionary, tick: int = 0, paused: bool = false) -> Dictionary:
 # precedence interim: deceased > monarch > child > administrator(noble) > profession group
 var group := ""
 if bool(unit.get("deceased",false)): group = "Deceased"
 elif bool(unit.get("monarch",false)) or str(unit.get("profession","")) in ["Monarch","King","Queen","Emperor","Empress"]: group = "Monarchs"
 elif bool(unit.get("child",false)) or str(unit.get("profession","")) in ["Child","Dwarven Child","Baby"]: group = "Children"
 elif bool(unit.get("noble",false)): group = "Administrators"
 else:
  var prof := str(unit.get("profession",""))
  group = str(unit.get("group",""))
  # profession->group assignment table owned 142.7; caller supplies group interim
  if group.is_empty():
   if prof.is_empty() or prof == "Peasant" or prof == "Recruit": group = "Peasants"
   else: return {"ok":false,"error":"unassigned profession: "+prof}
 var row := row_for(group)
 if row.is_empty(): return {"ok":false,"error":"unassigned group: "+group}
 var out := {"ok":true,"group":group,"fg":row.fg,"bg":row.bg,"current_job_fg":row_for("CurrentJobText").fg,"flash_status":"","flash_shown":false}
 var best_rank := -1; var best := ""
 var statuses: Array = unit.get("statuses",[])
 for i in FLASH_ROWS.size():
  var fr: Array = FLASH_ROWS[i]
  if fr[0] in statuses and int(fr[3]) > best_rank: best_rank = int(fr[3]); best = str(fr[0])
 if not best.is_empty() and group != "Deceased":
  var phase := ((tick % FLASH_PERIOD) + FLASH_PERIOD) % FLASH_PERIOD
  out.flash_status = best
  out.flash_shown = phase < FLASH_STATUS_TICKS # frozen while paused: caller passes frozen tick
  out.flash_phase = phase
 return out
static func audit_dump() -> String:
 var s := "profession_colour_rows=%d flash_rows=%d discrepancies=%d PARTIAL VRF-5.3-status-flash-period VRF-5.3-status-flash-duty-cycle VRF-5.3-status-flash-precedence\n" % [ROWS.size(), FLASH_ROWS.size(), DISCREPANCIES.size()]
 for r in ROWS: s += "%s|%s|fg%d|bg%d\n" % [r[0],r[1],r[2],r[3]]
 return s
