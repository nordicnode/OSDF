class_name ColourCensus
extends RefCounted
# Prompt 5.4 sole owner. Anchor = shipped data/init/colors.txt (named source),
# never renderer constants. Exceptions: none pinned; safe default none ships.
const NAMES=["BLACK","BLUE","GREEN","CYAN","RED","MAGENTA","BROWN","LGRAY","DGRAY","LBLUE","LGREEN","LCYAN","LRED","LMAGENTA","YELLOW","WHITE"]
const SCREENS=["fortress","menu","announcements","legends","arena","title","worldgen"]
static func anchor() -> Array:
 var txt=FileAccess.get_file_as_string("res://data/init/colors.txt"); var out=[]
 for n in NAMES:
  var rgb=[]
  for ch in ["R","G","B"]:
   var m=RegEx.create_from_string("\\[%s_%s:(\\d+)\\]"%[n,ch]).search(txt)
   rgb.append(int(m.get_string(1)) if m else -1)
  out.append({"name":n,"rgb":rgb})
 return out
static func census_image(img:Image,palette:Array) -> Dictionary:
 var allowed={}; for p in palette: allowed[Vector3i(p.rgb[0],p.rgb[1],p.rgb[2])]=p.name
 var counts={}
 for y in img.get_height(): for x in img.get_width():
  var c=img.get_pixel(x,y); var k=Vector3i(roundi(c.r*255),roundi(c.g*255),roundi(c.b*255))
  counts[k]=int(counts.get(k,0))+1
 var off=[]
 for k in counts: if not allowed.has(k): off.append({"rgb":k,"pixels":counts[k]})
 return {"w":img.get_width(),"h":img.get_height(),"distinct":counts.size(),"values":counts.keys(),"off_palette":off}
static func black_fg_scan(cells:Array) -> Array: # cells {x,y,fg_name,text}
 var hits=[]; for c in cells: if c.fg_name=="BLACK" and str(c.text).strip_edges()!="": hits.append(c)
 return hits # unmatched (no pinned exceptions) -> PARTIAL
static func alternate_map(alt:Array) -> Dictionary: # default rgb -> alt rgb, set moves as set
 var a=anchor(); var m={}
 for i in 16: m[Vector3i(a[i].rgb[0],a[i].rgb[1],a[i].rgb[2])]=Vector3i(alt[i].rgb[0],alt[i].rgb[1],alt[i].rgb[2])
 return m
