class_name TitleCellMap
extends RefCounted
## Prompt 10.4 sole owner interim candidate project-chosen non-classic.
## Live screenshot-verified screens NOT regressed; conflicts in register.
const TITLE="Dwarf Fortress"; const VERSION="Version 0.47.05"
const ABOUT_PLACEHOLDER="[About text not yet transcribed from 0.47.05.]"
const EMPTY="No saved worlds."; const MODE_UNAVAILABLE="[Mode unavailable.]"
const MODES=["Dwarf Fortress","Adventure Mode","Legends Mode"]
static func offset(cols:int,rows:int)->Vector2i: return Vector2i(maxi(0,(cols-80)/2),maxi(0,(rows-25)/2))
static func click_to_map(cell:Vector2i,cols:int,rows:int)->Vector2i:
 var o=offset(cols,rows); var m=cell-o
 return m if m.x>=0 and m.x<80 and m.y>=0 and m.y<25 else Vector2i(-1,-1)
static func title_cells(entries:Array,sel:int)->Array:
 var c=[{"text":TITLE,"col":34,"row":2,"color":"WHITE"},{"text":VERSION,"col":33,"row":3,"color":"LGRAY"}]
 for i in mini(6,entries.size()): c.append({"text":str(entries[i]).substr(0,57),"col":20,"row":7+2*i,"color":"LGRAY","selected":i==sel})
 return c
static func about_cells()->Array: return [{"text":ABOUT_PLACEHOLDER,"col":5,"row":3,"color":"LGRAY"},{"text":"Esc: Return","col":5,"row":24,"color":"LGRAY"}]
static func esc_title()->String: return "inert"
static func quit()->String: return "exit_immediately_no_confirmation"
static func classify(f:Dictionary)->String:
 if f.get("unreadable",false): return "unreadable"
 if f.get("valid_world",false): return "valid"
 if f.get("looks_world",false): return "corrupt"
 return "non_world"
static func byte_less(a:String,b:String)->bool:
 var x=a.to_utf8_buffer(); var y=b.to_utf8_buffer()
 for i in mini(x.size(),y.size()):
  if x[i]!=y[i]: return x[i]<y[i]
 return x.size()<y.size()
static func world_rows(folders:Array)->Array:
 var vis=[]
 for f in folders:
  var cl=classify(f)
  if cl=="non_world" or cl=="unreadable": continue # hide, never mutate/delete
  vis.append(f)
 vis.sort_custom(func(a,b):
  var ra=_region_num(a.name); var rb=_region_num(b.name)
  if ra>=0 and rb>=0 and ra!=rb: return ra<rb
  if (ra>=0)!=(rb>=0): return ra>=0
  # identical tick clones: branch/generation then byte-wise name; never mtime/locale/fs
  if int(a.get("commit_tick",0))!=int(b.get("commit_tick",0)): return false # region order primary; date displayed only
  if str(a.get("branch",""))!=str(b.get("branch","")): return byte_less(str(a.get("branch","")),str(b.get("branch","")))
  return byte_less(str(a.name),str(b.name)))
 # disambiguate identical after 24 truncation
 var counts={}
 for f in vis: counts[str(f.name).substr(0,24)]=int(counts.get(str(f.name).substr(0,24),0))+1
 var seen={}; var rows=[]
 for i in vis.size():
  var f=vis[i]; var disp=str(f.name).substr(0,24)
  if counts[disp]>1:
   seen[disp]=int(seen.get(disp,0))+1
   disp=disp.substr(0,20)+"~"+str(seen[disp]) # shown disambiguator candidate interim
  rows.append({"marker":"*" if f.get("active",false) else " ","marker_col":2,"name":disp,"full_name":f.name,"col":4,"width":24,"row":3+i,"class":classify(f),"date_source":"commit_tick_header","commit_tick":int(f.get("commit_tick",0)),"loadable":classify(f)=="valid"})
 return rows
static func _region_num(n:String)->int:
 if not n.begins_with("region"): return -1
 var s=n.substr(6); return int(s) if s.is_valid_int() else -1
static func empty_cells()->Array: return [{"text":"Start Playing","col":2,"row":1,"color":"WHITE"},{"text":EMPTY,"col":4,"row":3,"color":"LGRAY"},{"text":"Enter: Select  Esc: Return","col":2,"row":24,"color":"LGRAY"}]
static func mode_rows(active:bool)->Array:
 var r=[]; var labels=MODES if active else ["Dwarf Fortress","Legends Mode"] # unenterable absent never greyed candidate
 for i in labels.size(): r.append({"text":labels[i],"col":4,"row":3+i,"color":"LGRAY"})
 return r
static func continue_target()->String: return "opens_list_never_mtime"
