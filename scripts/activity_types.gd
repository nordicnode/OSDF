extends RefCounted
## Activity type surfaces owner (dwarf-life activities).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario activity-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 13/0): DFHack r8 exposes
## NO df.activity_type enum (0 keys); the type surface is
## df.activity_event_type with exactly 28 keys (TrainingSession=0
## .. StoreObject=27, dense) plus df.activity_entry_type with
## exactly 10 sparse keys (TrainingSession=0, IndividualSkillDrill=1,
## Conflict=2, Conversation=5, Prayer=7, Socialize=8, Research=9,
## FillServiceOrder=10, Read=11, Play=12). Entry values are their
## own numbering, NOT event values: Conversation is entry 5 but
## event 7, Socialize entry 8 but event 12. The one live activity
## at load was raw_type=5 with 1 event; which surface activity.type
## numbers from was not settled by that scene (5 reads Conversation
## as an entry, RangedPractice as an event), so OSDF records the
## entry type it staged and names the ambiguity PARTIAL rather
## than guessing. Genuine activity fields were
## [army_controller, events, id, next_event_id, type] and
## world.activities fields [all, bad]; the first event had no
## .type field, its fields included participants/flags/turns/menu.
## Citizen units carried activity-named fields
## [activities, social_activities].
##
## PARTIAL, named: OSDF stages activity records through
## Simulation.create_activity and holds them through ticks and
## save/load, but no activity is generated spontaneously by dwarf
## needs yet (genuine had 1 live at load unprompted), none is
## driven to completion, turns/flags/menu semantics, participant
## joining/leaving, social_activities, army_controller use and
## expiry of transient activities are not simulated. The census
## surfaces above are exact; the behaviour behind them is not.

# Genuine df.activity_event_type, dense 0..27 in measured order.
const EVENT_TYPES: Array[String] = [
	"TrainingSession", "CombatTraining", "SkillDemonstration",
	"IndividualSkillDrill", "Sparring", "RangedPractice",
	"Harassment", "Conversation", "Conflict", "Guard",
	"Reunion", "Prayer", "Socialize", "Worship", "Performance",
	"Research", "PonderTopic", "DiscussTopic", "Read",
	"FillServiceOrder", "Write", "CopyWrittenContent",
	"TeachTopic", "Play", "MakeBelieve", "PlayWithToy",
	"Encounter", "StoreObject",
]

# Genuine df.activity_entry_type, sparse: name -> measured value.
const ENTRY_TYPES := {
	"TrainingSession": 0, "IndividualSkillDrill": 1,
	"Conflict": 2, "Conversation": 5, "Prayer": 7,
	"Socialize": 8, "Research": 9, "FillServiceOrder": 10,
	"Read": 11, "Play": 12,
}


static func event_type_count() -> int:
	return EVENT_TYPES.size()


static func event_type_name(value: int) -> String:
	if value < 0 or value >= EVENT_TYPES.size():
		return ""
	return EVENT_TYPES[value]


static func event_type_value(type_name: String) -> int:
	return EVENT_TYPES.find(type_name)


static func entry_type_count() -> int:
	return ENTRY_TYPES.size()


static func entry_type_name(value: int) -> String:
	for type_name in ENTRY_TYPES:
		if int(ENTRY_TYPES[type_name]) == value:
			return str(type_name)
	return ""


static func entry_type_value(type_name: String) -> int:
	return int(ENTRY_TYPES.get(type_name, -1))


static func is_entry_type(value: int) -> bool:
	return entry_type_name(value) != ""


## Entry names sharing a name with an event type but numbered
## differently across the 2 surfaces (genuine measured drift trap).
static func renumbered_entry_types() -> Array[String]:
	var out: Array[String] = []
	for type_name in ENTRY_TYPES:
		var ev := event_type_value(str(type_name))
		if ev >= 0 and ev != int(ENTRY_TYPES[type_name]):
			out.append(str(type_name))
	out.sort()
	return out


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if EVENT_TYPES.size() != 28:
		errors.append("event types %d want 28" % EVENT_TYPES.size())
	if ENTRY_TYPES.size() != 10:
		errors.append("entry types %d want 10" % ENTRY_TYPES.size())
	var seen := {}
	for type_name in EVENT_TYPES:
		if seen.has(type_name):
			errors.append("duplicate event type " + type_name)
		seen[type_name] = true
	var values := {}
	for type_name in ENTRY_TYPES:
		var v := int(ENTRY_TYPES[type_name])
		if values.has(v):
			errors.append("duplicate entry value %d" % v)
		values[v] = true
		if not seen.has(type_name):
			errors.append("entry type not an event name " + str(type_name))
	return errors
