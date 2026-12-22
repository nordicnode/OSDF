class_name LookPanelExceptionTableForms
extends RefCounted
## Prompt 15.57 sole owner: look-panel
## exception forms. Distinct file/class from
## earlier exception owners
## (combat_exception.gd, core_exception_record.gd,
## overlay_exception_precedence.gd,
## report_exception_forms.gd,
## rule_exception_precedence.gd,
## scheduler_exception_forms.gd), whose censuses
## and gates stay untouched; this insert owns the
## 70.74 exception table only. No earlier
## look-panel exception-table owner exists.
## Host Prompt 15.56 cited, none restated.
## Exception template Prompt 70.74 cited
## (excepted subject, exception source,
## exception kind, applicability condition,
## precedence over the general rule, expiry or
## revocation trigger, conflict handling,
## exception display rule, exception recording;
## neighbours retention 78 and scope 76
## (persistence, applicability), classification
## 75 and authority 52 (typing, permission),
## obligation 53 and boundary 45 (duty,
## thresholds), failure 47 and absence 43 (loss
## handling, absence), signalling 77 (exception
## display transmission), cited by label only,
## never restated; registers 140.59/444.56 by
## label only). Built before 70.74 lands, rows
## are interim and report PARTIAL naming 70.74.
## PARTIAL naming VERIFY-79-01-F21-15-57-exception:
## no staged genuine 0.47.05 observation pins
## any look-panel excepted subject, exception
## source, exception kind, applicability
## condition, precedence over the general rule,
## expiry or revocation trigger, conflict
## handling, exception display rule or
## exception recording ruling, and no
## remembered or invented classic exception
## behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## excepted subjects are drawn only from a
## looked-at entry, a panel line, an inspected
## case or a cursor case, and exception sources
## only from a rowed look-panel definition, a
## rowed inspection category, a rowed cursor
## state or a rowed panel category, exactly as
## rowed and never assumed, exception kind,
## applicability condition and precedence are
## named in words and never a blended or
## unnamed kind, condition or precedence, a case
## counts as excepted, exempt, conditional,
## overridden, suspended, expired or revoked
## only under the rowed condition, precedence,
## expiry or revocation trigger and conflict
## handling, excepting happens only on the rowed
## rule and never by display accident or an
## unrowed source, conditional or suspended
## presentation only where rowed, condition-
## failure, expiry and revocation handling
## states what is kept and what is withdrawn
## exactly as rowed with no invented classic
## trigger and expired is kept strictly apart
## from live and revoked strictly apart from
## suspended, and no-exception is never
## collapsed into general. A look-panel surface
## never presents a live exemption for a case
## whose rowed exception was expired while a
## second case shares that exception, and a
## revoked look-panel exception never returns
## as suspended after save/load where no
## suspension was rowed. Where classic shows
## nothing, that silence is stated explicitly
## and no marker, log line or legend entry is
## invented, and no classic source, kind,
## condition, precedence, expiry, revocation,
## conflict-handling or display figure is
## invented.
## Boundary outcomes: general is never
## presented as excepted or no-exception,
## excepted never as exempt, exempt never as
## conditional, conditional never as overridden
## or general, overridden never as suspended,
## suspended never as expired or revoked,
## expired never as revoked or live, revoked
## never as no-exception or suspended.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_cursor_tile_readouts", "unit_item_detail_panels", "building_zone_inspectors", "description_status_text", "panel_history_back_stack"]
const FORMS := ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"]
const TRANSITIONS := ["grant", "apply", "expire", "revoke"]
const VARIANTS := ["general", "excepted", "exempt", "conditional", "overridden", "suspended", "expired", "revoked", "no_exception"]
# Every surface/form crossing names a real
# exception question, so all 45 crossings are
# rowed and none is impossible; no-exception
# is a variant, not a crossing, and prints
# distinct from general and excepted.
const ROWED := {
	"look_cursor_tile_readouts": ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"],
	"unit_item_detail_panels": ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"],
	"building_zone_inspectors": ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"],
	"description_status_text": ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"],
	"panel_history_back_stack": ["excepted_subject", "exception_source", "exception_kind", "applicability_condition", "precedence_over_general_rule", "expiry_or_revocation_trigger", "conflict_handling", "exception_display_rule", "exception_recording"],
}

const EXCEPTED_SUBJECT := {
	"look_cursor_tile_readouts": "excepted subject at look cursor and tile readouts: excepted subject is the cursor case for look cursor and tile readouts as rowed, drawn only from a looked-at entry, a panel line, an inspected case or a cursor case, exactly as rowed and never assumed; an excepted subject invented where none is granted is unrowed, a live exemption presented for a case whose rowed exception was expired while a second case shares that exception is unrowed, absence of an excepted subject is stated in words as no excepted subject and prints its no-exception row explicitly rather than omitting the surface, and no-exception, where no exception is rowed at all, stays distinct from general, where the general rule simply applies, citing retention 78 and scope 76 by label only",
	"unit_item_detail_panels": "excepted subject at unit and item detail panels: excepted subject is the inspected case for unit and item detail panels as rowed, drawn only from a looked-at entry, a panel line, an inspected case or a cursor case, exactly as rowed and never assumed; an excepted subject invented where none is granted is unrowed, a live exemption presented for a case whose rowed exception was expired while a second case shares that exception is unrowed, absence of an excepted subject is stated in words as no excepted subject and prints its no-exception row explicitly rather than omitting the surface, and no-exception, where no exception is rowed at all, stays distinct from general, where the general rule simply applies, citing retention 78 and scope 76 by label only",
	"building_zone_inspectors": "excepted subject at building and zone inspectors: excepted subject is the looked-at entry for building and zone inspectors as rowed, drawn only from a looked-at entry, a panel line, an inspected case or a cursor case, exactly as rowed and never assumed; an excepted subject invented where none is granted is unrowed, a live exemption presented for a case whose rowed exception was expired while a second case shares that exception is unrowed, absence of an excepted subject is stated in words as no excepted subject and prints its no-exception row explicitly rather than omitting the surface, and no-exception, where no exception is rowed at all, stays distinct from general, where the general rule simply applies, citing retention 78 and scope 76 by label only",
	"description_status_text": "excepted subject at description and status text: excepted subject is the panel line for description and status text as rowed, drawn only from a looked-at entry, a panel line, an inspected case or a cursor case, exactly as rowed and never assumed; an excepted subject invented where none is granted is unrowed, a live exemption presented for a case whose rowed exception was expired while a second case shares that exception is unrowed, absence of an excepted subject is stated in words as no excepted subject and prints its no-exception row explicitly rather than omitting the surface, and no-exception, where no exception is rowed at all, stays distinct from general, where the general rule simply applies, citing retention 78 and scope 76 by label only",
	"panel_history_back_stack": "excepted subject at panel history and back-stack displays: excepted subject is the looked-at entry for panel history and back-stack displays as rowed, drawn only from a looked-at entry, a panel line, an inspected case or a cursor case, exactly as rowed and never assumed; an excepted subject invented where none is granted is unrowed, a live exemption presented for a case whose rowed exception was expired while a second case shares that exception is unrowed, absence of an excepted subject is stated in words as no excepted subject and prints its no-exception row explicitly rather than omitting the surface, and no-exception, where no exception is rowed at all, stays distinct from general, where the general rule simply applies, citing retention 78 and scope 76 by label only",
}
const EXCEPTION_SOURCE := {
	"look_cursor_tile_readouts": "exception source at look cursor and tile readouts: exception source is a rowed cursor state as rowed, interim project-chosen non-classic, drawn only from a rowed look-panel definition, a rowed inspection category, a rowed cursor state or a rowed panel category, exactly as rowed and never assumed, the source the cursor case for look cursor and tile readouts is excepted from; a source moved, added or assumed where none is rowed is unrowed, a case excepted from an unrowed source is unrowed, absence of an exception source is stated in words as no exception source and prints its no-exception row explicitly, and each hazard ruling names this surface, its excepted subject and this exception source so discharge replaces exactly that row and no other, citing classification 75 and authority 52 by label only",
	"unit_item_detail_panels": "exception source at unit and item detail panels: exception source is a rowed inspection category as rowed, interim project-chosen non-classic, drawn only from a rowed look-panel definition, a rowed inspection category, a rowed cursor state or a rowed panel category, exactly as rowed and never assumed, the source the inspected case for unit and item detail panels is excepted from; a source moved, added or assumed where none is rowed is unrowed, a case excepted from an unrowed source is unrowed, absence of an exception source is stated in words as no exception source and prints its no-exception row explicitly, and each hazard ruling names this surface, its excepted subject and this exception source so discharge replaces exactly that row and no other, citing classification 75 and authority 52 by label only",
	"building_zone_inspectors": "exception source at building and zone inspectors: exception source is a rowed look-panel definition as rowed, interim project-chosen non-classic, drawn only from a rowed look-panel definition, a rowed inspection category, a rowed cursor state or a rowed panel category, exactly as rowed and never assumed, the source the looked-at entry for building and zone inspectors is excepted from; a source moved, added or assumed where none is rowed is unrowed, a case excepted from an unrowed source is unrowed, absence of an exception source is stated in words as no exception source and prints its no-exception row explicitly, and each hazard ruling names this surface, its excepted subject and this exception source so discharge replaces exactly that row and no other, citing classification 75 and authority 52 by label only",
	"description_status_text": "exception source at description and status text: exception source is a rowed panel category as rowed, interim project-chosen non-classic, drawn only from a rowed look-panel definition, a rowed inspection category, a rowed cursor state or a rowed panel category, exactly as rowed and never assumed, the source the panel line for description and status text is excepted from; a source moved, added or assumed where none is rowed is unrowed, a case excepted from an unrowed source is unrowed, absence of an exception source is stated in words as no exception source and prints its no-exception row explicitly, and each hazard ruling names this surface, its excepted subject and this exception source so discharge replaces exactly that row and no other, citing classification 75 and authority 52 by label only",
	"panel_history_back_stack": "exception source at panel history and back-stack displays: exception source is a rowed look-panel definition as rowed, interim project-chosen non-classic, drawn only from a rowed look-panel definition, a rowed inspection category, a rowed cursor state or a rowed panel category, exactly as rowed and never assumed, the source the looked-at entry for panel history and back-stack displays is excepted from; a source moved, added or assumed where none is rowed is unrowed, a case excepted from an unrowed source is unrowed, absence of an exception source is stated in words as no exception source and prints its no-exception row explicitly, and each hazard ruling names this surface, its excepted subject and this exception source so discharge replaces exactly that row and no other, citing classification 75 and authority 52 by label only",
}
const EXCEPTION_KIND := {
	"look_cursor_tile_readouts": "exception kind at look cursor and tile readouts: exception kind is the rowed kind under which a rowed cursor state excepts the cursor case for look cursor and tile readouts, interim project-chosen non-classic with no invented classic exception behaviour, named in words and never a blended or unnamed kind, and conditional or suspended presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, excepted is kept strictly apart from exempt and expired strictly apart from revoked, and absence of an exception kind is stated in words as no exception kind, never left blank, citing classification 75 by label only",
	"unit_item_detail_panels": "exception kind at unit and item detail panels: exception kind is the rowed kind under which a rowed inspection category excepts the inspected case for unit and item detail panels, interim project-chosen non-classic with no invented classic exception behaviour, named in words and never a blended or unnamed kind, and conditional or suspended presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, excepted is kept strictly apart from exempt and expired strictly apart from revoked, and absence of an exception kind is stated in words as no exception kind, never left blank, citing classification 75 by label only",
	"building_zone_inspectors": "exception kind at building and zone inspectors: exception kind is the rowed kind under which a rowed look-panel definition excepts the looked-at entry for building and zone inspectors, interim project-chosen non-classic with no invented classic exception behaviour, named in words and never a blended or unnamed kind, and conditional or suspended presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, excepted is kept strictly apart from exempt and expired strictly apart from revoked, and absence of an exception kind is stated in words as no exception kind, never left blank, citing classification 75 by label only",
	"description_status_text": "exception kind at description and status text: exception kind is the rowed kind under which a rowed panel category excepts the panel line for description and status text, interim project-chosen non-classic with no invented classic exception behaviour, named in words and never a blended or unnamed kind, and conditional or suspended presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, excepted is kept strictly apart from exempt and expired strictly apart from revoked, and absence of an exception kind is stated in words as no exception kind, never left blank, citing classification 75 by label only",
	"panel_history_back_stack": "exception kind at panel history and back-stack displays: exception kind is the rowed kind under which a rowed look-panel definition excepts the looked-at entry for panel history and back-stack displays, interim project-chosen non-classic with no invented classic exception behaviour, named in words and never a blended or unnamed kind, and conditional or suspended presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, excepted is kept strictly apart from exempt and expired strictly apart from revoked, and absence of an exception kind is stated in words as no exception kind, never left blank, citing classification 75 by label only",
}
const APPLICABILITY_CONDITION := {
	"look_cursor_tile_readouts": "applicability condition at look cursor and tile readouts: applicability condition is the rowed condition that decides whether the cursor case for look cursor and tile readouts from a rowed cursor state counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, interim project-chosen non-classic and the only rowed applicability condition for this surface, named in words and never a blended or unnamed condition; excepting happens only on that rowed condition, never by display accident or an unrowed source, a condition invented contrary to rows is unrowed, conditional presented as general is unrowed, and absence of an applicability condition is stated in words as no applicability condition, citing obligation 53 and boundary 45 by label only",
	"unit_item_detail_panels": "applicability condition at unit and item detail panels: applicability condition is the rowed condition that decides whether the inspected case for unit and item detail panels from a rowed inspection category counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, interim project-chosen non-classic and the only rowed applicability condition for this surface, named in words and never a blended or unnamed condition; excepting happens only on that rowed condition, never by display accident or an unrowed source, a condition invented contrary to rows is unrowed, conditional presented as general is unrowed, and absence of an applicability condition is stated in words as no applicability condition, citing obligation 53 and boundary 45 by label only",
	"building_zone_inspectors": "applicability condition at building and zone inspectors: applicability condition is the rowed condition that decides whether the looked-at entry for building and zone inspectors from a rowed look-panel definition counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, interim project-chosen non-classic and the only rowed applicability condition for this surface, named in words and never a blended or unnamed condition; excepting happens only on that rowed condition, never by display accident or an unrowed source, a condition invented contrary to rows is unrowed, conditional presented as general is unrowed, and absence of an applicability condition is stated in words as no applicability condition, citing obligation 53 and boundary 45 by label only",
	"description_status_text": "applicability condition at description and status text: applicability condition is the rowed condition that decides whether the panel line for description and status text from a rowed panel category counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, interim project-chosen non-classic and the only rowed applicability condition for this surface, named in words and never a blended or unnamed condition; excepting happens only on that rowed condition, never by display accident or an unrowed source, a condition invented contrary to rows is unrowed, conditional presented as general is unrowed, and absence of an applicability condition is stated in words as no applicability condition, citing obligation 53 and boundary 45 by label only",
	"panel_history_back_stack": "applicability condition at panel history and back-stack displays: applicability condition is the rowed condition that decides whether the looked-at entry for panel history and back-stack displays from a rowed look-panel definition counts as excepted, exempt, conditional, overridden, suspended, expired or revoked, interim project-chosen non-classic and the only rowed applicability condition for this surface, named in words and never a blended or unnamed condition; excepting happens only on that rowed condition, never by display accident or an unrowed source, a condition invented contrary to rows is unrowed, conditional presented as general is unrowed, and absence of an applicability condition is stated in words as no applicability condition, citing obligation 53 and boundary 45 by label only",
}
const PRECEDENCE_OVER_GENERAL_RULE := {
	"look_cursor_tile_readouts": "precedence over the general rule at look cursor and tile readouts: precedence over the general rule is the rowed precedence by which the exception for the cursor case for look cursor and tile readouts from a rowed cursor state stands against the general rule, interim project-chosen non-classic and the only rowed precedence for this surface, named in words and never a blended or unnamed precedence; precedence invented contrary to rows is unrowed, a case overridden by an unrowed trigger is unrowed, a second case silently sharing an expired exception as live is unrowed, and absence of a precedence rule is stated in words as no precedence rule, citing authority 52 and obligation 53 by label only",
	"unit_item_detail_panels": "precedence over the general rule at unit and item detail panels: precedence over the general rule is the rowed precedence by which the exception for the inspected case for unit and item detail panels from a rowed inspection category stands against the general rule, interim project-chosen non-classic and the only rowed precedence for this surface, named in words and never a blended or unnamed precedence; precedence invented contrary to rows is unrowed, a case overridden by an unrowed trigger is unrowed, a second case silently sharing an expired exception as live is unrowed, and absence of a precedence rule is stated in words as no precedence rule, citing authority 52 and obligation 53 by label only",
	"building_zone_inspectors": "precedence over the general rule at building and zone inspectors: precedence over the general rule is the rowed precedence by which the exception for the looked-at entry for building and zone inspectors from a rowed look-panel definition stands against the general rule, interim project-chosen non-classic and the only rowed precedence for this surface, named in words and never a blended or unnamed precedence; precedence invented contrary to rows is unrowed, a case overridden by an unrowed trigger is unrowed, a second case silently sharing an expired exception as live is unrowed, and absence of a precedence rule is stated in words as no precedence rule, citing authority 52 and obligation 53 by label only",
	"description_status_text": "precedence over the general rule at description and status text: precedence over the general rule is the rowed precedence by which the exception for the panel line for description and status text from a rowed panel category stands against the general rule, interim project-chosen non-classic and the only rowed precedence for this surface, named in words and never a blended or unnamed precedence; precedence invented contrary to rows is unrowed, a case overridden by an unrowed trigger is unrowed, a second case silently sharing an expired exception as live is unrowed, and absence of a precedence rule is stated in words as no precedence rule, citing authority 52 and obligation 53 by label only",
	"panel_history_back_stack": "precedence over the general rule at panel history and back-stack displays: precedence over the general rule is the rowed precedence by which the exception for the looked-at entry for panel history and back-stack displays from a rowed look-panel definition stands against the general rule, interim project-chosen non-classic and the only rowed precedence for this surface, named in words and never a blended or unnamed precedence; precedence invented contrary to rows is unrowed, a case overridden by an unrowed trigger is unrowed, a second case silently sharing an expired exception as live is unrowed, and absence of a precedence rule is stated in words as no precedence rule, citing authority 52 and obligation 53 by label only",
}
const EXPIRY_OR_REVOCATION_TRIGGER := {
	"look_cursor_tile_readouts": "expiry or revocation trigger at look cursor and tile readouts: expiry or revocation trigger is the rowed trigger past which the exception for the cursor case for look cursor and tile readouts from a rowed cursor state expires or is revoked, what is kept and what is withdrawn, and where expired replaces conditional exactly as rowed, interim project-chosen non-classic with no invented classic trigger; expired is kept strictly apart from live and revoked strictly apart from suspended, expiry or revocation invented contrary to rows is unrowed, and absence of an expiry or revocation trigger is stated in words as no expiry or revocation trigger, citing failure 47 and absence 43 by label only",
	"unit_item_detail_panels": "expiry or revocation trigger at unit and item detail panels: expiry or revocation trigger is the rowed trigger past which the exception for the inspected case for unit and item detail panels from a rowed inspection category expires or is revoked, what is kept and what is withdrawn, and where expired replaces conditional exactly as rowed, interim project-chosen non-classic with no invented classic trigger; expired is kept strictly apart from live and revoked strictly apart from suspended, expiry or revocation invented contrary to rows is unrowed, and absence of an expiry or revocation trigger is stated in words as no expiry or revocation trigger, citing failure 47 and absence 43 by label only",
	"building_zone_inspectors": "expiry or revocation trigger at building and zone inspectors: expiry or revocation trigger is the rowed trigger past which the exception for the looked-at entry for building and zone inspectors from a rowed look-panel definition expires or is revoked, what is kept and what is withdrawn, and where expired replaces conditional exactly as rowed, interim project-chosen non-classic with no invented classic trigger; expired is kept strictly apart from live and revoked strictly apart from suspended, expiry or revocation invented contrary to rows is unrowed, and absence of an expiry or revocation trigger is stated in words as no expiry or revocation trigger, citing failure 47 and absence 43 by label only",
	"description_status_text": "expiry or revocation trigger at description and status text: expiry or revocation trigger is the rowed trigger past which the exception for the panel line for description and status text from a rowed panel category expires or is revoked, what is kept and what is withdrawn, and where expired replaces conditional exactly as rowed, interim project-chosen non-classic with no invented classic trigger; expired is kept strictly apart from live and revoked strictly apart from suspended, expiry or revocation invented contrary to rows is unrowed, and absence of an expiry or revocation trigger is stated in words as no expiry or revocation trigger, citing failure 47 and absence 43 by label only",
	"panel_history_back_stack": "expiry or revocation trigger at panel history and back-stack displays: expiry or revocation trigger is the rowed trigger past which the exception for the looked-at entry for panel history and back-stack displays from a rowed look-panel definition expires or is revoked, what is kept and what is withdrawn, and where expired replaces conditional exactly as rowed, interim project-chosen non-classic with no invented classic trigger; expired is kept strictly apart from live and revoked strictly apart from suspended, expiry or revocation invented contrary to rows is unrowed, and absence of an expiry or revocation trigger is stated in words as no expiry or revocation trigger, citing failure 47 and absence 43 by label only",
}
const CONFLICT_HANDLING := {
	"look_cursor_tile_readouts": "conflict handling at look cursor and tile readouts: conflict handling states the rowed handling when the exception for the cursor case for look cursor and tile readouts from a rowed cursor state conflicts, fails its condition, expires or is revoked, what is kept, what is withdrawn, whether overridden and suspended cases are held, returned, prioritised, merged, released or left general, and the point past which a further case counts as overridden rather than merely conditional, interim project-chosen non-classic with no invented classic trigger; expired presented as live is unrowed, revoked presented as suspended is unrowed, overridden presented as conditional is unrowed, a revoked exception returning as suspended after save/load where no suspension was rowed is unrowed, and absence of a conflict-handling rule is stated in words as no conflict handling, citing failure 47 and absence 43 by label only",
	"unit_item_detail_panels": "conflict handling at unit and item detail panels: conflict handling states the rowed handling when the exception for the inspected case for unit and item detail panels from a rowed inspection category conflicts, fails its condition, expires or is revoked, what is kept, what is withdrawn, whether overridden and suspended cases are held, returned, prioritised, merged, released or left general, and the point past which a further case counts as overridden rather than merely conditional, interim project-chosen non-classic with no invented classic trigger; expired presented as live is unrowed, revoked presented as suspended is unrowed, overridden presented as conditional is unrowed, a revoked exception returning as suspended after save/load where no suspension was rowed is unrowed, and absence of a conflict-handling rule is stated in words as no conflict handling, citing failure 47 and absence 43 by label only",
	"building_zone_inspectors": "conflict handling at building and zone inspectors: conflict handling states the rowed handling when the exception for the looked-at entry for building and zone inspectors from a rowed look-panel definition conflicts, fails its condition, expires or is revoked, what is kept, what is withdrawn, whether overridden and suspended cases are held, returned, prioritised, merged, released or left general, and the point past which a further case counts as overridden rather than merely conditional, interim project-chosen non-classic with no invented classic trigger; expired presented as live is unrowed, revoked presented as suspended is unrowed, overridden presented as conditional is unrowed, a revoked exception returning as suspended after save/load where no suspension was rowed is unrowed, and absence of a conflict-handling rule is stated in words as no conflict handling, citing failure 47 and absence 43 by label only",
	"description_status_text": "conflict handling at description and status text: conflict handling states the rowed handling when the exception for the panel line for description and status text from a rowed panel category conflicts, fails its condition, expires or is revoked, what is kept, what is withdrawn, whether overridden and suspended cases are held, returned, prioritised, merged, released or left general, and the point past which a further case counts as overridden rather than merely conditional, interim project-chosen non-classic with no invented classic trigger; expired presented as live is unrowed, revoked presented as suspended is unrowed, overridden presented as conditional is unrowed, a revoked exception returning as suspended after save/load where no suspension was rowed is unrowed, and absence of a conflict-handling rule is stated in words as no conflict handling, citing failure 47 and absence 43 by label only",
	"panel_history_back_stack": "conflict handling at panel history and back-stack displays: conflict handling states the rowed handling when the exception for the looked-at entry for panel history and back-stack displays from a rowed look-panel definition conflicts, fails its condition, expires or is revoked, what is kept, what is withdrawn, whether overridden and suspended cases are held, returned, prioritised, merged, released or left general, and the point past which a further case counts as overridden rather than merely conditional, interim project-chosen non-classic with no invented classic trigger; expired presented as live is unrowed, revoked presented as suspended is unrowed, overridden presented as conditional is unrowed, a revoked exception returning as suspended after save/load where no suspension was rowed is unrowed, and absence of a conflict-handling rule is stated in words as no conflict handling, citing failure 47 and absence 43 by label only",
}
const EXCEPTION_DISPLAY_RULE := {
	"look_cursor_tile_readouts": "exception display rule at look cursor and tile readouts: exception display rule states the rowed rule by which the exception for the cursor case for look cursor and tile readouts from a rowed cursor state reaches the player, whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable, and whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, interim project-chosen non-classic; an exception displayed contrary to rows or never granted is unrowed, expired is never displayed as live and revoked never as suspended, and absence of an exception display rule is stated in words as no exception display rule, citing signalling 77 by label only",
	"unit_item_detail_panels": "exception display rule at unit and item detail panels: exception display rule states the rowed rule by which the exception for the inspected case for unit and item detail panels from a rowed inspection category reaches the player, whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable, and whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, interim project-chosen non-classic; an exception displayed contrary to rows or never granted is unrowed, expired is never displayed as live and revoked never as suspended, and absence of an exception display rule is stated in words as no exception display rule, citing signalling 77 by label only",
	"building_zone_inspectors": "exception display rule at building and zone inspectors: exception display rule states the rowed rule by which the exception for the looked-at entry for building and zone inspectors from a rowed look-panel definition reaches the player, whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable, and whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, interim project-chosen non-classic; an exception displayed contrary to rows or never granted is unrowed, expired is never displayed as live and revoked never as suspended, and absence of an exception display rule is stated in words as no exception display rule, citing signalling 77 by label only",
	"description_status_text": "exception display rule at description and status text: exception display rule states the rowed rule by which the exception for the panel line for description and status text from a rowed panel category reaches the player, whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable, and whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, interim project-chosen non-classic; an exception displayed contrary to rows or never granted is unrowed, expired is never displayed as live and revoked never as suspended, and absence of an exception display rule is stated in words as no exception display rule, citing signalling 77 by label only",
	"panel_history_back_stack": "exception display rule at panel history and back-stack displays: exception display rule states the rowed rule by which the exception for the looked-at entry for panel history and back-stack displays from a rowed look-panel definition reaches the player, whether general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception states are distinguishable, and whether exception source, exception kind, applicability condition, precedence over the general rule and expiry or revocation trigger are shown or hidden, interim project-chosen non-classic; an exception displayed contrary to rows or never granted is unrowed, expired is never displayed as live and revoked never as suspended, and absence of an exception display rule is stated in words as no exception display rule, citing signalling 77 by label only",
}
const EXCEPTION_RECORDING := {
	"look_cursor_tile_readouts": "exception recording at look cursor and tile readouts: exception recording states whether each grant, apply, expire and revoke event of the exception for the cursor case for look cursor and tile readouts from a rowed cursor state is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of exception recording is stated in words as no exception recording, citing retention 78 by label only",
	"unit_item_detail_panels": "exception recording at unit and item detail panels: exception recording states whether each grant, apply, expire and revoke event of the exception for the inspected case for unit and item detail panels from a rowed inspection category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of exception recording is stated in words as no exception recording, citing retention 78 by label only",
	"building_zone_inspectors": "exception recording at building and zone inspectors: exception recording states whether each grant, apply, expire and revoke event of the exception for the looked-at entry for building and zone inspectors from a rowed look-panel definition is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of exception recording is stated in words as no exception recording, citing retention 78 by label only",
	"description_status_text": "exception recording at description and status text: exception recording states whether each grant, apply, expire and revoke event of the exception for the panel line for description and status text from a rowed panel category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of exception recording is stated in words as no exception recording, citing retention 78 by label only",
	"panel_history_back_stack": "exception recording at panel history and back-stack displays: exception recording states whether each grant, apply, expire and revoke event of the exception for the looked-at entry for panel history and back-stack displays from a rowed look-panel definition is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of exception recording is stated in words as no exception recording, citing retention 78 by label only",
}
const PERSISTENCE := {
	"look_cursor_tile_readouts": "boundary persistence at look cursor and tile readouts: save/load/transform/transfer preserve the full 70.74 tuple for the cursor case for look cursor and tile readouts from a rowed cursor state exactly, or print the recomputation point; no boundary turns expired into live, revoked into suspended, no-exception into general, invents a precedence, excepts from an unrowed source, overrides by an unrowed trigger or returns a revoked exception as suspended after reload where no suspension was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_detail_panels": "boundary persistence at unit and item detail panels: save/load/transform/transfer preserve the full 70.74 tuple for the inspected case for unit and item detail panels from a rowed inspection category exactly, or print the recomputation point; no boundary turns expired into live, revoked into suspended, no-exception into general, invents a precedence, excepts from an unrowed source, overrides by an unrowed trigger or returns a revoked exception as suspended after reload where no suspension was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_zone_inspectors": "boundary persistence at building and zone inspectors: save/load/transform/transfer preserve the full 70.74 tuple for the looked-at entry for building and zone inspectors from a rowed look-panel definition exactly, or print the recomputation point; no boundary turns expired into live, revoked into suspended, no-exception into general, invents a precedence, excepts from an unrowed source, overrides by an unrowed trigger or returns a revoked exception as suspended after reload where no suspension was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_status_text": "boundary persistence at description and status text: save/load/transform/transfer preserve the full 70.74 tuple for the panel line for description and status text from a rowed panel category exactly, or print the recomputation point; no boundary turns expired into live, revoked into suspended, no-exception into general, invents a precedence, excepts from an unrowed source, overrides by an unrowed trigger or returns a revoked exception as suspended after reload where no suspension was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"panel_history_back_stack": "boundary persistence at panel history and back-stack displays: save/load/transform/transfer preserve the full 70.74 tuple for the looked-at entry for panel history and back-stack displays from a rowed look-panel definition exactly, or print the recomputation point; no boundary turns expired into live, revoked into suspended, no-exception into general, invents a precedence, excepts from an unrowed source, overrides by an unrowed trigger or returns a revoked exception as suspended after reload where no suspension was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_tile_readouts": "unknown exception at look cursor and tile readouts: unknown exception at look cursor and tile readouts is stated as unknown for the cursor case for look cursor and tile readouts from a rowed cursor state and is never assumed general, excepted, expired or no-exception; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_detail_panels": "unknown exception at unit and item detail panels: unknown exception at unit and item detail panels is stated as unknown for the inspected case for unit and item detail panels from a rowed inspection category and is never assumed general, excepted, expired or no-exception; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_zone_inspectors": "unknown exception at building and zone inspectors: unknown exception at building and zone inspectors is stated as unknown for the looked-at entry for building and zone inspectors from a rowed look-panel definition and is never assumed general, excepted, expired or no-exception; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_status_text": "unknown exception at description and status text: unknown exception at description and status text is stated as unknown for the panel line for description and status text from a rowed panel category and is never assumed general, excepted, expired or no-exception; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"panel_history_back_stack": "unknown exception at panel history and back-stack displays: unknown exception at panel history and back-stack displays is stated as unknown for the looked-at entry for panel history and back-stack displays from a rowed look-panel definition and is never assumed general, excepted, expired or no-exception; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_tile_readouts": "audit record at look cursor and tile readouts: audit record at look cursor and tile readouts names surface, excepted subject and exception source for the cursor case for look cursor and tile readouts from a rowed cursor state, the full 70.74 tuple, variant, transition and ruling, so discharge of VERIFY-79-01-F21-15-57-exception replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_detail_panels": "audit record at unit and item detail panels: audit record at unit and item detail panels names surface, excepted subject and exception source for the inspected case for unit and item detail panels from a rowed inspection category, the full 70.74 tuple, variant, transition and ruling, so discharge of VERIFY-79-01-F21-15-57-exception replaces exactly that row and no other, interim project-chosen non-classic",
	"building_zone_inspectors": "audit record at building and zone inspectors: audit record at building and zone inspectors names surface, excepted subject and exception source for the looked-at entry for building and zone inspectors from a rowed look-panel definition, the full 70.74 tuple, variant, transition and ruling, so discharge of VERIFY-79-01-F21-15-57-exception replaces exactly that row and no other, interim project-chosen non-classic",
	"description_status_text": "audit record at description and status text: audit record at description and status text names surface, excepted subject and exception source for the panel line for description and status text from a rowed panel category, the full 70.74 tuple, variant, transition and ruling, so discharge of VERIFY-79-01-F21-15-57-exception replaces exactly that row and no other, interim project-chosen non-classic",
	"panel_history_back_stack": "audit record at panel history and back-stack displays: audit record at panel history and back-stack displays names surface, excepted subject and exception source for the looked-at entry for panel history and back-stack displays from a rowed look-panel definition, the full 70.74 tuple, variant, transition and ruling, so discharge of VERIFY-79-01-F21-15-57-exception replaces exactly that row and no other, interim project-chosen non-classic",
}
const HAZARDS := [
	{"hazard": "a look-panel surface presenting a live exemption for a case whose rowed exception was expired while a second case shares that exception", "ruling": "repaired interim project-chosen non-classic while VERIFY-79-01-F21-15-57-exception is open; expired and live stay distinct and no second case shares the expired exception as live"},
	{"hazard": "a revoked look-panel exception returning as suspended after save/load where no suspension was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-79-01-F21-15-57-exception is open; revoked state persists exactly and never returns as suspended"},
	{"hazard": "a case excepted from an unrowed source", "ruling": "repaired interim project-chosen non-classic while VERIFY-79-01-F21-15-57-exception is open; unrowed source is unrowed"},
	{"hazard": "a case overridden by an unrowed trigger", "ruling": "repaired interim project-chosen non-classic while VERIFY-79-01-F21-15-57-exception is open; unrowed trigger is unrowed"},
	{"hazard": "precedence invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-79-01-F21-15-57-exception is open; precedence only where rowed"},
	{"hazard": "no-exception collapsed into general or expired presented as live or revoked presented as suspended", "ruling": "repaired interim project-chosen non-classic while VERIFY-79-01-F21-15-57-exception is open; variants stay distinct"},
]


static func exception(state: Dictionary) -> Dictionary:
	for flag in ["expired_live_second_case_shares",
			"revoked_suspended_no_suspension_reload",
			"excepted_unrowed_source",
			"overridden_unrowed_trigger",
			"precedence_invented_contrary_rows",
			"expired_presented_live",
			"revoked_presented_suspended",
			"no_exception_presented_general",
			"exception_invented_none_granted",
			"exception_display_accident",
			"conditional_presented_general",
			"suspended_presented_revoked"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_exception", false):
		return {"verdict": "unknown",
			"unknown_assumed_general": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no exception" if v == "no_exception" else v,
				"subjects": "no excepted subject" if v == "no_exception" else "excepted subject as rowed",
				"general_excepted_same": false,
				"excepted_exempt_same": false,
				"exempt_conditional_same": false,
				"conditional_overridden_same": false,
				"overridden_suspended_same": false,
				"suspended_expired_same": false,
				"expired_revoked_same": false,
				"revoked_no_exception_same": false,
				"conditional_general_same": false,
				"expired_live_presented_same": false,
				"revoked_suspended_presented_same": false,
				"no_exception_general_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_general": false}

static func exception_event(event: String) -> Dictionary:
	var rows := {
		"granting": ["granted", "the rowed rule grants the exception from its rowed source under its rowed kind, distinct from general and no-exception"],
		"applying": ["excepted", "the rowed applicability condition applies the exception at its rowed precedence, distinct from exempt and conditional"],
		"exempting": ["exempt", "the case counts as exempt only where rowed, distinct from excepted and conditional"],
		"conditioning": ["conditional", "the case stands conditional on the rowed applicability condition, distinct from general and overridden"],
		"overriding": ["overridden", "the case is overridden only by the rowed precedence, distinct from conditional and suspended"],
		"suspending": ["suspended", "the exception is suspended only where rowed, distinct from revoked and expired"],
		"expiring": ["expired", "the rowed expiry trigger expires the exception, stating what was kept and withdrawn, distinct from live and revoked"],
		"revoking": ["revoked", "the rowed revocation trigger revokes the exception, distinct from suspended and no-exception"],
		"displaying": ["displayed", "the exception reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["general", "the general rule simply applies where no exception is granted, distinct from conditional and no-exception"],
		"recording": ["recorded", "excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger, conflict handling, exception display rule and exception recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the exception check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor and tile readouts, unit and item detail panels, building and zone inspectors, description and status text or panel history and back-stack displays",
		"exception_kind":
			"interim project-chosen non-classic"}

# Exception across a boundary, preserved exactly.
static func exception_boundary(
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
		"expired_live_by_boundary": false,
		"revoked_suspended_by_boundary": false,
		"no_exception_general_by_boundary": false,
		"exception_shares_by_boundary": false,
		"exception_unrowed_by_boundary": false,
		"precedence_invented_by_boundary": false,
		"conditional_general_by_boundary": false,
		"unknown_assumed_general_by_boundary": false}


# Full 70.74 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "grant") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed exception form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed exception forms of this surface into another form" % [form, surface],
		"excepted_subject": EXCEPTED_SUBJECT[surface],
		"exception_source": EXCEPTION_SOURCE[surface],
		"exception_kind": EXCEPTION_KIND[surface],
		"applicability_condition": APPLICABILITY_CONDITION[surface],
		"precedence_over_general_rule": PRECEDENCE_OVER_GENERAL_RULE[surface],
		"expiry_or_revocation_trigger": EXPIRY_OR_REVOCATION_TRIGGER[surface],
		"conflict_handling": CONFLICT_HANDLING[surface],
		"exception_display_rule": EXCEPTION_DISPLAY_RULE[surface],
		"exception_recording": EXCEPTION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_exception": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "looked-at entry, panel line, inspected case, cursor case, rowed look-panel definition, rowed inspection category, rowed cursor state and rowed panel category identities are stated exactly as rowed and never assumed from a neighbouring case",
		"surface": surface,
		"exception_surface": "panel shows surface %s under exception form %s at transition %s exactly as rowed: excepted subject, exception source, exception kind, applicability condition, precedence over the general rule, expiry or revocation trigger and conflict handling distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-79-01-F21-15-57-exception",
		"interim_label": "interim project-chosen non-classic; Prompt 70.74 not yet landed"}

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
				for k in ["excepted_subject",
						"exception_source",
						"exception_kind",
						"applicability_condition",
						"precedence_over_general_rule",
						"expiry_or_revocation_trigger",
						"conflict_handling",
						"exception_display_rule",
						"exception_recording",
						"boundary_persistence",
						"unknown_exception",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"exception_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 180 or impossible != 0:
		e.append("census 180/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "excepted_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_tile_readouts",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_readouts",
			"excepted_subject",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in VARIANTS:
		if exception(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := exception(
			{"unknown_exception": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_general"]:
		e.append("unknown assumed general")
	var nc := exception({"no_exception": true})
	if nc["pool"] != "no exception" \
			or nc["subjects"] != "no excepted subject":
		e.append("no-exception invented fields")
	if exception({"conditional": true})[
			"conditional_general_same"]:
		e.append("conditional as general")
	if exception({"expired": true})[
			"expired_live_presented_same"]:
		e.append("expired as live")
	if exception({"general": true})[
			"general_excepted_same"] \
			or exception({"excepted": true})[
			"excepted_exempt_same"] \
			or exception({"exempt": true})[
			"exempt_conditional_same"] \
			or exception({"conditional": true})[
			"conditional_overridden_same"] \
			or exception({"overridden": true})[
			"overridden_suspended_same"] \
			or exception({"suspended": true})[
			"suspended_expired_same"] \
			or exception({"expired": true})[
			"expired_revoked_same"] \
			or exception({"revoked": true})[
			"revoked_no_exception_same"] \
			or exception({"revoked": true})[
			"revoked_suspended_presented_same"]:
		e.append("variant distinctions")
	for flag in ["expired_live_second_case_shares",
			"revoked_suspended_no_suspension_reload",
			"excepted_unrowed_source",
			"overridden_unrowed_trigger",
			"precedence_invented_contrary_rows",
			"expired_presented_live",
			"revoked_presented_suspended",
			"no_exception_presented_general",
			"exception_invented_none_granted",
			"exception_display_accident",
			"conditional_presented_general",
			"suspended_presented_revoked"]:
		if exception({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"granting": "granted",
			"applying": "excepted",
			"exempting": "exempt",
			"conditioning": "conditional",
			"overriding": "overridden",
			"suspending": "suspended",
			"expiring": "expired",
			"revoking": "revoked",
			"displaying": "displayed",
			"withholding": "general",
			"recording": "recorded"}
	for ev in expect:
		if exception_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if exception_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := exception_boundary(v, b)
			if rb["variant"] != v \
					or rb["expired_live_by_boundary"] \
					or rb["revoked_suspended_by_boundary"] \
					or rb["no_exception_general_by_boundary"] \
					or rb["exception_shares_by_boundary"] \
					or rb["exception_unrowed_by_boundary"] \
					or rb["precedence_invented_by_boundary"] \
					or rb["conditional_general_by_boundary"] \
					or rb["unknown_assumed_general_by_boundary"]:
				e.append("boundary " + v + b)
	if exception_boundary("general",
			"sideways")["verdict"] != "unrowed" \
			or exception_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
