class_name RetroAudio
extends Node

## Classic Dwarf Fortress 0.47.05 audio.
## Original DF music/SFX are LOCAL ONLY: copied by the owner into
## res://assets/audio/local_original/ which is .gitignored and must never be
## pushed to the public OSDF repo. Without those files (public checkout) the
## bundled fortress_theme fallback plays on title/fortress and SFX are silent.
## [SOUND:YES/NO] and [VOLUME:0..255] come from InitConfig (classic init.txt;
## genuine defaults SOUND:YES VOLUME:255). No [MUSIC] token exists in classic
## init.txt; InitConfig accepts it only as a legacy alias.

const LOCAL_DIR := "res://assets/audio/local_original/"
const FALLBACK_MUSIC := "res://assets/audio/fortress_theme.mp3"
const VOLUME_STEP := 15
const MIN_VOLUME := 0
const MAX_VOLUME := 255
const SILENT_DB := -80.0

# Intro movie audio, frame-exact offsets (seconds from intro start).
# Measured 2026-12-18 by capturing real 0.47.05 with OpenAL wave backend
# + 50fps video and cross-correlating each genuine file against the
# recording (sample-exact peaks). The bay files OVERLAP: each is
# triggered at its animation event, NOT chained end-to-end (chaining
# totals 25.02s vs the 27.98s intro and drifts every cue). Anchor:
# song_title starts exactly 28.00s after baystart, at intro end.
# DFINTRO at 8.36s lands exactly on captured frame-run start 465.
const INTRO_SCHEDULE: Array = [
	[0.0, "baystart.ogg"],
	[1.34, "baybeyond.ogg"],
	[1.98, "bayquality.ogg"],
	[2.778, "bayend.ogg"],
	[8.36, "DFINTRO.ogg"],
	[26.96, "DFINTROEND.ogg"],
]
const TITLE_SONG := "song_title.ogg"
const GAME_SONG := "song_game.ogg"
const SFX_FILES := {
	"pick": "DFPICK.ogg",
	"rubble": "DFRUBBLE.ogg",
}

var muted: bool = false
var music_enabled: bool = true
var music_volume: int = MAX_VOLUME
var context: String = ""
var _music_player: AudioStreamPlayer
var _sfx_players: Array[AudioStreamPlayer] = []
var _stream_cache: Dictionary = {}
var _intro_index: int = -1
var _intro_players: Array[AudioStreamPlayer] = []
var _intro_start_msec: int = 0
var _intro_fired: Array = []  # [scheduled_offset, file, elapsed_at_fire]
var _current_song: String = ""


func _ready() -> void:
	InitConfig.init_config()
	music_enabled = InitConfig.is_music_enabled()
	music_volume = clampi(InitConfig.get_music_volume(), MIN_VOLUME, MAX_VOLUME)
	muted = not music_enabled
	_music_player = AudioStreamPlayer.new()
	_music_player.bus = "Master"
	_music_player.autoplay = false
	add_child(_music_player)
	_music_player.finished.connect(_on_music_finished)
	for i in range(4):
		var p := AudioStreamPlayer.new()
		p.bus = "Master"
		p.autoplay = false
		add_child(p)
		_sfx_players.append(p)
	for i in range(INTRO_SCHEDULE.size()):
		var ip := AudioStreamPlayer.new()
		ip.bus = "Master"
		ip.autoplay = false
		add_child(ip)
		_intro_players.append(ip)


func has_local_originals() -> bool:
	return FileAccess.file_exists(LOCAL_DIR + TITLE_SONG)


func _load_stream(file_name: String, loop: bool) -> AudioStream:
	var key := file_name + ("|loop" if loop else "")
	if _stream_cache.has(key):
		return _stream_cache[key]
	var path := LOCAL_DIR + file_name
	var stream: AudioStream = null
	if FileAccess.file_exists(path):
		# Load raw bytes so gitignored files need no .import sidecars.
		stream = AudioStreamOggVorbis.load_from_file(path)
	if stream != null:
		(stream as AudioStreamOggVorbis).loop = loop
		_stream_cache[key] = stream
	return stream


func _fallback_stream() -> AudioStream:
	if _stream_cache.has("__fallback"):
		return _stream_cache["__fallback"]
	var stream: AudioStream = null
	if ResourceLoader.exists(FALLBACK_MUSIC):
		stream = load(FALLBACK_MUSIC) as AudioStream
		if stream is AudioStreamMP3:
			(stream as AudioStreamMP3).loop = true
		_stream_cache["__fallback"] = stream
	return stream


func _compute_db(vol: int) -> float:
	var clamped := clampi(vol, MIN_VOLUME, MAX_VOLUME)
	if clamped <= 0 or not music_enabled:
		return SILENT_DB
	return clampf(linear_to_db(float(clamped) / float(MAX_VOLUME)), SILENT_DB, 0.0)


func _audible() -> bool:
	return music_enabled and music_volume > 0


func _play_stream(stream: AudioStream, song_id: String) -> void:
	_current_song = song_id
	if stream == null or not _audible():
		_music_player.stop()
		return
	if _music_player.stream == stream and _music_player.playing:
		_music_player.volume_db = _compute_db(music_volume)
		return
	_music_player.stream = stream
	_music_player.volume_db = _compute_db(music_volume)
	_music_player.play()


## Screen-context routing, called by main whenever app_screen changes.
## intro -> intro sequence; title* -> song_title; fortress/adventurer/arena
## -> song_game. Exact classic behaviour: one looping song per context.
func set_context(screen: String) -> void:
	if screen == context:
		return
	context = screen
	_intro_index = -1
	_stop_intro_players()
	if screen == "intro":
		_music_player.stop()
		if has_local_originals():
			_intro_index = 0
			_intro_fired.clear()
			_intro_start_msec = Time.get_ticks_msec()
			_intro_tick(0.0)
		else:
			_current_song = ""
	elif screen in ["fortress", "adventurer", "arena"]:
		var s := _load_stream(GAME_SONG, true)
		_play_stream(s if s != null else _fallback_stream(), GAME_SONG)
	else:
		var s := _load_stream(TITLE_SONG, true)
		_play_stream(s if s != null else _fallback_stream(), TITLE_SONG)


func _on_music_finished() -> void:
	pass  # intro cues are schedule-triggered, never chained on finished


func _stop_intro_players() -> void:
	for p in _intro_players:
		p.stop()


## Fire every intro cue whose scheduled offset has been reached.
## Cues overlap on separate players, exactly as real DF triggers them.
func _intro_tick(elapsed: float) -> void:
	if context != "intro" or _intro_index < 0:
		return
	while _intro_index < INTRO_SCHEDULE.size() and elapsed >= float(INTRO_SCHEDULE[_intro_index][0]):
		var offset := float(INTRO_SCHEDULE[_intro_index][0])
		var file_name := String(INTRO_SCHEDULE[_intro_index][1])
		var stream := _load_stream(file_name, false)
		if stream != null and _audible():
			for p in _intro_players:
				if not p.playing:
					p.stream = stream
					p.volume_db = _compute_db(music_volume)
					p.play()
					break
		_current_song = file_name
		_intro_fired.append([offset, file_name, elapsed])
		_intro_index += 1
	if _intro_index >= INTRO_SCHEDULE.size():
		_intro_index = -1


func _process(_delta: float) -> void:
	if context == "intro" and _intro_index >= 0:
		_intro_tick(float(Time.get_ticks_msec() - _intro_start_msec) / 1000.0)


func ensure_unlocked() -> void:
	if _audible() and _music_player != null and _music_player.stream != null and not _music_player.playing:
		_music_player.volume_db = _compute_db(music_volume)
		_music_player.play()


func is_music_playing() -> bool:
	if not _audible(): return false
	if _music_player != null and _music_player.playing: return true
	for p in _intro_players:
		if p.playing: return true
	return false


func current_song() -> String:
	return _current_song


func get_music_volume_db() -> float:
	if _music_player != null:
		return _music_player.volume_db
	return _compute_db(music_volume)


func set_music_enabled(enabled: bool, persist: bool = true) -> bool:
	music_enabled = enabled
	muted = not music_enabled
	if not _audible():
		_music_player.stop()
		_stop_intro_players()
		for p in _sfx_players:
			p.stop()
	elif context != "":
		var ctx := context
		context = ""
		set_context(ctx)
	if persist:
		InitConfig.set_music_enabled(music_enabled, true)
	return music_enabled


func set_music_volume(vol: int, persist: bool = true) -> int:
	music_volume = clampi(vol, MIN_VOLUME, MAX_VOLUME)
	_music_player.volume_db = _compute_db(music_volume)
	for p in _intro_players:
		p.volume_db = _compute_db(music_volume)
	if not _audible():
		_music_player.stop()
	elif _music_player.stream != null and not _music_player.playing and context != "intro":
		_music_player.play()
	if persist:
		InitConfig.set_music_volume(music_volume, true)
	return music_volume


func step_music_volume(delta_steps: int, persist: bool = true) -> int:
	return set_music_volume(music_volume + delta_steps * VOLUME_STEP, persist)


func toggle_mute() -> bool:
	set_music_enabled(not music_enabled, true)
	return muted


## Classic DF has no UI click sounds; only genuine SFX (pick, rubble) play.
## Legacy invented cue names (select/order/pause/...) are silent no-ops.
func play_sfx(sfx_name: String) -> void:
	if not _audible() or not SFX_FILES.has(sfx_name):
		return
	var stream := _load_stream(SFX_FILES[sfx_name], false)
	if stream == null:
		return
	for p in _sfx_players:
		if not p.playing:
			p.stream = stream
			p.volume_db = _compute_db(music_volume)
			p.play()
			return
