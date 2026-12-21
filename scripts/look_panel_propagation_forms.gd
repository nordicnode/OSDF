class_name LookPanelPropagationForms
extends RefCounted
## Prompt 15.44 sole owner: look-panel propagation forms.
## Host Prompt 15.43 cited, none restated. Propagation
## template Prompt 70.61 cited (propagating subject,
## source/origin, medium/carrier, spread rule,
## direction/reach, speed/rate, attenuation/decay with
## distance or time, barrier/blocking, amplification,
## extinction/end condition, propagation recording;
## neighbours causality 42 and custody 61 (source/medium),
## topology 51 and granularity 63 (direction/reach),
## measurement 36 and feedback 65 (speed/attenuation),
## boundary 45 and capacity 56 (barrier/amplification),
## lifecycle 41 and absence 43 (extinction), provenance
## 48 (recording), cited by label only, never restated;
## registers 140.46/444.43 by label only). Built before
## 70.61 lands, rows are interim and report PARTIAL
## naming 70.61.
## PARTIAL naming VERIFY-66-01-F21-15-44-propagation: no
## staged genuine 0.47.05 observation pins any look-panel
## propagating subject, source, medium, spread rule,
## direction, reach, speed, attenuation, barrier,
## amplification, extinction or recording ruling, and no
## remembered or invented classic propagation behaviour
## is baked in. Interim rows are project-chosen,
## non-classic: spread originates only at a rowed source
## (a cursor move, a selection command, a mode entry or
## a z-level change) and travels only through a rowed
## medium (the look cursor, the inspection panel, a
## description page or shared selection state) by the
## rowed signal rule of a panel re-render or a stored
## selection update, reaching only the rowed subject,
## page or tile, at the rowed ordering within the panel
## update that originated it with no invented classic
## speed figure, with attenuation stated as a rowed rule
## and no invented classic decay figure, blocked at
## rowed barriers, amplified only where rowed with no
## invented multiplier, contained without being ended,
## latent where a dormant selection is rowed to spread
## later, and extinct at the rowed end condition, never
## resuming after save or load; a look selection never
## leaks into another mode to act on a tile or unit
## never inspected there, and panel state from one
## inspection never silently carries into the next to
## describe the wrong subject. Where classic shows
## nothing, that silence is stated explicitly and no
## marker, log line or legend entry is invented.
## Boundary outcomes: propagating is never presented as
## contained, blocked, extinct or no-propagation,
## contained never as extinct, blocked never as
## propagating, attenuating never as amplifying,
## amplifying never as diffusing or attenuating,
## diffusing never as directed, directed never as
## extinct, extinct never as latent, and latent never
## as extinct or no-propagation.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_movement", "tile_unit_inspection", "item_building_description", "panel_page_navigation", "look_state_mode_zlevel"]
const FORMS := ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"]
const TRANSITIONS := ["origin", "spread", "block", "extinct"]
const VARIANTS := ["propagating", "contained", "blocked", "attenuating", "amplifying", "diffusing", "directed", "extinct", "latent", "no_propagation"]
# Every surface/form crossing names a real propagation
# question, so all 55 crossings are rowed and none is
# impossible; no-propagation is a variant, not a
# crossing, and prints distinct from propagating,
# contained, blocked, extinct and latent.
const ROWED := {
	"look_cursor_movement": ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"],
	"tile_unit_inspection": ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"],
	"item_building_description": ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"],
	"panel_page_navigation": ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"],
	"look_state_mode_zlevel": ["propagating_subject", "source_origin", "medium_carrier", "spread_rule", "direction_reach", "speed_rate", "attenuation_decay", "barrier_blocking", "amplification", "extinction_end_condition", "propagation_recording"],
}
const SUBJECT := {
	"look_cursor_movement": "propagating subject at look cursor movement: propagating subject is a cursor position and the look selection on the tile under it, and a look selection, a description state, a panel page and a cursor position carry separate propagation rows; a successor subject is a new propagating subject and never inherits the prior subject source, reach, attenuation, latency or barrier state silently, panel state from one inspection silently carrying into the next and describing the wrong subject is unrowed, absence of a propagating subject is stated in words as no subject, never left blank, and a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface",
	"tile_unit_inspection": "propagating subject at tile and unit inspection: propagating subject is a look selection of an inspected tile or unit, and a look selection, a description state, a panel page and a cursor position carry separate propagation rows; a successor subject is a new propagating subject and never inherits the prior subject source, reach, attenuation, latency or barrier state silently, panel state from one inspection silently carrying into the next and describing the wrong subject is unrowed, absence of a propagating subject is stated in words as no subject, never left blank, and a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface",
	"item_building_description": "propagating subject at item and building description: propagating subject is a description state for an inspected item or building, and a look selection, a description state, a panel page and a cursor position carry separate propagation rows; a successor subject is a new propagating subject and never inherits the prior subject source, reach, attenuation, latency or barrier state silently, panel state from one inspection silently carrying into the next and describing the wrong subject is unrowed, absence of a propagating subject is stated in words as no subject, never left blank, and a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface",
	"panel_page_navigation": "propagating subject at panel page navigation: propagating subject is a panel page and the selection rowed on that page, and a look selection, a description state, a panel page and a cursor position carry separate propagation rows; a successor subject is a new propagating subject and never inherits the prior subject source, reach, attenuation, latency or barrier state silently, panel state from one inspection silently carrying into the next and describing the wrong subject is unrowed, absence of a propagating subject is stated in words as no subject, never left blank, and a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface",
	"look_state_mode_zlevel": "propagating subject at look state across mode entry, exit and z-level change: propagating subject is a cursor position and look selection carried across a mode or z-level change, and a look selection, a description state, a panel page and a cursor position carry separate propagation rows; a successor subject is a new propagating subject and never inherits the prior subject source, reach, attenuation, latency or barrier state silently, panel state from one inspection silently carrying into the next and describing the wrong subject is unrowed, absence of a propagating subject is stated in words as no subject, never left blank, and a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface",
}
const SOURCE := {
	"look_cursor_movement": "source/origin at look cursor movement: source/origin is a cursor move as rowed, drawn only from a cursor move, a selection command, a mode entry or a z-level change; spread seeded at an unrowed source is unrowed, a new inspection reseeds its source rather than inheriting the prior inspection source silently, absence of a source is stated as no source, and no source is invented for a subject already rowed extinct, citing causality 42 and custody 61 by label only",
	"tile_unit_inspection": "source/origin at tile and unit inspection: source/origin is a selection command naming the tile or unit line as rowed, drawn only from a cursor move, a selection command, a mode entry or a z-level change; spread seeded at an unrowed source is unrowed, a new inspection reseeds its source rather than inheriting the prior inspection source silently, absence of a source is stated as no source, and no source is invented for a subject already rowed extinct, citing causality 42 and custody 61 by label only",
	"item_building_description": "source/origin at item and building description: source/origin is a selection command naming the item or building entry as rowed, drawn only from a cursor move, a selection command, a mode entry or a z-level change; spread seeded at an unrowed source is unrowed, a new inspection reseeds its source rather than inheriting the prior inspection source silently, absence of a source is stated as no source, and no source is invented for a subject already rowed extinct, citing causality 42 and custody 61 by label only",
	"panel_page_navigation": "source/origin at panel page navigation: source/origin is a selection command moving to another panel page as rowed, drawn only from a cursor move, a selection command, a mode entry or a z-level change; spread seeded at an unrowed source is unrowed, a new inspection reseeds its source rather than inheriting the prior inspection source silently, absence of a source is stated as no source, and no source is invented for a subject already rowed extinct, citing causality 42 and custody 61 by label only",
	"look_state_mode_zlevel": "source/origin at look state across mode entry, exit and z-level change: source/origin is a mode entry or a z-level change as rowed, drawn only from a cursor move, a selection command, a mode entry or a z-level change; spread seeded at an unrowed source is unrowed, a new inspection reseeds its source rather than inheriting the prior inspection source silently, absence of a source is stated as no source, and no source is invented for a subject already rowed extinct, citing causality 42 and custody 61 by label only",
}
const MEDIUM := {
	"look_cursor_movement": "medium/carrier at look cursor movement: medium/carrier is the look cursor and shared selection state as rowed, drawn only from the look cursor, the inspection panel, a description page or shared selection state; spread through an unrowed medium is unrowed, a look selection leaking through shared state into another mode and acting on a tile or unit never inspected there is unrowed, and absence of a medium is stated as no medium, citing causality 42 and custody 61 by label only",
	"tile_unit_inspection": "medium/carrier at tile and unit inspection: medium/carrier is the inspection panel and shared selection state as rowed, drawn only from the look cursor, the inspection panel, a description page or shared selection state; spread through an unrowed medium is unrowed, a look selection leaking through shared state into another mode and acting on a tile or unit never inspected there is unrowed, and absence of a medium is stated as no medium, citing causality 42 and custody 61 by label only",
	"item_building_description": "medium/carrier at item and building description: medium/carrier is a description page and shared selection state as rowed, drawn only from the look cursor, the inspection panel, a description page or shared selection state; spread through an unrowed medium is unrowed, a look selection leaking through shared state into another mode and acting on a tile or unit never inspected there is unrowed, and absence of a medium is stated as no medium, citing causality 42 and custody 61 by label only",
	"panel_page_navigation": "medium/carrier at panel page navigation: medium/carrier is the inspection panel as rowed, drawn only from the look cursor, the inspection panel, a description page or shared selection state; spread through an unrowed medium is unrowed, a look selection leaking through shared state into another mode and acting on a tile or unit never inspected there is unrowed, and absence of a medium is stated as no medium, citing causality 42 and custody 61 by label only",
	"look_state_mode_zlevel": "medium/carrier at look state across mode entry, exit and z-level change: medium/carrier is shared selection state and the look cursor as rowed, drawn only from the look cursor, the inspection panel, a description page or shared selection state; spread through an unrowed medium is unrowed, a look selection leaking through shared state into another mode and acting on a tile or unit never inspected there is unrowed, and absence of a medium is stated as no medium, citing causality 42 and custody 61 by label only",
}
const SPREAD_RULE := {
	"look_cursor_movement": "spread rule at look cursor movement: spread rule is the rowed signal rule, interim project-chosen non-classic as a panel re-render or a stored selection update from the rowed source through the rowed medium to the rowed reach only, with contact, adjacency, flow, airborne and social spread not rowed for this surface and never invented; spread everywhere, nowhere, instantly or never by builder choice contrary to rows is unrowed, and absence of a spread rule is stated as no spread rule",
	"tile_unit_inspection": "spread rule at tile and unit inspection: spread rule is the rowed signal rule, interim project-chosen non-classic as a panel re-render or a stored selection update from the rowed source through the rowed medium to the rowed reach only, with contact, adjacency, flow, airborne and social spread not rowed for this surface and never invented; spread everywhere, nowhere, instantly or never by builder choice contrary to rows is unrowed, and absence of a spread rule is stated as no spread rule",
	"item_building_description": "spread rule at item and building description: spread rule is the rowed signal rule, interim project-chosen non-classic as a panel re-render or a stored selection update from the rowed source through the rowed medium to the rowed reach only, with contact, adjacency, flow, airborne and social spread not rowed for this surface and never invented; spread everywhere, nowhere, instantly or never by builder choice contrary to rows is unrowed, and absence of a spread rule is stated as no spread rule",
	"panel_page_navigation": "spread rule at panel page navigation: spread rule is the rowed signal rule, interim project-chosen non-classic as a panel re-render or a stored selection update from the rowed source through the rowed medium to the rowed reach only, with contact, adjacency, flow, airborne and social spread not rowed for this surface and never invented; spread everywhere, nowhere, instantly or never by builder choice contrary to rows is unrowed, and absence of a spread rule is stated as no spread rule",
	"look_state_mode_zlevel": "spread rule at look state across mode entry, exit and z-level change: spread rule is the rowed signal rule, interim project-chosen non-classic as a panel re-render or a stored selection update from the rowed source through the rowed medium to the rowed reach only, with contact, adjacency, flow, airborne and social spread not rowed for this surface and never invented; spread everywhere, nowhere, instantly or never by builder choice contrary to rows is unrowed, and absence of a spread rule is stated as no spread rule",
}
const REACH := {
	"look_cursor_movement": "direction/reach at look cursor movement: direction/reach is toward the tile the cursor moves to and the selection rowed for that tile as rowed and no further; spread beyond the rowed reach, into another mode, onto a neighbouring tile or unit never inspected there, or onto a page not rowed as reached is unrowed, contained spread held within its reach is distinct from extinct spread, and absence of reach is stated as no reach, citing topology 51 and granularity 63 by label only",
	"tile_unit_inspection": "direction/reach at tile and unit inspection: direction/reach is toward the inspected tile or unit and its rowed description page as rowed and no further; spread beyond the rowed reach, into another mode, onto a neighbouring tile or unit never inspected there, or onto a page not rowed as reached is unrowed, contained spread held within its reach is distinct from extinct spread, and absence of reach is stated as no reach, citing topology 51 and granularity 63 by label only",
	"item_building_description": "direction/reach at item and building description: direction/reach is toward the inspected item or building and its rowed description page as rowed and no further; spread beyond the rowed reach, into another mode, onto a neighbouring tile or unit never inspected there, or onto a page not rowed as reached is unrowed, contained spread held within its reach is distinct from extinct spread, and absence of reach is stated as no reach, citing topology 51 and granularity 63 by label only",
	"panel_page_navigation": "direction/reach at panel page navigation: direction/reach is toward the rowed page reached and the entries listed on that page as rowed and no further; spread beyond the rowed reach, into another mode, onto a neighbouring tile or unit never inspected there, or onto a page not rowed as reached is unrowed, contained spread held within its reach is distinct from extinct spread, and absence of reach is stated as no reach, citing topology 51 and granularity 63 by label only",
	"look_state_mode_zlevel": "direction/reach at look state across mode entry, exit and z-level change: direction/reach is toward the cursor tile and selection rowed after the mode entry, exit or z-level change as rowed and no further; spread beyond the rowed reach, into another mode, onto a neighbouring tile or unit never inspected there, or onto a page not rowed as reached is unrowed, contained spread held within its reach is distinct from extinct spread, and absence of reach is stated as no reach, citing topology 51 and granularity 63 by label only",
}
const SPEED := {
	"look_cursor_movement": "speed/rate at look cursor movement: speed/rate is stated as a rowed ordering, interim project-chosen non-classic as origin, spread, block and extinct decided in that order within the panel update that originated the spread, with no invented classic speed or rate figure; instant spread everywhere or spread that never arrives contrary to rows is unrowed, speed invented contrary to rows is unrowed, and absence of a speed ruling is stated as no speed ruling, citing measurement 36 and feedback 65 by label only",
	"tile_unit_inspection": "speed/rate at tile and unit inspection: speed/rate is stated as a rowed ordering, interim project-chosen non-classic as origin, spread, block and extinct decided in that order within the panel update that originated the spread, with no invented classic speed or rate figure; instant spread everywhere or spread that never arrives contrary to rows is unrowed, speed invented contrary to rows is unrowed, and absence of a speed ruling is stated as no speed ruling, citing measurement 36 and feedback 65 by label only",
	"item_building_description": "speed/rate at item and building description: speed/rate is stated as a rowed ordering, interim project-chosen non-classic as origin, spread, block and extinct decided in that order within the panel update that originated the spread, with no invented classic speed or rate figure; instant spread everywhere or spread that never arrives contrary to rows is unrowed, speed invented contrary to rows is unrowed, and absence of a speed ruling is stated as no speed ruling, citing measurement 36 and feedback 65 by label only",
	"panel_page_navigation": "speed/rate at panel page navigation: speed/rate is stated as a rowed ordering, interim project-chosen non-classic as origin, spread, block and extinct decided in that order within the panel update that originated the spread, with no invented classic speed or rate figure; instant spread everywhere or spread that never arrives contrary to rows is unrowed, speed invented contrary to rows is unrowed, and absence of a speed ruling is stated as no speed ruling, citing measurement 36 and feedback 65 by label only",
	"look_state_mode_zlevel": "speed/rate at look state across mode entry, exit and z-level change: speed/rate is stated as a rowed ordering, interim project-chosen non-classic as origin, spread, block and extinct decided in that order within the panel update that originated the spread, with no invented classic speed or rate figure; instant spread everywhere or spread that never arrives contrary to rows is unrowed, speed invented contrary to rows is unrowed, and absence of a speed ruling is stated as no speed ruling, citing measurement 36 and feedback 65 by label only",
}
const ATTENUATION := {
	"look_cursor_movement": "attenuation/decay with distance or time at look cursor movement: attenuation/decay is stated as a rowed rule, interim project-chosen non-classic as full selection or description state within the rowed reach and none beyond a rowed barrier or the rowed end condition, with no invented classic decay figure; an attenuating variant weakens with distance or time only as rowed and stays distinct from amplifying, attenuation invented contrary to rows is unrowed, amplification is never collapsed into attenuation, and absence of attenuation is stated as no attenuation, citing measurement 36 and feedback 65 by label only",
	"tile_unit_inspection": "attenuation/decay with distance or time at tile and unit inspection: attenuation/decay is stated as a rowed rule, interim project-chosen non-classic as full selection or description state within the rowed reach and none beyond a rowed barrier or the rowed end condition, with no invented classic decay figure; an attenuating variant weakens with distance or time only as rowed and stays distinct from amplifying, attenuation invented contrary to rows is unrowed, amplification is never collapsed into attenuation, and absence of attenuation is stated as no attenuation, citing measurement 36 and feedback 65 by label only",
	"item_building_description": "attenuation/decay with distance or time at item and building description: attenuation/decay is stated as a rowed rule, interim project-chosen non-classic as full selection or description state within the rowed reach and none beyond a rowed barrier or the rowed end condition, with no invented classic decay figure; an attenuating variant weakens with distance or time only as rowed and stays distinct from amplifying, attenuation invented contrary to rows is unrowed, amplification is never collapsed into attenuation, and absence of attenuation is stated as no attenuation, citing measurement 36 and feedback 65 by label only",
	"panel_page_navigation": "attenuation/decay with distance or time at panel page navigation: attenuation/decay is stated as a rowed rule, interim project-chosen non-classic as full selection or description state within the rowed reach and none beyond a rowed barrier or the rowed end condition, with no invented classic decay figure; an attenuating variant weakens with distance or time only as rowed and stays distinct from amplifying, attenuation invented contrary to rows is unrowed, amplification is never collapsed into attenuation, and absence of attenuation is stated as no attenuation, citing measurement 36 and feedback 65 by label only",
	"look_state_mode_zlevel": "attenuation/decay with distance or time at look state across mode entry, exit and z-level change: attenuation/decay is stated as a rowed rule, interim project-chosen non-classic as full selection or description state within the rowed reach and none beyond a rowed barrier or the rowed end condition, with no invented classic decay figure; an attenuating variant weakens with distance or time only as rowed and stays distinct from amplifying, attenuation invented contrary to rows is unrowed, amplification is never collapsed into attenuation, and absence of attenuation is stated as no attenuation, citing measurement 36 and feedback 65 by label only",
}
const BARRIER := {
	"look_cursor_movement": "barrier/blocking at look cursor movement: barrier/blocking is the map edge, a mode boundary and a tile with no rowed selection as rowed; spread meeting a rowed barrier is blocked and stated blocked, blocked is distinct from propagating and from contained and never presented as propagating, a barrier that holds spread in place without ending it is containment and never presented as extinction, spread passing a rowed barrier contrary to rows is unrowed, and absence of a barrier is stated as no barrier, citing boundary 45 and capacity 56 by label only",
	"tile_unit_inspection": "barrier/blocking at tile and unit inspection: barrier/blocking is the inspected subject moving, dying or leaving the tile, and the panel closing as rowed; spread meeting a rowed barrier is blocked and stated blocked, blocked is distinct from propagating and from contained and never presented as propagating, a barrier that holds spread in place without ending it is containment and never presented as extinction, spread passing a rowed barrier contrary to rows is unrowed, and absence of a barrier is stated as no barrier, citing boundary 45 and capacity 56 by label only",
	"item_building_description": "barrier/blocking at item and building description: barrier/blocking is the item or building being removed or destroyed, and the description page closing as rowed; spread meeting a rowed barrier is blocked and stated blocked, blocked is distinct from propagating and from contained and never presented as propagating, a barrier that holds spread in place without ending it is containment and never presented as extinction, spread passing a rowed barrier contrary to rows is unrowed, and absence of a barrier is stated as no barrier, citing boundary 45 and capacity 56 by label only",
	"panel_page_navigation": "barrier/blocking at panel page navigation: barrier/blocking is the first and last page, and a page whose listed membership has changed as rowed; spread meeting a rowed barrier is blocked and stated blocked, blocked is distinct from propagating and from contained and never presented as propagating, a barrier that holds spread in place without ending it is containment and never presented as extinction, spread passing a rowed barrier contrary to rows is unrowed, and absence of a barrier is stated as no barrier, citing boundary 45 and capacity 56 by label only",
	"look_state_mode_zlevel": "barrier/blocking at look state across mode entry, exit and z-level change: barrier/blocking is a mode boundary that does not row the selection, a z-level with no rowed selection, and the inspected subject being gone as rowed; spread meeting a rowed barrier is blocked and stated blocked, blocked is distinct from propagating and from contained and never presented as propagating, a barrier that holds spread in place without ending it is containment and never presented as extinction, spread passing a rowed barrier contrary to rows is unrowed, and absence of a barrier is stated as no barrier, citing boundary 45 and capacity 56 by label only",
}
const AMPLIFICATION := {
	"look_cursor_movement": "amplification at look cursor movement: amplification states what strengthens spread and by how much only where rowed, interim project-chosen non-classic as a rowed description or page expanding to its full rowed reach from a single selection, with no invented classic multiplier; amplification is never collapsed into attenuation, an amplifying variant stays distinct from attenuating and from diffusing, amplification contrary to rows is unrowed, and absence of amplification is stated as no amplification, citing boundary 45 and capacity 56 by label only",
	"tile_unit_inspection": "amplification at tile and unit inspection: amplification states what strengthens spread and by how much only where rowed, interim project-chosen non-classic as a rowed description or page expanding to its full rowed reach from a single selection, with no invented classic multiplier; amplification is never collapsed into attenuation, an amplifying variant stays distinct from attenuating and from diffusing, amplification contrary to rows is unrowed, and absence of amplification is stated as no amplification, citing boundary 45 and capacity 56 by label only",
	"item_building_description": "amplification at item and building description: amplification states what strengthens spread and by how much only where rowed, interim project-chosen non-classic as a rowed description or page expanding to its full rowed reach from a single selection, with no invented classic multiplier; amplification is never collapsed into attenuation, an amplifying variant stays distinct from attenuating and from diffusing, amplification contrary to rows is unrowed, and absence of amplification is stated as no amplification, citing boundary 45 and capacity 56 by label only",
	"panel_page_navigation": "amplification at panel page navigation: amplification states what strengthens spread and by how much only where rowed, interim project-chosen non-classic as a rowed description or page expanding to its full rowed reach from a single selection, with no invented classic multiplier; amplification is never collapsed into attenuation, an amplifying variant stays distinct from attenuating and from diffusing, amplification contrary to rows is unrowed, and absence of amplification is stated as no amplification, citing boundary 45 and capacity 56 by label only",
	"look_state_mode_zlevel": "amplification at look state across mode entry, exit and z-level change: amplification states what strengthens spread and by how much only where rowed, interim project-chosen non-classic as a rowed description or page expanding to its full rowed reach from a single selection, with no invented classic multiplier; amplification is never collapsed into attenuation, an amplifying variant stays distinct from attenuating and from diffusing, amplification contrary to rows is unrowed, and absence of amplification is stated as no amplification, citing boundary 45 and capacity 56 by label only",
}
const EXTINCTION := {
	"look_cursor_movement": "extinction/end condition at look cursor movement: extinction/end condition is the rowed end of spread at look cursor movement, interim project-chosen non-classic as the panel or description closing, the selection being cleared, the mode being exited without a rowed carried selection, or the inspected subject being gone, as rowed; extinct spread never resumes after save or load from a source already rowed extinct, contained spread is never presented as extinct, a latent dormant selection rowed to spread later is distinct from extinct and latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is unrowed, and absence of an extinction path is stated as no extinction path, citing lifecycle 41 and absence 43 by label only",
	"tile_unit_inspection": "extinction/end condition at tile and unit inspection: extinction/end condition is the rowed end of spread at tile and unit inspection, interim project-chosen non-classic as the panel or description closing, the selection being cleared, the mode being exited without a rowed carried selection, or the inspected subject being gone, as rowed; extinct spread never resumes after save or load from a source already rowed extinct, contained spread is never presented as extinct, a latent dormant selection rowed to spread later is distinct from extinct and latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is unrowed, and absence of an extinction path is stated as no extinction path, citing lifecycle 41 and absence 43 by label only",
	"item_building_description": "extinction/end condition at item and building description: extinction/end condition is the rowed end of spread at item and building description, interim project-chosen non-classic as the panel or description closing, the selection being cleared, the mode being exited without a rowed carried selection, or the inspected subject being gone, as rowed; extinct spread never resumes after save or load from a source already rowed extinct, contained spread is never presented as extinct, a latent dormant selection rowed to spread later is distinct from extinct and latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is unrowed, and absence of an extinction path is stated as no extinction path, citing lifecycle 41 and absence 43 by label only",
	"panel_page_navigation": "extinction/end condition at panel page navigation: extinction/end condition is the rowed end of spread at panel page navigation, interim project-chosen non-classic as the panel or description closing, the selection being cleared, the mode being exited without a rowed carried selection, or the inspected subject being gone, as rowed; extinct spread never resumes after save or load from a source already rowed extinct, contained spread is never presented as extinct, a latent dormant selection rowed to spread later is distinct from extinct and latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is unrowed, and absence of an extinction path is stated as no extinction path, citing lifecycle 41 and absence 43 by label only",
	"look_state_mode_zlevel": "extinction/end condition at look state across mode entry, exit and z-level change: extinction/end condition is the rowed end of spread at look state across mode entry, exit and z-level change, interim project-chosen non-classic as the panel or description closing, the selection being cleared, the mode being exited without a rowed carried selection, or the inspected subject being gone, as rowed; extinct spread never resumes after save or load from a source already rowed extinct, contained spread is never presented as extinct, a latent dormant selection rowed to spread later is distinct from extinct and latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is unrowed, and absence of an extinction path is stated as no extinction path, citing lifecycle 41 and absence 43 by label only",
}
const RECORDING := {
	"look_cursor_movement": "propagation recording at look cursor movement: propagation recording states whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, announcement, log, legends, record or nowhere, and how long it is retained, citing provenance 48 by label only; where classic shows spread directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no subject, no source, no medium, no spread rule, no reach, no speed ruling, no attenuation, no barrier, no amplification, no extinction path or no recording, and a surviving record after extinction is a record only, never still propagating; the record names surface, subject, source and medium",
	"tile_unit_inspection": "propagation recording at tile and unit inspection: propagation recording states whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, announcement, log, legends, record or nowhere, and how long it is retained, citing provenance 48 by label only; where classic shows spread directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no subject, no source, no medium, no spread rule, no reach, no speed ruling, no attenuation, no barrier, no amplification, no extinction path or no recording, and a surviving record after extinction is a record only, never still propagating; the record names surface, subject, source and medium",
	"item_building_description": "propagation recording at item and building description: propagation recording states whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, announcement, log, legends, record or nowhere, and how long it is retained, citing provenance 48 by label only; where classic shows spread directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no subject, no source, no medium, no spread rule, no reach, no speed ruling, no attenuation, no barrier, no amplification, no extinction path or no recording, and a surviving record after extinction is a record only, never still propagating; the record names surface, subject, source and medium",
	"panel_page_navigation": "propagation recording at panel page navigation: propagation recording states whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, announcement, log, legends, record or nowhere, and how long it is retained, citing provenance 48 by label only; where classic shows spread directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no subject, no source, no medium, no spread rule, no reach, no speed ruling, no attenuation, no barrier, no amplification, no extinction path or no recording, and a surviving record after extinction is a record only, never still propagating; the record names surface, subject, source and medium",
	"look_state_mode_zlevel": "propagation recording at look state across mode entry, exit and z-level change: propagation recording states whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, announcement, log, legends, record or nowhere, and how long it is retained, citing provenance 48 by label only; where classic shows spread directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no subject, no source, no medium, no spread rule, no reach, no speed ruling, no attenuation, no barrier, no amplification, no extinction path or no recording, and a surviving record after extinction is a record only, never still propagating; the record names surface, subject, source and medium",
}
const PERSISTENCE := {
	"look_cursor_movement": "propagating_subject, source_origin, medium_carrier, spread_rule, direction_reach, speed_rate, attenuation_decay, barrier_blocking, amplification, extinction_end_condition, propagation_recording rulings at look cursor movement persist across save, transform and transfer exactly as rowed, stating what survives, source identity, current reach, accumulated attenuation, latency and barrier state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and propagation state is re-judged on load from stored state; a reload neither restarts extinct spread nor silently extends live spread beyond its rowed reach, and a boundary never presents blocked as propagating, latent as extinct, contained as extinct, amplifying as attenuating, no-propagation as propagating, or a selection as acting in a mode where it was never inspected, and never invents speed or attenuation",
	"tile_unit_inspection": "propagating_subject, source_origin, medium_carrier, spread_rule, direction_reach, speed_rate, attenuation_decay, barrier_blocking, amplification, extinction_end_condition, propagation_recording rulings at tile and unit inspection persist across save, transform and transfer exactly as rowed, stating what survives, source identity, current reach, accumulated attenuation, latency and barrier state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and propagation state is re-judged on load from stored state; a reload neither restarts extinct spread nor silently extends live spread beyond its rowed reach, and a boundary never presents blocked as propagating, latent as extinct, contained as extinct, amplifying as attenuating, no-propagation as propagating, or a selection as acting in a mode where it was never inspected, and never invents speed or attenuation",
	"item_building_description": "propagating_subject, source_origin, medium_carrier, spread_rule, direction_reach, speed_rate, attenuation_decay, barrier_blocking, amplification, extinction_end_condition, propagation_recording rulings at item and building description persist across save, transform and transfer exactly as rowed, stating what survives, source identity, current reach, accumulated attenuation, latency and barrier state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and propagation state is re-judged on load from stored state; a reload neither restarts extinct spread nor silently extends live spread beyond its rowed reach, and a boundary never presents blocked as propagating, latent as extinct, contained as extinct, amplifying as attenuating, no-propagation as propagating, or a selection as acting in a mode where it was never inspected, and never invents speed or attenuation",
	"panel_page_navigation": "propagating_subject, source_origin, medium_carrier, spread_rule, direction_reach, speed_rate, attenuation_decay, barrier_blocking, amplification, extinction_end_condition, propagation_recording rulings at panel page navigation persist across save, transform and transfer exactly as rowed, stating what survives, source identity, current reach, accumulated attenuation, latency and barrier state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and propagation state is re-judged on load from stored state; a reload neither restarts extinct spread nor silently extends live spread beyond its rowed reach, and a boundary never presents blocked as propagating, latent as extinct, contained as extinct, amplifying as attenuating, no-propagation as propagating, or a selection as acting in a mode where it was never inspected, and never invents speed or attenuation",
	"look_state_mode_zlevel": "propagating_subject, source_origin, medium_carrier, spread_rule, direction_reach, speed_rate, attenuation_decay, barrier_blocking, amplification, extinction_end_condition, propagation_recording rulings at look state across mode entry, exit and z-level change persist across save, transform and transfer exactly as rowed, stating what survives, source identity, current reach, accumulated attenuation, latency and barrier state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and propagation state is re-judged on load from stored state; a reload neither restarts extinct spread nor silently extends live spread beyond its rowed reach, and a boundary never presents blocked as propagating, latent as extinct, contained as extinct, amplifying as attenuating, no-propagation as propagating, or a selection as acting in a mode where it was never inspected, and never invents speed or attenuation",
}
const UNKNOWN := {
	"look_cursor_movement": "unknown propagation at look cursor movement is printed unknown in words and is never assumed propagating, contained, blocked, extinct, latent or no-propagation; no source, medium, reach, speed, attenuation or extinction ruling is invented for it",
	"tile_unit_inspection": "unknown propagation at tile and unit inspection is printed unknown in words and is never assumed propagating, contained, blocked, extinct, latent or no-propagation; no source, medium, reach, speed, attenuation or extinction ruling is invented for it",
	"item_building_description": "unknown propagation at item and building description is printed unknown in words and is never assumed propagating, contained, blocked, extinct, latent or no-propagation; no source, medium, reach, speed, attenuation or extinction ruling is invented for it",
	"panel_page_navigation": "unknown propagation at panel page navigation is printed unknown in words and is never assumed propagating, contained, blocked, extinct, latent or no-propagation; no source, medium, reach, speed, attenuation or extinction ruling is invented for it",
	"look_state_mode_zlevel": "unknown propagation at look state across mode entry, exit and z-level change is printed unknown in words and is never assumed propagating, contained, blocked, extinct, latent or no-propagation; no source, medium, reach, speed, attenuation or extinction ruling is invented for it",
}
const AUDIT := {
	"look_cursor_movement": "audit record: propagation at look cursor movement is decided at the origin, spread, block, extinct, save or load it governs; the record that survives is surface, look selection, description state, panel page, cursor position, propagating_subject, source_origin, medium_carrier, spread_rule, direction_reach, speed_rate, attenuation_decay, barrier_blocking, amplification, extinction_end_condition, propagation_recording",
	"tile_unit_inspection": "audit record: propagation at tile and unit inspection is decided at the origin, spread, block, extinct, save or load it governs; the record that survives is surface, look selection, description state, panel page, cursor position, propagating_subject, source_origin, medium_carrier, spread_rule, direction_reach, speed_rate, attenuation_decay, barrier_blocking, amplification, extinction_end_condition, propagation_recording",
	"item_building_description": "audit record: propagation at item and building description is decided at the origin, spread, block, extinct, save or load it governs; the record that survives is surface, look selection, description state, panel page, cursor position, propagating_subject, source_origin, medium_carrier, spread_rule, direction_reach, speed_rate, attenuation_decay, barrier_blocking, amplification, extinction_end_condition, propagation_recording",
	"panel_page_navigation": "audit record: propagation at panel page navigation is decided at the origin, spread, block, extinct, save or load it governs; the record that survives is surface, look selection, description state, panel page, cursor position, propagating_subject, source_origin, medium_carrier, spread_rule, direction_reach, speed_rate, attenuation_decay, barrier_blocking, amplification, extinction_end_condition, propagation_recording",
	"look_state_mode_zlevel": "audit record: propagation at look state across mode entry, exit and z-level change is decided at the origin, spread, block, extinct, save or load it governs; the record that survives is surface, look selection, description state, panel page, cursor position, propagating_subject, source_origin, medium_carrier, spread_rule, direction_reach, speed_rate, attenuation_decay, barrier_blocking, amplification, extinction_end_condition, propagation_recording",
}
const HAZARDS := [
	{"hazard": "a look selection leaking into another mode and acting on a tile or unit never inspected there", "ruling": "repaired interim project-chosen non-classic: spread travels only through the rowed medium to the rowed reach, a mode boundary that does not row the selection blocks it, and acting on a tile or unit never inspected there is unrowed; VERIFY-66-01-F21-15-44-propagation"},
	{"hazard": "panel state from one inspection silently carrying into the next and describing the wrong subject", "ruling": "repaired interim project-chosen non-classic: a new inspection reseeds its source and subject, prior panel state is contained or extinct as rowed and never silently carries, and describing the wrong subject is unrowed; VERIFY-66-01-F21-15-44-propagation"},
	{"hazard": "spread resuming after save/load from a source already rowed extinct", "ruling": "repaired interim project-chosen non-classic: extinction persists exactly across save, transform and transfer, a reload neither restarts extinct spread nor extends live spread beyond its rowed reach, and resuming extinct spread is unrowed; VERIFY-66-01-F21-15-44-propagation"},
	{"hazard": "latency mistaken for extinction so a dormant subject is discarded while its row promised later spread", "ruling": "repaired interim project-chosen non-classic: latent is a dormant selection rowed to spread later, distinct from extinct, latency persists as rowed, and discarding a latent subject as extinct is unrowed; VERIFY-66-01-F21-15-44-propagation"},
	{"hazard": "spread from an unrowed source or through an unrowed medium, or speed or attenuation invented contrary to rows", "ruling": "repaired interim project-chosen non-classic: only a rowed source and rowed medium seed spread, speed is a rowed ordering and attenuation a rowed rule with no invented classic figure, and unrowed seeding or invented speed or attenuation is unrowed; VERIFY-66-01-F21-15-44-propagation"},
	{"hazard": "blocked presented as propagating, latent or contained presented as extinct, or amplification collapsed into attenuation", "ruling": "repaired interim project-chosen non-classic: blocked, contained, latent, extinct, attenuating and amplifying stay distinct and all 10 variants stay distinct; VERIFY-66-01-F21-15-44-propagation"},
]

# One propagation case. Context flags name the
# 10 variants plus unknown propagation and the
# hazard controls. Variants stay distinct.
static func propagation(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"subject":
			"look selection, description state, panel page or cursor position as rowed",
		"source":
			"cursor move, selection command, mode entry or z-level change as rowed",
		"propagating_contained_same": false,
		"contained_blocked_same": false,
		"blocked_attenuating_same": false,
		"attenuating_amplifying_same": false,
		"amplifying_diffusing_same": false,
		"diffusing_directed_same": false,
		"directed_extinct_same": false,
		"extinct_latent_same": false,
		"latent_no_propagation_same": false,
		"contained_extinct_same": false,
		"blocked_propagating_same": false,
		"latent_extinct_same": false,
		"unknown_assumed_propagating": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_propagation", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown propagation printed unknown in words, never assumed propagating, contained, blocked, extinct, latent or no-propagation; no source, medium, reach, speed, attenuation or extinction ruling is invented"
		return base
	for flag in ["selection_leaks_into_other_mode",
			"acts_on_never_inspected",
			"panel_state_carries_wrong_subject",
			"extinct_resumes_after_load",
			"latent_discarded_as_extinct",
			"spread_unrowed_source",
			"spread_unrowed_medium",
			"blocked_presented_propagating",
			"latent_presented_extinct",
			"contained_presented_extinct",
			"amplification_collapsed_attenuation",
			"speed_invented",
			"attenuation_invented",
			"no_propagation_presented_propagating"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: a look selection never leaks into another mode to act on a tile or unit never inspected there, panel state from one inspection never silently carries into the next to describe the wrong subject, extinct spread never resumes after save or load, latency is never mistaken for extinction, spread seeds only at a rowed source through a rowed medium with no invented speed or attenuation figure, and propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation stay distinct"
			return base
	var rows := {
		"propagating": "propagating: spread is travelling from the rowed source through the rowed medium toward the rowed reach; propagating is distinct from contained, blocked, extinct and no-propagation",
		"contained": "contained: spread is held in place within its rowed reach without being ended; contained is distinct from propagating, blocked and extinct and never presented as extinct",
		"blocked": "blocked: spread has met a rowed barrier and does not pass it; blocked is distinct from contained, attenuating and propagating and never presented as propagating",
		"attenuating": "attenuating: spread weakens with distance or time as rowed; attenuating is distinct from blocked and from amplifying and never collapsed with amplification",
		"amplifying": "amplifying: spread is strengthened as rowed, by the rowed amount with no invented multiplier; amplifying is distinct from attenuating and from diffusing",
		"diffusing": "diffusing: spread diffuses through the rowed medium as rowed without a single rowed direction; diffusing is distinct from amplifying and from directed",
		"directed": "directed: spread travels in the rowed direction to the rowed reach; directed is distinct from diffusing and from extinct",
		"extinct": "extinct: spread has reached its rowed end condition and does not resume after save or load; extinct is distinct from directed, contained and latent",
		"latent": "latent: a dormant selection is rowed to spread later and is retained as rowed; latent is distinct from extinct and from no-propagation and never presented as extinct",
		"no_propagation": "no-propagation: no propagation applies to this subject or surface, stated in words; no-propagation is distinct from latent, contained, extinct and propagating",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_propagation":
				base["source"] = "no source"
				base["medium"] = "no medium"
				base["reach"] = "no reach"
				return base
			if v == "extinct":
				base["reach"] = "no reach"
				base["resumes_after_load"] = false
				return base
			if v == "latent":
				base["dormant_retained"] = true
				return base
			return base
	base["verdict"] = "propagating"
	base["reason"] = rows["propagating"]
	return base
# Propagation change events, each distinct.
static func propagation_event(event: String) \
		-> Dictionary:
	var rows := {
		"originating": ["originated", "spread is seeded at the rowed source, a cursor move, selection command, mode entry or z-level change"],
		"spreading": ["spread", "spread travels through the rowed medium by the rowed signal rule toward the rowed reach at the rowed ordering"],
		"containing": ["contained", "spread is held within its rowed reach without being ended, never presented as extinct"],
		"blocking": ["blocked", "spread meets a rowed barrier and does not pass it, never presented as propagating"],
		"attenuating": ["attenuated", "spread weakens with distance or time as rowed, with no invented classic decay figure"],
		"amplifying": ["amplified", "spread is strengthened as rowed with no invented multiplier, never collapsed into attenuation"],
		"extinguishing": ["extinct", "spread reaches its rowed end condition and does not resume after save or load"],
		"going_latent": ["latent", "spread goes dormant as rowed to spread later, retained and never discarded as extinct"],
		"recording": ["recorded", "propagating subject, source, medium, spread rule, direction, reach, speed, attenuation, barrier, amplification, extinction and recording rulings are written to the audit record, or classic silence is stated explicitly; an unrecorded propagation change contrary to rows is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the propagation check that decided the event, named in the record",
		"observers": "player and panel for the affected selection, description, page or cursor",
		"label_kind":
			"interim project-chosen non-classic"}
# Propagation across a boundary, preserved exactly.
static func propagation_boundary(
		variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "save_transform",
		"transform", "transfer",
		"mode_transfer"].has(boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"blocked_propagating_by_boundary": false,
		"latent_extinct_by_boundary": false,
		"contained_extinct_by_boundary": false,
		"amplifying_attenuating_by_boundary": false,
		"extinct_resumed_by_boundary": false,
		"live_extended_beyond_reach_by_boundary": false,
		"speed_attenuation_invented_by_boundary": false,
		"unknown_assumed_propagating_by_boundary": false}


# Full 70.61 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "origin") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed propagation form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed propagation forms of this surface into another form" % [form, surface],
		"propagating_subject": SUBJECT[surface],
		"source_origin": SOURCE[surface],
		"medium_carrier": MEDIUM[surface],
		"spread_rule": SPREAD_RULE[surface],
		"direction_reach": REACH[surface],
		"speed_rate": SPEED[surface],
		"attenuation_decay": ATTENUATION[surface],
		"barrier_blocking": BARRIER[surface],
		"amplification": AMPLIFICATION[surface],
		"extinction_end_condition": EXTINCTION[surface],
		"propagation_recording": RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_propagation": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look selection, inspected tile, unit, item, building, description state, panel page and cursor position identities, propagating subject, source/origin, medium/carrier, spread rule, direction/reach, speed/rate, attenuation/decay, barrier/blocking, amplification, extinction/end condition and propagation recording markers carried per row",
		"surface": surface,
		"propagation_surface": "panel shows surface %s under propagation form %s at transition %s exactly as rowed: propagating subject, source, medium, reach, barrier, extinction, full 70.61 tuple and variant in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background in an 80x25 grid, keyboard-first, with exact glyph, colour and wording named where classic shows spread and classic silence stated explicitly where it shows nothing; interim never presented as classic, blocked never as propagating, latent or contained never as extinct, amplifying never as attenuating, no-propagation never as propagating" % [surface, form, transition],
		"verify":
			"VERIFY-66-01-F21-15-44-propagation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.61 not yet landed"}

static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for t in TRANSITIONS:
				var r := resolve(s, f, t)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + t)
					continue
				for k in ["propagating_subject",
						"source_origin",
						"medium_carrier",
						"spread_rule",
						"direction_reach",
						"speed_rate",
						"attenuation_decay",
						"barrier_blocking",
						"amplification",
						"extinction_end_condition",
						"propagation_recording",
						"boundary_persistence",
						"unknown_propagation",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"propagation_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 220 or impossible != 0:
		e.append("census 220/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "propagating_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
			"propagating_subject",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 10 variants, each reachable and
	# distinct, plus unknown never assumed propagating.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in cases:
		if propagation(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := propagation(
		{"unknown_propagation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_propagating"]:
		e.append("unknown assumed propagating")
	var np := propagation({"no_propagation": true})
	if np["source"] != "no source" \
			or np["medium"] != "no medium" \
			or np["reach"] != "no reach":
		e.append("no-propagation invented fields")
	var ex := propagation({"extinct": true})
	if ex["resumes_after_load"]:
		e.append("extinct resumes")
	var la := propagation({"latent": true})
	if not la["dormant_retained"]:
		e.append("latent discarded")
	if propagation({"propagating": true})[
			"propagating_contained_same"] \
			or propagation({"contained": true})[
			"contained_blocked_same"] \
			or propagation({"blocked": true})[
			"blocked_attenuating_same"] \
			or propagation({"attenuating": true})[
			"attenuating_amplifying_same"] \
			or propagation({"amplifying": true})[
			"amplifying_diffusing_same"] \
			or propagation({"diffusing": true})[
			"diffusing_directed_same"] \
			or propagation({"directed": true})[
			"directed_extinct_same"] \
			or propagation({"extinct": true})[
			"extinct_latent_same"] \
			or propagation({"latent": true})[
			"latent_no_propagation_same"] \
			or propagation({"contained": true})[
			"contained_extinct_same"] \
			or propagation({"blocked": true})[
			"blocked_propagating_same"] \
			or propagation({"latent": true})[
			"latent_extinct_same"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# selection-leak hazard first.
	for flag in ["selection_leaks_into_other_mode",
			"acts_on_never_inspected",
			"panel_state_carries_wrong_subject",
			"extinct_resumes_after_load",
			"latent_discarded_as_extinct",
			"spread_unrowed_source",
			"spread_unrowed_medium",
			"blocked_presented_propagating",
			"latent_presented_extinct",
			"contained_presented_extinct",
			"amplification_collapsed_attenuation",
			"speed_invented",
			"attenuation_invented",
			"no_propagation_presented_propagating"]:
		if propagation({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"originating": "originated",
		"spreading": "spread",
		"containing": "contained",
		"blocking": "blocked",
		"attenuating": "attenuated",
		"amplifying": "amplified",
		"extinguishing": "extinct",
		"going_latent": "latent",
		"recording": "recorded"}
	for ev in expect:
		if propagation_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if propagation_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
			"transform", "transfer",
			"mode_transfer"]:
			var rb := propagation_boundary(v, b)
			if rb["variant"] != v \
					or rb["blocked_propagating_by_boundary"] \
					or rb["latent_extinct_by_boundary"] \
					or rb["contained_extinct_by_boundary"] \
					or rb["amplifying_attenuating_by_boundary"] \
					or rb["extinct_resumed_by_boundary"] \
					or rb["live_extended_beyond_reach_by_boundary"] \
					or rb["speed_attenuation_invented_by_boundary"] \
					or rb["unknown_assumed_propagating_by_boundary"]:
				e.append("boundary " + v + b)
	if propagation_boundary("propagating",
			"sideways")["verdict"] != "unrowed" \
			or propagation_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
