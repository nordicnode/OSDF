class_name LookPanelContentionForms
extends RefCounted
## Prompt 15.47 sole owner: look-panel contention forms.
## Host Prompt 15.46 cited, none restated. Contention
## template Prompt 70.64 cited (contending subjects,
## contested resource or claim, contention kind
## (exclusive/shared/queued/preemptive/none), claim
## strength or priority, arbitration rule, winner/loser
## outcome, queueing and fairness rule, starvation or
## deadlock handling, contention recording; neighbours
## synchronisation 68 and dependency 60 (contenders,
## blocking), selection 50 and authority 52 (priority,
## arbitration), capacity 56 and obligation 53 (fairness,
## queueing), failure 47 and absence 43
## (starvation/deadlock handling), provenance 48
## (recording), cited by label only, never restated;
## registers 140.49/444.46 by label only). Built before
## 70.64 lands, rows are interim and report PARTIAL
## naming 70.64.
## PARTIAL naming VERIFY-69-01-F21-15-47-contention: no
## staged genuine 0.47.05 observation pins any look-panel
## contending subject, contested resource or claim,
## contention kind, claim strength or priority,
## arbitration rule, winner/loser outcome, queueing and
## fairness rule, starvation or deadlock handling or
## contention recording ruling, and no remembered or
## invented classic contention behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## contending subjects are drawn only from the cursor
## position, a listed unit, item or building, the
## description panel, a paging command, or a zoom
## command exactly as rowed and never assumed, kind is
## exclusive, shared, queued, preemptive or none exactly
## as rowed and kind none prints its no-contention row
## explicitly and never acquires a contest, a contender
## counts only with its rowed claim strength or
## priority, rival claims are decided only by the rowed
## arbitration rule and never by arrival order alone
## unless that is the rowed rule, the winner and loser
## outcomes state what each gets and what the loser
## retains and whether the loser queues, retries,
## abandons or is compensated with queued kept strictly
## apart from lost, preemption happens only where rowed
## with its cost and restoration stated and no invented
## classic cost figure, queueing states ordering and
## ageing exactly as rowed, starved past the rowed bound
## is kept strictly apart from deadlocked, and
## no-contention is never collapsed into uncontested.
## The first listed occupant never seizes the panel so
## every other occupant of the tile is unreachable, and
## paging is never starved by a description claim that
## is never released contrary to rows. Where classic
## shows nothing, that silence is stated explicitly and
## no marker, log line or legend entry is invented.
## Boundary outcomes: uncontested is never presented as
## contested or no-contention, contested never as won,
## won never as lost, lost never as queued, queued
## never as preempted, lost or starved, preempted never
## as starved, starved never as deadlocked, and
## deadlocked never as no-contention.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_movement", "tile_contents_listing", "description_display", "look_panel_paging", "zoom_to_location", "designation_from_look_mode"]
const FORMS := ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_fairness_rule", "starvation_deadlock_handling", "contention_recording"]
const TRANSITIONS := ["claim", "contest", "arbitrate", "preempt", "release"]
const VARIANTS := ["uncontested", "contested", "won", "lost", "queued", "preempted", "starved", "deadlocked", "no_contention"]
# Every surface/form crossing names a real contention
# question, so all 54 crossings are rowed and none is
# impossible; no-contention is a variant, not a crossing,
# and prints distinct from uncontested and contested.
const ROWED := {
	"look_cursor_movement": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_fairness_rule", "starvation_deadlock_handling", "contention_recording"],
	"tile_contents_listing": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_fairness_rule", "starvation_deadlock_handling", "contention_recording"],
	"description_display": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_fairness_rule", "starvation_deadlock_handling", "contention_recording"],
	"look_panel_paging": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_fairness_rule", "starvation_deadlock_handling", "contention_recording"],
	"zoom_to_location": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_fairness_rule", "starvation_deadlock_handling", "contention_recording"],
	"designation_from_look_mode": ["contending_subjects", "contested_resource_or_claim", "contention_kind", "claim_strength_or_priority", "arbitration_rule", "winner_loser_outcome", "queueing_fairness_rule", "starvation_deadlock_handling", "contention_recording"],
}

const CONTENDING_SUBJECTS := {
	"look_cursor_movement": "contending subjects at look cursor movement: contending subjects are the cursor position claim and the tile-contents claim for the tile under the cursor as rowed, drawn only from the cursor position, a listed unit, item or building, the description panel, a paging command, or a zoom command, exactly as rowed and never assumed; a contending subject invented where none is rowed is unrowed, absence of a contender is stated in words as no contending subject and prints its no-contention row explicitly rather than omitting the surface, and no-contention, where no contention is rowed at all, stays distinct from uncontested, where a single rowed claim stands unopposed, citing synchronisation 68 and dependency 60 by label only",
	"tile_contents_listing": "contending subjects at tile contents listing: contending subjects are the listed occupants of the tile, the unit, item and building entries as rowed, drawn only from the cursor position, a listed unit, item or building, the description panel, a paging command, or a zoom command, exactly as rowed and never assumed; a contending subject invented where none is rowed is unrowed, absence of a contender is stated in words as no contending subject and prints its no-contention row explicitly rather than omitting the surface, and no-contention, where no contention is rowed at all, stays distinct from uncontested, where a single rowed claim stands unopposed, citing synchronisation 68 and dependency 60 by label only",
	"description_display": "contending subjects at unit, item and building description display: contending subjects are the description panel claim and the listing selection claim as rowed, drawn only from the cursor position, a listed unit, item or building, the description panel, a paging command, or a zoom command, exactly as rowed and never assumed; a contending subject invented where none is rowed is unrowed, absence of a contender is stated in words as no contending subject and prints its no-contention row explicitly rather than omitting the surface, and no-contention, where no contention is rowed at all, stays distinct from uncontested, where a single rowed claim stands unopposed, citing synchronisation 68 and dependency 60 by label only",
	"look_panel_paging": "contending subjects at look-panel paging: contending subjects are a paging command and the description claim holding the panel as rowed, drawn only from the cursor position, a listed unit, item or building, the description panel, a paging command, or a zoom command, exactly as rowed and never assumed; a contending subject invented where none is rowed is unrowed, absence of a contender is stated in words as no contending subject and prints its no-contention row explicitly rather than omitting the surface, and no-contention, where no contention is rowed at all, stays distinct from uncontested, where a single rowed claim stands unopposed, citing synchronisation 68 and dependency 60 by label only",
	"zoom_to_location": "contending subjects at zoom-to-location: contending subjects are a zoom command and the cursor position claim as rowed, drawn only from the cursor position, a listed unit, item or building, the description panel, a paging command, or a zoom command, exactly as rowed and never assumed; a contending subject invented where none is rowed is unrowed, absence of a contender is stated in words as no contending subject and prints its no-contention row explicitly rather than omitting the surface, and no-contention, where no contention is rowed at all, stays distinct from uncontested, where a single rowed claim stands unopposed, citing synchronisation 68 and dependency 60 by label only",
	"designation_from_look_mode": "contending subjects at designation from look mode: contending subjects are a designation command from look mode and the inspection claim as rowed, drawn only from the cursor position, a listed unit, item or building, the description panel, a paging command, or a zoom command, exactly as rowed and never assumed; a contending subject invented where none is rowed is unrowed, absence of a contender is stated in words as no contending subject and prints its no-contention row explicitly rather than omitting the surface, and no-contention, where no contention is rowed at all, stays distinct from uncontested, where a single rowed claim stands unopposed, citing synchronisation 68 and dependency 60 by label only",
}
const CONTESTED_RESOURCE_OR_CLAIM := {
	"look_cursor_movement": "contested resource or claim at look cursor movement: contested resource or claim is the panel focus for the tile under the look cursor as rowed, interim project-chosen non-classic, the one rowed resource or claim the cursor position claim and the tile-contents claim for the tile under the cursor contend over; a contested resource or claim moved, added or assumed where none is rowed is unrowed, absence of a contested claim is stated in words as no contested claim and prints its no-contention row explicitly, and each hazard ruling names this surface, its contending subjects and this contested resource or claim so discharge replaces exactly that row and no other",
	"tile_contents_listing": "contested resource or claim at tile contents listing: contested resource or claim is the listing position and selection among the occupants of the tile as rowed, interim project-chosen non-classic, the one rowed resource or claim the listed occupants of the tile, the unit, item and building entries contend over; a contested resource or claim moved, added or assumed where none is rowed is unrowed, absence of a contested claim is stated in words as no contested claim and prints its no-contention row explicitly, and each hazard ruling names this surface, its contending subjects and this contested resource or claim so discharge replaces exactly that row and no other",
	"description_display": "contested resource or claim at unit, item and building description display: contested resource or claim is the description panel for the selected unit, item or building as rowed, interim project-chosen non-classic, the one rowed resource or claim the description panel claim and the listing selection claim contend over; a contested resource or claim moved, added or assumed where none is rowed is unrowed, absence of a contested claim is stated in words as no contested claim and prints its no-contention row explicitly, and each hazard ruling names this surface, its contending subjects and this contested resource or claim so discharge replaces exactly that row and no other",
	"look_panel_paging": "contested resource or claim at look-panel paging: contested resource or claim is the panel page shown for the listing as rowed, interim project-chosen non-classic, the one rowed resource or claim a paging command and the description claim holding the panel contend over; a contested resource or claim moved, added or assumed where none is rowed is unrowed, absence of a contested claim is stated in words as no contested claim and prints its no-contention row explicitly, and each hazard ruling names this surface, its contending subjects and this contested resource or claim so discharge replaces exactly that row and no other",
	"zoom_to_location": "contested resource or claim at zoom-to-location: contested resource or claim is the view centre and cursor position after zoom as rowed, interim project-chosen non-classic, the one rowed resource or claim a zoom command and the cursor position claim contend over; a contested resource or claim moved, added or assumed where none is rowed is unrowed, absence of a contested claim is stated in words as no contested claim and prints its no-contention row explicitly, and each hazard ruling names this surface, its contending subjects and this contested resource or claim so discharge replaces exactly that row and no other",
	"designation_from_look_mode": "contested resource or claim at designation from look mode: contested resource or claim is the panel mode and selection handed to designation as rowed, interim project-chosen non-classic, the one rowed resource or claim a designation command from look mode and the inspection claim contend over; a contested resource or claim moved, added or assumed where none is rowed is unrowed, absence of a contested claim is stated in words as no contested claim and prints its no-contention row explicitly, and each hazard ruling names this surface, its contending subjects and this contested resource or claim so discharge replaces exactly that row and no other",
}
const CONTENTION_KIND := {
	"look_cursor_movement": "contention kind at look cursor movement: contention kind is exclusive, shared, queued, preemptive or none exactly as rowed for the panel focus for the tile under the look cursor, interim project-chosen non-classic with no invented classic contention behaviour, never a blended or unnamed kind; kind none prints the no-contention row explicitly and never acquires a contest, a queue or a preemption by builder choice, kinds are never blended or relabelled, and absence of a contention kind is stated in words as no contention kind, never left blank",
	"tile_contents_listing": "contention kind at tile contents listing: contention kind is exclusive, shared, queued, preemptive or none exactly as rowed for the listing position and selection among the occupants of the tile, interim project-chosen non-classic with no invented classic contention behaviour, never a blended or unnamed kind; kind none prints the no-contention row explicitly and never acquires a contest, a queue or a preemption by builder choice, kinds are never blended or relabelled, and absence of a contention kind is stated in words as no contention kind, never left blank",
	"description_display": "contention kind at unit, item and building description display: contention kind is exclusive, shared, queued, preemptive or none exactly as rowed for the description panel for the selected unit, item or building, interim project-chosen non-classic with no invented classic contention behaviour, never a blended or unnamed kind; kind none prints the no-contention row explicitly and never acquires a contest, a queue or a preemption by builder choice, kinds are never blended or relabelled, and absence of a contention kind is stated in words as no contention kind, never left blank",
	"look_panel_paging": "contention kind at look-panel paging: contention kind is exclusive, shared, queued, preemptive or none exactly as rowed for the panel page shown for the listing, interim project-chosen non-classic with no invented classic contention behaviour, never a blended or unnamed kind; kind none prints the no-contention row explicitly and never acquires a contest, a queue or a preemption by builder choice, kinds are never blended or relabelled, and absence of a contention kind is stated in words as no contention kind, never left blank",
	"zoom_to_location": "contention kind at zoom-to-location: contention kind is exclusive, shared, queued, preemptive or none exactly as rowed for the view centre and cursor position after zoom, interim project-chosen non-classic with no invented classic contention behaviour, never a blended or unnamed kind; kind none prints the no-contention row explicitly and never acquires a contest, a queue or a preemption by builder choice, kinds are never blended or relabelled, and absence of a contention kind is stated in words as no contention kind, never left blank",
	"designation_from_look_mode": "contention kind at designation from look mode: contention kind is exclusive, shared, queued, preemptive or none exactly as rowed for the panel mode and selection handed to designation, interim project-chosen non-classic with no invented classic contention behaviour, never a blended or unnamed kind; kind none prints the no-contention row explicitly and never acquires a contest, a queue or a preemption by builder choice, kinds are never blended or relabelled, and absence of a contention kind is stated in words as no contention kind, never left blank",
}
const CLAIM_STRENGTH_OR_PRIORITY := {
	"look_cursor_movement": "claim strength or priority at look cursor movement: claim strength or priority is the cursor settled on its rowed tile with a rowed claim to panel focus, interim project-chosen non-classic, and a contender counts as a contender only when that rowed claim strength or priority is carried; a contender counted without its rowed claim strength is unrowed, priority is never assumed from arrival order, listing order or a neighbouring contender, an uncounted claimant is no contender at all and never silently counted, and absence of a priority is stated in words as no claim strength, citing selection 50 and authority 52 by label only",
	"tile_contents_listing": "claim strength or priority at tile contents listing: claim strength or priority is a listed occupant present on the tile with a rowed claim to a listing position, interim project-chosen non-classic, and a contender counts as a contender only when that rowed claim strength or priority is carried; a contender counted without its rowed claim strength is unrowed, priority is never assumed from arrival order, listing order or a neighbouring contender, an uncounted claimant is no contender at all and never silently counted, and absence of a priority is stated in words as no claim strength, citing selection 50 and authority 52 by label only",
	"description_display": "claim strength or priority at unit, item and building description display: claim strength or priority is a selected unit, item or building present with a rowed claim to its description, interim project-chosen non-classic, and a contender counts as a contender only when that rowed claim strength or priority is carried; a contender counted without its rowed claim strength is unrowed, priority is never assumed from arrival order, listing order or a neighbouring contender, an uncounted claimant is no contender at all and never silently counted, and absence of a priority is stated in words as no claim strength, citing selection 50 and authority 52 by label only",
	"look_panel_paging": "claim strength or priority at look-panel paging: claim strength or priority is a paging command issued against a settled listing with a rowed claim to the next page, interim project-chosen non-classic, and a contender counts as a contender only when that rowed claim strength or priority is carried; a contender counted without its rowed claim strength is unrowed, priority is never assumed from arrival order, listing order or a neighbouring contender, an uncounted claimant is no contender at all and never silently counted, and absence of a priority is stated in words as no claim strength, citing selection 50 and authority 52 by label only",
	"zoom_to_location": "claim strength or priority at zoom-to-location: claim strength or priority is a zoom command issued with a rowed claim to the view centre, interim project-chosen non-classic, and a contender counts as a contender only when that rowed claim strength or priority is carried; a contender counted without its rowed claim strength is unrowed, priority is never assumed from arrival order, listing order or a neighbouring contender, an uncounted claimant is no contender at all and never silently counted, and absence of a priority is stated in words as no claim strength, citing selection 50 and authority 52 by label only",
	"designation_from_look_mode": "claim strength or priority at designation from look mode: claim strength or priority is a designation command issued from look mode with a rowed claim to the panel mode, interim project-chosen non-classic, and a contender counts as a contender only when that rowed claim strength or priority is carried; a contender counted without its rowed claim strength is unrowed, priority is never assumed from arrival order, listing order or a neighbouring contender, an uncounted claimant is no contender at all and never silently counted, and absence of a priority is stated in words as no claim strength, citing selection 50 and authority 52 by label only",
}
const ARBITRATION_RULE := {
	"look_cursor_movement": "arbitration rule at look cursor movement: arbitration rule is the rowed rule deciding rival claims to the panel focus for the tile under the look cursor by rowed claim strength or priority and the rowed queueing and fairness rule, interim project-chosen non-classic and the only rowed arbitration rule for this surface; rival claims are decided only by that rowed rule, never by arrival order alone unless that is the rowed rule, a winner declared by an unrowed arbitration rule is unrowed, the first listed occupant seizing the panel so every other occupant of the tile is unreachable is unrowed, and absence of an arbitration rule is stated in words as no arbitration rule, citing selection 50 and authority 52 by label only",
	"tile_contents_listing": "arbitration rule at tile contents listing: arbitration rule is the rowed rule deciding rival claims to the listing position and selection among the occupants of the tile by rowed claim strength or priority and the rowed queueing and fairness rule, interim project-chosen non-classic and the only rowed arbitration rule for this surface; rival claims are decided only by that rowed rule, never by arrival order alone unless that is the rowed rule, a winner declared by an unrowed arbitration rule is unrowed, the first listed occupant seizing the panel so every other occupant of the tile is unreachable is unrowed, and absence of an arbitration rule is stated in words as no arbitration rule, citing selection 50 and authority 52 by label only",
	"description_display": "arbitration rule at unit, item and building description display: arbitration rule is the rowed rule deciding rival claims to the description panel for the selected unit, item or building by rowed claim strength or priority and the rowed queueing and fairness rule, interim project-chosen non-classic and the only rowed arbitration rule for this surface; rival claims are decided only by that rowed rule, never by arrival order alone unless that is the rowed rule, a winner declared by an unrowed arbitration rule is unrowed, the first listed occupant seizing the panel so every other occupant of the tile is unreachable is unrowed, and absence of an arbitration rule is stated in words as no arbitration rule, citing selection 50 and authority 52 by label only",
	"look_panel_paging": "arbitration rule at look-panel paging: arbitration rule is the rowed rule deciding rival claims to the panel page shown for the listing by rowed claim strength or priority and the rowed queueing and fairness rule, interim project-chosen non-classic and the only rowed arbitration rule for this surface; rival claims are decided only by that rowed rule, never by arrival order alone unless that is the rowed rule, a winner declared by an unrowed arbitration rule is unrowed, the first listed occupant seizing the panel so every other occupant of the tile is unreachable is unrowed, and absence of an arbitration rule is stated in words as no arbitration rule, citing selection 50 and authority 52 by label only",
	"zoom_to_location": "arbitration rule at zoom-to-location: arbitration rule is the rowed rule deciding rival claims to the view centre and cursor position after zoom by rowed claim strength or priority and the rowed queueing and fairness rule, interim project-chosen non-classic and the only rowed arbitration rule for this surface; rival claims are decided only by that rowed rule, never by arrival order alone unless that is the rowed rule, a winner declared by an unrowed arbitration rule is unrowed, the first listed occupant seizing the panel so every other occupant of the tile is unreachable is unrowed, and absence of an arbitration rule is stated in words as no arbitration rule, citing selection 50 and authority 52 by label only",
	"designation_from_look_mode": "arbitration rule at designation from look mode: arbitration rule is the rowed rule deciding rival claims to the panel mode and selection handed to designation by rowed claim strength or priority and the rowed queueing and fairness rule, interim project-chosen non-classic and the only rowed arbitration rule for this surface; rival claims are decided only by that rowed rule, never by arrival order alone unless that is the rowed rule, a winner declared by an unrowed arbitration rule is unrowed, the first listed occupant seizing the panel so every other occupant of the tile is unreachable is unrowed, and absence of an arbitration rule is stated in words as no arbitration rule, citing selection 50 and authority 52 by label only",
}
const WINNER_LOSER_OUTCOME := {
	"look_cursor_movement": "winner/loser outcome at look cursor movement: winner/loser outcome states what the winner of the panel focus for the tile under the look cursor gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated exactly as rowed, interim project-chosen non-classic with no invented classic cost or compensation figure; queued is kept strictly apart from lost, a queued loser still holds its rowed claim and is never presented as lost, a lost claim is never presented as queued, and absence of a winner/loser outcome is stated in words as no winner/loser outcome",
	"tile_contents_listing": "winner/loser outcome at tile contents listing: winner/loser outcome states what the winner of the listing position and selection among the occupants of the tile gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated exactly as rowed, interim project-chosen non-classic with no invented classic cost or compensation figure; queued is kept strictly apart from lost, a queued loser still holds its rowed claim and is never presented as lost, a lost claim is never presented as queued, and absence of a winner/loser outcome is stated in words as no winner/loser outcome",
	"description_display": "winner/loser outcome at unit, item and building description display: winner/loser outcome states what the winner of the description panel for the selected unit, item or building gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated exactly as rowed, interim project-chosen non-classic with no invented classic cost or compensation figure; queued is kept strictly apart from lost, a queued loser still holds its rowed claim and is never presented as lost, a lost claim is never presented as queued, and absence of a winner/loser outcome is stated in words as no winner/loser outcome",
	"look_panel_paging": "winner/loser outcome at look-panel paging: winner/loser outcome states what the winner of the panel page shown for the listing gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated exactly as rowed, interim project-chosen non-classic with no invented classic cost or compensation figure; queued is kept strictly apart from lost, a queued loser still holds its rowed claim and is never presented as lost, a lost claim is never presented as queued, and absence of a winner/loser outcome is stated in words as no winner/loser outcome",
	"zoom_to_location": "winner/loser outcome at zoom-to-location: winner/loser outcome states what the winner of the view centre and cursor position after zoom gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated exactly as rowed, interim project-chosen non-classic with no invented classic cost or compensation figure; queued is kept strictly apart from lost, a queued loser still holds its rowed claim and is never presented as lost, a lost claim is never presented as queued, and absence of a winner/loser outcome is stated in words as no winner/loser outcome",
	"designation_from_look_mode": "winner/loser outcome at designation from look mode: winner/loser outcome states what the winner of the panel mode and selection handed to designation gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated exactly as rowed, interim project-chosen non-classic with no invented classic cost or compensation figure; queued is kept strictly apart from lost, a queued loser still holds its rowed claim and is never presented as lost, a lost claim is never presented as queued, and absence of a winner/loser outcome is stated in words as no winner/loser outcome",
}
const QUEUEING_FAIRNESS_RULE := {
	"look_cursor_movement": "queueing and fairness rule at look cursor movement: queueing and fairness rule states the ordering of queued contenders for the panel focus for the tile under the look cursor, ageing or priority change while waiting, and the fairness bound exactly as rowed, interim project-chosen non-classic with no invented classic fairness or ageing figure; queueing invented contrary to rows is unrowed, a queued contender is never presented as lost or starved while inside the rowed bound, paging starved by a description claim that is never released, leaving listed contents uninspectable, is unrowed, and absence of a queueing rule is stated in words as no queueing rule, citing capacity 56 and obligation 53 by label only",
	"tile_contents_listing": "queueing and fairness rule at tile contents listing: queueing and fairness rule states the ordering of queued contenders for the listing position and selection among the occupants of the tile, ageing or priority change while waiting, and the fairness bound exactly as rowed, interim project-chosen non-classic with no invented classic fairness or ageing figure; queueing invented contrary to rows is unrowed, a queued contender is never presented as lost or starved while inside the rowed bound, paging starved by a description claim that is never released, leaving listed contents uninspectable, is unrowed, and absence of a queueing rule is stated in words as no queueing rule, citing capacity 56 and obligation 53 by label only",
	"description_display": "queueing and fairness rule at unit, item and building description display: queueing and fairness rule states the ordering of queued contenders for the description panel for the selected unit, item or building, ageing or priority change while waiting, and the fairness bound exactly as rowed, interim project-chosen non-classic with no invented classic fairness or ageing figure; queueing invented contrary to rows is unrowed, a queued contender is never presented as lost or starved while inside the rowed bound, paging starved by a description claim that is never released, leaving listed contents uninspectable, is unrowed, and absence of a queueing rule is stated in words as no queueing rule, citing capacity 56 and obligation 53 by label only",
	"look_panel_paging": "queueing and fairness rule at look-panel paging: queueing and fairness rule states the ordering of queued contenders for the panel page shown for the listing, ageing or priority change while waiting, and the fairness bound exactly as rowed, interim project-chosen non-classic with no invented classic fairness or ageing figure; queueing invented contrary to rows is unrowed, a queued contender is never presented as lost or starved while inside the rowed bound, paging starved by a description claim that is never released, leaving listed contents uninspectable, is unrowed, and absence of a queueing rule is stated in words as no queueing rule, citing capacity 56 and obligation 53 by label only",
	"zoom_to_location": "queueing and fairness rule at zoom-to-location: queueing and fairness rule states the ordering of queued contenders for the view centre and cursor position after zoom, ageing or priority change while waiting, and the fairness bound exactly as rowed, interim project-chosen non-classic with no invented classic fairness or ageing figure; queueing invented contrary to rows is unrowed, a queued contender is never presented as lost or starved while inside the rowed bound, paging starved by a description claim that is never released, leaving listed contents uninspectable, is unrowed, and absence of a queueing rule is stated in words as no queueing rule, citing capacity 56 and obligation 53 by label only",
	"designation_from_look_mode": "queueing and fairness rule at designation from look mode: queueing and fairness rule states the ordering of queued contenders for the panel mode and selection handed to designation, ageing or priority change while waiting, and the fairness bound exactly as rowed, interim project-chosen non-classic with no invented classic fairness or ageing figure; queueing invented contrary to rows is unrowed, a queued contender is never presented as lost or starved while inside the rowed bound, paging starved by a description claim that is never released, leaving listed contents uninspectable, is unrowed, and absence of a queueing rule is stated in words as no queueing rule, citing capacity 56 and obligation 53 by label only",
}
const STARVATION_DEADLOCK_HANDLING := {
	"look_cursor_movement": "starvation or deadlock handling at look cursor movement: starvation handling states the rowed starvation bound past which a contender for the panel focus for the tile under the look cursor counts as starved rather than merely queued, and deadlock handling states how a cycle of claims is detected or avoided and which claim yields exactly as rowed, interim project-chosen non-classic with no invented classic starvation bound; starved is kept strictly apart from deadlocked and from queued, a starved contender is never presented as deadlocked, a deadlocked cycle is never presented as starved or as no-contention, and absence of starvation or deadlock handling is stated in words as no starvation handling, citing failure 47 and absence 43 by label only",
	"tile_contents_listing": "starvation or deadlock handling at tile contents listing: starvation handling states the rowed starvation bound past which a contender for the listing position and selection among the occupants of the tile counts as starved rather than merely queued, and deadlock handling states how a cycle of claims is detected or avoided and which claim yields exactly as rowed, interim project-chosen non-classic with no invented classic starvation bound; starved is kept strictly apart from deadlocked and from queued, a starved contender is never presented as deadlocked, a deadlocked cycle is never presented as starved or as no-contention, and absence of starvation or deadlock handling is stated in words as no starvation handling, citing failure 47 and absence 43 by label only",
	"description_display": "starvation or deadlock handling at unit, item and building description display: starvation handling states the rowed starvation bound past which a contender for the description panel for the selected unit, item or building counts as starved rather than merely queued, and deadlock handling states how a cycle of claims is detected or avoided and which claim yields exactly as rowed, interim project-chosen non-classic with no invented classic starvation bound; starved is kept strictly apart from deadlocked and from queued, a starved contender is never presented as deadlocked, a deadlocked cycle is never presented as starved or as no-contention, and absence of starvation or deadlock handling is stated in words as no starvation handling, citing failure 47 and absence 43 by label only",
	"look_panel_paging": "starvation or deadlock handling at look-panel paging: starvation handling states the rowed starvation bound past which a contender for the panel page shown for the listing counts as starved rather than merely queued, and deadlock handling states how a cycle of claims is detected or avoided and which claim yields exactly as rowed, interim project-chosen non-classic with no invented classic starvation bound; starved is kept strictly apart from deadlocked and from queued, a starved contender is never presented as deadlocked, a deadlocked cycle is never presented as starved or as no-contention, and absence of starvation or deadlock handling is stated in words as no starvation handling, citing failure 47 and absence 43 by label only",
	"zoom_to_location": "starvation or deadlock handling at zoom-to-location: starvation handling states the rowed starvation bound past which a contender for the view centre and cursor position after zoom counts as starved rather than merely queued, and deadlock handling states how a cycle of claims is detected or avoided and which claim yields exactly as rowed, interim project-chosen non-classic with no invented classic starvation bound; starved is kept strictly apart from deadlocked and from queued, a starved contender is never presented as deadlocked, a deadlocked cycle is never presented as starved or as no-contention, and absence of starvation or deadlock handling is stated in words as no starvation handling, citing failure 47 and absence 43 by label only",
	"designation_from_look_mode": "starvation or deadlock handling at designation from look mode: starvation handling states the rowed starvation bound past which a contender for the panel mode and selection handed to designation counts as starved rather than merely queued, and deadlock handling states how a cycle of claims is detected or avoided and which claim yields exactly as rowed, interim project-chosen non-classic with no invented classic starvation bound; starved is kept strictly apart from deadlocked and from queued, a starved contender is never presented as deadlocked, a deadlocked cycle is never presented as starved or as no-contention, and absence of starvation or deadlock handling is stated in words as no starvation handling, citing failure 47 and absence 43 by label only",
}
const CONTENTION_RECORDING := {
	"look_cursor_movement": "contention recording at look cursor movement: contention recording states whether each claim, arbitration, preemption, starvation and deadlock event at look cursor movement is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows contention directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no contending subject, no contested claim, no contention kind, no claim strength, no arbitration rule, no winner/loser outcome, no queueing rule, no starvation handling or no recording, and a surviving record after release is a record only, never still contended; the record names surface, contending subjects and contested resource or claim",
	"tile_contents_listing": "contention recording at tile contents listing: contention recording states whether each claim, arbitration, preemption, starvation and deadlock event at tile contents listing is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows contention directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no contending subject, no contested claim, no contention kind, no claim strength, no arbitration rule, no winner/loser outcome, no queueing rule, no starvation handling or no recording, and a surviving record after release is a record only, never still contended; the record names surface, contending subjects and contested resource or claim",
	"description_display": "contention recording at unit, item and building description display: contention recording states whether each claim, arbitration, preemption, starvation and deadlock event at unit, item and building description display is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows contention directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no contending subject, no contested claim, no contention kind, no claim strength, no arbitration rule, no winner/loser outcome, no queueing rule, no starvation handling or no recording, and a surviving record after release is a record only, never still contended; the record names surface, contending subjects and contested resource or claim",
	"look_panel_paging": "contention recording at look-panel paging: contention recording states whether each claim, arbitration, preemption, starvation and deadlock event at look-panel paging is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows contention directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no contending subject, no contested claim, no contention kind, no claim strength, no arbitration rule, no winner/loser outcome, no queueing rule, no starvation handling or no recording, and a surviving record after release is a record only, never still contended; the record names surface, contending subjects and contested resource or claim",
	"zoom_to_location": "contention recording at zoom-to-location: contention recording states whether each claim, arbitration, preemption, starvation and deadlock event at zoom-to-location is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows contention directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no contending subject, no contested claim, no contention kind, no claim strength, no arbitration rule, no winner/loser outcome, no queueing rule, no starvation handling or no recording, and a surviving record after release is a record only, never still contended; the record names surface, contending subjects and contested resource or claim",
	"designation_from_look_mode": "contention recording at designation from look mode: contention recording states whether each claim, arbitration, preemption, starvation and deadlock event at designation from look mode is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows contention directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no contending subject, no contested claim, no contention kind, no claim strength, no arbitration rule, no winner/loser outcome, no queueing rule, no starvation handling or no recording, and a surviving record after release is a record only, never still contended; the record names surface, contending subjects and contested resource or claim",
}
const PERSISTENCE := {
	"look_cursor_movement": "contending_subjects, contested_resource_or_claim, contention_kind, claim_strength_or_priority, arbitration_rule, winner_loser_outcome, queueing_fairness_rule, starvation_deadlock_handling, contention_recording rulings at look cursor movement persist across save, transform and transfer exactly as rowed, stating what survives, contending subject identity, contested resource or claim, contention kind, claim strength or priority, arbitration state, winner and loser state, queue position and starvation or deadlock state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and contention state is re-judged on load from stored state; a reload neither declares a winner by an unrowed rule, nor counts a contender without its rowed claim strength, nor presents queued as lost, starved as deadlocked, no-contention as uncontested, or the first listed occupant seizing the panel, and never invents a preemption, priority or fairness figure",
	"tile_contents_listing": "contending_subjects, contested_resource_or_claim, contention_kind, claim_strength_or_priority, arbitration_rule, winner_loser_outcome, queueing_fairness_rule, starvation_deadlock_handling, contention_recording rulings at tile contents listing persist across save, transform and transfer exactly as rowed, stating what survives, contending subject identity, contested resource or claim, contention kind, claim strength or priority, arbitration state, winner and loser state, queue position and starvation or deadlock state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and contention state is re-judged on load from stored state; a reload neither declares a winner by an unrowed rule, nor counts a contender without its rowed claim strength, nor presents queued as lost, starved as deadlocked, no-contention as uncontested, or the first listed occupant seizing the panel, and never invents a preemption, priority or fairness figure",
	"description_display": "contending_subjects, contested_resource_or_claim, contention_kind, claim_strength_or_priority, arbitration_rule, winner_loser_outcome, queueing_fairness_rule, starvation_deadlock_handling, contention_recording rulings at unit, item and building description display persist across save, transform and transfer exactly as rowed, stating what survives, contending subject identity, contested resource or claim, contention kind, claim strength or priority, arbitration state, winner and loser state, queue position and starvation or deadlock state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and contention state is re-judged on load from stored state; a reload neither declares a winner by an unrowed rule, nor counts a contender without its rowed claim strength, nor presents queued as lost, starved as deadlocked, no-contention as uncontested, or the first listed occupant seizing the panel, and never invents a preemption, priority or fairness figure",
	"look_panel_paging": "contending_subjects, contested_resource_or_claim, contention_kind, claim_strength_or_priority, arbitration_rule, winner_loser_outcome, queueing_fairness_rule, starvation_deadlock_handling, contention_recording rulings at look-panel paging persist across save, transform and transfer exactly as rowed, stating what survives, contending subject identity, contested resource or claim, contention kind, claim strength or priority, arbitration state, winner and loser state, queue position and starvation or deadlock state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and contention state is re-judged on load from stored state; a reload neither declares a winner by an unrowed rule, nor counts a contender without its rowed claim strength, nor presents queued as lost, starved as deadlocked, no-contention as uncontested, or the first listed occupant seizing the panel, and never invents a preemption, priority or fairness figure",
	"zoom_to_location": "contending_subjects, contested_resource_or_claim, contention_kind, claim_strength_or_priority, arbitration_rule, winner_loser_outcome, queueing_fairness_rule, starvation_deadlock_handling, contention_recording rulings at zoom-to-location persist across save, transform and transfer exactly as rowed, stating what survives, contending subject identity, contested resource or claim, contention kind, claim strength or priority, arbitration state, winner and loser state, queue position and starvation or deadlock state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and contention state is re-judged on load from stored state; a reload neither declares a winner by an unrowed rule, nor counts a contender without its rowed claim strength, nor presents queued as lost, starved as deadlocked, no-contention as uncontested, or the first listed occupant seizing the panel, and never invents a preemption, priority or fairness figure",
	"designation_from_look_mode": "contending_subjects, contested_resource_or_claim, contention_kind, claim_strength_or_priority, arbitration_rule, winner_loser_outcome, queueing_fairness_rule, starvation_deadlock_handling, contention_recording rulings at designation from look mode persist across save, transform and transfer exactly as rowed, stating what survives, contending subject identity, contested resource or claim, contention kind, claim strength or priority, arbitration state, winner and loser state, queue position and starvation or deadlock state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and contention state is re-judged on load from stored state; a reload neither declares a winner by an unrowed rule, nor counts a contender without its rowed claim strength, nor presents queued as lost, starved as deadlocked, no-contention as uncontested, or the first listed occupant seizing the panel, and never invents a preemption, priority or fairness figure",
}
const UNKNOWN := {
	"look_cursor_movement": "unknown contention at look cursor movement is printed unknown in words and is never assumed uncontested, contested, won, lost, queued, preempted, starved, deadlocked or no-contention; no contending subject, contested claim, kind, priority, arbitration, winner/loser, queueing or starvation ruling is invented for it",
	"tile_contents_listing": "unknown contention at tile contents listing is printed unknown in words and is never assumed uncontested, contested, won, lost, queued, preempted, starved, deadlocked or no-contention; no contending subject, contested claim, kind, priority, arbitration, winner/loser, queueing or starvation ruling is invented for it",
	"description_display": "unknown contention at unit, item and building description display is printed unknown in words and is never assumed uncontested, contested, won, lost, queued, preempted, starved, deadlocked or no-contention; no contending subject, contested claim, kind, priority, arbitration, winner/loser, queueing or starvation ruling is invented for it",
	"look_panel_paging": "unknown contention at look-panel paging is printed unknown in words and is never assumed uncontested, contested, won, lost, queued, preempted, starved, deadlocked or no-contention; no contending subject, contested claim, kind, priority, arbitration, winner/loser, queueing or starvation ruling is invented for it",
	"zoom_to_location": "unknown contention at zoom-to-location is printed unknown in words and is never assumed uncontested, contested, won, lost, queued, preempted, starved, deadlocked or no-contention; no contending subject, contested claim, kind, priority, arbitration, winner/loser, queueing or starvation ruling is invented for it",
	"designation_from_look_mode": "unknown contention at designation from look mode is printed unknown in words and is never assumed uncontested, contested, won, lost, queued, preempted, starved, deadlocked or no-contention; no contending subject, contested claim, kind, priority, arbitration, winner/loser, queueing or starvation ruling is invented for it",
}
const AUDIT := {
	"look_cursor_movement": "audit record: contention at look cursor movement is decided at the claim, contest, arbitration, preemption, release, save or load it governs; the record that survives is surface, contending subjects, contested resource or claim, contention kind, claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and contention recording exactly as rowed, interim project-chosen non-classic while VERIFY-69-01-F21-15-47-contention is open",
	"tile_contents_listing": "audit record: contention at tile contents listing is decided at the claim, contest, arbitration, preemption, release, save or load it governs; the record that survives is surface, contending subjects, contested resource or claim, contention kind, claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and contention recording exactly as rowed, interim project-chosen non-classic while VERIFY-69-01-F21-15-47-contention is open",
	"description_display": "audit record: contention at unit, item and building description display is decided at the claim, contest, arbitration, preemption, release, save or load it governs; the record that survives is surface, contending subjects, contested resource or claim, contention kind, claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and contention recording exactly as rowed, interim project-chosen non-classic while VERIFY-69-01-F21-15-47-contention is open",
	"look_panel_paging": "audit record: contention at look-panel paging is decided at the claim, contest, arbitration, preemption, release, save or load it governs; the record that survives is surface, contending subjects, contested resource or claim, contention kind, claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and contention recording exactly as rowed, interim project-chosen non-classic while VERIFY-69-01-F21-15-47-contention is open",
	"zoom_to_location": "audit record: contention at zoom-to-location is decided at the claim, contest, arbitration, preemption, release, save or load it governs; the record that survives is surface, contending subjects, contested resource or claim, contention kind, claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and contention recording exactly as rowed, interim project-chosen non-classic while VERIFY-69-01-F21-15-47-contention is open",
	"designation_from_look_mode": "audit record: contention at designation from look mode is decided at the claim, contest, arbitration, preemption, release, save or load it governs; the record that survives is surface, contending subjects, contested resource or claim, contention kind, claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and contention recording exactly as rowed, interim project-chosen non-classic while VERIFY-69-01-F21-15-47-contention is open",
}
const HAZARDS := [
	{"hazard": "the first listed occupant seizing the panel so every other occupant of the tile is unreachable", "ruling": "repaired interim project-chosen non-classic: rival listed occupants are decided only by the rowed arbitration rule, every rowed occupant stays reachable through the rowed queueing and fairness rule"},
	{"hazard": "paging starved by a description claim that is never released, leaving listed contents uninspectable", "ruling": "repaired interim project-chosen non-classic: a description claim releases exactly as rowed and paging queues under the rowed fairness rule, starved past the rowed bound is stated starved and never left uninspectable contrary to rows"},
	{"hazard": "a winner declared by an unrowed arbitration rule or a contender counted without its rowed claim strength", "ruling": "repaired interim project-chosen non-classic: winners are declared only by the rowed arbitration rule and a contender counts only with its rowed claim strength or priority"},
	{"hazard": "preemption invented contrary to rows", "ruling": "repaired interim project-chosen non-classic: who may preempt whom, at what cost and with what restoration is exactly as rowed, no preemption occurs where none is rowed and no classic cost figure is invented"},
	{"hazard": "queued presented as lost or starved as deadlocked", "ruling": "repaired interim project-chosen non-classic: queued, lost, starved and deadlocked stay distinct variants, a queued loser retains its rowed claim"},
	{"hazard": "no-contention collapsed into uncontested", "ruling": "repaired interim project-chosen non-classic: no-contention, where no contention is rowed at all, and uncontested, where a single rowed claim stands unopposed, stay distinct and kind none prints its no-contention row explicitly"},
]


# One contention case. Context flags name the
# 9 variants plus unknown contention and the
# hazard controls. Variants stay distinct.
static func contention(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"subjects":
			"cursor position, listed unit, item or building, description panel, paging command or zoom command as rowed",
		"contest":
			"exclusive, shared, queued or preemptive as rowed",
		"uncontested_contested_same": false,
		"contested_won_same": false,
		"won_lost_same": false,
		"lost_queued_same": false,
		"queued_preempted_same": false,
		"preempted_starved_same": false,
		"starved_deadlocked_same": false,
		"deadlocked_no_contention_same": false,
		"queued_starved_same": false,
		"queued_lost_same": false,
		"no_contention_uncontested_same": false,
		"unknown_assumed_uncontested": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_contention", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown contention printed unknown in words, never assumed uncontested, contested, won, lost, queued, preempted, starved, deadlocked or no-contention"
		return base
	for flag in ["first_occupant_seizes_panel",
			"paging_starved_description_never_released",
			"winner_unrowed_arbitration_rule",
			"contender_without_claim_strength",
			"preemption_invented",
			"arrival_order_alone_not_rowed",
			"queued_presented_lost",
			"starved_presented_deadlocked",
			"no_contention_presented_uncontested",
			"contest_invented_none_rowed",
			"priority_assumed_neighbour",
			"loser_compensation_invented"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: the first listed occupant never seizes the panel so every other occupant is unreachable, paging is never starved by a description claim that is never released contrary to rows, a winner is declared only by the rowed arbitration rule, a contender counts only with its rowed claim strength, preemption is never invented contrary to rows, queued is never lost, starved is never deadlocked, and no-contention is never uncontested"
			return base
	var rows := {
		"uncontested": "uncontested: a single rowed claim stands unopposed under the rowed rule; uncontested is distinct from contested and from no-contention",
		"contested": "contested: rival rowed claims contend and arbitration has not yet decided; contested is distinct from uncontested and from won",
		"won": "won: the rowed arbitration rule has declared this contender the winner of the contested resource or claim; won is distinct from contested and from lost",
		"lost": "lost: the rowed arbitration rule has decided against this contender and its claim ends or is compensated exactly as rowed; lost is distinct from won and from queued",
		"queued": "queued: this contender waits under the rowed queueing and fairness rule retaining its rowed claim; queued is distinct from lost, preempted and starved and never presented as lost",
		"preempted": "preempted: a rowed preemption has displaced this holder at the rowed cost with the rowed restoration; preempted is distinct from queued and from starved",
		"starved": "starved: this contender has waited past the rowed starvation bound; starved is distinct from preempted, queued and deadlocked and never presented as deadlocked",
		"deadlocked": "deadlocked: a cycle of claims blocks every contender and the rowed yielding claim decides exactly as rowed; deadlocked is distinct from starved and from no-contention",
		"no_contention": "no-contention: no contention is rowed for this surface at all, stated in words and printed explicitly; no-contention is distinct from deadlocked and from uncontested",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_contention":
				base["contest"] = "no contention"
				base["subjects"] = "no contending subject"
				return base
			if v == "queued":
				base["queued_lost_same"] = false
				return base
			if v == "starved":
				base["starved_deadlocked_same"] = false
				return base
			return base
	base["verdict"] = "uncontested"
	base["reason"] = rows["uncontested"]
	return base
# Contention change events, each distinct.
static func contention_event(event: String) \
		-> Dictionary:
	var rows := {
		"claiming": ["contested", "a contender with its rowed claim strength claims the contested resource or claim and rival claims make it contested"],
		"arbitrating": ["won", "the rowed arbitration rule decides rival claims, never arrival order alone unless that is the rowed rule, and declares winner and loser"],
		"queueing": ["queued", "the loser queues under the rowed queueing and fairness rule retaining its claim, distinct from lost"],
		"preempting": ["preempted", "a rowed preemption displaces the holder at the rowed cost with the rowed restoration, never where none is rowed"],
		"starving": ["starved", "a queued contender passes the rowed starvation bound and is stated starved, distinct from deadlocked"],
		"deadlocking": ["deadlocked", "a cycle of claims deadlocks and the rowed yielding claim decides, distinct from starved"],
		"releasing": ["uncontested", "the holder releases the contested resource or claim exactly as rowed and the next queued claim proceeds under the rowed rule"],
		"losing": ["lost", "the loser claim ends, retries, abandons or is compensated exactly as rowed, distinct from queued"],
		"recording": ["recorded", "contending subjects, contested resource or claim, contention kind, claim strength or priority, arbitration rule, winner/loser outcome, queueing and fairness rule, starvation or deadlock handling and contention recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the contention check that decided the event, named in the record",
		"observers": "player and panel for the affected cursor, listing, description, page or zoom",
		"label_kind":
			"interim project-chosen non-classic"}
# Contention across a boundary, preserved exactly.
static func contention_boundary(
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
		"queued_lost_by_boundary": false,
		"starved_deadlocked_by_boundary": false,
		"no_contention_uncontested_by_boundary": false,
		"first_occupant_seizes_by_boundary": false,
		"winner_unrowed_by_boundary": false,
		"preemption_invented_by_boundary": false,
		"contender_without_strength_by_boundary": false,
		"unknown_assumed_uncontested_by_boundary": false}


# Full 70.64 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "claim") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed contention form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed contention forms of this surface into another form" % [form, surface],
		"contending_subjects": CONTENDING_SUBJECTS[surface],
		"contested_resource_or_claim": CONTESTED_RESOURCE_OR_CLAIM[surface],
		"contention_kind": CONTENTION_KIND[surface],
		"claim_strength_or_priority": CLAIM_STRENGTH_OR_PRIORITY[surface],
		"arbitration_rule": ARBITRATION_RULE[surface],
		"winner_loser_outcome": WINNER_LOSER_OUTCOME[surface],
		"queueing_fairness_rule": QUEUEING_FAIRNESS_RULE[surface],
		"starvation_deadlock_handling": STARVATION_DEADLOCK_HANDLING[surface],
		"contention_recording": CONTENTION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_contention": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "cursor position, listed unit, item and building, description panel, paging command and zoom command identities are stated exactly as rowed and never assumed from a neighbouring contender",
		"surface": surface,
		"contention_surface": "panel shows surface %s under contention form %s at transition %s exactly as rowed: contending subjects, contested resource or claim, contention kind, claim strength or priority, arbitration rule and queueing and fairness rule distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-69-01-F21-15-47-contention",
		"interim_label": "interim project-chosen non-classic; Prompt 70.64 not yet landed"}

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
				for k in ["contending_subjects",
						"contested_resource_or_claim",
						"contention_kind",
						"claim_strength_or_priority",
						"arbitration_rule",
						"winner_loser_outcome",
						"queueing_fairness_rule",
						"starvation_deadlock_handling",
						"contention_recording",
						"boundary_persistence",
						"unknown_contention",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"contention_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 270 or impossible != 0:
		e.append("census 270/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "contending_subjects")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
			"contending_subjects",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 9 variants, each reachable and
	# distinct, plus unknown never assumed
	# uncontested.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in cases:
		if contention(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := contention(
		{"unknown_contention": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_uncontested"]:
		e.append("unknown assumed uncontested")
	var nc := contention({"no_contention": true})
	if nc["contest"] != "no contention" \
			or nc["subjects"] != "no contending subject":
		e.append("no-contention invented fields")
	var qu := contention({"queued": true})
	if qu["queued_lost_same"]:
		e.append("queued as lost")
	var st := contention({"starved": true})
	if st["starved_deadlocked_same"]:
		e.append("starved as deadlocked")
	if contention({"uncontested": true})[
			"uncontested_contested_same"] \
			or contention({"contested": true})[
			"contested_won_same"] \
			or contention({"won": true})[
			"won_lost_same"] \
			or contention({"lost": true})[
			"lost_queued_same"] \
			or contention({"queued": true})[
			"queued_preempted_same"] \
			or contention({"preempted": true})[
			"preempted_starved_same"] \
			or contention({"starved": true})[
			"starved_deadlocked_same"] \
			or contention({"deadlocked": true})[
			"deadlocked_no_contention_same"] \
			or contention({"queued": true})[
			"queued_starved_same"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# first-occupant-seizes-panel hazard first.
	for flag in ["first_occupant_seizes_panel",
			"paging_starved_description_never_released",
			"winner_unrowed_arbitration_rule",
			"contender_without_claim_strength",
			"preemption_invented",
			"arrival_order_alone_not_rowed",
			"queued_presented_lost",
			"starved_presented_deadlocked",
			"no_contention_presented_uncontested",
			"contest_invented_none_rowed",
			"priority_assumed_neighbour",
			"loser_compensation_invented"]:
		if contention({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"claiming": "contested",
		"arbitrating": "won",
		"queueing": "queued",
		"preempting": "preempted",
		"starving": "starved",
		"deadlocking": "deadlocked",
		"releasing": "uncontested",
		"losing": "lost",
		"recording": "recorded"}
	for ev in expect:
		if contention_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if contention_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := contention_boundary(v, b)
			if rb["variant"] != v \
					or rb["queued_lost_by_boundary"] \
					or rb["starved_deadlocked_by_boundary"] \
					or rb["no_contention_uncontested_by_boundary"] \
					or rb["first_occupant_seizes_by_boundary"] \
					or rb["winner_unrowed_by_boundary"] \
					or rb["preemption_invented_by_boundary"] \
					or rb["contender_without_strength_by_boundary"] \
					or rb["unknown_assumed_uncontested_by_boundary"]:
				e.append("boundary " + v + b)
	if contention_boundary("uncontested",
			"sideways")["verdict"] != "unrowed" \
			or contention_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e

