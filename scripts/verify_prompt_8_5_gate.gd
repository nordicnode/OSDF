extends SceneTree
func _init():
 var f=NameFieldCatalogue.name_fields(); assert(f.size()==36)
 for field in ["fortress","nickname","note-text","seed","hotkey-name-1"]:
  var mx=256 if field=="note-text" else 32
  var cur="A".repeat(mx); assert(NameFieldCatalogue.try_append(field,cur,"B")==cur)
  assert(not NameFieldCatalogue.load_name(field,"A".repeat(mx+1))["ok"])
 var cl=NameFieldCatalogue.typed_search_claimants(); assert(cl.size()==16)
 assert(not TypedSearchNumeric.has_search("unlisted_screen"))
 assert(TypedSearchNumeric.route_letter("unlisted_screen","a")=="hotkey_or_nothing")
 var n=NameFieldCatalogue.numeric_rows(); assert(n.size()==5)
 for r in n:
  if r["field"]!="worldgen-seed": assert(NameFieldCatalogue.confirm_numeric(r["field"],str(int(r["min"])-1),7)==int(r["min"]))
  if r["field"]!="worldgen-seed": assert(NameFieldCatalogue.confirm_numeric(r["field"],str(int(r["max"])+1),7)==int(r["max"]))
  assert(NameFieldCatalogue.confirm_numeric(r["field"],"",7)==7)
 assert(NameFieldCatalogue.confirm_numeric("manager-order-quantity","0007",1)==7)
 assert(not NameFieldCatalogue.resolve_field("mystery","name")["ok"])
 var reg=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 for r in f: assert(reg.count("ID: "+r["vrf"]+"\n")==1)
 for r in n: assert(reg.count("ID: "+r["vrf"]+"\n")==1)
 print("PROMPT_8_5_GATE PASS PARTIAL name36 claimants16 numeric5")
 quit(0)
