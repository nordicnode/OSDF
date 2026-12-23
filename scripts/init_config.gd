class_name InitConfig
extends RefCounted

## Classic Dwarf Fortress 0.47.05 data/init/init.txt configuration loader & persister.
## Loaded at startup from res://data/init/init.txt with optional user override at
## user://data/init/init.txt for persisted classic music settings ([SOUND], [VOLUME]).
## Mouse availability is strictly a configuration setting ([MOUSE:YES] / [MOUSE:NO])
## and never an in-game toggle.

const FpsMeasurementScript = preload("res://scripts/fps_measurement.gd")
const DEFAULT_INIT_TXT_PATH := "res://data/init/init.txt"
const USER_INIT_TXT_PATH := "user://data/init/init.txt"
const DEFAULT_MOUSE_ENABLED := true
const DEFAULT_INTRO_ENABLED := true
const DEFAULT_MUSIC_ENABLED := true
const DEFAULT_MUSIC_VOLUME := 255
const MIN_MUSIC_VOLUME := 0
const MAX_MUSIC_VOLUME := 255
## Classic DF 0.47.05 indicator tokens in data/init/init.txt:
##   [FPS:NO] (default off) / [FPS:YES] -> pinned top-left (0, 0) "FPS: <sim> (<gfx>)"
##   [SHOW_IDLERS:YES] / [IDLERS:TOP|BOTTOM|OFF] -> live "Idlers: <n>" at classic TOP/BOTTOM edge of map
const DEFAULT_FPS_ENABLED := false
const DEFAULT_SIM_FPS_CAP := 100 # [FPS_CAP:100] 0=uncapped (Prompt 14)
const DEFAULT_GFX_FPS_CAP := 50 # [G_FPS_CAP:50]
const DEFAULT_IDLERS_MODE := "TOP"
const DEFAULT_WINDOWED_FONT := "cp437_8x12.png"
const DEFAULT_FULLSCREEN_FONT := "cp437_10x12.png"
const DEFAULT_WEATHER_ENABLED := true
const DEFAULT_TEMPERATURE_ENABLED := true # [TEMPERATURE:YES] genuine init
const DEFAULT_PRINT_MODE := "2D" # [PRINT_MODE:2D] genuine init
const DEFAULT_TEXTURE_PARAM := "LINEAR" # [TEXTURE_PARAM:LINEAR] genuine init default
const DEFAULT_ZOOM_SPEED := 10 # [ZOOM_SPEED:10] grid units per wheel notch
const DEFAULT_TRUETYPE := "24" # [TRUETYPE:24] TTF when cell_h >= 24; YES/NO force
const DEFAULT_WINDOWED := true # [WINDOWED:YES]
const DEFAULT_WINDOWED_X := 80 # [WINDOWEDX:80] grid columns
const DEFAULT_WINDOWED_Y := 25 # [WINDOWEDY:25] grid rows
const DEFAULT_RESIZABLE := true
const DEFAULT_BLACK_SPACE := true

static var _initialized: bool = false
static var _mouse_enabled: bool = DEFAULT_MOUSE_ENABLED
static var _intro_enabled: bool = DEFAULT_INTRO_ENABLED
static var _music_enabled: bool = DEFAULT_MUSIC_ENABLED
static var _music_volume: int = DEFAULT_MUSIC_VOLUME
static var _fps_enabled: bool = DEFAULT_FPS_ENABLED
static var _sim_fps_cap: int = DEFAULT_SIM_FPS_CAP
static var _gfx_fps_cap: int = DEFAULT_GFX_FPS_CAP
static var _idlers_mode: String = DEFAULT_IDLERS_MODE
static var _windowed_font: String = DEFAULT_WINDOWED_FONT
static var _fullscreen_font: String = DEFAULT_FULLSCREEN_FONT
static var _weather_enabled: bool = DEFAULT_WEATHER_ENABLED
static var _temperature_enabled: bool = DEFAULT_TEMPERATURE_ENABLED
static var _print_mode: String = DEFAULT_PRINT_MODE
static var _texture_param: String = DEFAULT_TEXTURE_PARAM
static var _zoom_speed: int = DEFAULT_ZOOM_SPEED
static var _truetype: String = DEFAULT_TRUETYPE
static var _windowed: bool = DEFAULT_WINDOWED
static var _windowed_x: int = DEFAULT_WINDOWED_X
static var _windowed_y: int = DEFAULT_WINDOWED_Y
static var _resizable: bool = DEFAULT_RESIZABLE
static var _black_space: bool = DEFAULT_BLACK_SPACE
static var _loaded_from_path: String = ""
static var _load_errors: Array[String] = []


static func init_config(path: String = DEFAULT_INIT_TXT_PATH) -> Dictionary:
	if _initialized and path == _loaded_from_path:
		return {
			"ok": _load_errors.is_empty(),
			"path": _loaded_from_path,
			"mouse_enabled": _mouse_enabled,
			"intro_enabled": _intro_enabled,
			"music_enabled": _music_enabled,
			"music_volume": _music_volume,
			"fps_enabled": _fps_enabled,
			"sim_fps_cap": _sim_fps_cap,
			"gfx_fps_cap": _gfx_fps_cap,
			"idlers_mode": _idlers_mode,
			"windowed_font": _windowed_font,
			"fullscreen_font": _fullscreen_font,
			"weather_enabled": _weather_enabled,
			"zoom_speed": _zoom_speed,
			"truetype": _truetype,
			"errors": _load_errors.duplicate(),
		}
	return load_init_txt(path)


static func is_weather_enabled() -> bool:
	if not _initialized:
		init_config()
	return _weather_enabled


static func is_temperature_enabled() -> bool:
	return _temperature_enabled

static func get_print_mode() -> String:
	return _print_mode

static func get_texture_param() -> String:
	if not _initialized:
		init_config()
	return _texture_param

static func set_weather_enabled(enabled: bool) -> bool:
	if not _initialized:
		init_config()
	_weather_enabled = enabled
	return _weather_enabled


static func is_mouse_enabled() -> bool:
	if not _initialized:
		init_config()
	return _mouse_enabled


static func launch_window_size(cell_w: int = 8, cell_h: int = 12) -> Vector2i:
	if not _initialized:
		init_config()
	return Vector2i(maxi(1,_windowed_x)*cell_w, maxi(1,_windowed_y)*cell_h)
static func is_windowed() -> bool:
	if not _initialized:
		init_config()
	return _windowed
static func is_resizable() -> bool:
	if not _initialized:
		init_config()
	return _resizable
static func is_intro_enabled() -> bool:
	if not _initialized:
		init_config()
	return _intro_enabled


static func is_music_enabled() -> bool:
	if not _initialized:
		init_config()
	return _music_enabled


static func get_music_volume() -> int:
	if not _initialized:
		init_config()
	return _music_volume


static func is_fps_enabled() -> bool:
	if not _initialized:
		init_config()
	return _fps_enabled


static func set_fps_enabled(enabled: bool) -> bool:
	if not _initialized:
		init_config()
	_fps_enabled = enabled
	return _fps_enabled


static func get_sim_fps_cap() -> int:
	if not _initialized:
		init_config()
	return _sim_fps_cap
static func set_sim_fps_cap(v: int) -> int:
	if not _initialized:
		init_config()
	_sim_fps_cap = 0 if v <= 0 else clampi(v, 5, 1000)
	return _sim_fps_cap
static func get_gfx_fps_cap() -> int:
	if not _initialized:
		init_config()
	return _gfx_fps_cap
static func set_gfx_fps_cap(v: int) -> int:
	if not _initialized:
		init_config()
	_gfx_fps_cap = clampi(v, 1, 1000)
	return _gfx_fps_cap
static func get_idlers_mode() -> String:
	if not _initialized:
		init_config()
	return _idlers_mode


static func is_idlers_enabled() -> bool:
	return get_idlers_mode() != "OFF"


static func set_idlers_mode(mode: String) -> String:
	if not _initialized:
		init_config()
	var m: String = mode.strip_edges().to_upper()
	if m == "YES" or m == "TOP":
		_idlers_mode = "TOP"
	elif m == "BOTTOM":
		_idlers_mode = "BOTTOM"
	elif m == "NO" or m == "OFF":
		_idlers_mode = "OFF"
	else:
		_idlers_mode = DEFAULT_IDLERS_MODE
	return _idlers_mode


static func get_windowed_font() -> String:
	if not _initialized:
		init_config()
	return _windowed_font


static func get_fullscreen_font() -> String:
	if not _initialized:
		init_config()
	return _fullscreen_font


static func get_zoom_speed() -> int:
	if not _initialized:
		init_config()
	return _zoom_speed


static func get_truetype() -> String:
	if not _initialized:
		init_config()
	return _truetype


static func set_truetype(v: String) -> String:
	if not _initialized:
		init_config()
	_truetype = v.strip_edges().to_upper()
	return _truetype


static func resolve_font_path(font_name: String) -> String:
	var cleaned: String = font_name.strip_edges()
	if cleaned.is_empty():
		return "res://assets/fonts/%s" % DEFAULT_WINDOWED_FONT
	if cleaned.begins_with("res://"):
		return cleaned
	# Genuine DF font names map to the local sheets (8x12 windowed,
	# 10x12 fullscreen curses_800x600).
	if cleaned == "curses_640x300.png":
		cleaned = "cp437_8x12.png"
	elif cleaned == "curses_800x600.png":
		cleaned = "cp437_10x12.png"
	var candidate: String = "res://assets/fonts/%s" % cleaned
	if ResourceLoader.exists(candidate):
		return candidate
	return "res://assets/fonts/%s" % DEFAULT_WINDOWED_FONT


static func set_music_enabled(enabled: bool, persist: bool = true) -> bool:
	if not _initialized:
		init_config()
	_music_enabled = enabled
	if persist:
		save_user_init_txt()
	return _music_enabled


static func set_music_volume(volume: int, persist: bool = true) -> int:
	if not _initialized:
		init_config()
	_music_volume = clampi(volume, MIN_MUSIC_VOLUME, MAX_MUSIC_VOLUME)
	if persist:
		save_user_init_txt()
	return _music_volume


static func get_loaded_path() -> String:
	if not _initialized:
		init_config()
	return _loaded_from_path


static func get_load_errors() -> Array[String]:
	if not _initialized:
		init_config()
	return _load_errors.duplicate()


## Pure parser for classic DF 0.47.05 init.txt text.
## Recognizes [MOUSE:YES|NO], [INTRO:YES|NO], [SOUND:YES|NO] (or [MUSIC:YES|NO]),
## [VOLUME:0..255], [FPS:YES|NO], [SHOW_IDLERS:YES|NO|TOP|BOTTOM|OFF] / [IDLERS:TOP|BOTTOM|OFF],
## [FONT:<file>], and [FULLSCREEN_FONT:<file>]; ignores non-bracket comment text.
static func parse_init_txt_string(raw_text: String, source_path: String = "init.txt", log_push_error: bool = false) -> Dictionary:
	var mouse_enabled: bool = DEFAULT_MOUSE_ENABLED
	var intro_enabled: bool = DEFAULT_INTRO_ENABLED
	var music_enabled: bool = DEFAULT_MUSIC_ENABLED
	var music_volume: int = DEFAULT_MUSIC_VOLUME
	var fps_enabled: bool = DEFAULT_FPS_ENABLED
	var sim_fps_cap: int = DEFAULT_SIM_FPS_CAP
	var gfx_fps_cap: int = DEFAULT_GFX_FPS_CAP
	var idlers_mode: String = DEFAULT_IDLERS_MODE
	var windowed_font: String = DEFAULT_WINDOWED_FONT
	var fullscreen_font: String = DEFAULT_FULLSCREEN_FONT
	var weather_enabled: bool = DEFAULT_WEATHER_ENABLED
	var temperature_enabled: bool = DEFAULT_TEMPERATURE_ENABLED
	var print_mode: String = DEFAULT_PRINT_MODE
	var texture_param: String = DEFAULT_TEXTURE_PARAM
	var zoom_speed: int = DEFAULT_ZOOM_SPEED
	var truetype: String = DEFAULT_TRUETYPE
	var windowed: bool = DEFAULT_WINDOWED
	var windowed_x: int = DEFAULT_WINDOWED_X
	var windowed_y: int = DEFAULT_WINDOWED_Y
	var resizable: bool = DEFAULT_RESIZABLE
	var black_space: bool = DEFAULT_BLACK_SPACE
	var seen_keys: Dictionary = {}
	var errors: Array[String] = []

	var lines: PackedStringArray = raw_text.replace("\r\n", "\n").replace("\r", "\n").split("\n")
	for idx in range(lines.size()):
		var line_no: int = idx + 1
		var line: String = lines[idx]
		var pos: int = 0
		var n: int = line.length()
		while pos < n:
			var open_idx: int = line.find("[", pos)
			if open_idx == -1:
				break
			var close_idx: int = line.find("]", open_idx + 1)
			if close_idx == -1:
				var msg_unclosed: String = "%s:%d: Malformed token (missing closing ']'): '%s'" % [source_path, line_no, line.strip_edges()]
				errors.append(msg_unclosed)
				if log_push_error:
					push_error("init.txt parse error: %s" % msg_unclosed)
				break
			var body: String = line.substr(open_idx + 1, close_idx - open_idx - 1)
			pos = close_idx + 1

			var colon_idx: int = body.find(":")
			if colon_idx <= 0:
				continue
			var key: String = body.substr(0, colon_idx)
			var val: String = body.substr(colon_idx + 1)
			if key == "MOUSE":
				seen_keys["MOUSE"] = true
				if val == "YES":
					mouse_enabled = true
				elif val == "NO":
					mouse_enabled = false
				else:
					var msg_val: String = "%s:%d: Invalid MOUSE value '%s' (expected YES or NO): '[%s]'" % [source_path, line_no, val, body]
					errors.append(msg_val)
					if log_push_error:
						push_error("init.txt parse error: %s" % msg_val)
					mouse_enabled = DEFAULT_MOUSE_ENABLED
			elif key == "INTRO":
				seen_keys["INTRO"] = true
				if val == "YES":
					intro_enabled = true
				elif val == "NO":
					intro_enabled = false
				else:
					var msg_intro: String = "%s:%d: Invalid INTRO value '%s' (expected YES or NO): '[%s]'" % [source_path, line_no, val, body]
					errors.append(msg_intro)
					if log_push_error:
						push_error("init.txt parse error: %s" % msg_intro)
					intro_enabled = DEFAULT_INTRO_ENABLED
			elif key == "SOUND" or key == "MUSIC":
				seen_keys["SOUND"] = true
				if val == "YES":
					music_enabled = true
				elif val == "NO":
					music_enabled = false
				else:
					var msg_snd: String = "%s:%d: Invalid %s value '%s' (expected YES or NO): '[%s]'" % [source_path, line_no, key, val, body]
					errors.append(msg_snd)
					if log_push_error:
						push_error("init.txt parse error: %s" % msg_snd)
					music_enabled = DEFAULT_MUSIC_ENABLED
			elif key == "VOLUME":
				seen_keys["VOLUME"] = true
				if val.is_valid_int():
					music_volume = clampi(int(val), MIN_MUSIC_VOLUME, MAX_MUSIC_VOLUME)
				else:
					var msg_vol: String = "%s:%d: Invalid VOLUME value '%s' (expected 0..255): '[%s]'" % [source_path, line_no, val, body]
					errors.append(msg_vol)
					if log_push_error:
						push_error("init.txt parse error: %s" % msg_vol)
					music_volume = DEFAULT_MUSIC_VOLUME
			elif key == "FPS":
				seen_keys["FPS"] = true
				if val == "YES":
					fps_enabled = true
				elif val == "NO":
					fps_enabled = false
				else:
					var msg_fps: String = "%s:%d: Invalid FPS value '%s' (expected YES or NO): '[%s]'" % [source_path, line_no, val, body]
					errors.append(msg_fps)
					if log_push_error:
						push_error("init.txt parse error: %s" % msg_fps)
					fps_enabled = DEFAULT_FPS_ENABLED
			elif key == "FPS_CAP":
				seen_keys["FPS_CAP"] = true
				var _pc: Dictionary = FpsMeasurementScript.parse_cap(val, false)
				sim_fps_cap = int(_pc["value"])
				if str(_pc["error"]) != "": errors.append("%s:%d: %s" % [source_path, line_no, str(_pc["error"])])
			elif key == "G_FPS_CAP":
				seen_keys["G_FPS_CAP"] = true
				var _pg: Dictionary = FpsMeasurementScript.parse_cap(val, true)
				gfx_fps_cap = int(_pg["value"])
				if str(_pg["error"]) != "": errors.append("%s:%d: %s" % [source_path, line_no, str(_pg["error"])])
			elif key == "SHOW_IDLERS" or key == "IDLERS":
				seen_keys["SHOW_IDLERS"] = true
				if val == "YES" or val == "TOP":
					idlers_mode = "TOP"
				elif val == "BOTTOM":
					idlers_mode = "BOTTOM"
				elif val == "NO" or val == "OFF":
					idlers_mode = "OFF"
				else:
					var msg_idl: String = "%s:%d: Invalid %s value '%s' (expected YES, NO, TOP, BOTTOM, or OFF): '[%s]'" % [source_path, line_no, key, val, body]
					errors.append(msg_idl)
					if log_push_error:
						push_error("init.txt parse error: %s" % msg_idl)
					idlers_mode = DEFAULT_IDLERS_MODE
			elif key == "FONT":
				seen_keys["FONT"] = true
				if not val.strip_edges().is_empty():
					windowed_font = val.strip_edges()
			elif key == "FULLSCREEN_FONT" or key == "FULLFONT":
				seen_keys["FULLSCREEN_FONT"] = true
				if not val.strip_edges().is_empty():
					fullscreen_font = val.strip_edges()
			elif key == "ZOOM_SPEED":
				seen_keys["ZOOM_SPEED"] = true
				if val.strip_edges().is_valid_int():
					zoom_speed = int(val.strip_edges())
			elif key == "TRUETYPE":
				seen_keys["TRUETYPE"] = true
				var tv: String = val.strip_edges().to_upper()
				if tv == "YES" or tv == "NO" or tv.is_valid_int():
					truetype = tv
			elif key == "WINDOWED":
				seen_keys["WINDOWED"] = true
				windowed = val == "YES"
			elif key == "WINDOWEDX":
				seen_keys["WINDOWEDX"] = true
				if val.strip_edges().is_valid_int():
					windowed_x = maxi(1, int(val.strip_edges()))
			elif key == "WINDOWEDY":
				seen_keys["WINDOWEDY"] = true
				if val.strip_edges().is_valid_int():
					windowed_y = maxi(1, int(val.strip_edges()))
			elif key == "RESIZABLE":
				seen_keys["RESIZABLE"] = true
				resizable = val == "YES"
			elif key == "BLACK_SPACE":
				seen_keys["BLACK_SPACE"] = true
				black_space = val == "YES"
			elif key == "TEMPERATURE":
				seen_keys["TEMPERATURE"] = true
				if val == "YES": temperature_enabled = true
				elif val == "NO": temperature_enabled = false
				else: errors.append("%s:%d: Invalid TEMPERATURE value '%s' (expected YES or NO)" % [source_path, line_no, val])
			elif key == "TEXTURE_PARAM":
				seen_keys["TEXTURE_PARAM"] = true
				var tp: String = val.strip_edges().to_upper()
				if tp in ["LINEAR", "NEAREST"]:
					texture_param = tp
				else: errors.append("%s:%d: Invalid TEXTURE_PARAM value '%s'" % [source_path, line_no, val])
			elif key == "PRINT_MODE":
				seen_keys["PRINT_MODE"] = true
				if val in ["2D", "TEXT", "FRAME_BUFFER"] or val.begins_with("PARTIAL"):
					print_mode = val
				else: errors.append("%s:%d: Invalid PRINT_MODE value '%s'" % [source_path, line_no, val])
			elif key == "WEATHER":
				seen_keys["WEATHER"] = true
				if val == "YES":
					weather_enabled = true
				elif val == "NO":
					weather_enabled = false
				else:
					var msg_w: String = "%s:%d: Invalid WEATHER value '%s' (expected YES or NO): '[%s]'" % [source_path, line_no, val, body]
					errors.append(msg_w)
					if log_push_error:
						push_error("init.txt parse error: %s" % msg_w)
					weather_enabled = DEFAULT_WEATHER_ENABLED

	return {
		"ok": errors.is_empty(),
		"path": source_path,
		"mouse_enabled": mouse_enabled,
		"intro_enabled": intro_enabled,
		"music_enabled": music_enabled,
		"music_volume": music_volume,
		"fps_enabled": fps_enabled,
		"sim_fps_cap": sim_fps_cap,
		"gfx_fps_cap": gfx_fps_cap,
		"idlers_mode": idlers_mode,
		"windowed_font": windowed_font,
		"fullscreen_font": fullscreen_font,
		"weather_enabled": weather_enabled,
		"temperature_enabled": temperature_enabled,
		"print_mode": print_mode,
		"texture_param": texture_param,
		"zoom_speed": zoom_speed,
		"truetype": truetype,
		"windowed": windowed,
		"windowed_x": windowed_x,
		"windowed_y": windowed_y,
		"resizable": resizable,
		"black_space": black_space,
		"seen_keys": seen_keys,
		"errors": errors,
	}


static func load_init_txt(path: String = DEFAULT_INIT_TXT_PATH, apply_user_override: bool = true) -> Dictionary:
	_mouse_enabled = DEFAULT_MOUSE_ENABLED
	_intro_enabled = DEFAULT_INTRO_ENABLED
	_music_enabled = DEFAULT_MUSIC_ENABLED
	_music_volume = DEFAULT_MUSIC_VOLUME
	_fps_enabled = DEFAULT_FPS_ENABLED
	_sim_fps_cap = DEFAULT_SIM_FPS_CAP
	_gfx_fps_cap = DEFAULT_GFX_FPS_CAP
	_idlers_mode = DEFAULT_IDLERS_MODE
	_windowed_font = DEFAULT_WINDOWED_FONT
	_fullscreen_font = DEFAULT_FULLSCREEN_FONT
	_weather_enabled = DEFAULT_WEATHER_ENABLED
	_zoom_speed = DEFAULT_ZOOM_SPEED
	_truetype = DEFAULT_TRUETYPE
	_load_errors.clear()
	_loaded_from_path = path
	_initialized = true

	if not FileAccess.file_exists(path):
		var msg_missing: String = "%s:0: init.txt file not found; falling back to defaults." % path
		_load_errors.append(msg_missing)
	else:
		var f: FileAccess = FileAccess.open(path, FileAccess.READ)
		if f == null:
			var msg_open: String = "%s:0: Could not open init.txt; falling back to defaults." % path
			_load_errors.append(msg_open)
		else:
			var raw_text: String = f.get_as_text()
			f.close()
			var parsed: Dictionary = parse_init_txt_string(raw_text, path, true)
			_mouse_enabled = bool(parsed["mouse_enabled"])
			_intro_enabled = bool(parsed["intro_enabled"])
			_music_enabled = bool(parsed["music_enabled"])
			_music_volume = int(parsed["music_volume"])
			_fps_enabled = bool(parsed["fps_enabled"])
			_sim_fps_cap = int(parsed.get("sim_fps_cap", DEFAULT_SIM_FPS_CAP))
			_gfx_fps_cap = int(parsed.get("gfx_fps_cap", DEFAULT_GFX_FPS_CAP))
			_idlers_mode = str(parsed["idlers_mode"])
			_windowed_font = str(parsed["windowed_font"])
			_fullscreen_font = str(parsed["fullscreen_font"])
			_weather_enabled = bool(parsed.get("weather_enabled", DEFAULT_WEATHER_ENABLED))
			_temperature_enabled = bool(parsed.get("temperature_enabled", DEFAULT_TEMPERATURE_ENABLED))
			_print_mode = str(parsed.get("print_mode", DEFAULT_PRINT_MODE))
			_texture_param = str(parsed.get("texture_param", DEFAULT_TEXTURE_PARAM))
			_zoom_speed = int(parsed.get("zoom_speed", DEFAULT_ZOOM_SPEED))
			_windowed = bool(parsed.get("windowed", DEFAULT_WINDOWED))
			_windowed_x = int(parsed.get("windowed_x", DEFAULT_WINDOWED_X))
			_windowed_y = int(parsed.get("windowed_y", DEFAULT_WINDOWED_Y))
			_resizable = bool(parsed.get("resizable", DEFAULT_RESIZABLE))
			_black_space = bool(parsed.get("black_space", DEFAULT_BLACK_SPACE))
			_truetype = str(parsed.get("truetype", DEFAULT_TRUETYPE))
			for err in parsed["errors"]:
				_load_errors.append(str(err))

	# Overlay persisted user init data (for classic [SOUND] and [VOLUME] settings)
	if apply_user_override and path == DEFAULT_INIT_TXT_PATH and FileAccess.file_exists(USER_INIT_TXT_PATH):
		var uf: FileAccess = FileAccess.open(USER_INIT_TXT_PATH, FileAccess.READ)
		if uf != null:
			var utext: String = uf.get_as_text()
			uf.close()
			var uparsed: Dictionary = parse_init_txt_string(utext, USER_INIT_TXT_PATH, false)
			var seen: Dictionary = uparsed.get("seen_keys", {})
			if bool(seen.get("SOUND", false)):
				_music_enabled = bool(uparsed["music_enabled"])
			if bool(seen.get("VOLUME", false)):
				_music_volume = int(uparsed["music_volume"])

	return {
		"ok": _load_errors.is_empty(),
		"path": path,
		"mouse_enabled": _mouse_enabled,
		"intro_enabled": _intro_enabled,
		"music_enabled": _music_enabled,
		"music_volume": _music_volume,
		"fps_enabled": _fps_enabled,
		"sim_fps_cap": _sim_fps_cap,
		"gfx_fps_cap": _gfx_fps_cap,
		"idlers_mode": _idlers_mode,
		"windowed_font": _windowed_font,
		"fullscreen_font": _fullscreen_font,
		"weather_enabled": _weather_enabled,
			"zoom_speed": _zoom_speed,
			"truetype": _truetype,
		"errors": _load_errors.duplicate(),
	}


static func format_init_txt() -> String:
	var idlers_tok: String = "NO" if _idlers_mode == "OFF" else ("BOTTOM" if _idlers_mode == "BOTTOM" else "YES")
	return "[MOUSE:%s]\n[INTRO:%s]\n[SOUND:%s]\n[VOLUME:%d]\n[FPS:%s]\n[FPS_CAP:%d]\n[G_FPS_CAP:%d]\n[SHOW_IDLERS:%s]\n[FONT:%s]\n[FULLSCREEN_FONT:%s]\n[ZOOM_SPEED:%d]\n[TRUETYPE:%s]\n" % [
		"YES" if _mouse_enabled else "NO",
		"YES" if _intro_enabled else "NO",
		"YES" if _music_enabled else "NO",
		clampi(_music_volume, MIN_MUSIC_VOLUME, MAX_MUSIC_VOLUME),
		"YES" if _fps_enabled else "NO", _sim_fps_cap, _gfx_fps_cap,
		idlers_tok,
			_windowed_font,
		_fullscreen_font,
		_zoom_speed,
		_truetype,
	]


static func save_user_init_txt(path: String = USER_INIT_TXT_PATH) -> Dictionary:
	var dir_path: String = path.get_base_dir()
	if not dir_path.is_empty() and not DirAccess.dir_exists_absolute(dir_path):
		DirAccess.make_dir_recursive_absolute(dir_path)
	var tmp_path: String = "%s.tmp" % path
	var f: FileAccess = FileAccess.open(tmp_path, FileAccess.WRITE)
	if f == null:
		return {"ok": false, "path": path, "error": "Could not open %s for writing." % path}
	f.store_string(format_init_txt())
	f.flush()
	f.close()
	var err: int = DirAccess.rename_absolute(tmp_path, path)
	if err != OK:
		# Fallback direct write if rename across virtual FS failed
		var f2: FileAccess = FileAccess.open(path, FileAccess.WRITE)
		if f2 == null:
			return {"ok": false, "path": path, "error": "Could not write %s (error %d)." % [path, err]}
		f2.store_string(format_init_txt())
		f2.flush()
		f2.close()
	return {"ok": true, "path": path, "error": ""}

## Prompt 14.13: d_init population levers pinned genuine defaults;
## v50 cull token errorlog-refused, no culling behaviour.
static func parse_d_init_txt_string(raw_text: String, source_path: String = "d_init.txt") -> Dictionary:
	var errors: Array[String] = []
	var pop := 200
	var strict := 220
	var baby := "100:1000"
	for line in raw_text.split("\n"):
		var o := line.find("[")
		var c := line.find("]", o + 1)
		if o == -1 or c == -1: continue
		var body := line.substr(o + 1, c - o - 1)
		var parts := body.split(":")
		if parts[0] == "CULL_" + "DEAD_UNITS_AT":
			errors.append("errorlog: %s unknown/misplaced in %s (not classic 0.47.05), refused, no culling behaviour" % [parts[0], source_path])
		elif parts[0] == "POPULATION_CAP" and parts.size() > 1 and parts[1].is_valid_int(): pop = int(parts[1])
		elif parts[0] == "STRICT_POPULATION_CAP" and parts.size() > 1 and parts[1].is_valid_int(): strict = int(parts[1])
		elif parts[0] == "BABY_CHILD_CAP" and parts.size() > 2: baby = parts[1] + ":" + parts[2]
	var rect := EmbarkGeometry.parse_embark_rectangle(raw_text)
	return {"ok": errors.is_empty(), "errors": errors, "population_cap": pop, "strict_population_cap": strict, "baby_child_cap": baby, "embark_rectangle": rect}

## Starting embark rectangle from shipped d_init.txt [EMBARK_RECTANGLE],
## clamped 2..16 by EmbarkGeometry; default 4:4 when absent/unreadable.
static func embark_rectangle(path: String = "res://data/init/d_init.txt") -> Vector2i:
	if FileAccess.file_exists(path):
		return EmbarkGeometry.parse_embark_rectangle(FileAccess.get_file_as_string(path))
	return Vector2i(EmbarkGeometry.DEFAULT_AXIS, EmbarkGeometry.DEFAULT_AXIS)
