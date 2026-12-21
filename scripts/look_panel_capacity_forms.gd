class_name LookPanelCapacityForms
extends RefCounted
## Prompt 15.34 sole owner: look-panel
## capacity forms. Host Prompt 15.33 cited,
## none restated. Capacity template Prompt
## 70.51 cited (capacity holder/container,
## capacity basis/unit citing round 36
## measurement, quota/limit citing rounds 52
## authority and 45 boundary, current
## use/occupancy citing rounds 46 aggregation
## and 34 scale, headroom remaining,
## allocation/reservation citing round 50
## selection, overflow/full behaviour citing
## round 47 failure, queueing/waiting when
## full citing round 39 concurrency,
## sharing/contention citing rounds 51
## topology and 39, expansion/contraction
## citing rounds 41 lifecycle and 34,
## capacity recording citing rounds 55 cost,
## 53 obligation and 54 risk where touched,
## all cited, never restated; registers
## 140.36/444.33 by label only). Built before
## 70.51 lands, rows are interim and report
## PARTIAL naming 70.51.
## PARTIAL naming VERIFY-56.21-15-34-capacity:
## no staged genuine 0.47.05 observation pins
## panel listing basis or quota, target or
## warning display reserve, truncation,
## paging or coalescing order, or refresh
## reallocation, and no remembered classic
## capacity, limit, quota or headroom
## behaviour and no invented classic capacity
## is baked in.
## Interim rows are project-chosen,
## non-classic: capacity is counted in
## display rows per page and the quota is the
## rows the current panel geometry provides,
## stated in rows, never an invented classic
## number; the inspected target and warnings
## hold reserved rows allocated before routine
## listing entries, so the target is never
## truncated off its own panel and a warning
## is never displaced by item listings;
## occupancy counts filled rows by class,
## headroom is quota minus occupancy minus
## reserved rows and is shown only where
## entries beyond the page are reachable by
## paging; overflow pages, coalesces only
## identical stack entries with a count, or
## waitlists in admission order, distinct
## creatures never coalesce and nothing is
## silently truncated away; creature and
## item classes share the page after the
## reservations, creatures before items, each
## class stating what it deferred; waitlisted
## entries keep their order across pages and
## refresh, refresh reallocation preserves the
## target's place and no waiter vanishes
## instead of paging in; expanded detail
## names the listing rows it displaces and
## contraction restores the listing place, a
## larger panel expands quota and admits
## waiters in order, contraction waitlists
## overflow and drops nothing; under-capacity
## is distinct from reserved, at-capacity
## from over-capacity, waitlisted from
## refused and from admitted, expanded from
## merely unfilled, contracted from emptied,
## and no-capacity from zero quota; unknown
## or unmapped capacity is printed unknown
## and never presented as unlimited; holder,
## basis, quota, occupancy, headroom,
## allocation, overflow, queueing, contention,
## expansion and recording persist exactly
## across save, load, retire, transform,
## transfer and mode transfer, or the
## recomputation point prints, and no
## boundary admits a waiter without headroom,
## drops a waiter or frees a reserved row.
const SURFACES := ["tile_inspection",
	"creature_item_listings", "paging_scrolling",
	"expanded_detail_views", "panel_refresh"]
const FORMS := ["capacity_holder_container",
	"capacity_basis_unit", "quota_limit",
	"current_use_occupancy", "headroom_remaining",
	"allocation_reservation",
	"overflow_full_behaviour",
	"queueing_waiting_when_full",
	"sharing_contention", "expansion_contraction",
	"capacity_recording"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
const VARIANTS := ["under_capacity",
	"at_capacity", "over_capacity", "reserved",
	"waitlisted", "expanded", "contracted",
	"no_capacity"]
# Rowed crossings; the 2 impossible crossings
# would collapse a distinction the census
# exists to keep (expanded detail holds one
# target, so no class contention; refresh
# reallocates within quota, never sets it).
const ROWED := {
	"tile_inspection": ["capacity_holder_container", "capacity_basis_unit", "quota_limit", "current_use_occupancy", "headroom_remaining", "allocation_reservation", "overflow_full_behaviour", "queueing_waiting_when_full", "sharing_contention", "expansion_contraction", "capacity_recording"],
	"creature_item_listings": ["capacity_holder_container", "capacity_basis_unit", "quota_limit", "current_use_occupancy", "headroom_remaining", "allocation_reservation", "overflow_full_behaviour", "queueing_waiting_when_full", "sharing_contention", "expansion_contraction", "capacity_recording"],
	"paging_scrolling": ["capacity_holder_container", "capacity_basis_unit", "quota_limit", "current_use_occupancy", "headroom_remaining", "allocation_reservation", "overflow_full_behaviour", "queueing_waiting_when_full", "sharing_contention", "expansion_contraction", "capacity_recording"],
	"expanded_detail_views": [
		"capacity_holder_container",
		"capacity_basis_unit", "quota_limit",
		"current_use_occupancy",
		"headroom_remaining",
		"allocation_reservation",
		"overflow_full_behaviour",
		"queueing_waiting_when_full",
		"expansion_contraction",
		"capacity_recording"],
	"panel_refresh": [
		"capacity_holder_container",
		"capacity_basis_unit",
		"current_use_occupancy",
		"headroom_remaining",
		"allocation_reservation",
		"overflow_full_behaviour",
		"queueing_waiting_when_full",
		"sharing_contention",
		"expansion_contraction",
		"capacity_recording"],
}
const HOLDER := {
	"tile_inspection": "capacity holder/container at tile inspection: the holder is the look panel page for the inspected tile, named with the tile, page and inspected target; the container holds display rows only, never the creatures or items themselves, and a holder with no panel open is no-capacity, distinct from a zero quota",
	"creature_item_listings": "capacity holder/container at creature/item listings: the holder is the look panel page for the inspected tile, named with the tile, page and inspected target; the container holds display rows only, never the creatures or items themselves, and a holder with no panel open is no-capacity, distinct from a zero quota",
	"paging_scrolling": "capacity holder/container at paging/scrolling: the holder is the look panel page for the inspected tile, named with the tile, page and inspected target; the container holds display rows only, never the creatures or items themselves, and a holder with no panel open is no-capacity, distinct from a zero quota",
	"expanded_detail_views": "capacity holder/container at expanded detail views: the holder is the look panel page for the inspected tile, named with the tile, page and inspected target; the container holds display rows only, never the creatures or items themselves, and a holder with no panel open is no-capacity, distinct from a zero quota",
	"panel_refresh": "capacity holder/container at panel refresh under change: the holder is the look panel page for the inspected tile, named with the tile, page and inspected target; the container holds display rows only, never the creatures or items themselves, and a holder with no panel open is no-capacity, distinct from a zero quota",
}
const BASIS := {
	"tile_inspection": "capacity basis/unit at tile inspection: capacity is counted in display rows per page, one row per listed creature, item, detail line, warning or target line, round 36 measurement cited for what the unit means; characters, pages and entries are never mixed into the row count, and no classic basis is claimed",
	"creature_item_listings": "capacity basis/unit at creature/item listings: capacity is counted in display rows per page, one row per listed creature, item, detail line, warning or target line, round 36 measurement cited for what the unit means; characters, pages and entries are never mixed into the row count, and no classic basis is claimed",
	"paging_scrolling": "capacity basis/unit at paging/scrolling: capacity is counted in display rows per page, one row per listed creature, item, detail line, warning or target line, round 36 measurement cited for what the unit means; characters, pages and entries are never mixed into the row count, and no classic basis is claimed",
	"expanded_detail_views": "capacity basis/unit at expanded detail views: capacity is counted in display rows per page, one row per listed creature, item, detail line, warning or target line, round 36 measurement cited for what the unit means; characters, pages and entries are never mixed into the row count, and no classic basis is claimed",
	"panel_refresh": "capacity basis/unit at panel refresh under change: capacity is counted in display rows per page, one row per listed creature, item, detail line, warning or target line, round 36 measurement cited for what the unit means; characters, pages and entries are never mixed into the row count, and no classic basis is claimed",
}
const QUOTA := {
	"tile_inspection": "quota/limit at tile inspection: the quota is the number of display rows the current panel geometry provides, stated in rows before entries are admitted, rounds 52 authority and 45 boundary cited for who may set it and where it ends; no invented classic quota number is baked in, and quota is distinct from occupancy",
	"creature_item_listings": "quota/limit at creature/item listings: the quota is the number of display rows the current panel geometry provides, stated in rows before entries are admitted, rounds 52 authority and 45 boundary cited for who may set it and where it ends; no invented classic quota number is baked in, and quota is distinct from occupancy",
	"paging_scrolling": "quota/limit at paging/scrolling: the quota is the number of display rows the current panel geometry provides, stated in rows before entries are admitted, rounds 52 authority and 45 boundary cited for who may set it and where it ends; no invented classic quota number is baked in, and quota is distinct from occupancy",
	"expanded_detail_views": "quota/limit at expanded detail views: the quota is the number of display rows the current panel geometry provides, stated in rows before entries are admitted, rounds 52 authority and 45 boundary cited for who may set it and where it ends; no invented classic quota number is baked in, and quota is distinct from occupancy",
	"panel_refresh": "no quota/limit row, stated in words: refresh reallocates rows within the existing quota and never sets, raises or lowers it; quota changes are rowed as expansion or contraction, not as refresh",
}
const OCCUPANCY := {
	"tile_inspection": "current use/occupancy at tile inspection: occupancy is the rows actually filled, counted by class, target, warnings, creatures, items and details, rounds 46 aggregation and 34 scale cited; reserved-but-empty rows are not occupancy, and occupancy never exceeds quota without the over-capacity state printing",
	"creature_item_listings": "current use/occupancy at creature/item listings: occupancy is the rows actually filled, counted by class, target, warnings, creatures, items and details, rounds 46 aggregation and 34 scale cited; reserved-but-empty rows are not occupancy, and occupancy never exceeds quota without the over-capacity state printing",
	"paging_scrolling": "current use/occupancy at paging/scrolling: occupancy is the rows actually filled, counted by class, target, warnings, creatures, items and details, rounds 46 aggregation and 34 scale cited; reserved-but-empty rows are not occupancy, and occupancy never exceeds quota without the over-capacity state printing",
	"expanded_detail_views": "current use/occupancy at expanded detail views: occupancy is the rows actually filled, counted by class, target, warnings, creatures, items and details, rounds 46 aggregation and 34 scale cited; reserved-but-empty rows are not occupancy, and occupancy never exceeds quota without the over-capacity state printing",
	"panel_refresh": "current use/occupancy at panel refresh under change: occupancy is the rows actually filled, counted by class, target, warnings, creatures, items and details, rounds 46 aggregation and 34 scale cited; reserved-but-empty rows are not occupancy, and occupancy never exceeds quota without the over-capacity state printing",
}
const HEADROOM := {
	"tile_inspection": "headroom remaining at tile inspection: headroom is quota minus occupancy minus reserved rows, stated in rows; headroom is shown only where entries beyond the current page are actually reachable by paging, and reserved rows are never presented as available headroom",
	"creature_item_listings": "headroom remaining at creature/item listings: headroom is quota minus occupancy minus reserved rows, stated in rows; headroom is shown only where entries beyond the current page are actually reachable by paging, and reserved rows are never presented as available headroom",
	"paging_scrolling": "headroom remaining at paging/scrolling: headroom is quota minus occupancy minus reserved rows, stated in rows; headroom is shown only where entries beyond the current page are actually reachable by paging, and reserved rows are never presented as available headroom; paging headroom counts reachable pages only, entries beyond the last reachable page print as unreachable, never as headroom",
	"expanded_detail_views": "headroom remaining at expanded detail views: headroom is quota minus occupancy minus reserved rows, stated in rows; headroom is shown only where entries beyond the current page are actually reachable by paging, and reserved rows are never presented as available headroom",
	"panel_refresh": "headroom remaining at panel refresh under change: headroom is quota minus occupancy minus reserved rows, stated in rows; headroom is shown only where entries beyond the current page are actually reachable by paging, and reserved rows are never presented as available headroom",
}
const ALLOCATION := {
	"tile_inspection": "allocation/reservation at tile inspection: rows are allocated in order, inspected target first, warnings second, then creatures, then items, then details, round 50 selection cited; target and warning rows are reserved before routine listing entries are admitted, and a reservation is distinct from occupancy until filled; the inspected target's own row is reserved first, so routine tile contents can never truncate the target off its own panel",
	"creature_item_listings": "allocation/reservation at creature/item listings: rows are allocated in order, inspected target first, warnings second, then creatures, then items, then details, round 50 selection cited; target and warning rows are reserved before routine listing entries are admitted, and a reservation is distinct from occupancy until filled",
	"paging_scrolling": "allocation/reservation at paging/scrolling: rows are allocated in order, inspected target first, warnings second, then creatures, then items, then details, round 50 selection cited; target and warning rows are reserved before routine listing entries are admitted, and a reservation is distinct from occupancy until filled",
	"expanded_detail_views": "allocation/reservation at expanded detail views: rows are allocated in order, inspected target first, warnings second, then creatures, then items, then details, round 50 selection cited; target and warning rows are reserved before routine listing entries are admitted, and a reservation is distinct from occupancy until filled",
	"panel_refresh": "allocation/reservation at panel refresh under change: rows are allocated in order, inspected target first, warnings second, then creatures, then items, then details, round 50 selection cited; target and warning rows are reserved before routine listing entries are admitted, and a reservation is distinct from occupancy until filled",
}
const OVERFLOW := {
	"tile_inspection": "overflow/full behaviour at tile inspection: when entries exceed quota the overflow is paged, coalesced only where identical stack entries carry a count, or waitlisted in order, round 47 failure cited; overflow is never silently truncated away, distinct creatures are never coalesced, and the inspected target is never the overflow; a tile holding more than the panel pages or waitlists the excess in order, truncation prints what was deferred and where it can be reached",
	"creature_item_listings": "overflow/full behaviour at creature/item listings: when entries exceed quota the overflow is paged, coalesced only where identical stack entries carry a count, or waitlisted in order, round 47 failure cited; overflow is never silently truncated away, distinct creatures are never coalesced, and the inspected target is never the overflow",
	"paging_scrolling": "overflow/full behaviour at paging/scrolling: when entries exceed quota the overflow is paged, coalesced only where identical stack entries carry a count, or waitlisted in order, round 47 failure cited; overflow is never silently truncated away, distinct creatures are never coalesced, and the inspected target is never the overflow",
	"expanded_detail_views": "overflow/full behaviour at expanded detail views: when entries exceed quota the overflow is paged, coalesced only where identical stack entries carry a count, or waitlisted in order, round 47 failure cited; overflow is never silently truncated away, distinct creatures are never coalesced, and the inspected target is never the overflow",
	"panel_refresh": "overflow/full behaviour at panel refresh under change: when entries exceed quota the overflow is paged, coalesced only where identical stack entries carry a count, or waitlisted in order, round 47 failure cited; overflow is never silently truncated away, distinct creatures are never coalesced, and the inspected target is never the overflow; arrivals join the waitlist or page in by order, departures release rows to the waitlist head, and no waitlisted creature vanishes instead of paging in",
}
const QUEUEING := {
	"tile_inspection": "queueing/waiting when full at tile inspection: waitlisted entries keep their admission order across pages and refresh, round 39 concurrency cited; waitlisted is distinct from refused and from admitted, a waiter pages in only into rowed headroom or a released reservation, and no waiter vanishes on reallocation",
	"creature_item_listings": "queueing/waiting when full at creature/item listings: waitlisted entries keep their admission order across pages and refresh, round 39 concurrency cited; waitlisted is distinct from refused and from admitted, a waiter pages in only into rowed headroom or a released reservation, and no waiter vanishes on reallocation",
	"paging_scrolling": "queueing/waiting when full at paging/scrolling: waitlisted entries keep their admission order across pages and refresh, round 39 concurrency cited; waitlisted is distinct from refused and from admitted, a waiter pages in only into rowed headroom or a released reservation, and no waiter vanishes on reallocation; waitlisted entries keep their order across pages, page turns never reorder, duplicate or drop a waiter",
	"expanded_detail_views": "queueing/waiting when full at expanded detail views: waitlisted entries keep their admission order across pages and refresh, round 39 concurrency cited; waitlisted is distinct from refused and from admitted, a waiter pages in only into rowed headroom or a released reservation, and no waiter vanishes on reallocation",
	"panel_refresh": "queueing/waiting when full at panel refresh under change: waitlisted entries keep their admission order across pages and refresh, round 39 concurrency cited; waitlisted is distinct from refused and from admitted, a waiter pages in only into rowed headroom or a released reservation, and no waiter vanishes on reallocation; refresh reallocation preserves the inspected target's place and every waiter's order when occupants arrive, leave or change",
}
const SHARING := {
	"tile_inspection": "sharing/contention at tile inspection: creature and item classes share the page after target and warning reservations, creatures admitted before items in contention order, rounds 51 topology and 39 concurrency cited; what each class truncates or defers is stated per class, and neither class may take a reserved row",
	"creature_item_listings": "sharing/contention at creature/item listings: creature and item classes share the page after target and warning reservations, creatures admitted before items in contention order, rounds 51 topology and 39 concurrency cited; what each class truncates or defers is stated per class, and neither class may take a reserved row; each class states its admitted count, its waitlisted count and what it deferred, so a full page never hides which class lost rows",
	"paging_scrolling": "sharing/contention at paging/scrolling: creature and item classes share the page after target and warning reservations, creatures admitted before items in contention order, rounds 51 topology and 39 concurrency cited; what each class truncates or defers is stated per class, and neither class may take a reserved row",
	"expanded_detail_views": "no sharing/contention row, stated in words: an expanded detail view holds one inspected target, so no creature-versus-item class contention exists there; contention is rowed where listings share a page",
	"panel_refresh": "sharing/contention at panel refresh under change: creature and item classes share the page after target and warning reservations, creatures admitted before items in contention order, rounds 51 topology and 39 concurrency cited; what each class truncates or defers is stated per class, and neither class may take a reserved row",
}
const EXPANSION := {
	"tile_inspection": "expansion/contraction at tile inspection: a larger panel or page expands quota in rows and admits waitlisted entries in order, contraction waitlists the overflow in order and drops nothing, rounds 41 lifecycle and 34 scale cited; expanded is distinct from merely unfilled and contracted from emptied",
	"creature_item_listings": "expansion/contraction at creature/item listings: a larger panel or page expands quota in rows and admits waitlisted entries in order, contraction waitlists the overflow in order and drops nothing, rounds 41 lifecycle and 34 scale cited; expanded is distinct from merely unfilled and contracted from emptied",
	"paging_scrolling": "expansion/contraction at paging/scrolling: a larger panel or page expands quota in rows and admits waitlisted entries in order, contraction waitlists the overflow in order and drops nothing, rounds 41 lifecycle and 34 scale cited; expanded is distinct from merely unfilled and contracted from emptied",
	"expanded_detail_views": "expansion/contraction at expanded detail views: a larger panel or page expands quota in rows and admits waitlisted entries in order, contraction waitlists the overflow in order and drops nothing, rounds 41 lifecycle and 34 scale cited; expanded is distinct from merely unfilled and contracted from emptied; expansion names the listing rows it displaces and contraction on close restores the listing place and page exactly",
	"panel_refresh": "expansion/contraction at panel refresh under change: a larger panel or page expands quota in rows and admits waitlisted entries in order, contraction waitlists the overflow in order and drops nothing, rounds 41 lifecycle and 34 scale cited; expanded is distinct from merely unfilled and contracted from emptied",
}
const RECORDING := {
	"tile_inspection": "capacity recording at tile inspection: holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome are recorded per page, rounds 55 cost, 53 obligation and 54 risk cited where touched; a truncation with no record is unrowed, and unmapped capacity is printed unknown, never unlimited",
	"creature_item_listings": "capacity recording at creature/item listings: holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome are recorded per page, rounds 55 cost, 53 obligation and 54 risk cited where touched; a truncation with no record is unrowed, and unmapped capacity is printed unknown, never unlimited",
	"paging_scrolling": "capacity recording at paging/scrolling: holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome are recorded per page, rounds 55 cost, 53 obligation and 54 risk cited where touched; a truncation with no record is unrowed, and unmapped capacity is printed unknown, never unlimited",
	"expanded_detail_views": "capacity recording at expanded detail views: holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome are recorded per page, rounds 55 cost, 53 obligation and 54 risk cited where touched; a truncation with no record is unrowed, and unmapped capacity is printed unknown, never unlimited",
	"panel_refresh": "capacity recording at panel refresh under change: holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome are recorded per page, rounds 55 cost, 53 obligation and 54 risk cited where touched; a truncation with no record is unrowed, and unmapped capacity is printed unknown, never unlimited",
}
const PERSISTENCE := {
	"tile_inspection": "holder, basis, quota, occupancy, headroom, target and warning reservations and waitlist order persist across save, load, retire, transform, transfer and mode transfer exactly as rowed, or the recomputation point prints; a boundary never truncates the target or frees a reserved row, round 45 boundary cited",
	"creature_item_listings": "per-class admitted, waitlisted and deferred counts, contention order and reservations persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary never reorders waiters or coalesces distinct creatures",
	"paging_scrolling": "page, quota, occupancy, reachable headroom and waitlist order persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary never makes unreachable entries reachable on paper or drops a waiter",
	"expanded_detail_views": "expanded quota, displaced listing rows and the listing place to restore persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; contraction after a boundary still restores the listing place",
	"panel_refresh": "reallocation state, target place, reservations and waitlist order persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary never reallocates a waiter away or admits one without headroom",
}
const UNKNOWN := {
	"tile_inspection": "unknown or unmapped capacity at tile inspection is printed unknown in words and is never presented as unlimited, as headroom or as a zero quota; no quota, occupancy or waitlist place is invented for it",
	"creature_item_listings": "unknown or unmapped capacity at creature/item listings is printed unknown in words and is never presented as unlimited, as headroom or as a zero quota; no quota, occupancy or waitlist place is invented for it",
	"paging_scrolling": "unknown or unmapped capacity at paging/scrolling is printed unknown in words and is never presented as unlimited, as headroom or as a zero quota; no quota, occupancy or waitlist place is invented for it",
	"expanded_detail_views": "unknown or unmapped capacity at expanded detail views is printed unknown in words and is never presented as unlimited, as headroom or as a zero quota; no quota, occupancy or waitlist place is invented for it",
	"panel_refresh": "unknown or unmapped capacity at panel refresh under change is printed unknown in words and is never presented as unlimited, as headroom or as a zero quota; no quota, occupancy or waitlist place is invented for it",
}
const AUDIT := {
	"tile_inspection": "audit record: capacity at tile inspection is decided at panel open, page turn and refresh, before the presentation it governs; the record that survives is surface, tile, page, holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome",
	"creature_item_listings": "audit record: capacity at creature/item listings is decided at panel open, page turn and refresh, before the presentation it governs; the record that survives is surface, tile, page, holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome",
	"paging_scrolling": "audit record: capacity at paging/scrolling is decided at panel open, page turn and refresh, before the presentation it governs; the record that survives is surface, tile, page, holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome",
	"expanded_detail_views": "audit record: capacity at expanded detail views is decided at panel open, page turn and refresh, before the presentation it governs; the record that survives is surface, tile, page, holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome",
	"panel_refresh": "audit record: capacity at panel refresh under change is decided at panel open, page turn and refresh, before the presentation it governs; the record that survives is surface, tile, page, holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome",
}

const HAZARDS := [
	{"hazard": "the inspected target truncated off its own panel by routine listing entries", "ruling": "repaired interim project-chosen non-classic: the target row is reserved and allocated before routine listing entries on every surface, overflow pages or waitlists routine entries instead, and a target truncated by listings is unrowed; VERIFY-56.21-15-34-capacity"},
	{"hazard": "paging headroom shown while entries beyond the last page are unreachable", "ruling": "repaired interim project-chosen non-classic: headroom counts reachable pages only, entries beyond the last reachable page print as unreachable in words, and headroom over unreachable entries is unrowed; VERIFY-56.21-15-34-capacity"},
	{"hazard": "a warning displaced by item listings from rows reserved for warnings", "ruling": "repaired interim project-chosen non-classic: warning rows are reserved before creature and item listings are admitted, reserved is distinct from available, and an item listing in a warning row is unrowed; VERIFY-56.21-15-34-capacity"},
	{"hazard": "refresh reallocating rows so a waitlisted creature vanishes instead of paging in", "ruling": "repaired interim project-chosen non-classic: refresh preserves waitlist order and the target place, departures release rows to the waitlist head, and a waiter lost to reallocation is unrowed; VERIFY-56.21-15-34-capacity"},
]
# One capacity case. Context fields:
# unknown_capacity, target_truncated,
# headroom_unreachable, warning_displaced,
# waiter_vanished, no_capacity, reserved,
# waitlisted, over_capacity, at_capacity,
# expanded, contracted. The 8 variants stay
# distinct.
static func capacity(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"basis":
			"display rows per page, quota stated in rows from panel geometry, no invented classic number",
		"reserved_available": false,
		"unknown_unlimited": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_capacity", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown or unmapped capacity printed unknown in words, never presented as unlimited, as headroom or as a zero quota; no quota or waitlist place is invented"
		return base
	if bool(ctx.get("target_truncated", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "the inspected target truncated off its own panel by routine listing entries is unrowed; the target row is reserved and allocated first"
		return base
	if bool(ctx.get("headroom_unreachable",
			false)):
		base["verdict"] = "unrowed"
		base["reason"] = "paging headroom shown while entries beyond the last page are unreachable is unrowed; headroom counts reachable pages only and unreachable entries print as unreachable"
		return base
	if bool(ctx.get("warning_displaced", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "a warning displaced by item listings from rows reserved for warnings is unrowed; warning rows are reserved before listings are admitted"
		return base
	if bool(ctx.get("waiter_vanished", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "refresh reallocating rows so a waitlisted creature vanishes instead of paging in is unrowed; waitlist order survives refresh and released rows go to the waitlist head"
		return base
	if bool(ctx.get("no_capacity", false)):
		base["verdict"] = "no_capacity"
		base["reason"] = "no panel or no display rows exist for this surface, stated in words; no-capacity is distinct from a zero quota and carries no occupancy or headroom"
		return base
	if bool(ctx.get("reserved", false)):
		base["verdict"] = "reserved"
		base["reason"] = "rows stand reserved for the inspected target or warnings before routine entries are admitted; reserved is distinct from available headroom and from occupancy until filled"
		return base
	if bool(ctx.get("waitlisted", false)):
		base["verdict"] = "waitlisted"
		base["reason"] = "entries beyond quota wait in admission order for rowed headroom or a released reservation; waitlisted is distinct from refused and from admitted, and order survives pages and refresh"
		return base
	if bool(ctx.get("over_capacity", false)):
		base["verdict"] = "over_capacity"
		base["reason"] = "entries exceed quota and overflow pages, coalesces identical stack entries with a count, or waitlists in order; over-capacity is distinct from at-capacity and nothing is silently truncated"
		return base
	if bool(ctx.get("at_capacity", false)):
		base["verdict"] = "at_capacity"
		base["reason"] = "occupancy plus reserved rows exactly fill the quota and headroom is stated as none in rows; at-capacity is distinct from over-capacity, where overflow behaviour applies"
		return base
	if bool(ctx.get("expanded", false)):
		base["verdict"] = "expanded"
		base["reason"] = "quota grew, a larger panel or page or an expanded detail view, and waitlisted entries are admitted in order; expanded is distinct from merely unfilled, where quota never changed"
		return base
	if bool(ctx.get("contracted", false)):
		base["verdict"] = "contracted"
		base["reason"] = "quota shrank or an expanded detail closed, overflow waitlists in order and the listing place is restored; contracted is distinct from emptied, where entries left without a quota change"
		return base
	base["verdict"] = "under_capacity"
	base["reason"] = "occupancy plus reserved rows leave stated headroom in rows and every entry is admitted; under-capacity is distinct from reserved, where rows are held empty for target or warnings"
	return base
# Capacity change events, each distinct.
static func capacity_event(event: String) \
		-> Dictionary:
	var rows := {
		"allocating": ["allocated", "a row is allocated to a named entry in allocation order, target, warnings, creatures, items, details; allocating is distinct from reserving an empty row"],
		"reserving": ["reserved", "a row is held empty for the inspected target or a warning before routine entries are admitted; reserved is distinct from available"],
		"releasing": ["released", "an allocated or reserved row is released by a named departure or close and offered to the waitlist head in order"],
		"admitting": ["admitted", "a waitlisted or arriving entry takes rowed headroom or a released reservation; admission without headroom or reservation is unrowed"],
		"refusing": ["refused", "an entry is refused a row for a stated reason and recorded; refused is distinct from waitlisted, where the entry keeps its place"],
		"queueing": ["waitlisted", "an entry beyond quota joins the waitlist in admission order; queueing is distinct from refusing"],
		"waitlisting": ["waitlisted", "an overflow entry is waitlisted with its order stated across pages and refresh; a waiter never vanishes on reallocation"],
		"displacing": ["displaced", "expanded detail or a warning displaces named listing rows, which page or waitlist in order; displacing the target or a warning by routine listings is unrowed"],
		"overflowing": ["over_capacity", "entries exceed quota and overflow pages, coalesces identical stack entries with a count, or waitlists; silent truncation is unrowed"],
		"expanding": ["expanded", "quota grows in rows and waitlisted entries are admitted in order; expanded is distinct from merely unfilled"],
		"contracting": ["contracted", "quota shrinks or detail closes, overflow waitlists in order, nothing is dropped and the listing place is restored; contracted is distinct from emptied"],
		"recording": ["recorded", "holder, basis, quota, occupancy, headroom, reservations, waitlist order and overflow outcome are written to the audit record; a truncation with no record is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel, paging, refresh or named listing class per event",
		"reporter": "the capacity check that decided the event, named in the record",
		"observers": "player, panel page and any open inspection of the affected tile",
		"label_kind":
			"interim project-chosen non-classic"}
# Capacity across a boundary, preserved exactly.
static func capacity_boundary(variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "retire", "transform",
			"transfer", "mode_transfer"].has(
			boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"waiter_admitted_by_boundary": false,
		"waiter_dropped_by_boundary": false,
		"reserved_freed_by_boundary": false,
		"target_truncated_by_boundary": false,
		"unknown_made_unlimited": false}
# Full 70.51 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed capacity form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed capacity forms of this surface into another form" % [form, surface],
		"capacity_holder_container": HOLDER[surface],
		"capacity_basis_unit": BASIS[surface],
		"quota_limit": QUOTA[surface],
		"current_use_occupancy": OCCUPANCY[surface],
		"headroom_remaining": HEADROOM[surface],
		"allocation_reservation":
			ALLOCATION[surface],
		"overflow_full_behaviour":
			OVERFLOW[surface],
		"queueing_waiting_when_full":
			QUEUEING[surface],
		"sharing_contention": SHARING[surface],
		"expansion_contraction":
			EXPANSION[surface],
		"capacity_recording": RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"boundary": boundary,
		"identities": "look panel, tile, creature, item, detail, page, display row and inspected target identities, holder, basis, quota, occupancy, headroom, allocation, reservation, overflow, queueing, contention, expansion and recording markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under capacity form %s across boundary %s exactly as rowed: tile, creature, item, detail, page, display row and inspected target, pending allocation, reservation, waitlist place or overflow, and under-capacity/at-capacity/over-capacity/reserved/waitlisted/expanded/contracted/no-capacity state in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background, keyboard-first; interim never presented as classic, reserved never as available, waitlisted never as admitted or refused, at-capacity never as over-capacity, expanded never as merely unfilled, contracted never as emptied, no-capacity never as zero quota, unknown capacity never as unlimited" % [surface, form, boundary],
		"verify": "VERIFY-56.21-15-34-capacity",
		"interim_label": "interim project-chosen non-classic; Prompt 70.51 not yet landed"}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for b in BOUNDARIES:
				var r := resolve(s, f, b)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + b)
					continue
				for k in ["reason",
						"capacity_holder_container",
						"capacity_basis_unit",
						"quota_limit",
						"current_use_occupancy",
						"headroom_remaining",
						"allocation_reservation",
						"overflow_full_behaviour",
						"queueing_waiting_when_full",
						"sharing_contention",
						"expansion_contraction",
						"capacity_recording",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record", "boundary",
						"identities", "surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 159 or impossible != 6:
		e.append("census 159/6 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "quota_limit")[
			"verdict"] != "unrowed" \
			or resolve("tile_inspection", "bogus")[
			"verdict"] != "unrowed" \
			or resolve("tile_inspection",
			"quota_limit",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 8 variants, each reachable and
	# distinct, plus unknown never unlimited.
	var cases := {
		"under_capacity": {},
		"at_capacity": {"at_capacity": true},
		"over_capacity": {"over_capacity": true},
		"reserved": {"reserved": true},
		"waitlisted": {"waitlisted": true},
		"expanded": {"expanded": true},
		"contracted": {"contracted": true},
		"no_capacity": {"no_capacity": true},
	}
	for v in cases:
		if capacity(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := capacity({"unknown_capacity": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_unlimited"]:
		e.append("unknown unlimited")
	# Hazards as negative controls: target
	# truncated, headroom over unreachable
	# entries, warning displaced and waiter
	# vanished on refresh are all unrowed.
	if capacity({"target_truncated": true})[
			"verdict"] != "unrowed" \
			or capacity(
			{"headroom_unreachable": true})[
			"verdict"] != "unrowed" \
			or capacity(
			{"warning_displaced": true})[
			"verdict"] != "unrowed" \
			or capacity({"waiter_vanished": true})[
			"verdict"] != "unrowed":
		e.append("hazard controls")
	# Change events distinct, parties named.
	var expect := {"allocating": "allocated",
		"reserving": "reserved",
		"releasing": "released",
		"admitting": "admitted",
		"refusing": "refused",
		"queueing": "waitlisted",
		"waitlisting": "waitlisted",
		"displacing": "displaced",
		"overflowing": "over_capacity",
		"expanding": "expanded",
		"contracting": "contracted",
		"recording": "recorded"}
	for ev in expect:
		if capacity_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if capacity_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "retire",
				"transform", "transfer",
				"mode_transfer"]:
			var cb := capacity_boundary(v, b)
			if cb["variant"] != v \
					or cb["waiter_admitted_by_boundary"] \
					or cb["waiter_dropped_by_boundary"] \
					or cb["reserved_freed_by_boundary"] \
					or cb["target_truncated_by_boundary"] \
					or cb["unknown_made_unlimited"]:
				e.append("boundary " + v + b)
	if capacity_boundary("reserved",
			"sideways")["verdict"] != "unrowed" \
			or capacity_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
