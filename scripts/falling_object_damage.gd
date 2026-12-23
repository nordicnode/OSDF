extends RefCounted
## Falling-object / collapse-over-creature owner
## (hazards-fluids scenario falling-object-damage).
##
## Genuine 0.47.05 values measured live via the DFHack
## staged scenario falling-object-damage (base save
## region2-00125-04-01, 7 citizens, PASS 7/0, advance
## 8s but tick delta only 1: the collapse auto-paused):
## 3 pen dogs staged alive, wounds=0, blood full
## (slab-dog 2940/2940 size_cur=3059, boulder-dog
## 3120/3120 size_cur=3246, control-dog 2790/2790
## size_cur=2903); a 3x3 natural StoneWall slab at z+2
## over the slab-dog lost its z+1 support and collapsed
## completely (slab_walls_remaining=0/9), raising 41
## dust flows and exactly 1 new announcement,
## "Something has collapsed on the surface!"; 2 granite
## boulders teleported to z+5 over the boulder-dog and
## z+10 over an empty pen did NOT descend in that
## 1 tick (positions unchanged, on_ground=true,
## value=3, boulders-descended=0/2); citizens 7 -> 7.
## All 3 dogs read dead=true after, control included,
## still wounds=0 and blood full, so the genuine scene
## does NOT attribute any wound, blood loss or death to
## the slab or to either boulder. Those recorded counts
## stay labelled recorded only below.
##
## PARTIAL, named: OSDF now runs real item gravity in
## step_tick (simulation.gd _step_falling_items): an
## unsupported, uncarried, uncontained item descends
## 1 z-level per tick (interim rate, unproven against
## genuine projectile physics), fall height is held on
## the item, and landing records an impact (tick,
## height, creature ids at the impact tile) plus the
## existing knocked-down-by-falling-item incidental
## report for a creature hit. Slab collapse reuses the
## existing cave-in path (rubble item, dust contaminant,
## interim hp-45 to creatures at the impact tile, kill
## at hp<=0) and the surface collapse announcement now
## reads the genuine recorded wording. No wound,
## blood, body-part or boulder-impact damage formula is
## reproduced: a landed boulder records its impact and
## changes no hp, because the genuine scene proved no
## damage number. Parabolic projectile arcs, collision
## dodging, landing-material density, armour and the
## genuine dust-flow count (41) are not reproduced.

# Recorded genuine staged scene, labelled recorded only.
const GENUINE_CENSUS := {
	"citizens": 7,
	"tick_delta": 1,
	"dogs_staged": 3,
	"slab_walls_before": 9,
	"slab_walls_after": 0,
	"dust_flows": 41,
	"new_announcements": 1,
	"boulders_staged": 2,
	"boulders_descended": 0,
	"collapse_announcement":
		"Something has collapsed on the surface!",
}
const GENUINE_DOGS := [
	{"label": "slab-dog", "blood": 2940,
		"blood_max": 2940, "size_cur": 3059,
		"wounds": 0},
	{"label": "boulder-dog", "blood": 3120,
		"blood_max": 3120, "size_cur": 3246,
		"wounds": 0},
	{"label": "control-dog", "blood": 2790,
		"blood_max": 2790, "size_cur": 2903,
		"wounds": 0},
]
const GENUINE_BOULDERS := [
	{"label": "boulder-over-dog", "dz": 5,
		"desc": "granite", "value": 3,
		"descended": false},
	{"label": "boulder-no-target", "dz": 10,
		"desc": "granite", "value": 3,
		"descended": false},
]
# Interim OSDF descent rate: 1 z-level per tick. The
# genuine scene recorded 0 descent in 1 tick for
# teleported on_ground boulders, so no genuine rate is
# claimed here -- PARTIAL.
const DESCENT_PER_TICK := 1
# Existing interim cave-in crush, reused for slab
# collapse only. Not a proven genuine damage number.
const COLLAPSE_HP_DAMAGE := 45


static func validate() -> Array:
	var errors: Array = []
	if int(GENUINE_CENSUS["citizens"]) != 7:
		errors.append("citizens")
	if int(GENUINE_CENSUS["tick_delta"]) != 1:
		errors.append("tick_delta")
	if int(GENUINE_CENSUS["dogs_staged"]) != 3 \
			or GENUINE_DOGS.size() != 3:
		errors.append("dogs")
	if int(GENUINE_CENSUS["slab_walls_before"]) != 9 \
			or int(GENUINE_CENSUS["slab_walls_after"]) != 0:
		errors.append("slab")
	if int(GENUINE_CENSUS["dust_flows"]) != 41:
		errors.append("dust")
	if int(GENUINE_CENSUS["new_announcements"]) != 1:
		errors.append("announcements")
	if int(GENUINE_CENSUS["boulders_staged"]) != 2 \
			or GENUINE_BOULDERS.size() != 2 \
			or int(GENUINE_CENSUS["boulders_descended"]) != 0:
		errors.append("boulders")
	if str(GENUINE_CENSUS["collapse_announcement"]) \
			!= "Something has collapsed on the surface!":
		errors.append("announcement_text")
	for dog in GENUINE_DOGS:
		if int(dog["blood"]) != int(dog["blood_max"]) \
				or int(dog["wounds"]) != 0:
			errors.append("dog:" + str(dog["label"]))
	for boulder in GENUINE_BOULDERS:
		if bool(boulder["descended"]) \
				or int(boulder["value"]) != 3:
			errors.append("boulder:" + str(boulder["label"]))
	if DESCENT_PER_TICK != 1 or COLLAPSE_HP_DAMAGE != 45:
		errors.append("interim_constants")
	return errors


## Held census only: live OSDF items/creatures, never
## the recorded genuine population. Counts falling
## items, landed impacts, boulders and dogs actually
## held, plus bad records (impact without height).
static func held_census(items: Array,
		creatures: Array) -> Dictionary:
	var falling := 0
	var impacts := 0
	var impacts_on_creature := 0
	var boulders := 0
	var bad := 0
	for it_v in items:
		var it: Dictionary = it_v
		if bool(it.get("falling", false)):
			falling += 1
		if str(it.get("kind", "")) == "boulder":
			boulders += 1
		var impact: Dictionary = it.get("last_impact", {})
		if not impact.is_empty():
			impacts += 1
			if int(impact.get("height", 0)) <= 0:
				bad += 1
			if not (impact.get("creature_ids", []) \
					as Array).is_empty():
				impacts_on_creature += 1
	var dogs := 0
	var dogs_alive := 0
	for c_v in creatures:
		var c: Dictionary = c_v
		if str(c.get("species", "")) == "dog":
			dogs += 1
			if bool(c.get("alive", true)):
				dogs_alive += 1
	return {
		"items": items.size(),
		"falling": falling,
		"impacts": impacts,
		"impacts_on_creature": impacts_on_creature,
		"boulders": boulders,
		"dogs": dogs,
		"dogs_alive": dogs_alive,
		"bad": bad,
	}
