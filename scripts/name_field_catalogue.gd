class_name NameFieldCatalogue
extends RefCounted
## Prompt 8.5 PARTIAL sole owner three closed tables. Maxima/ranges interim
## candidate/project-chosen non-classic behind VRF-8.5-*; refusal not truncation;
## numeric clamp never wrap/reject. Typed search closed: unlisted=no search.
const CATS=["fortress","group","nickname","custom-profession","note-name","note-text","patrol-route","burrow","stockpile","location","squad","uniform","work-order","macro","animal","building","zone","adventurer","world-name","seed"]
static func name_fields() -> Array:
 var out=[]
 for c in CATS: out.append({"field":c,"max":256 if c=="note-text" else 32,"chars":"cp437_text" if c in ["note-name","note-text"] else "name_text","diacritic":"refused_in_name_fields_interim_8.9","limit":"refuse_append_0_stored_unchanged","vrf":"VRF-8.5-max-"+c})
 for i in range(1,17): out.append({"field":"hotkey-name-%d"%i,"max":32,"chars":"printable_ascii_32_126","diacritic":"refused","limit":"refuse_append_0_stored_unchanged","vrf":"VRF-8.5-max-hotkey-name-%d"%i})
 return out # count 36 stated
static func later_nameables() -> Dictionary:
 return {"temple":"location_row","guildhall":"location_row","tavern":"location_row","library":"location_row","instrument":"owner_prompt_composition","composition":"owner_prompt_composition"}
static func try_append(field:String,current:String,add:String) -> String:
 for r in name_fields():
  if r["field"]==field:
   if current.length()+add.length()>int(r["max"]): return current
   return current+add
 return current # unknown field defect: refuse
static func load_name(field:String,value:String) -> Dictionary:
 for r in name_fields():
  if r["field"]==field:
   if value.length()>int(r["max"]): return {"ok":false,"value":"","error":"over_maximum_refused_whole:"+field}
   return {"ok":true,"value":value}
 return {"ok":false,"value":"","error":"no_row:"+field}
static func typed_search_claimants() -> Array:
 # 16 accounted: legends evidenced, manager no binding, 14 claimants explicit
 var out=[{"claimant":"legends","search":true,"evidence":"interface.txt LEGENDS_STRING_FILTER f"},{"claimant":"manager","search":false,"evidence":"no filter binding interface.txt; claim corrected"}]
 for c in ["71.3","98.5","99.7","151.6","193.5","201.7","204.5","205.6","206.5","209.5","210.5","212.5","212.6","285.5"]:
  out.append({"claimant":c,"search":false,"evidence":"no quoted 0.47.05 typed-search evidence; flagged v50-risk, ships no box until verified, claim corrected in effect"})
 return out
static func numeric_rows() -> Array:
 return [
  {"field":"manager-order-quantity","min":1,"max":9999,"vrf":"VRF-8.5-range-manager-order-quantity"},
  {"field":"stockpile-maxima","min":0,"max":9999,"vrf":"VRF-8.5-range-stockpile-maxima"},
  {"field":"profile-bounds","min":0,"max":9999,"vrf":"VRF-8.5-range-profile-bounds"},
  {"field":"worldgen-seed","min":-2147483648,"max":2147483647,"vrf":"VRF-8.5-range-worldgen-seed"},
  {"field":"export-dimensions","min":1,"max":1000,"vrf":"VRF-8.5-range-export-dimensions"}] # count 5
static func confirm_numeric(field:String,text:String,previous:int) -> int:
 if text=="": return previous
 for r in numeric_rows():
  if r["field"]==field: return clampi(int(text),int(r["min"]),int(r["max"]))
 return previous
static func resolve_field(screen:String,kind:String) -> Dictionary:
 # every field resolves name/search/numeric or audit error naming screen
 if kind=="name":
  for r in name_fields():
   if r["field"]==screen: return {"ok":true,"table":"name"}
 if kind=="numeric":
  for r in numeric_rows():
   if r["field"]==screen: return {"ok":true,"table":"numeric"}
 if kind=="search" and TypedSearchNumeric.has_search(screen): return {"ok":true,"table":"search"}
 return {"ok":false,"error":"unresolved_field:"+screen}
