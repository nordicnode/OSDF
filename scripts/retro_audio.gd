class_name RetroAudio
extends Node

## Classic Dwarf Fortress 0.47.05 music controller + lightweight UI feedback cues.
## Music settings (On/Off + bounded Volume 0..255) are loaded from and persisted to
## classic init data via InitConfig. Unlocks browser audio on first user gesture
## and defers music startup by 2 frames.

const MUSIC_PATH := "res://assets/audio/fortress_theme.mp3"
const VOLUME_STEP := 15
const MIN_VOLUME := 0
const MAX_VOLUME := 255
const SILENT_DB := -80.0
const MAX_MUSIC_DB := -6.0

var muted: bool = false
var music_enabled: bool = true
var music_volume: int = MAX_VOLUME
var _music_player: AudioStreamPlayer
var _sfx_player: AudioStreamPlayer
var _sfx_cache: Dictionary = {}


func _ready() -> void:
	InitConfig.init_config()
	music_enabled = InitConfig.is_music_enabled()
	music_volume = clampi(InitConfig.get_music_volume(), MIN_VOLUME, MAX_VOLUME)
	muted = not music_enabled

	_music_player = AudioStreamPlayer.new()
	_music_player.bus = "Master"
	_music_player.autoplay = false
	add_child(_music_player)

	_sfx_player = AudioStreamPlayer.new()
	_sfx_player.bus = "Master"
	_sfx_player.volume_db = -10.0
	_sfx_player.autoplay = false
	add_child(_sfx_player)

	if ResourceLoader.exists(MUSIC_PATH):
		var stream: AudioStream = load(MUSIC_PATH) as AudioStream
		if stream is AudioStreamMP3:
			(stream as AudioStreamMP3).loop = true
		_music_player.stream = stream

	_apply_music_state()
	_build_sfx_bank()
	_deferred_start_music()


func _deferred_start_music() -> void:
	await get_tree().process_frame
	if not is_inside_tree():
		return
	await get_tree().process_frame
	if not is_inside_tree():
		return
	_apply_music_state()


func _compute_music_db(vol: int) -> float:
	var clamped: int = clampi(vol, MIN_VOLUME, MAX_VOLUME)
	if clamped <= 0 or not music_enabled:
		return SILENT_DB
	var lin: float = float(clamped) / float(MAX_VOLUME)
	return clampf(linear_to_db(lin) + MAX_MUSIC_DB, SILENT_DB, MAX_MUSIC_DB)


func _apply_music_state() -> void:
	muted = not music_enabled
	if _music_player == null:
		return
	_music_player.volume_db = _compute_music_db(music_volume)
	if not music_enabled or music_volume <= 0:
		if _music_player.playing:
			_music_player.stop()
	else:
		if _music_player.stream != null and not _music_player.playing:
			_music_player.play()


func ensure_unlocked() -> void:
	if music_enabled and music_volume > 0 and _music_player != null and _music_player.stream != null and not _music_player.playing:
		_music_player.volume_db = _compute_music_db(music_volume)
		_music_player.play()


func is_music_playing() -> bool:
	return _music_player != null and _music_player.playing and music_enabled and music_volume > 0


func get_music_volume_db() -> float:
	if _music_player != null:
		return _music_player.volume_db
	return _compute_music_db(music_volume)


func set_music_enabled(enabled: bool, persist: bool = true) -> bool:
	music_enabled = enabled
	muted = not music_enabled
	_apply_music_state()
	if persist:
		InitConfig.set_music_enabled(music_enabled, true)
	return music_enabled


func set_music_volume(vol: int, persist: bool = true) -> int:
	music_volume = clampi(vol, MIN_VOLUME, MAX_VOLUME)
	_apply_music_state()
	if persist:
		InitConfig.set_music_volume(music_volume, true)
	return music_volume


func step_music_volume(delta_steps: int, persist: bool = true) -> int:
	return set_music_volume(music_volume + delta_steps * VOLUME_STEP, persist)


func toggle_mute() -> bool:
	set_music_enabled(not music_enabled, true)
	return muted


func play_sfx(sfx_name: String) -> void:
	if not music_enabled or music_volume <= 0 or _sfx_player == null:
		return
	if _sfx_cache.has(sfx_name):
		_sfx_player.stream = _sfx_cache[sfx_name]
		_sfx_player.play()


func _build_sfx_bank() -> void:
	_sfx_cache["select"] = _make_tone(660.0, 0.045, 0.25, "square")
	_sfx_cache["z_up"] = _make_sweep(380.0, 560.0, 0.07, 0.22)
	_sfx_cache["z_down"] = _make_sweep(520.0, 320.0, 0.07, 0.22)
	_sfx_cache["pause"] = _make_tone(330.0, 0.06, 0.22, "triangle")
	_sfx_cache["resume"] = _make_tone(495.0, 0.06, 0.22, "triangle")
	_sfx_cache["order"] = _make_sweep(440.0, 660.0, 0.065, 0.24)
	_sfx_cache["announce"] = _make_sweep(587.0, 784.0, 0.09, 0.18)
	_sfx_cache["pass"] = _make_sweep(523.0, 1046.0, 0.16, 0.25)
	_sfx_cache["fail"] = _make_sweep(300.0, 150.0, 0.20, 0.28)


static func _make_tone(freq: float, dur: float, amp: float, wave: String) -> AudioStreamWAV:
	var mix_rate: int = 22050
	var count: int = int(float(mix_rate) * dur)
	var data := PackedByteArray()
	data.resize(count * 2)
	for i in range(count):
		var t: float = float(i) / float(mix_rate)
		var env: float = 1.0 - (float(i) / float(count))
		var phase: float = fmod(t * freq, 1.0)
		var sample: float = 0.0
		if wave == "square":
			sample = 1.0 if phase < 0.5 else -1.0
		else:
			sample = 4.0 * absf(phase - 0.5) - 1.0
		var v: int = clampi(int(sample * amp * env * 32767.0), -32768, 32767)
		data.encode_s16(i * 2, v)
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = mix_rate
	wav.stereo = false
	wav.data = data
	return wav


static func _make_sweep(f0: float, f1: float, dur: float, amp: float) -> AudioStreamWAV:
	var mix_rate: int = 22050
	var count: int = int(float(mix_rate) * dur)
	var data := PackedByteArray()
	data.resize(count * 2)
	var phase: float = 0.0
	for i in range(count):
		var u: float = float(i) / float(count)
		var freq: float = lerpf(f0, f1, u)
		phase = fmod(phase + freq / float(mix_rate), 1.0)
		var env: float = 1.0 - u
		var sample: float = 1.0 if phase < 0.5 else -1.0
		var v: int = clampi(int(sample * amp * env * 32767.0), -32768, 32767)
		data.encode_s16(i * 2, v)
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = mix_rate
	wav.stereo = false
	wav.data = data
	return wav
