class_name PaletteOwner
extends RefCounted
## Prompt 5.5 sole palette/profession/precedence owner. Palette PINNED quoted real 0.47.05 data/init/colors.txt [BLACK_R:0]...[WHITE_B:255] exact VGA triples. Profession candidate VERIFY. Scheme install state colors.txt never save.
const SLOTS=[["BLACK",0,0,0],["BLUE",0,0,128],["GREEN",0,128,0],["CYAN",0,128,128],["RED",128,0,0],["MAGENTA",128,0,128],["BROWN",128,128,0],["LGRAY",192,192,192],["DGRAY",128,128,128],["LBLUE",0,0,255],["LGREEN",0,255,0],["LCYAN",0,255,255],["LRED",255,0,0],["LMAGENTA",255,0,255],["YELLOW",255,255,0],["WHITE",255,255,255]]
const PROF={"Miners":"LGRAY","Woodworkers":"YELLOW","Stoneworkers":"WHITE","Rangers":"GREEN","Metalsmiths":"DGRAY","Jewelers":"LGREEN","Craftsdwarfs":"LBLUE","Fishery":"BLUE","Farmers":"BROWN","Engineers":"LRED","Administrators":"MAGENTA","Peasants":"CYAN","Children":"RED","Monarchs":"LMAGENTA","Deceased":"LMAGENTA","JobText":"LCYAN"} # candidate VERIFY VRF-5.5-profession-colours
static func parse_colors(text:String)->Dictionary:
 var out={};var errors=[]
 for s in SLOTS:out[s[0]]=[s[1],s[2],s[3]]
 var lines=text.split("\n")
 for i in lines.size():
  var m=RegEx.create_from_string("^\\[([A-Z]+)_([RGB]):(-?\\d+)\\]$").search(lines[i].strip_edges())
  if m:
   var name=m.get_string(1);var comp="RGB".find(m.get_string(2));var v=int(m.get_string(3))
   if not out.has(name) or v<0 or v>255:errors.append("colors.txt:%d invalid %s fallback slot default"%[i+1,lines[i].strip_edges()]);continue
   out[name][comp]=v
  elif lines[i].strip_edges().begins_with("["):errors.append("colors.txt:%d malformed fallback"%[i+1])
 return {"palette":out,"errors":errors}
static func precedence(u:Dictionary)->String:
 # total order candidate VERIFY: selected>jobtext(surface job only)>deceased>monarch>child>military(profession colour interim)>profession>peasant
 if u.get("selected",false):return "WHITE"
 if u.get("surface","")=="job":return "LCYAN"
 if u.get("deceased",false):return "LMAGENTA"
 if u.get("monarch",false):return "LMAGENTA"
 if u.get("child",false):return "RED"
 return PROF.get(u.get("profession","Peasants"),"CYAN")
