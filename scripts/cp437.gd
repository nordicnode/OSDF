class_name CP437
extends RefCounted

## Strict Classic Dwarf Fortress 0.47.05 16-colour palette (8 dark/bright pairs).
## Single source of truth for renderer, menus, announcements, legends, arena, and exports.
## Loaded at startup from data/init/colors.txt; never uses v50/v52 RGB values or ad-hoc RGB.

const PALETTE_SIZE := 16
const PAIR_COUNT := 8
const DEFAULT_COLORS_TXT_PATH := "res://data/init/colors.txt"

# Exact DF 0.47.05 slot indices and canonical names (0..15)
const BLACK := 0
const BLUE := 1
const GREEN := 2
const CYAN := 3
const RED := 4
const MAGENTA := 5
const BROWN := 6
const LGRAY := 7
const DGRAY := 8
const LBLUE := 9
const LGREEN := 10
const LCYAN := 11
const LRED := 12
const LMAGENTA := 13
const YELLOW := 14
const WHITE := 15

# Backwards-compatible aliases (all point to exact canonical slots 0..15)
const LIGHT_GREY := LGRAY
const DARK_GREY := DGRAY
const LIGHT_BLUE := LBLUE
const LIGHT_GREEN := LGREEN
const LIGHT_CYAN := LCYAN
const LIGHT_RED := LRED
const LIGHT_MAGENTA := LMAGENTA

## Exact canonical slot names in DF 0.47.05 colors.txt token order.
const SLOT_NAMES: Array[String] = [
	"BLACK", "BLUE", "GREEN", "CYAN",
	"RED", "MAGENTA", "BROWN", "LGRAY",
	"DGRAY", "LBLUE", "LGREEN", "LCYAN",
	"LRED", "LMAGENTA", "YELLOW", "WHITE",
]

## Case-sensitive lookup from canonical slot name to slot index 0..15.
const SLOT_BY_NAME: Dictionary = {
	"BLACK": BLACK,
	"BLUE": BLUE,
	"GREEN": GREEN,
	"CYAN": CYAN,
	"RED": RED,
	"MAGENTA": MAGENTA,
	"BROWN": BROWN,
	"LGRAY": LGRAY,
	"DGRAY": DGRAY,
	"LBLUE": LBLUE,
	"LGREEN": LGREEN,
	"LCYAN": LCYAN,
	"LRED": LRED,
	"LMAGENTA": LMAGENTA,
	"YELLOW": YELLOW,
	"WHITE": WHITE,
}

## Exact pre-v50 Dwarf Fortress 0.47.05 RGB triples (shipped defaults).
const DEFAULT_PALETTE_RGB8: Array[Vector3i] = [
	Vector3i(0, 0, 0),       # 0: BLACK
	Vector3i(0, 0, 128),     # 1: BLUE
	Vector3i(0, 128, 0),     # 2: GREEN
	Vector3i(0, 128, 128),   # 3: CYAN
	Vector3i(128, 0, 0),     # 4: RED
	Vector3i(128, 0, 128),   # 5: MAGENTA
	Vector3i(128, 128, 0),   # 6: BROWN
	Vector3i(192, 192, 192), # 7: LGRAY
	Vector3i(128, 128, 128), # 8: DGRAY
	Vector3i(0, 0, 255),     # 9: LBLUE
	Vector3i(0, 255, 0),     # 10: LGREEN
	Vector3i(0, 255, 255),   # 11: LCYAN
	Vector3i(255, 0, 0),     # 12: LRED
	Vector3i(255, 0, 255),   # 13: LMAGENTA
	Vector3i(255, 255, 0),   # 14: YELLOW
	Vector3i(255, 255, 255), # 15: WHITE
]

## 8 dark/bright pairs:
## BLACK/DGRAY, BLUE/LBLUE, GREEN/LGREEN, CYAN/LCYAN,
## RED/LRED, MAGENTA/LMAGENTA, BROWN/YELLOW, LGRAY/WHITE.
## Maps any slot to the dark member of its pair (used for unlit/buried dark-pair shading).
const DARK_PAIR: Array[int] = [
	BLACK, BLUE, GREEN, CYAN, RED, MAGENTA, BROWN, LGRAY,
	BLACK, BLUE, GREEN, CYAN, RED, MAGENTA, BROWN, LGRAY,
]

## Maps any slot to the bright member of its pair.
const BRIGHT_PAIR: Array[int] = [
	DGRAY, LBLUE, LGREEN, LCYAN, LRED, LMAGENTA, YELLOW, WHITE,
	DGRAY, LBLUE, LGREEN, LCYAN, LRED, LMAGENTA, YELLOW, WHITE,
]

## Maps any slot to its opposite dark/bright partner (slot ^ 8), driving pair flashing.
const PAIR_PARTNER: Array[int] = [
	DGRAY, LBLUE, LGREEN, LCYAN, LRED, LMAGENTA, YELLOW, WHITE,
	BLACK, BLUE, GREEN, CYAN, RED, MAGENTA, BROWN, LGRAY,
]

## Centralized UI Text, Menu, and Selection colour table (slots only, never raw RGB).
## Hotkey accent is used ONLY for the hotkey letter itself, never for whole menu lines or headings.
## Selected rows use colour inversion (BLACK text on LGRAY background), never a new highlight colour.
const UI_COLORS: Dictionary = {
	"default_text": LGRAY,
	"emphasis": WHITE,
	"heading": WHITE,
	"hotkey_accent": LGREEN,
	"hotkey_accent_name": "LGREEN",
	"disabled": DGRAY,
	"selected_fg": BLACK,
	"selected_bg": LGRAY,
	"background": BLACK,
}

## Centralized Legends link and text colour table (strictly within the 16 slots).
const LEGENDS_COLORS: Dictionary = {
	"heading": WHITE,
	"body": LGRAY,
	"meta": DGRAY,
	"link_unvisited": LCYAN,
	"link_visited": CYAN,
	"selected_fg": BLACK,
	"selected_bg": LGRAY,
}

## Centralized Announcement Severity table keyed by announcement label.
## Routine lines: LGRAY/WHITE; important: YELLOW; danger/death: RED/LRED;
## artifact & legendary: pinned classic colours. Undocumented entries are explicitly flagged "tune_to_feel".
const ANNOUNCEMENT_TYPES: Dictionary = {
	"routine": {"slot": LGRAY, "slot_name": "LGRAY", "band": "routine", "verify_status": "pinned_0.47.05"},
	"emphasis": {"slot": WHITE, "slot_name": "WHITE", "band": "routine", "verify_status": "pinned_0.47.05"},
	"arrival": {"slot": WHITE, "slot_name": "WHITE", "band": "routine", "verify_status": "pinned_0.47.05"},
	"designation": {"slot": YELLOW, "slot_name": "YELLOW", "band": "important", "verify_status": "tune_to_feel"},
	"construction": {"slot": LGRAY, "slot_name": "LGRAY", "band": "routine", "verify_status": "tune_to_feel"},
	"dig_stone": {"slot": LGRAY, "slot_name": "LGRAY", "band": "routine", "verify_status": "pinned_0.47.05"},
	"strike_ore": {"slot": YELLOW, "slot_name": "YELLOW", "band": "important", "verify_status": "pinned_0.47.05"},
	"strike_gold": {"slot": YELLOW, "slot_name": "YELLOW", "band": "important", "verify_status": "pinned_0.47.05"},
	"birth": {"slot": LGREEN, "slot_name": "LGREEN", "band": "important", "verify_status": "pinned_0.47.05"},
	"migrants": {"slot": LGREEN, "slot_name": "LGREEN", "band": "important", "verify_status": "pinned_0.47.05"},
	"caravan": {"slot": YELLOW, "slot_name": "YELLOW", "band": "important", "verify_status": "pinned_0.47.05"},
	"wildlife": {"slot": GREEN, "slot_name": "GREEN", "band": "routine", "verify_status": "tune_to_feel"},
	"season": {"slot": WHITE, "slot_name": "WHITE", "band": "routine", "verify_status": "pinned_0.47.05"},
	"discovery": {"slot": LCYAN, "slot_name": "LCYAN", "band": "important", "verify_status": "pinned_0.47.05"},
	"discovery_cavern": {"slot": LCYAN, "slot_name": "LCYAN", "band": "important", "verify_status": "pinned_0.47.05"},
	"discovery_magma": {"slot": LRED, "slot_name": "LRED", "band": "danger", "verify_status": "pinned_0.47.05"},
	"discovery_underworld": {"slot": LMAGENTA, "slot_name": "LMAGENTA", "band": "danger", "verify_status": "pinned_0.47.05"},
	"cave_in": {"slot": LRED, "slot_name": "LRED", "band": "danger", "verify_status": "pinned_0.47.05"},
	"siege": {"slot": LRED, "slot_name": "LRED", "band": "danger", "verify_status": "pinned_0.47.05"},
	"danger": {"slot": LRED, "slot_name": "LRED", "band": "danger", "verify_status": "pinned_0.47.05"},
	"ambush": {"slot": LRED, "slot_name": "LRED", "band": "danger", "verify_status": "pinned_0.47.05"},
	"death": {"slot": LRED, "slot_name": "LRED", "band": "danger", "verify_status": "pinned_0.47.05"},
	"combat": {"slot": RED, "slot_name": "RED", "band": "danger", "verify_status": "pinned_0.47.05"},
	"combat_strike": {"slot": RED, "slot_name": "RED", "band": "danger", "verify_status": "pinned_0.47.05"},
	"combat_detail": {"slot": LGRAY, "slot_name": "LGRAY", "band": "routine", "verify_status": "pinned_0.47.05"},
	"hunting_event": {"slot": LGREEN, "slot_name": "LGREEN", "band": "important", "verify_status": "pinned_0.47.05"},
	"sparring_event": {"slot": LCYAN, "slot_name": "LCYAN", "band": "routine", "verify_status": "pinned_0.47.05"},
	"mood": {"slot": LMAGENTA, "slot_name": "LMAGENTA", "band": "artifact", "verify_status": "pinned_0.47.05"},
	"artifact_claimed": {"slot": LCYAN, "slot_name": "LCYAN", "band": "artifact", "verify_status": "pinned_0.47.05"},
	"artifact_created": {"slot": LMAGENTA, "slot_name": "LMAGENTA", "band": "artifact", "verify_status": "pinned_0.47.05"},
	"mandate": {"slot": YELLOW, "slot_name": "YELLOW", "band": "important", "verify_status": "pinned_0.47.05"},
	"job_cancel": {"slot": YELLOW, "slot_name": "YELLOW", "band": "important", "verify_status": "pinned_0.47.05"},
	"dig": {"slot": LGRAY, "slot_name": "LGRAY", "band": "routine", "verify_status": "pinned_0.47.05"},
	"build": {"slot": WHITE, "slot_name": "WHITE", "band": "routine", "verify_status": "tune_to_feel"},
	"legendary": {"slot": LMAGENTA, "slot_name": "LMAGENTA", "band": "legendary", "verify_status": "pinned_0.47.05"},
	"warning": {"slot": YELLOW, "slot_name": "YELLOW", "band": "important", "verify_status": "tune_to_feel"},
	"error": {"slot": LRED, "slot_name": "LRED", "band": "danger", "verify_status": "tune_to_feel"},
	"system": {"slot": LCYAN, "slot_name": "LCYAN", "band": "routine", "verify_status": "tune_to_feel"},
	"system_pass": {"slot": LGREEN, "slot_name": "LGREEN", "band": "important", "verify_status": "tune_to_feel"},
	"system_info": {"slot": LCYAN, "slot_name": "LCYAN", "band": "routine", "verify_status": "tune_to_feel"},
}

# Active runtime palette state (populated once at startup from data/init/colors.txt)
static var _initialized: bool = false
static var _active_rgb8: Array[Vector3i] = []
static var _active_colors: Array[Color] = []
static var _active_hex: Array[String] = []
static var _loaded_from_path: String = ""
static var _load_errors: Array[String] = []

## IBM Code Page 437 glyph indices.
const G_NUL := 0
const G_SMILE_WHITE := 1       # ☺
const G_SMILE_BLACK := 2       # ☻
const G_HEART := 3             # ♥
const G_DIAMOND := 4           # ♦
const G_CLUB := 5              # ♣
const G_SPADE := 6             # ♠
const G_BULLET := 7            # •
const G_INV_BULLET := 8        # ◘
const G_CIRCLE := 9            # ○
const G_MALE := 11             # ♂
const G_FEMALE := 12           # ♀
const G_NOTE := 13             # ♪
const G_NOTES := 14            # ♫
const G_SUN := 15              # ☼
const G_ARROW_R := 16          # ►
const G_ARROW_L := 17          # ◄
const G_EXCL2 := 19            # ‼
const G_PILCROW := 20          # ¶
const G_SECTION := 21          # §
const G_LOG := 22              # ▬
const G_UPDOWN_BASE := 23      # ↨
const G_UP := 24               # ↑
const G_DOWN := 25             # ↓
const G_RIGHT := 26            # →
const G_LEFT := 27             # ←
const G_TRI_UP := 30           # ▲
const G_TRI_DOWN := 31         # ▼
const G_SPACE := 32
const G_QUOTE := 34            # "
const G_HASH := 35             # #
const G_DOLLAR := 36           # $
const G_PERCENT := 37          # %
const G_AMPERSAND := 38        # &
const G_APOSTROPHE := 39       # '
const G_LPAREN := 40           # (
const G_RPAREN := 41           # )
const G_ASTERISK := 42         # *
const G_PLUS := 43             # +
const G_COMMA := 44            # ,
const G_MINUS := 45            # -
const G_DOT := 46              # .
const G_SLASH := 47            # /
const G_ZERO := 48             # 0
const G_COLON := 58            # :
const G_SEMICOLON := 59        # ;
const G_LESS := 60             # <
const G_EQUALS := 61           # =
const G_GREATER := 62          # >
const G_QUESTION := 63         # ?
const G_AT := 64               # @
const G_A_UPPER := 65          # A
const G_C_UPPER := 67          # C
const G_D_UPPER := 68          # D
const G_G_UPPER := 71          # G
const G_H_UPPER := 72          # H
const G_I_UPPER := 73          # I
const G_L_UPPER := 76          # L
const G_O_UPPER := 79          # O
const G_R_UPPER := 82          # R
const G_S_UPPER := 83          # S
const G_T_UPPER := 84          # T
const G_U_UPPER := 85          # U
const G_W_UPPER := 87          # W
const G_X_UPPER := 88          # X
const G_LBRACKET := 91         # [
const G_RBRACKET := 93         # ]
const G_CARET := 94            # ^
const G_UNDERSCORE := 95       # _
const G_GRAVE := 96            # `
const G_B_LOWER := 98          # b
const G_C_LOWER := 99          # c
const G_D_LOWER := 100         # d
const G_E_LOWER := 101         # e
const G_G_LOWER := 103         # g
const G_K_LOWER := 107         # k
const G_W_LOWER := 119         # w
const G_LBRACE := 123          # {
const G_RBRACE := 125          # }
const G_TILDE := 126           # ~
const G_HOUSE := 127           # ⌂
const G_C_CEDILLA_UPPER := 128 # Ç
const G_A_UMLAUT_LOWER := 132  # ä
const G_C_CEDILLA_LOWER := 135 # ç
const G_E_UMLAUT_LOWER := 137  # ë
const G_I_UMLAUT := 139        # ï
const G_A_UMLAUT_UPPER := 142  # Ä
const G_A_RING_UPPER := 143    # Å
const G_E_ACUTE_UPPER := 144   # É
const G_AE_LOWER := 145        # æ
const G_AE_UPPER := 146        # Æ
const G_O_UMLAUT_LOWER := 148  # ö
const G_O_GRAVE_LOWER := 149   # ò
const G_U_CIRC_LOWER := 150    # û
const G_O_UMLAUT_UPPER := 153  # Ö
const G_U_UMLAUT_UPPER := 154  # Ü
const G_CENT := 155            # ¢
const G_POUND := 156           # £
const G_O_ACUTE_LOWER := 162   # ó
const G_N_TILDE_LOWER := 164   # ñ
const G_N_TILDE_UPPER := 165   # Ñ
const G_ORDINAL_MASC := 167    # º
const G_INV_QUESTION := 168    # ¿
const G_INV_EXCL := 173        # ¡
const G_SHADE_LIGHT := 176     # ░
const G_SHADE_MED := 177       # ▒
const G_SHADE_DARK := 178      # ▓
const G_BOX_V := 179           # │
const G_BOX_VL := 180          # ┤
const G_BOX_VL_D := 181        # ╡
const G_BOX_DVL := 185         # ╣
const G_BOX_DV := 186          # ║
const G_BOX_DTR := 187         # ╗
const G_BOX_DBR := 188         # ╝
const G_BOX_TR := 191          # ┐
const G_BOX_BL := 192          # └
const G_BOX_HU := 193          # ┴
const G_BOX_HD := 194          # ┬
const G_BOX_VR := 195          # ├
const G_BOX_H := 196           # ─
const G_BOX_CROSS := 197       # ┼
const G_BOX_VR_D := 198        # ╞
const G_BOX_DBL := 200         # ╚
const G_BOX_DTL := 201         # ╔
const G_BOX_DHU := 202         # ╩
const G_BOX_DHD := 203         # ╦
const G_BOX_DVR := 204         # ╠
const G_BOX_DH := 205          # ═
const G_BOX_DCROSS := 206      # ╬
const G_BOX_HU_D := 208        # ╨
const G_BOX_HD_S := 209        # ╤
const G_BOX_HD_D := 210        # ╥
const G_BOX_CROSS_VD := 215    # ╫
const G_BOX_BR := 217          # ┘
const G_BOX_TL := 218          # ┌
const G_BLOCK_FULL := 219      # █
const G_BLOCK_LOW := 220       # ▄
const G_BLOCK_LEFT := 221      # ▌
const G_BLOCK_RIGHT := 222     # ▐
const G_BLOCK_TOP := 223       # ▀
const G_ALPHA := 224           # α
const G_BETA := 225            # ß
const G_GAMMA := 226           # Γ
const G_PI := 227              # π
const G_SIGMA_UPPER := 228     # Σ
const G_SIGMA_LOWER := 229     # σ
const G_MU := 230              # µ
const G_TAU := 231             # τ
const G_PHI_UPPER := 232       # Φ
const G_THETA := 233           # Θ
const G_OMEGA := 234           # Ω
const G_DELTA := 235           # δ
const G_INFINITY := 236        # ∞
const G_PHI_LOWER := 237       # φ
const G_EPSILON := 238         # ε
const G_INTERSECT := 239       # ∩
const G_EQUIV := 240           # ≡
const G_PLUSMINUS := 241       # ±
const G_INTEGRAL_TOP := 244    # ⌠
const G_DIVIDE := 246          # ÷
const G_WAVES := 247           # ≈
const G_DEGREE := 248          # °
const G_BULLET_OP := 249       # ∙
const G_MID_DOT := 250         # ·
const G_SQRT := 251            # √
const G_SUP2 := 253            # ²
const G_SQUARE := 254          # ■

const _UNICODE_MAP: Dictionary = {
	"☺": 1, "☻": 2, "♥": 3, "♦": 4, "♣": 5, "♠": 6, "•": 7, "◘": 8,
	"○": 9, "◙": 10, "♂": 11, "♀": 12, "♪": 13, "♫": 14, "☼": 15,
	"►": 16, "◄": 17, "↕": 18, "‼": 19, "¶": 20, "§": 21, "▬": 22, "↨": 23,
	"↑": 24, "↓": 25, "→": 26, "←": 27, "∟": 28, "↔": 29, "▲": 30, "▼": 31,
	"⌂": 127,
	"Ç": 128, "ü": 129, "é": 130, "â": 131, "ä": 132, "à": 133, "å": 134, "ç": 135,
	"ê": 136, "ë": 137, "è": 138, "ï": 139, "î": 140, "ì": 141, "Ä": 142, "Å": 143,
	"É": 144, "æ": 145, "Æ": 146, "ô": 147, "ö": 148, "ò": 149, "û": 150, "ù": 151,
	"ÿ": 152, "Ö": 153, "Ü": 154, "¢": 155, "£": 156, "¥": 157, "₧": 158, "ƒ": 159,
	"á": 160, "í": 161, "ó": 162, "ú": 163, "ñ": 164, "Ñ": 165, "ª": 166, "º": 167,
	"¿": 168, "⌐": 169, "¬": 170, "½": 171, "¼": 172, "¡": 173, "«": 174, "»": 175,
	"░": 176, "▒": 177, "▓": 178,
	"│": 179, "┤": 180, "╡": 181, "╢": 182, "╖": 183, "╕": 184, "╣": 185, "║": 186,
	"╗": 187, "╝": 188, "╜": 189, "╛": 190, "┐": 191, "└": 192, "┴": 193, "┬": 194,
	"├": 195, "─": 196, "┼": 197, "╞": 198, "╟": 199, "╚": 200, "╔": 201, "╩": 202,
	"╦": 203, "╠": 204, "═": 205, "╬": 206, "╧": 207, "╨": 208, "╤": 209, "╥": 210,
	"╙": 211, "╘": 212, "╒": 213, "╓": 214, "╫": 215, "╪": 216, "┘": 217, "┌": 218,
	"█": 219, "▄": 220, "▌": 221, "▐": 222, "▀": 223,
	"α": 224, "ß": 225, "Γ": 226, "π": 227, "Σ": 228, "σ": 229, "µ": 230, "τ": 231,
	"Φ": 232, "Θ": 233, "Ω": 234, "δ": 235, "∞": 236, "φ": 237, "ε": 238, "∩": 239,
	"≡": 240, "±": 241, "≥": 242, "≤": 243, "⌠": 244, "⌡": 245, "÷": 246, "≈": 247,
	"°": 248, "∙": 249, "·": 250, "√": 251, "ⁿ": 252, "²": 253, "■": 254,
}


## Initializes the active palette once at startup from data/init/colors.txt.
## Changes to colors.txt take effect on restart, never live.
static func init_palette(path: String = DEFAULT_COLORS_TXT_PATH) -> void:
	if _initialized:
		return
	load_colors_txt(path)


## Resets active palette to exact shipped DF 0.47.05 defaults.
static func reset_to_defaults() -> void:
	_active_rgb8 = DEFAULT_PALETTE_RGB8.duplicate()
	_rebuild_derived_palette()
	_loaded_from_path = "defaults"
	_load_errors.clear()
	_initialized = true


static func _rebuild_derived_palette() -> void:
	_active_colors.clear()
	_active_hex.clear()
	for slot in range(PALETTE_SIZE):
		var c8: Vector3i = _active_rgb8[slot]
		_active_colors.append(Color(float(c8.x) / 255.0, float(c8.y) / 255.0, float(c8.z) / 255.0, 1.0))
		_active_hex.append("#%02X%02X%02X" % [c8.x, c8.y, c8.z])


static func _ensure_initialized() -> void:
	if not _initialized:
		init_palette()


static func _log_colors_error(file_path: String, line_no: int, detail: String) -> void:
	var msg: String = "%s:%d: %s" % [file_path, line_no, detail]
	_load_errors.append(msg)
	push_error("colors.txt parse error: %s" % msg)


static func _is_strict_int_token(s: String) -> bool:
	if s.is_empty():
		return false
	var start: int = 0
	if s[0] == "-" or s[0] == "+":
		if s.length() == 1:
			return false
		start = 1
	for i in range(start, s.length()):
		var ch: int = s.unicode_at(i)
		if ch < 48 or ch > 57:
			return false
	return true


## Sample alternate colors.txt text used ONLY by the staged Table 4 scheme-swap preview strip.
const SAMPLE_ALT_COLORS_TXT := """[BLACK_R:18][BLACK_G:16][BLACK_B:26]
[BLUE_R:32][BLUE_G:64][BLUE_B:144]
[GREEN_R:44][GREEN_G:148][GREEN_B:76]
[CYAN_R:48][CYAN_G:144][CYAN_B:152]
[RED_R:168][RED_G:44][RED_B:48]
[MAGENTA_R:152][MAGENTA_G:56][MAGENTA_B:144]
[BROWN_R:164][BROWN_G:116][BROWN_B:44]
[LGRAY_R:212][LGRAY_G:204][LGRAY_B:186]
[DGRAY_R:108][DGRAY_G:104][DGRAY_B:118]
[LBLUE_R:92][LBLUE_G:156][LBLUE_B:255]
[LGREEN_R:124][LGREEN_G:236][LGREEN_B:124]
[LCYAN_R:112][LCYAN_G:232][LCYAN_B:236]
[LRED_R:255][LRED_G:96][LRED_B:88]
[LMAGENTA_R:244][LMAGENTA_G:116][LMAGENTA_B:232]
[YELLOW_R:255][YELLOW_G:216][YELLOW_B:72]
[WHITE_R:255][WHITE_G:248][WHITE_B:232]"""

## Sample deliberately malformed colors.txt text used by the staged Table 4 error/fallback test.
const SAMPLE_MALFORMED_COLORS_TXT := """[BLUE_R:24][BLUE_G:48][BLUE_B:160]
[RED_R:999]
[green_g:128]
BROKEN_TOKEN"""


## Pure strict case-sensitive parser for colors.txt text.
## Does not mutate the active runtime palette; returns parsed rgb8, errors, and poisoned_slots.
static func parse_colors_txt_string(raw_text: String, source_path: String = "colors.txt", log_push_error: bool = false) -> Dictionary:
	var parsed_rgb: Array[Vector3i] = DEFAULT_PALETTE_RGB8.duplicate()
	var slot_poisoned: PackedByteArray = PackedByteArray()
	slot_poisoned.resize(PALETTE_SIZE)
	slot_poisoned.fill(0)
	var errors: Array[String] = []

	var lines: PackedStringArray = raw_text.replace("\r\n", "\n").replace("\r", "\n").split("\n")
	for idx in range(lines.size()):
		var line_no: int = idx + 1
		var trimmed: String = lines[idx].strip_edges()
		if trimmed.is_empty():
			continue

		# Parse one or more strict [KEY:VAL] tokens on the line; reject stray text outside brackets.
		var pos: int = 0
		var n: int = trimmed.length()
		while pos < n:
			while pos < n and (trimmed[pos] == " " or trimmed[pos] == "\t"):
				pos += 1
			if pos >= n:
				break
			if trimmed[pos] != "[":
				var msg0: String = "%s:%d: Malformed token (expected '['): '%s'" % [source_path, line_no, trimmed]
				errors.append(msg0)
				if log_push_error:
					push_error("colors.txt parse error: %s" % msg0)
				break
			var close_idx: int = trimmed.find("]", pos + 1)
			if close_idx == -1:
				var msg1: String = "%s:%d: Malformed token (missing closing ']'): '%s'" % [source_path, line_no, trimmed]
				errors.append(msg1)
				if log_push_error:
					push_error("colors.txt parse error: %s" % msg1)
				break
			var body: String = trimmed.substr(pos + 1, close_idx - pos - 1)
			pos = close_idx + 1

			var colon_idx: int = body.find(":")
			if colon_idx <= 0 or colon_idx != body.rfind(":"):
				var msg2: String = "%s:%d: Malformed token (expected [SLOT_C:VAL]): '[%s]'" % [source_path, line_no, body]
				errors.append(msg2)
				if log_push_error:
					push_error("colors.txt parse error: %s" % msg2)
				continue

			var key: String = body.substr(0, colon_idx)
			var val_str: String = body.substr(colon_idx + 1)

			var under_idx: int = key.rfind("_")
			if under_idx <= 0 or under_idx >= key.length() - 1:
				var msg3: String = "%s:%d: Malformed token key (missing _R/_G/_B): '[%s]'" % [source_path, line_no, body]
				errors.append(msg3)
				if log_push_error:
					push_error("colors.txt parse error: %s" % msg3)
				continue

			var slot_name: String = key.substr(0, under_idx)
			var chan: String = key.substr(under_idx + 1)

			if not SLOT_BY_NAME.has(slot_name):
				var upper_name: String = slot_name.to_upper()
				if SLOT_BY_NAME.has(upper_name):
					var bad_slot: int = int(SLOT_BY_NAME[upper_name])
					slot_poisoned[bad_slot] = 1
					var msg4: String = "%s:%d: Wrong case for slot '%s' (expected '%s'): '[%s]'" % [source_path, line_no, slot_name, upper_name, body]
					errors.append(msg4)
					if log_push_error:
						push_error("colors.txt parse error: %s" % msg4)
				else:
					var msg5: String = "%s:%d: Unknown slot name '%s': '[%s]'" % [source_path, line_no, slot_name, body]
					errors.append(msg5)
					if log_push_error:
						push_error("colors.txt parse error: %s" % msg5)
				continue

			var slot: int = int(SLOT_BY_NAME[slot_name])
			if chan != "R" and chan != "G" and chan != "B":
				slot_poisoned[slot] = 1
				var msg6: String = "%s:%d: Invalid channel '%s' (expected uppercase R, G, or B): '[%s]'" % [source_path, line_no, chan, body]
				errors.append(msg6)
				if log_push_error:
					push_error("colors.txt parse error: %s" % msg6)
				continue

			if not _is_strict_int_token(val_str):
				slot_poisoned[slot] = 1
				var msg7: String = "%s:%d: Non-integer RGB value '%s' for %s_%s: '[%s]'" % [source_path, line_no, val_str, slot_name, chan, body]
				errors.append(msg7)
				if log_push_error:
					push_error("colors.txt parse error: %s" % msg7)
				continue

			var val: int = int(val_str)
			if val < 0 or val > 255:
				slot_poisoned[slot] = 1
				var msg8: String = "%s:%d: Out-of-range RGB value %d (expected 0..255) for %s_%s: '[%s]'" % [source_path, line_no, val, slot_name, chan, body]
				errors.append(msg8)
				if log_push_error:
					push_error("colors.txt parse error: %s" % msg8)
				continue

			var cur: Vector3i = parsed_rgb[slot]
			if chan == "R":
				cur.x = val
			elif chan == "G":
				cur.y = val
			else:
				cur.z = val
			parsed_rgb[slot] = cur

	var final_rgb: Array[Vector3i] = []
	var poisoned_list: Array[int] = []
	for slot in range(PALETTE_SIZE):
		if slot_poisoned[slot] != 0:
			final_rgb.append(DEFAULT_PALETTE_RGB8[slot])
			poisoned_list.append(slot)
		else:
			final_rgb.append(parsed_rgb[slot])

	return {
		"ok": errors.is_empty(),
		"path": source_path,
		"rgb8": final_rgb,
		"errors": errors,
		"poisoned_slots": poisoned_list,
	}


## Strict case-sensitive parser for data/init/colors.txt.
## Tokens must have the exact form [SLOT_R:val], [SLOT_G:val], or [SLOT_B:val]
## with canonical uppercase slot names and integer values in 0..255.
## Malformed tokens, unknown slots, wrong case, and out-of-range values are logged
## with file path and line number, and that slot falls back to its shipped default.
static func load_colors_txt(path: String = DEFAULT_COLORS_TXT_PATH) -> Dictionary:
	_active_rgb8 = DEFAULT_PALETTE_RGB8.duplicate()
	_load_errors.clear()
	_loaded_from_path = path
	_initialized = true

	if not FileAccess.file_exists(path):
		# Absent by design in the public build (original data file not shipped);
		# built-in defaults apply, so this is a plain note, not an error.
		var msg_missing: String = "%s:0: colors.txt file not found; falling back to shipped DF 0.47.05 defaults." % path
		_load_errors.append(msg_missing)
		print(msg_missing)
		_rebuild_derived_palette()
		return {"ok": false, "path": path, "errors": _load_errors.duplicate()}

	var f: FileAccess = FileAccess.open(path, FileAccess.READ)
	if f == null:
		var msg_open: String = "%s:0: Could not open colors.txt; falling back to shipped DF 0.47.05 defaults." % path
		_load_errors.append(msg_open)
		print(msg_open)
		_rebuild_derived_palette()
		return {"ok": false, "path": path, "errors": _load_errors.duplicate()}

	var raw_text: String = f.get_as_text()
	f.close()

	var parsed: Dictionary = parse_colors_txt_string(raw_text, path, true)
	var parsed_rgb: Array = parsed["rgb8"]
	for slot in range(PALETTE_SIZE):
		_active_rgb8[slot] = parsed_rgb[slot]
	for err in parsed["errors"]:
		_load_errors.append(str(err))

	_rebuild_derived_palette()
	return {
		"ok": _load_errors.is_empty(),
		"path": path,
		"errors": _load_errors.duplicate(),
	}


static func get_loaded_path() -> String:
	_ensure_initialized()
	return _loaded_from_path


static func get_load_errors() -> Array[String]:
	_ensure_initialized()
	return _load_errors.duplicate()


static func clamp_slot(idx: int) -> int:
	return idx & 15


## Ensures a foreground slot on a BLACK background is never BLACK itself (coerces to DGRAY).
static func safe_fg(slot: int, bg: int = BLACK) -> int:
	var s: int = slot & 15
	if s == BLACK and (bg & 15) == BLACK:
		return DGRAY
	return s


static func color(idx: int) -> Color:
	_ensure_initialized()
	return _active_colors[idx & 15]


static func rgb8(idx: int) -> Vector3i:
	_ensure_initialized()
	return _active_rgb8[idx & 15]


static func hex(idx: int) -> String:
	_ensure_initialized()
	return _active_hex[idx & 15]


static func slot_name(idx: int) -> String:
	return SLOT_NAMES[idx & 15]


static func color_name(idx: int) -> String:
	return SLOT_NAMES[idx & 15]


static func short_name(idx: int) -> String:
	return SLOT_NAMES[idx & 15]


static func slot_from_name(name_str: String, fallback: int = LGRAY) -> int:
	if SLOT_BY_NAME.has(name_str):
		return int(SLOT_BY_NAME[name_str])
	return fallback & 15


static func pair_index(idx: int) -> int:
	return idx & 7


static func is_bright(idx: int) -> bool:
	return (idx & 8) != 0


static func dark(idx: int) -> int:
	return DARK_PAIR[idx & 15]


static func bright(idx: int) -> int:
	return BRIGHT_PAIR[idx & 15]


static func pair_partner(idx: int) -> int:
	return PAIR_PARTNER[idx & 15]


## Resolves the dark pair member directly from the centralized dark/bright pairing
## (bright indices 8..15 map to their dark pair 0..7; dark indices remain dark).
static func dark_pair_slot(idx: int) -> int:
	return DARK_PAIR[idx & 15]


## Resolves unlit/buried foreground dark-pair shading while guaranteeing BLACK is never used as a foreground glyph colour.
## Bright slots move to their dark pair; DGRAY (whose dark pair is BLACK) stays DGRAY.
static func dark_pair_fg(idx: int) -> int:
	var d: int = DARK_PAIR[idx & 15]
	if d == BLACK:
		return DGRAY
	return d


## Resolves tick-based pair flashing directly from the centralized dark/bright pairing.
static func flash_pair(idx: int, phase: bool) -> int:
	return PAIR_PARTNER[idx & 15] if phase else (idx & 15)


## Resolves an announcement severity slot from the centralized ANNOUNCEMENT_TYPES table.
static func get_announcement_color(label: String, fallback: int = LGRAY) -> int:
	if ANNOUNCEMENT_TYPES.has(label):
		return safe_fg(int(ANNOUNCEMENT_TYPES[label]["slot"]), BLACK)
	return safe_fg(fallback, BLACK)


## Centralized palette export table used by saves, diagnostics, and external exports.
## Reflects the active startup scheme loaded from data/init/colors.txt.
static func export_palette_table() -> Array[Dictionary]:
	_ensure_initialized()
	var table: Array[Dictionary] = []
	for slot in range(PALETTE_SIZE):
		var c8: Vector3i = _active_rgb8[slot]
		table.append({
			"slot": slot,
			"slot_name": SLOT_NAMES[slot],
			"pair": slot & 7,
			"is_bright": (slot & 8) != 0,
			"name": SLOT_NAMES[slot],
			"hex": _active_hex[slot],
			"rgb": [c8.x, c8.y, c8.z],
			"dark_slot": DARK_PAIR[slot],
			"bright_slot": BRIGHT_PAIR[slot],
		})
	return table


static func char_to_code(ch: String) -> int:
	if ch.is_empty():
		return G_SPACE
	var u: int = ch.unicode_at(0)
	if u >= 32 and u <= 126:
		return u
	if _UNICODE_MAP.has(ch):
		return int(_UNICODE_MAP[ch])
	return G_SPACE


static func digit_code(n: int) -> int:
	return 48 + clampi(n, 0, 9)


static func code_to_char(code: int) -> String:
	var c: int = code & 255
	if c >= 32 and c <= 126:
		return char(c)
	for k in _UNICODE_MAP.keys():
		if int(_UNICODE_MAP[k]) == c:
			return str(k)
	return " "


## Returns true if the given single-character String has an exact CP437 representation
## (printable ASCII 32..126 or extended CP437 glyphs in _UNICODE_MAP).
static func is_cp437_char(ch: String) -> bool:
	if ch.length() != 1:
		return false
	var u: int = ch.unicode_at(0)
	if u >= 32 and u <= 126:
		return true
	return _UNICODE_MAP.has(ch)


## Returns true if the given Unicode code point is representable in CP437.
static func is_cp437_unicode(u: int) -> bool:
	if u >= 32 and u <= 126:
		return true
	if u <= 0:
		return false
	return _UNICODE_MAP.has(char(u))

