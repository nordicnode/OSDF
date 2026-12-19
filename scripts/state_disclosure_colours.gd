class_name StateDisclosureColours
extends RefCounted
## Prompt 5.6 sole owner: state-disclosure entitlement
## for profession colours and flashing. Known-state
## colour assignments cited Prompt 5.3 restated none;
## glyph precedence 4.11, identification owners
## 16.5/68.11, unit-list membership 17.5, alert
## entitlement 11.5, fixture contract 6.14, knowledge
## schema 12.17 / canonical table 63.14 cited never
## redefined. Genuine evidence (audit-b-4-6):
## announcements.txt pins announcement surface with
## pause/recenter for STRANGE_MOOD, BERSERK_CITIZEN,
## AMBUSH_THIEF, AMBUSH_SNATCHER and CITIZEN_MISSING
## (UCR_A); genuine unit-list capture pins categories
## Citizens/Pets-Livestock/Others/Dead-Missing and
## per-profession name colours. Neither pins colour or
## flash entitlement before discovery, cover-profession
## colour, flip tick vs announcement, or residual
## colour. Every entitlement row candidate interim
## project-chosen non-classic behind
## VRF-5.6-state-disclosure-colours. No live consumer
## rewired; consumers cite this owner. PARTIAL.
const VERIFY_ROW := "VRF-5.6-state-disclosure-colours"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
const STATES := [
	"mood_fey", "mood_secretive", "mood_macabre",
	"mood_fell", "insanity_melancholy",
	"insanity_stark_raving", "berserk", "vampire",
	"werebeast_human_form", "werebeast_beast_form",
	"necromancer", "secret_bearing_profession",
	"visitor", "invader", "thief_undiscovered",
	"snatcher_undiscovered", "possessed",
	"unconscious", "dead", "missing",
	"accused_innocent", "visitor_under_alias",
	"default_no_state",
]
## States whose truth is a secret until a discovery
## event: before it, only the cover identity may show.
const SECRET_STATES := [
	"vampire", "werebeast_human_form", "necromancer",
	"secret_bearing_profession", "thief_undiscovered",
	"snatcher_undiscovered", "accused_innocent",
	"visitor_under_alias",
]
## States genuine announcements disclose by event;
## colour/flash entitlement still interim (audit-b).
const ANNOUNCED_STATES := [
	"mood_fey", "mood_secretive", "mood_macabre",
	"mood_fell", "possessed", "berserk",
	"thief_undiscovered", "snatcher_undiscovered",
	"missing",
]
const SURFACES := ["map", "unit_list", "look",
	"view_unit_header", "announcement"]
const HAZARDS := [
	["secret_state_colour_certifies_before_discovery",
		"repaired-interim"],
	["flash_timestamps_sealed_or_unreachable_event",
		"repaired-interim"],
	["earliest_surface_discloses_without_asymmetry_row",
		"repaired-interim"],
	["cover_profession_shows_true_colour_early",
		"repaired-interim"],
	["residual_colour_after_cure_or_transformation",
		"repaired-interim"],
]

static func census() -> Array:
	var rows: Array = []
	for s in STATES:
		for v in SURFACES:
			rows.append(row(s, v))
	return rows

static func row(state: String, surface: String) -> Dictionary:
	if not STATES.has(state) or not SURFACES.has(surface):
		return {}
	var secret: bool = SECRET_STATES.has(state)
	var announced: bool = ANNOUNCED_STATES.has(state)
	var before := "shown only after event/discovery: " \
		+ "profession colour before, no state flash " \
		+ "(interim)"
	if secret:
		before = "never shown before discovery: cover " \
			+ "profession colour only, no state flash, " \
			+ "no true colour (interim)"
	elif state == "default_no_state":
		before = "default row: profession colour cited " \
			+ "5.3, no state flash (interim)"
	elif announced and surface == "announcement":
		before = "announcement event surface pinned " \
			+ "genuine flags (audit-b-4-6); wording " \
			+ "cited announcement catalogue (interim)"
	var asymmetry := "no asymmetry: no surface discloses " \
		+ "earlier than another (interim)"
	if announced:
		asymmetry = "printed asymmetry: announcement " \
			+ "event is the earliest disclosure; map " \
			+ "flash additionally needs revealed tile, " \
			+ "unit-list flash known membership " \
			+ "(interim)"
	return {
		"entity_event": state,
		"knower": "player; fortress knowledge cited " \
			+ "16.5/68.11 restated none (interim)",
		"surface": surface,
		"timing_trigger": flip_event(state),
		"grade": "unknown before flip, known after " \
			+ "(interim)",
		"as_of_staleness": "as of flip tick; no stale " \
			+ "colour retained after flip (interim)",
		"naming_form": "cover identity before flip, " \
			+ "true identity after, secret states; " \
			+ "known name otherwise (interim)",
		"entitlement_before_discovery": before,
		"entitlement_after_discovery": "shown only " \
			+ "after discovery: state colour/flash " \
			+ "cited 5.3 where defined (interim)",
		"cover_profession_rule": "cover colour, never " \
			+ "true colour, no third behaviour " \
			+ "(interim)" if secret else
			"no cover profession; known profession " \
			+ "colour cited 5.3 (interim)",
		"flash_conditions": "flash is disclosure: map " \
			+ "flash only on revealed entitled tile, " \
			+ "unit-list flash only known membership, " \
			+ "never through wall or while " \
			+ "unreachable-and-unknown; alert letter " \
			+ "interaction cited 11.5 (interim)",
		"unit_list_category": category(state),
		"flip_rule": "flip on discovery tick, colour " \
			+ "after announcement line same tick; " \
			+ "no residual colour after cure, mood " \
			+ "end, transformation back or death " \
			+ "beyond dead row (interim)",
		"surface_asymmetry": asymmetry,
		"query_route": "known-state record only; " \
			+ "authoritative secret state never read " \
			+ "by colour/flash query before flip " \
			+ "(interim)",
		"accessibility": "no colour-blind variant " \
			+ "evidenced genuine; any variant inherits " \
			+ "these rows, never discloses earlier " \
			+ "(interim)",
		"verify": VERIFY_ROW,
		"label": INTERIM,
	}

static func flip_event(state: String) -> String:
	match state:
		"vampire", "necromancer", \
		"secret_bearing_profession", \
		"visitor_under_alias", "accused_innocent":
			return "identification/revelation event " \
				+ "cited 16.5/68.11 (interim)"
		"werebeast_human_form", "werebeast_beast_form":
			return "transformation is the discovery " \
				+ "event (interim)"
		"thief_undiscovered", "snatcher_undiscovered":
			return "ambush discovery announcement, " \
				+ "genuine flags pinned (interim)"
		"mood_fey", "mood_secretive", "mood_macabre", \
		"mood_fell", "possessed":
			return "strange mood announcement / mood " \
				+ "success or failure end (interim)"
		"insanity_melancholy", "insanity_stark_raving", \
		"berserk":
			return "insanity/berserk onset announcement " \
				+ "or recovery (interim)"
		"dead", "missing", "unconscious":
			return "death/missing/unconscious discovery " \
				+ "(interim)"
		"visitor", "invader":
			return "arrival/identification as visitor " \
				+ "or invader (interim)"
		_:
			return "no flip; default row (interim)"

static func category(state: String) -> String:
	## Genuine categories pinned by capture; placement
	## of secret states before flip is interim.
	if state in ["dead", "missing"]:
		return "Dead/Missing (genuine category; " \
			+ "placement timing interim)"
	if state in ["visitor", "invader",
			"visitor_under_alias"]:
		return "Others (genuine category; alias " \
			+ "placement interim)"
	return "Citizens or Others by known membership " \
		+ "cited 17.5 (interim)"

## Presentation query. Secret truth arguments are
## deliberately unused before discovery: varying the
## true colour of an undiscovered secret changes
## nothing observable on any surface.
static func presentation(state: String, surface: String,
		discovered: bool, cover_colour: int,
		_true_colour: int, revealed_tile: bool,
		known_member: bool) -> Dictionary:
	if row(state, surface).is_empty():
		return {}
	var secret: bool = SECRET_STATES.has(state)
	var entitled: bool = discovered
	var colour_source := "known_state"
	var colour := _true_colour
	if not discovered and state != "default_no_state":
		colour_source = "cover_profession" if secret \
			else "profession"
		colour = cover_colour
	elif state == "default_no_state":
		colour_source = "profession_default"
		colour = cover_colour
	var flash := false
	if entitled and state != "default_no_state":
		if surface == "map":
			flash = revealed_tile
		elif surface == "unit_list":
			flash = known_member
		else:
			flash = false
	return {
		"colour": colour,
		"colour_source": colour_source,
		"flash": flash,
		"category": category("visitor_under_alias")
			if (not entitled and state in
			["thief_undiscovered",
			"snatcher_undiscovered"])
			else category(state),
		"naming": "true" if (entitled or not secret)
			else "cover",
	}

static func hazards() -> Array:
	return HAZARDS.duplicate(true)
