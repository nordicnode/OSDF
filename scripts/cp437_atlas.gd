class_name CP437Atlas
extends RefCounted

## Prompt 4.4 sole owner: CP437 byte-index atlas + classic tileset format.
## Glyph identity is a CP437 byte 0..255 only; Unicode below is reference/display only,
## never identity in data/raws/saves/exports/look. All unpinned rows candidate/
## project-chosen/non-classic behind VRF-4.4-* (owner 4.4, deadline before 4.4 sends,
## carried to Prompt 28.9 sweep before first consumer; PARTIAL, never pass).
## Stored form (SP1): saved tiles store byte + fg/bg colour indices only; no tileset
## identity/atlas coords/pixels/codepoint. Commit point = save write; exactly-once:
## load restores byte/colour verbatim, tileset swap changes drawing only.
const IDS: Array[String] = ["VRF-4.4-magenta-key-threshold","VRF-4.4-grey-multiply-formula","VRF-4.4-near-white-threshold","VRF-4.4-alpha-rule","VRF-4.4-deadline-self-1","VRF-4.4-byte-table-source","VRF-4.4-tileset-fallback-errorlog","VRF-4.4-blank-bytes","VRF-4.4-accented-bytes","VRF-4.4-save-byte-colour"]
const KEY_TOLERANCE := 0 # VRF-4.4-magenta-key-threshold interim verbatim
const NEAR_WHITE_SNAP := 0 # VRF-4.4-near-white-threshold interim verbatim
const ERRORLOG_PATH := "user://errorlog.txt"
# 256 rows: [byte, displayed CP437 character (reference only), classic raw alias]
const TABLE: Array = [
	[0, "", ""],
	[1, "☺", ""],
	[2, "☻", ""],
	[3, "♥", ""],
	[4, "♦", ""],
	[5, "♣", ""],
	[6, "♠", ""],
	[7, "•", ""],
	[8, "◘", ""],
	[9, "○", ""],
	[10, "◙", ""],
	[11, "♂", ""],
	[12, "♀", ""],
	[13, "♪", ""],
	[14, "♫", ""],
	[15, "☼", ""],
	[16, "►", ""],
	[17, "◄", ""],
	[18, "↕", ""],
	[19, "‼", ""],
	[20, "¶", ""],
	[21, "§", ""],
	[22, "▬", ""],
	[23, "↨", ""],
	[24, "↑", ""],
	[25, "↓", ""],
	[26, "→", ""],
	[27, "←", ""],
	[28, "∟", ""],
	[29, "↔", ""],
	[30, "▲", ""],
	[31, "▼", ""],
	[32, " ", ""],
	[33, "!", ""],
	[34, "\"", ""],
	[35, "#", ""],
	[36, "$", ""],
	[37, "%", ""],
	[38, "&", ""],
	[39, "'", ""],
	[40, "(", ""],
	[41, ")", ""],
	[42, "*", ""],
	[43, "+", ""],
	[44, ",", ""],
	[45, "-", ""],
	[46, ".", ""],
	[47, "/", ""],
	[48, "0", ""],
	[49, "1", ""],
	[50, "2", ""],
	[51, "3", ""],
	[52, "4", ""],
	[53, "5", ""],
	[54, "6", ""],
	[55, "7", ""],
	[56, "8", ""],
	[57, "9", ""],
	[58, ":", ""],
	[59, ";", ""],
	[60, "<", ""],
	[61, "=", ""],
	[62, ">", ""],
	[63, "?", ""],
	[64, "@", ""],
	[65, "A", ""],
	[66, "B", ""],
	[67, "C", ""],
	[68, "D", ""],
	[69, "E", ""],
	[70, "F", ""],
	[71, "G", ""],
	[72, "H", ""],
	[73, "I", ""],
	[74, "J", ""],
	[75, "K", ""],
	[76, "L", ""],
	[77, "M", ""],
	[78, "N", ""],
	[79, "O", ""],
	[80, "P", ""],
	[81, "Q", ""],
	[82, "R", ""],
	[83, "S", ""],
	[84, "T", ""],
	[85, "U", ""],
	[86, "V", ""],
	[87, "W", ""],
	[88, "X", ""],
	[89, "Y", ""],
	[90, "Z", ""],
	[91, "[", ""],
	[92, "\\", ""],
	[93, "]", ""],
	[94, "^", ""],
	[95, "_", ""],
	[96, "`", ""],
	[97, "a", ""],
	[98, "b", ""],
	[99, "c", ""],
	[100, "d", ""],
	[101, "e", ""],
	[102, "f", ""],
	[103, "g", ""],
	[104, "h", ""],
	[105, "i", ""],
	[106, "j", ""],
	[107, "k", ""],
	[108, "l", ""],
	[109, "m", ""],
	[110, "n", ""],
	[111, "o", ""],
	[112, "p", ""],
	[113, "q", ""],
	[114, "r", ""],
	[115, "s", ""],
	[116, "t", ""],
	[117, "u", ""],
	[118, "v", ""],
	[119, "w", ""],
	[120, "x", ""],
	[121, "y", ""],
	[122, "z", ""],
	[123, "{", ""],
	[124, "|", ""],
	[125, "}", ""],
	[126, "~", ""],
	[127, "⌂", ""],
	[128, "Ç", ""],
	[129, "ü", ""],
	[130, "é", ""],
	[131, "â", ""],
	[132, "ä", ""],
	[133, "à", ""],
	[134, "å", ""],
	[135, "ç", ""],
	[136, "ê", ""],
	[137, "ë", ""],
	[138, "è", ""],
	[139, "ï", ""],
	[140, "î", ""],
	[141, "ì", ""],
	[142, "Ä", ""],
	[143, "Å", ""],
	[144, "É", ""],
	[145, "æ", ""],
	[146, "Æ", ""],
	[147, "ô", ""],
	[148, "ö", ""],
	[149, "ò", ""],
	[150, "û", ""],
	[151, "ù", ""],
	[152, "ÿ", ""],
	[153, "Ö", ""],
	[154, "Ü", ""],
	[155, "¢", ""],
	[156, "£", ""],
	[157, "¥", ""],
	[158, "₧", ""],
	[159, "ƒ", ""],
	[160, "á", ""],
	[161, "í", ""],
	[162, "ó", ""],
	[163, "ú", ""],
	[164, "ñ", ""],
	[165, "Ñ", ""],
	[166, "ª", ""],
	[167, "º", ""],
	[168, "¿", ""],
	[169, "⌐", ""],
	[170, "¬", ""],
	[171, "½", ""],
	[172, "¼", ""],
	[173, "¡", ""],
	[174, "«", ""],
	[175, "»", ""],
	[176, "░", ""],
	[177, "▒", ""],
	[178, "▓", ""],
	[179, "│", ""],
	[180, "┤", ""],
	[181, "╡", ""],
	[182, "╢", ""],
	[183, "╖", ""],
	[184, "╕", ""],
	[185, "╣", ""],
	[186, "║", ""],
	[187, "╗", ""],
	[188, "╝", ""],
	[189, "╜", ""],
	[190, "╛", ""],
	[191, "┐", ""],
	[192, "└", ""],
	[193, "┴", ""],
	[194, "┬", ""],
	[195, "├", ""],
	[196, "─", ""],
	[197, "┼", ""],
	[198, "╞", ""],
	[199, "╟", ""],
	[200, "╚", ""],
	[201, "╔", ""],
	[202, "╩", ""],
	[203, "╦", ""],
	[204, "╠", ""],
	[205, "═", ""],
	[206, "╬", ""],
	[207, "╧", ""],
	[208, "╨", ""],
	[209, "╤", ""],
	[210, "╥", ""],
	[211, "╙", ""],
	[212, "╘", ""],
	[213, "╒", ""],
	[214, "╓", ""],
	[215, "╫", ""],
	[216, "╪", ""],
	[217, "┘", ""],
	[218, "┌", ""],
	[219, "█", ""],
	[220, "▄", ""],
	[221, "▌", ""],
	[222, "▐", ""],
	[223, "▀", ""],
	[224, "α", ""],
	[225, "ß", ""],
	[226, "Γ", ""],
	[227, "π", ""],
	[228, "Σ", ""],
	[229, "σ", ""],
	[230, "µ", ""],
	[231, "τ", ""],
	[232, "Φ", ""],
	[233, "Θ", ""],
	[234, "Ω", ""],
	[235, "δ", ""],
	[236, "∞", ""],
	[237, "φ", ""],
	[238, "ε", ""],
	[239, "∩", ""],
	[240, "≡", ""],
	[241, "±", ""],
	[242, "≥", ""],
	[243, "≤", ""],
	[244, "⌠", ""],
	[245, "⌡", ""],
	[246, "÷", ""],
	[247, "≈", ""],
	[248, "°", ""],
	[249, "∙", ""],
	[250, "·", ""],
	[251, "√", ""],
	[252, "ⁿ", ""],
	[253, "²", ""],
	[254, "■", ""],
	[255, "", ""],
]
const ACCENTED: Dictionary = {"ä":132,"ë":137,"Ü":154,"ñ":164,"Ä":142,"ö":148,"Ö":153,"ü":129,"é":130,"à":133,"å":134,"ç":135,"ê":136,"è":138,"ï":139,"î":140,"ì":141,"Å":143,"É":144,"æ":145,"Æ":146,"ô":147,"ò":149,"û":150,"ù":151,"ÿ":152,"á":160,"í":161,"ó":162,"ú":163,"Ñ":165}

static func dump_table() -> Array: return TABLE.duplicate(true)
static func char_for_byte(b:int) -> String:
	return TABLE[b][1] if b>=0 and b<256 else ""
static func byte_for_char(c:String) -> int:
	for row in TABLE:
		if row[1]==c and c!="": return int(row[0])
	return -1
## Raw tile token: byte number ("254") or quoted/bare character ("'■'" / "■") -> same byte.
## Unresolvable = load error naming the raw, never silent ?/space.
static func resolve_tile_token(token:String, raw_name:String) -> Dictionary:
	var t:=token.strip_edges()
	if t.length()>=2 and t.begins_with("'") and t.ends_with("'"): t=t.substr(1,t.length()-2)
	if t.is_valid_int():
		var b:=int(t)
		if b>=0 and b<=255: return {"ok":true,"byte":b}
	elif t.length()==1:
		var b:=byte_for_char(t)
		if b>=0: return {"ok":true,"byte":b}
	return {"ok":false,"byte":-1,"error":"Unresolvable tile token '%s' in raw %s" % [token,raw_name]}
## Bytes 0 and 255 blank interim (VRF-4.4-blank-bytes): never leak decorative cells.
static func is_blank_byte(b:int) -> bool: return b==0 or b==255
## Mask maths interim verbatim. fg/bg are Vector3i rgb8.
static func mask_pixel(r:int,g:int,b:int,a:int,fg:Vector3i,bg:Vector3i) -> Vector3i:
	if a==0: return bg # VRF-4.4-alpha-rule: alpha 0 key; 1..255 opaque, weight 0
	if r==255 and g==0 and b==255: return bg # magenta key tolerance 0
	var v:int=(r+g+b)/3 # floor for non-negative; VRF-4.4-grey-multiply-formula
	return Vector3i(_mul(fg.x,v),_mul(fg.y,v),_mul(fg.z,v))
static func _mul(c:int,v:int) -> int:
	return clampi(int(floor(float(c)*float(v)/255.0+0.5)),0,255)
## Tileset geometry: 16x16 grid byte order; reject non-multiple-of-16 to errorlog.
static func validate_dimensions(w:int,h:int,path:String) -> Dictionary:
	if w%16!=0 or h%16!=0 or w<=0 or h<=0:
		var line:="Tileset rejected: %s dimensions %dx%d not exact multiple of 16" % [path,w,h]
		append_errorlog(line)
		return {"ok":false,"error":line,"tile_w":0,"tile_h":0}
	return {"ok":true,"error":"","tile_w":w/16,"tile_h":h/16}
static func append_errorlog(line:String) -> void:
	var f:=FileAccess.open(ERRORLOG_PATH,FileAccess.READ_WRITE)
	if f==null: f=FileAccess.open(ERRORLOG_PATH,FileAccess.WRITE)
	if f!=null:
		f.seek_end(); f.store_line(line); f.close()
## Load BMP/PNG tileset; missing/unreadable/unsupported -> errorlog + failure dict,
## no dialog, no crash, no generated replacement (fallback VRF-4.4-tileset-fallback-errorlog).
static func load_tileset(path:String) -> Dictionary:
	var ext:=path.get_extension().to_lower()
	if ext!="png" and ext!="bmp":
		var e:="Tileset rejected: %s unsupported format .%s" % [path,ext]; append_errorlog(e)
		return {"ok":false,"error":e}
	var img:=Image.new()
	var err:=img.load(path) if not path.begins_with("res://") else img.load(ProjectSettings.globalize_path(path))
	if err!=OK or img.is_empty():
		var e2:="Tileset rejected: %s missing or unreadable (error %d)" % [path,err]; append_errorlog(e2)
		return {"ok":false,"error":e2}
	var v:=validate_dimensions(img.get_width(),img.get_height(),path)
	if not v["ok"]: return v
	v["image"]=img; return v
## Render one byte cell from source pixels through mask maths (redraw from source,
## never recolour coloured bitmap). Blank bytes = solid bg.
static func render_cell(img:Image,byte:int,fg:Vector3i,bg:Vector3i) -> Image:
	var tw:=img.get_width()/16; var th:=img.get_height()/16
	var out:=Image.create_empty(tw,th,false,Image.FORMAT_RGBA8)
	var ox:=(byte%16)*tw; var oy:=(byte/16)*th
	for y in range(th):
		for x in range(tw):
			if is_blank_byte(byte):
				out.set_pixel(x,y,Color8(bg.x,bg.y,bg.z,255))
			else:
				var p:=img.get_pixel(ox+x,oy+y)
				var m:=mask_pixel(int(round(p.r*255)),int(round(p.g*255)),int(round(p.b*255)),int(round(p.a*255)),fg,bg)
				out.set_pixel(x,y,Color8(m.x,m.y,m.z,255))
	return out
## Save schema: byte + colour indices only.
static func serialize_tile(byte:int,fg:int,bg:int) -> Dictionary:
	return {"byte":byte&255,"fg":fg&15,"bg":bg&15}
static func audit_text(text:String) -> Dictionary:
	var bad:Array[String]=[]
	for i in range(text.length()):
		var c:=text.substr(i,1)
		if byte_for_char(c)<0 and c!=" ": bad.append(c)
	return {"ok":bad.is_empty(),"unresolvable":bad}
