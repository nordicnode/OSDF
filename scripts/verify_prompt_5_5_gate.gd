extends SceneTree
func _init():
 var f=0;var P=load("res://scripts/palette_owner.gd")
 if P.SLOTS.size()!=16:f+=1
 var txt=FileAccess.get_file_as_string("res://data/init/colors.txt");var r=P.parse_colors(txt)
 for s in P.SLOTS:if r.palette[s[0]]!=[s[1],s[2],s[3]]:f+=1
 var bad=P.parse_colors("[BLUE_B:256]\n[RED_R:-1]\n[GREEN_G:99]\n[BOGUS_R:1]\n[broken")
 if bad.palette["BLUE"]!=[0,0,128] or bad.palette["RED"]!=[128,0,0] or bad.palette["GREEN"]!=[0,99,0] or bad.errors.size()<4:f+=1
 if P.precedence({"child":true,"profession":"Miners"})!="RED":f+=1
 if P.precedence({"deceased":true,"monarch":true,"profession":"Miners"})!="LMAGENTA":f+=1
 if P.precedence({"profession":"Miners","surface":"job"})!="LCYAN":f+=1
 if P.precedence({"profession":"Miners","selected":true})!="WHITE":f+=1
 if P.PROF.size()!=16:f+=1
 print("PROMPT_5_5_GATE ", "PASS" if f==0 else "FAIL", " PARTIAL palette pinned profession VERIFY fails=",f);quit(1 if f else 0)
