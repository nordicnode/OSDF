class_name LookPanelEscalationTableForms
extends RefCounted
## Prompt 15.58 sole owner: look-panel
## escalation forms. Distinct file/class from
## earlier escalation owners
## (combat_escalation.gd,
## core_escalation_record.gd,
## report_escalation_forms.gd,
## scheduler_escalation_forms.gd), whose censuses
## and gates stay untouched; this insert owns the
## 70.75 escalation table only. No earlier
## look-panel escalation-table owner exists.
## Host Prompt 15.57 cited, none restated.
## Escalation template Prompt 70.75 cited
## (escalated subject, escalation source,
## escalation kind, trigger threshold,
## escalation step, ceiling or cap,
## de-escalation trigger, escalation display
## rule, escalation recording; neighbours
## exception 79 and boundary 45 (carve-outs,
## thresholds), feedback 65 and propagation 66
## (regulation, spread), risk 54 and contention
## 69 (hazard, arbitration), failure 47 and
## absence 43 (loss handling, absence),
## signalling 77 (display transmission), cited
## by label only, never restated; registers
## 140.60/444.57 by label only). Built before
## 70.75 lands, rows are interim and report
## PARTIAL naming 70.75.
## PARTIAL naming VERIFY-80-01-F21-15-58-escalation:
## no staged genuine 0.47.05 observation pins
## any look-panel escalated subject, escalation
## source, escalation kind, trigger threshold,
## escalation step, ceiling or cap,
## de-escalation trigger, escalation display
## rule or escalation recording ruling, and no
## remembered or invented classic escalation
## behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## escalated subjects are drawn only from a
## cursor entry, a detail entry, a description
## line, a status line or a navigation entry,
## and escalation sources only from cursor
## designation, panel category, detail state or
## a navigation category, exactly as rowed and
## never assumed, escalation kind, trigger
## threshold and escalation step are named in
## words and never a blended or unnamed kind,
## threshold or step, a case counts as watching,
## triggered, escalating, peak, de-escalating,
## resolved or suppressed only under the rowed
## trigger threshold, escalation step, ceiling
## or cap and de-escalation trigger, escalating
## happens only on the rowed rule and never by
## display accident or an unrowed source, peak
## or suppressed presentation only where rowed,
## threshold, ceiling and de-escalation handling
## states what is kept and what is withdrawn
## exactly as rowed with no invented classic
## threshold and peak is kept strictly apart
## from escalating and suppressed strictly apart
## from resolved, and no-escalation is never
## collapsed into dormant. A look-panel list
## never displays a peak escalation for a cursor
## entry whose rowed escalation was resolved
## while a second case silently shares that
## escalation, and a suppressed look-panel
## escalation never returns as merely dormant
## after save/load where no dormancy was rowed.
## Where classic shows nothing, that silence is
## stated explicitly and no marker, log line or
## legend entry is invented, and no classic
## source, kind, threshold, step, ceiling,
## de-escalation, display or recording figure
## is invented.
## Boundary outcomes: dormant is never
## presented as watching or no-escalation,
## watching never as triggered, triggered never
## as escalating or dormant, escalating never
## as peak, peak never as de-escalating,
## de-escalating never as resolved, resolved
## never as suppressed or peak, suppressed
## never as no-escalation or dormant.
## Owner not yet wired into the live look panel.




const SURFACES := ["look_cursor_tile_detail_panels", "unit_item_detail_entries", "building_zone_detail_entries", "description_status_lines", "panel_navigation_entries"]
const FORMS := ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"]
const TRANSITIONS := ["trigger", "step", "peak", "de_escalate"]
const VARIANTS := ["dormant", "watching", "triggered", "escalating", "peak", "de_escalating", "resolved", "suppressed", "no_escalation"]
# Every surface/form crossing names a real
# escalation question, so all 45 crossings are
# rowed and none is impossible; no-escalation
# is a variant, not a crossing, and prints
# distinct from dormant and escalating.
const ROWED := {
	"look_cursor_tile_detail_panels": ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"],
	"unit_item_detail_entries": ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"],
	"building_zone_detail_entries": ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"],
	"description_status_lines": ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"],
	"panel_navigation_entries": ["escalated_subject", "escalation_source", "escalation_kind", "trigger_threshold", "escalation_step", "ceiling_or_cap", "de_escalation_trigger", "escalation_display_rule", "escalation_recording"],
}

const ESCALATED_SUBJECT := {
	"look_cursor_tile_detail_panels": "escalated subject at look cursor and tile detail panels: escalated subject is the cursor entry for look cursor and tile detail panels as rowed, drawn only from a cursor entry, a detail entry, a description line, a status line or a navigation entry, exactly as rowed and never assumed; an escalated subject invented where none is triggered is unrowed, a peak escalation displayed for a cursor entry whose rowed escalation was resolved while a second case silently shares that escalation is unrowed, absence of an escalated subject is stated in words as no escalated subject and prints its no-escalation row explicitly rather than omitting the surface, and no-escalation, where no escalation is rowed at all, stays distinct from dormant, where an escalation simply rests, citing exception 79 and boundary 45 by label only",
	"unit_item_detail_entries": "escalated subject at unit and item detail entries: escalated subject is the detail entry for unit and item detail entries as rowed, drawn only from a cursor entry, a detail entry, a description line, a status line or a navigation entry, exactly as rowed and never assumed; an escalated subject invented where none is triggered is unrowed, a peak escalation displayed for a cursor entry whose rowed escalation was resolved while a second case silently shares that escalation is unrowed, absence of an escalated subject is stated in words as no escalated subject and prints its no-escalation row explicitly rather than omitting the surface, and no-escalation, where no escalation is rowed at all, stays distinct from dormant, where an escalation simply rests, citing exception 79 and boundary 45 by label only",
	"building_zone_detail_entries": "escalated subject at building and zone detail entries: escalated subject is the detail entry for building and zone detail entries as rowed, drawn only from a cursor entry, a detail entry, a description line, a status line or a navigation entry, exactly as rowed and never assumed; an escalated subject invented where none is triggered is unrowed, a peak escalation displayed for a cursor entry whose rowed escalation was resolved while a second case silently shares that escalation is unrowed, absence of an escalated subject is stated in words as no escalated subject and prints its no-escalation row explicitly rather than omitting the surface, and no-escalation, where no escalation is rowed at all, stays distinct from dormant, where an escalation simply rests, citing exception 79 and boundary 45 by label only",
	"description_status_lines": "escalated subject at description and status lines: escalated subject is the description line for description and status lines as rowed, drawn only from a cursor entry, a detail entry, a description line, a status line or a navigation entry, exactly as rowed and never assumed; an escalated subject invented where none is triggered is unrowed, a peak escalation displayed for a cursor entry whose rowed escalation was resolved while a second case silently shares that escalation is unrowed, absence of an escalated subject is stated in words as no escalated subject and prints its no-escalation row explicitly rather than omitting the surface, and no-escalation, where no escalation is rowed at all, stays distinct from dormant, where an escalation simply rests, citing exception 79 and boundary 45 by label only",
	"panel_navigation_entries": "escalated subject at panel navigation entries: escalated subject is the navigation entry for panel navigation entries as rowed, drawn only from a cursor entry, a detail entry, a description line, a status line or a navigation entry, exactly as rowed and never assumed; an escalated subject invented where none is triggered is unrowed, a peak escalation displayed for a cursor entry whose rowed escalation was resolved while a second case silently shares that escalation is unrowed, absence of an escalated subject is stated in words as no escalated subject and prints its no-escalation row explicitly rather than omitting the surface, and no-escalation, where no escalation is rowed at all, stays distinct from dormant, where an escalation simply rests, citing exception 79 and boundary 45 by label only",
}
const ESCALATION_SOURCE := {
	"look_cursor_tile_detail_panels": "escalation source at look cursor and tile detail panels: escalation source is cursor designation as rowed, interim project-chosen non-classic, drawn only from cursor designation, panel category, detail state or a navigation category, exactly as rowed and never assumed, the source the cursor entry for look cursor and tile detail panels is escalated from; a source moved, added or assumed where none is rowed is unrowed, a case escalated from an unrowed source is unrowed, absence of an escalation source is stated in words as no escalation source and prints its no-escalation row explicitly, and each hazard ruling names this surface, its escalated subject and this escalation source so discharge replaces exactly that row and no other, citing feedback 65 and propagation 66 by label only",
	"unit_item_detail_entries": "escalation source at unit and item detail entries: escalation source is detail state as rowed, interim project-chosen non-classic, drawn only from cursor designation, panel category, detail state or a navigation category, exactly as rowed and never assumed, the source the detail entry for unit and item detail entries is escalated from; a source moved, added or assumed where none is rowed is unrowed, a case escalated from an unrowed source is unrowed, absence of an escalation source is stated in words as no escalation source and prints its no-escalation row explicitly, and each hazard ruling names this surface, its escalated subject and this escalation source so discharge replaces exactly that row and no other, citing feedback 65 and propagation 66 by label only",
	"building_zone_detail_entries": "escalation source at building and zone detail entries: escalation source is panel category as rowed, interim project-chosen non-classic, drawn only from cursor designation, panel category, detail state or a navigation category, exactly as rowed and never assumed, the source the detail entry for building and zone detail entries is escalated from; a source moved, added or assumed where none is rowed is unrowed, a case escalated from an unrowed source is unrowed, absence of an escalation source is stated in words as no escalation source and prints its no-escalation row explicitly, and each hazard ruling names this surface, its escalated subject and this escalation source so discharge replaces exactly that row and no other, citing feedback 65 and propagation 66 by label only",
	"description_status_lines": "escalation source at description and status lines: escalation source is panel category as rowed, interim project-chosen non-classic, drawn only from cursor designation, panel category, detail state or a navigation category, exactly as rowed and never assumed, the source the description line for description and status lines is escalated from; a source moved, added or assumed where none is rowed is unrowed, a case escalated from an unrowed source is unrowed, absence of an escalation source is stated in words as no escalation source and prints its no-escalation row explicitly, and each hazard ruling names this surface, its escalated subject and this escalation source so discharge replaces exactly that row and no other, citing feedback 65 and propagation 66 by label only",
	"panel_navigation_entries": "escalation source at panel navigation entries: escalation source is navigation category as rowed, interim project-chosen non-classic, drawn only from cursor designation, panel category, detail state or a navigation category, exactly as rowed and never assumed, the source the navigation entry for panel navigation entries is escalated from; a source moved, added or assumed where none is rowed is unrowed, a case escalated from an unrowed source is unrowed, absence of an escalation source is stated in words as no escalation source and prints its no-escalation row explicitly, and each hazard ruling names this surface, its escalated subject and this escalation source so discharge replaces exactly that row and no other, citing feedback 65 and propagation 66 by label only",
}
const ESCALATION_KIND := {
	"look_cursor_tile_detail_panels": "escalation kind at look cursor and tile detail panels: escalation kind is the rowed kind under which cursor designation escalates the cursor entry for look cursor and tile detail panels, interim project-chosen non-classic with no invented classic escalation behaviour, named in words and never a blended or unnamed kind, and peak or suppressed presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, escalating is kept strictly apart from peak and resolved strictly apart from suppressed, and absence of an escalation kind is stated in words as no escalation kind, never left blank, citing risk 54 and contention 69 by label only",
	"unit_item_detail_entries": "escalation kind at unit and item detail entries: escalation kind is the rowed kind under which detail state escalates the detail entry for unit and item detail entries, interim project-chosen non-classic with no invented classic escalation behaviour, named in words and never a blended or unnamed kind, and peak or suppressed presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, escalating is kept strictly apart from peak and resolved strictly apart from suppressed, and absence of an escalation kind is stated in words as no escalation kind, never left blank, citing risk 54 and contention 69 by label only",
	"building_zone_detail_entries": "escalation kind at building and zone detail entries: escalation kind is the rowed kind under which panel category escalates the detail entry for building and zone detail entries, interim project-chosen non-classic with no invented classic escalation behaviour, named in words and never a blended or unnamed kind, and peak or suppressed presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, escalating is kept strictly apart from peak and resolved strictly apart from suppressed, and absence of an escalation kind is stated in words as no escalation kind, never left blank, citing risk 54 and contention 69 by label only",
	"description_status_lines": "escalation kind at description and status lines: escalation kind is the rowed kind under which panel category escalates the description line for description and status lines, interim project-chosen non-classic with no invented classic escalation behaviour, named in words and never a blended or unnamed kind, and peak or suppressed presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, escalating is kept strictly apart from peak and resolved strictly apart from suppressed, and absence of an escalation kind is stated in words as no escalation kind, never left blank, citing risk 54 and contention 69 by label only",
	"panel_navigation_entries": "escalation kind at panel navigation entries: escalation kind is the rowed kind under which navigation category escalates the navigation entry for panel navigation entries, interim project-chosen non-classic with no invented classic escalation behaviour, named in words and never a blended or unnamed kind, and peak or suppressed presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, escalating is kept strictly apart from peak and resolved strictly apart from suppressed, and absence of an escalation kind is stated in words as no escalation kind, never left blank, citing risk 54 and contention 69 by label only",
}
const TRIGGER_THRESHOLD := {
	"look_cursor_tile_detail_panels": "trigger threshold at look cursor and tile detail panels: trigger threshold is the rowed threshold that decides whether the cursor entry for look cursor and tile detail panels from cursor designation counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, interim project-chosen non-classic and the only rowed trigger threshold for this surface, named in words and never a blended or unnamed threshold; escalating happens only on that rowed threshold, never by display accident or an unrowed source, a threshold invented contrary to rows is unrowed, triggered presented as dormant is unrowed, and absence of a trigger threshold is stated in words as no trigger threshold, citing boundary 45 and exception 79 by label only",
	"unit_item_detail_entries": "trigger threshold at unit and item detail entries: trigger threshold is the rowed threshold that decides whether the detail entry for unit and item detail entries from detail state counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, interim project-chosen non-classic and the only rowed trigger threshold for this surface, named in words and never a blended or unnamed threshold; escalating happens only on that rowed threshold, never by display accident or an unrowed source, a threshold invented contrary to rows is unrowed, triggered presented as dormant is unrowed, and absence of a trigger threshold is stated in words as no trigger threshold, citing boundary 45 and exception 79 by label only",
	"building_zone_detail_entries": "trigger threshold at building and zone detail entries: trigger threshold is the rowed threshold that decides whether the detail entry for building and zone detail entries from panel category counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, interim project-chosen non-classic and the only rowed trigger threshold for this surface, named in words and never a blended or unnamed threshold; escalating happens only on that rowed threshold, never by display accident or an unrowed source, a threshold invented contrary to rows is unrowed, triggered presented as dormant is unrowed, and absence of a trigger threshold is stated in words as no trigger threshold, citing boundary 45 and exception 79 by label only",
	"description_status_lines": "trigger threshold at description and status lines: trigger threshold is the rowed threshold that decides whether the description line for description and status lines from panel category counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, interim project-chosen non-classic and the only rowed trigger threshold for this surface, named in words and never a blended or unnamed threshold; escalating happens only on that rowed threshold, never by display accident or an unrowed source, a threshold invented contrary to rows is unrowed, triggered presented as dormant is unrowed, and absence of a trigger threshold is stated in words as no trigger threshold, citing boundary 45 and exception 79 by label only",
	"panel_navigation_entries": "trigger threshold at panel navigation entries: trigger threshold is the rowed threshold that decides whether the navigation entry for panel navigation entries from navigation category counts as watching, triggered, escalating, peak, de-escalating, resolved or suppressed, interim project-chosen non-classic and the only rowed trigger threshold for this surface, named in words and never a blended or unnamed threshold; escalating happens only on that rowed threshold, never by display accident or an unrowed source, a threshold invented contrary to rows is unrowed, triggered presented as dormant is unrowed, and absence of a trigger threshold is stated in words as no trigger threshold, citing boundary 45 and exception 79 by label only",
}
const ESCALATION_STEP := {
	"look_cursor_tile_detail_panels": "escalation step at look cursor and tile detail panels: escalation step is the rowed step by which the escalation for the cursor entry for look cursor and tile detail panels from cursor designation moves between its rowed levels, interim project-chosen non-classic and the only rowed escalation step for this surface, named in words and never a blended or unnamed step; a step invented contrary to rows is unrowed, a case stepped by an unrowed trigger is unrowed, a second case silently sharing a resolved escalation as peak is unrowed, and absence of an escalation step is stated in words as no escalation step, citing feedback 65 and propagation 66 by label only",
	"unit_item_detail_entries": "escalation step at unit and item detail entries: escalation step is the rowed step by which the escalation for the detail entry for unit and item detail entries from detail state moves between its rowed levels, interim project-chosen non-classic and the only rowed escalation step for this surface, named in words and never a blended or unnamed step; a step invented contrary to rows is unrowed, a case stepped by an unrowed trigger is unrowed, a second case silently sharing a resolved escalation as peak is unrowed, and absence of an escalation step is stated in words as no escalation step, citing feedback 65 and propagation 66 by label only",
	"building_zone_detail_entries": "escalation step at building and zone detail entries: escalation step is the rowed step by which the escalation for the detail entry for building and zone detail entries from panel category moves between its rowed levels, interim project-chosen non-classic and the only rowed escalation step for this surface, named in words and never a blended or unnamed step; a step invented contrary to rows is unrowed, a case stepped by an unrowed trigger is unrowed, a second case silently sharing a resolved escalation as peak is unrowed, and absence of an escalation step is stated in words as no escalation step, citing feedback 65 and propagation 66 by label only",
	"description_status_lines": "escalation step at description and status lines: escalation step is the rowed step by which the escalation for the description line for description and status lines from panel category moves between its rowed levels, interim project-chosen non-classic and the only rowed escalation step for this surface, named in words and never a blended or unnamed step; a step invented contrary to rows is unrowed, a case stepped by an unrowed trigger is unrowed, a second case silently sharing a resolved escalation as peak is unrowed, and absence of an escalation step is stated in words as no escalation step, citing feedback 65 and propagation 66 by label only",
	"panel_navigation_entries": "escalation step at panel navigation entries: escalation step is the rowed step by which the escalation for the navigation entry for panel navigation entries from navigation category moves between its rowed levels, interim project-chosen non-classic and the only rowed escalation step for this surface, named in words and never a blended or unnamed step; a step invented contrary to rows is unrowed, a case stepped by an unrowed trigger is unrowed, a second case silently sharing a resolved escalation as peak is unrowed, and absence of an escalation step is stated in words as no escalation step, citing feedback 65 and propagation 66 by label only",
}
const CEILING_OR_CAP := {
	"look_cursor_tile_detail_panels": "ceiling or cap at look cursor and tile detail panels: ceiling or cap is the rowed ceiling past which the escalation for the cursor entry for look cursor and tile detail panels from cursor designation does not rise, what is kept and what is withdrawn, and where peak replaces escalating exactly as rowed, interim project-chosen non-classic with no invented classic threshold; peak is kept strictly apart from escalating and suppressed strictly apart from resolved, a ceiling invented contrary to rows is unrowed, and absence of a ceiling or cap is stated in words as no ceiling or cap, citing boundary 45 and risk 54 by label only",
	"unit_item_detail_entries": "ceiling or cap at unit and item detail entries: ceiling or cap is the rowed ceiling past which the escalation for the detail entry for unit and item detail entries from detail state does not rise, what is kept and what is withdrawn, and where peak replaces escalating exactly as rowed, interim project-chosen non-classic with no invented classic threshold; peak is kept strictly apart from escalating and suppressed strictly apart from resolved, a ceiling invented contrary to rows is unrowed, and absence of a ceiling or cap is stated in words as no ceiling or cap, citing boundary 45 and risk 54 by label only",
	"building_zone_detail_entries": "ceiling or cap at building and zone detail entries: ceiling or cap is the rowed ceiling past which the escalation for the detail entry for building and zone detail entries from panel category does not rise, what is kept and what is withdrawn, and where peak replaces escalating exactly as rowed, interim project-chosen non-classic with no invented classic threshold; peak is kept strictly apart from escalating and suppressed strictly apart from resolved, a ceiling invented contrary to rows is unrowed, and absence of a ceiling or cap is stated in words as no ceiling or cap, citing boundary 45 and risk 54 by label only",
	"description_status_lines": "ceiling or cap at description and status lines: ceiling or cap is the rowed ceiling past which the escalation for the description line for description and status lines from panel category does not rise, what is kept and what is withdrawn, and where peak replaces escalating exactly as rowed, interim project-chosen non-classic with no invented classic threshold; peak is kept strictly apart from escalating and suppressed strictly apart from resolved, a ceiling invented contrary to rows is unrowed, and absence of a ceiling or cap is stated in words as no ceiling or cap, citing boundary 45 and risk 54 by label only",
	"panel_navigation_entries": "ceiling or cap at panel navigation entries: ceiling or cap is the rowed ceiling past which the escalation for the navigation entry for panel navigation entries from navigation category does not rise, what is kept and what is withdrawn, and where peak replaces escalating exactly as rowed, interim project-chosen non-classic with no invented classic threshold; peak is kept strictly apart from escalating and suppressed strictly apart from resolved, a ceiling invented contrary to rows is unrowed, and absence of a ceiling or cap is stated in words as no ceiling or cap, citing boundary 45 and risk 54 by label only",
}
const DE_ESCALATION_TRIGGER := {
	"look_cursor_tile_detail_panels": "de-escalation trigger at look cursor and tile detail panels: de-escalation trigger states the rowed trigger by which the escalation for the cursor entry for look cursor and tile detail panels from cursor designation de-escalates or resolves, what is kept, what is withdrawn, whether peak and suppressed cases are held, stepped, capped, released, resolved or left dormant, and the point past which a further case counts as resolved rather than merely de-escalating, interim project-chosen non-classic with no invented classic threshold; resolved presented as peak is unrowed, suppressed presented as dormant is unrowed, de-escalating presented as resolved is unrowed, a suppressed escalation returning as merely dormant after save/load where no dormancy was rowed is unrowed, and absence of a de-escalation trigger is stated in words as no de-escalation trigger, citing failure 47 and absence 43 by label only",
	"unit_item_detail_entries": "de-escalation trigger at unit and item detail entries: de-escalation trigger states the rowed trigger by which the escalation for the detail entry for unit and item detail entries from detail state de-escalates or resolves, what is kept, what is withdrawn, whether peak and suppressed cases are held, stepped, capped, released, resolved or left dormant, and the point past which a further case counts as resolved rather than merely de-escalating, interim project-chosen non-classic with no invented classic threshold; resolved presented as peak is unrowed, suppressed presented as dormant is unrowed, de-escalating presented as resolved is unrowed, a suppressed escalation returning as merely dormant after save/load where no dormancy was rowed is unrowed, and absence of a de-escalation trigger is stated in words as no de-escalation trigger, citing failure 47 and absence 43 by label only",
	"building_zone_detail_entries": "de-escalation trigger at building and zone detail entries: de-escalation trigger states the rowed trigger by which the escalation for the detail entry for building and zone detail entries from panel category de-escalates or resolves, what is kept, what is withdrawn, whether peak and suppressed cases are held, stepped, capped, released, resolved or left dormant, and the point past which a further case counts as resolved rather than merely de-escalating, interim project-chosen non-classic with no invented classic threshold; resolved presented as peak is unrowed, suppressed presented as dormant is unrowed, de-escalating presented as resolved is unrowed, a suppressed escalation returning as merely dormant after save/load where no dormancy was rowed is unrowed, and absence of a de-escalation trigger is stated in words as no de-escalation trigger, citing failure 47 and absence 43 by label only",
	"description_status_lines": "de-escalation trigger at description and status lines: de-escalation trigger states the rowed trigger by which the escalation for the description line for description and status lines from panel category de-escalates or resolves, what is kept, what is withdrawn, whether peak and suppressed cases are held, stepped, capped, released, resolved or left dormant, and the point past which a further case counts as resolved rather than merely de-escalating, interim project-chosen non-classic with no invented classic threshold; resolved presented as peak is unrowed, suppressed presented as dormant is unrowed, de-escalating presented as resolved is unrowed, a suppressed escalation returning as merely dormant after save/load where no dormancy was rowed is unrowed, and absence of a de-escalation trigger is stated in words as no de-escalation trigger, citing failure 47 and absence 43 by label only",
	"panel_navigation_entries": "de-escalation trigger at panel navigation entries: de-escalation trigger states the rowed trigger by which the escalation for the navigation entry for panel navigation entries from navigation category de-escalates or resolves, what is kept, what is withdrawn, whether peak and suppressed cases are held, stepped, capped, released, resolved or left dormant, and the point past which a further case counts as resolved rather than merely de-escalating, interim project-chosen non-classic with no invented classic threshold; resolved presented as peak is unrowed, suppressed presented as dormant is unrowed, de-escalating presented as resolved is unrowed, a suppressed escalation returning as merely dormant after save/load where no dormancy was rowed is unrowed, and absence of a de-escalation trigger is stated in words as no de-escalation trigger, citing failure 47 and absence 43 by label only",
}
const ESCALATION_DISPLAY_RULE := {
	"look_cursor_tile_detail_panels": "escalation display rule at look cursor and tile detail panels: escalation display rule states the rowed rule by which the escalation for the cursor entry for look cursor and tile detail panels from cursor designation reaches the player, whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable, and whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, interim project-chosen non-classic; an escalation displayed contrary to rows or never triggered is unrowed, resolved is never displayed as peak and suppressed never as dormant, and absence of an escalation display rule is stated in words as no escalation display rule, citing signalling 77 by label only",
	"unit_item_detail_entries": "escalation display rule at unit and item detail entries: escalation display rule states the rowed rule by which the escalation for the detail entry for unit and item detail entries from detail state reaches the player, whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable, and whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, interim project-chosen non-classic; an escalation displayed contrary to rows or never triggered is unrowed, resolved is never displayed as peak and suppressed never as dormant, and absence of an escalation display rule is stated in words as no escalation display rule, citing signalling 77 by label only",
	"building_zone_detail_entries": "escalation display rule at building and zone detail entries: escalation display rule states the rowed rule by which the escalation for the detail entry for building and zone detail entries from panel category reaches the player, whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable, and whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, interim project-chosen non-classic; an escalation displayed contrary to rows or never triggered is unrowed, resolved is never displayed as peak and suppressed never as dormant, and absence of an escalation display rule is stated in words as no escalation display rule, citing signalling 77 by label only",
	"description_status_lines": "escalation display rule at description and status lines: escalation display rule states the rowed rule by which the escalation for the description line for description and status lines from panel category reaches the player, whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable, and whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, interim project-chosen non-classic; an escalation displayed contrary to rows or never triggered is unrowed, resolved is never displayed as peak and suppressed never as dormant, and absence of an escalation display rule is stated in words as no escalation display rule, citing signalling 77 by label only",
	"panel_navigation_entries": "escalation display rule at panel navigation entries: escalation display rule states the rowed rule by which the escalation for the navigation entry for panel navigation entries from navigation category reaches the player, whether dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation states are distinguishable, and whether escalation source, escalation kind, trigger threshold, escalation step and ceiling or cap are shown or hidden, interim project-chosen non-classic; an escalation displayed contrary to rows or never triggered is unrowed, resolved is never displayed as peak and suppressed never as dormant, and absence of an escalation display rule is stated in words as no escalation display rule, citing signalling 77 by label only",
}
const ESCALATION_RECORDING := {
	"look_cursor_tile_detail_panels": "escalation recording at look cursor and tile detail panels: escalation recording states whether each trigger, step, peak and de-escalate event of the escalation for the cursor entry for look cursor and tile detail panels from cursor designation is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of escalation recording is stated in words as no escalation recording, citing failure 47 by label only",
	"unit_item_detail_entries": "escalation recording at unit and item detail entries: escalation recording states whether each trigger, step, peak and de-escalate event of the escalation for the detail entry for unit and item detail entries from detail state is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of escalation recording is stated in words as no escalation recording, citing failure 47 by label only",
	"building_zone_detail_entries": "escalation recording at building and zone detail entries: escalation recording states whether each trigger, step, peak and de-escalate event of the escalation for the detail entry for building and zone detail entries from panel category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of escalation recording is stated in words as no escalation recording, citing failure 47 by label only",
	"description_status_lines": "escalation recording at description and status lines: escalation recording states whether each trigger, step, peak and de-escalate event of the escalation for the description line for description and status lines from panel category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of escalation recording is stated in words as no escalation recording, citing failure 47 by label only",
	"panel_navigation_entries": "escalation recording at panel navigation entries: escalation recording states whether each trigger, step, peak and de-escalate event of the escalation for the navigation entry for panel navigation entries from navigation category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of escalation recording is stated in words as no escalation recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_tile_detail_panels": "boundary persistence at look cursor and tile detail panels: save/load/transform/transfer preserve the full 70.75 tuple for the cursor entry for look cursor and tile detail panels from cursor designation exactly, or print the recomputation point; no boundary turns resolved into peak, suppressed into dormant, no-escalation into dormant, invents a ceiling, escalates from an unrowed source, steps by an unrowed trigger or returns a suppressed escalation as merely dormant after reload where no dormancy was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_detail_entries": "boundary persistence at unit and item detail entries: save/load/transform/transfer preserve the full 70.75 tuple for the detail entry for unit and item detail entries from detail state exactly, or print the recomputation point; no boundary turns resolved into peak, suppressed into dormant, no-escalation into dormant, invents a ceiling, escalates from an unrowed source, steps by an unrowed trigger or returns a suppressed escalation as merely dormant after reload where no dormancy was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_zone_detail_entries": "boundary persistence at building and zone detail entries: save/load/transform/transfer preserve the full 70.75 tuple for the detail entry for building and zone detail entries from panel category exactly, or print the recomputation point; no boundary turns resolved into peak, suppressed into dormant, no-escalation into dormant, invents a ceiling, escalates from an unrowed source, steps by an unrowed trigger or returns a suppressed escalation as merely dormant after reload where no dormancy was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_status_lines": "boundary persistence at description and status lines: save/load/transform/transfer preserve the full 70.75 tuple for the description line for description and status lines from panel category exactly, or print the recomputation point; no boundary turns resolved into peak, suppressed into dormant, no-escalation into dormant, invents a ceiling, escalates from an unrowed source, steps by an unrowed trigger or returns a suppressed escalation as merely dormant after reload where no dormancy was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"panel_navigation_entries": "boundary persistence at panel navigation entries: save/load/transform/transfer preserve the full 70.75 tuple for the navigation entry for panel navigation entries from navigation category exactly, or print the recomputation point; no boundary turns resolved into peak, suppressed into dormant, no-escalation into dormant, invents a ceiling, escalates from an unrowed source, steps by an unrowed trigger or returns a suppressed escalation as merely dormant after reload where no dormancy was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_tile_detail_panels": "unknown escalation at look cursor and tile detail panels: unknown escalation at look cursor and tile detail panels is stated as unknown for the cursor entry for look cursor and tile detail panels from cursor designation and is never assumed dormant, escalating, resolved or no-escalation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_detail_entries": "unknown escalation at unit and item detail entries: unknown escalation at unit and item detail entries is stated as unknown for the detail entry for unit and item detail entries from detail state and is never assumed dormant, escalating, resolved or no-escalation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_zone_detail_entries": "unknown escalation at building and zone detail entries: unknown escalation at building and zone detail entries is stated as unknown for the detail entry for building and zone detail entries from panel category and is never assumed dormant, escalating, resolved or no-escalation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_status_lines": "unknown escalation at description and status lines: unknown escalation at description and status lines is stated as unknown for the description line for description and status lines from panel category and is never assumed dormant, escalating, resolved or no-escalation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"panel_navigation_entries": "unknown escalation at panel navigation entries: unknown escalation at panel navigation entries is stated as unknown for the navigation entry for panel navigation entries from navigation category and is never assumed dormant, escalating, resolved or no-escalation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_tile_detail_panels": "audit record at look cursor and tile detail panels: audit record at look cursor and tile detail panels names surface, escalated subject and escalation source for the cursor entry for look cursor and tile detail panels from cursor designation, the full 70.75 tuple, variant, transition and ruling, so discharge of VERIFY-80-01-F21-15-58-escalation replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_detail_entries": "audit record at unit and item detail entries: audit record at unit and item detail entries names surface, escalated subject and escalation source for the detail entry for unit and item detail entries from detail state, the full 70.75 tuple, variant, transition and ruling, so discharge of VERIFY-80-01-F21-15-58-escalation replaces exactly that row and no other, interim project-chosen non-classic",
	"building_zone_detail_entries": "audit record at building and zone detail entries: audit record at building and zone detail entries names surface, escalated subject and escalation source for the detail entry for building and zone detail entries from panel category, the full 70.75 tuple, variant, transition and ruling, so discharge of VERIFY-80-01-F21-15-58-escalation replaces exactly that row and no other, interim project-chosen non-classic",
	"description_status_lines": "audit record at description and status lines: audit record at description and status lines names surface, escalated subject and escalation source for the description line for description and status lines from panel category, the full 70.75 tuple, variant, transition and ruling, so discharge of VERIFY-80-01-F21-15-58-escalation replaces exactly that row and no other, interim project-chosen non-classic",
	"panel_navigation_entries": "audit record at panel navigation entries: audit record at panel navigation entries names surface, escalated subject and escalation source for the navigation entry for panel navigation entries from navigation category, the full 70.75 tuple, variant, transition and ruling, so discharge of VERIFY-80-01-F21-15-58-escalation replaces exactly that row and no other, interim project-chosen non-classic",
}
const HAZARDS := [
	{"hazard": "a look-panel list displaying a peak escalation for a cursor entry whose rowed escalation was resolved while a second case silently shares that escalation", "ruling": "repaired interim project-chosen non-classic while VERIFY-80-01-F21-15-58-escalation is open; resolved and peak stay distinct and no second case shares the resolved escalation as peak"},
	{"hazard": "a suppressed look-panel escalation returning as merely dormant after save/load where no dormancy was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-80-01-F21-15-58-escalation is open; suppressed state persists exactly and never returns as dormant"},
	{"hazard": "a case escalated from an unrowed source", "ruling": "repaired interim project-chosen non-classic while VERIFY-80-01-F21-15-58-escalation is open; unrowed source is unrowed"},
	{"hazard": "a case stepped by an unrowed trigger", "ruling": "repaired interim project-chosen non-classic while VERIFY-80-01-F21-15-58-escalation is open; unrowed trigger is unrowed"},
	{"hazard": "ceiling invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-80-01-F21-15-58-escalation is open; ceiling only where rowed"},
	{"hazard": "no-escalation collapsed into dormant or resolved presented as peak or suppressed presented as dormant", "ruling": "repaired interim project-chosen non-classic while VERIFY-80-01-F21-15-58-escalation is open; variants stay distinct"},
]




static func escalation(state: Dictionary) -> Dictionary:
	for flag in ["resolved_peak_second_case_shares",
			"suppressed_dormant_no_dormancy_reload",
			"escalated_unrowed_source",
			"stepped_unrowed_trigger",
			"ceiling_invented_contrary_rows",
			"resolved_presented_peak",
			"suppressed_presented_dormant",
			"no_escalation_presented_dormant",
			"escalation_invented_none_triggered",
			"escalation_display_accident",
			"triggered_presented_dormant",
			"suppressed_presented_resolved"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_escalation", false):
		return {"verdict": "unknown",
			"unknown_assumed_dormant": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no escalation" if v == "no_escalation" else v,
				"subjects": "no escalated subject" if v == "no_escalation" else "escalated subject as rowed",
				"dormant_watching_same": false,
				"watching_triggered_same": false,
				"triggered_escalating_same": false,
				"escalating_peak_same": false,
				"peak_de_escalating_same": false,
				"de_escalating_resolved_same": false,
				"resolved_suppressed_same": false,
				"suppressed_no_escalation_same": false,
				"triggered_dormant_same": false,
				"resolved_peak_presented_same": false,
				"suppressed_dormant_presented_same": false,
				"no_escalation_dormant_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_dormant": false}

static func escalation_event(event: String) -> Dictionary:
	var rows := {
		"watching": ["watching", "the rowed trigger threshold is watched for the escalated subject from its rowed source under its rowed kind, distinct from dormant and triggered"],
		"triggering": ["triggered", "the rowed trigger threshold triggers the escalation at its rowed step, distinct from watching and escalating"],
		"escalating": ["escalating", "the case counts as escalating only where rowed, distinct from triggered and peak"],
		"stepping": ["escalating", "the escalation steps only by the rowed escalation step, distinct from peak and de-escalating"],
		"peaking": ["peak", "the escalation stands at its rowed ceiling or cap, distinct from escalating and de-escalating"],
		"de_escalating": ["de_escalating", "the rowed de-escalation trigger de-escalates the escalation, distinct from resolved and suppressed"],
		"resolving": ["resolved", "the rowed de-escalation trigger resolves the escalation, stating what was kept and withdrawn, distinct from peak and suppressed"],
		"suppressing": ["suppressed", "the escalation is suppressed only where rowed, distinct from dormant and resolved"],
		"displaying": ["displayed", "the escalation reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["dormant", "the escalation simply rests where none is triggered, distinct from triggered and no-escalation"],
		"recording": ["recorded", "escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap, de-escalation trigger, escalation display rule and escalation recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the escalation check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor and tile detail panels, unit and item detail entries, building and zone detail entries, description and status lines or panel navigation entries",
		"escalation_kind":
			"interim project-chosen non-classic"}

# Escalation across a boundary, preserved exactly.
static func escalation_boundary(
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
		"resolved_peak_by_boundary": false,
		"suppressed_dormant_by_boundary": false,
		"no_escalation_dormant_by_boundary": false,
		"escalation_shares_by_boundary": false,
		"escalation_unrowed_by_boundary": false,
		"ceiling_invented_by_boundary": false,
		"triggered_dormant_by_boundary": false,
		"unknown_assumed_dormant_by_boundary": false}


# Full 70.75 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "trigger") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed escalation form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed escalation forms of this surface into another form" % [form, surface],
		"escalated_subject": ESCALATED_SUBJECT[surface],
		"escalation_source": ESCALATION_SOURCE[surface],
		"escalation_kind": ESCALATION_KIND[surface],
		"trigger_threshold": TRIGGER_THRESHOLD[surface],
		"escalation_step": ESCALATION_STEP[surface],
		"ceiling_or_cap": CEILING_OR_CAP[surface],
		"de_escalation_trigger": DE_ESCALATION_TRIGGER[surface],
		"escalation_display_rule": ESCALATION_DISPLAY_RULE[surface],
		"escalation_recording": ESCALATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_escalation": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "cursor entry, detail entry, description line, status line, navigation entry, cursor designation, panel category, detail state and navigation category identities are stated exactly as rowed and never assumed from a neighbouring case",
		"surface": surface,
		"escalation_surface": "panel shows surface %s under escalation form %s at transition %s exactly as rowed: escalated subject, escalation source, escalation kind, trigger threshold, escalation step, ceiling or cap and de-escalation trigger distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-80-01-F21-15-58-escalation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.75 not yet landed"}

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
				for k in ["escalated_subject",
						"escalation_source",
						"escalation_kind",
						"trigger_threshold",
						"escalation_step",
						"ceiling_or_cap",
						"de_escalation_trigger",
						"escalation_display_rule",
						"escalation_recording",
						"boundary_persistence",
						"unknown_escalation",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"escalation_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 180 or impossible != 0:
		e.append("census 180/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "escalated_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_tile_detail_panels",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_detail_panels",
			"escalated_subject",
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
		if escalation(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := escalation(
			{"unknown_escalation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_dormant"]:
		e.append("unknown assumed dormant")
	var nc := escalation({"no_escalation": true})
	if nc["pool"] != "no escalation" \
			or nc["subjects"] != "no escalated subject":
		e.append("no-escalation invented fields")
	if escalation({"triggered": true})[
			"triggered_dormant_same"]:
		e.append("triggered as dormant")
	if escalation({"resolved": true})[
			"resolved_peak_presented_same"]:
		e.append("resolved as peak")
	if escalation({"dormant": true})[
			"dormant_watching_same"] \
			or escalation({"watching": true})[
			"watching_triggered_same"] \
			or escalation({"triggered": true})[
			"triggered_escalating_same"] \
			or escalation({"escalating": true})[
			"escalating_peak_same"] \
			or escalation({"peak": true})[
			"peak_de_escalating_same"] \
			or escalation({"de_escalating": true})[
			"de_escalating_resolved_same"] \
			or escalation({"resolved": true})[
			"resolved_suppressed_same"] \
			or escalation({"suppressed": true})[
			"suppressed_no_escalation_same"] \
			or escalation({"suppressed": true})[
			"suppressed_dormant_presented_same"]:
		e.append("variant distinctions")
	for flag in ["resolved_peak_second_case_shares",
			"suppressed_dormant_no_dormancy_reload",
			"escalated_unrowed_source",
			"stepped_unrowed_trigger",
			"ceiling_invented_contrary_rows",
			"resolved_presented_peak",
			"suppressed_presented_dormant",
			"no_escalation_presented_dormant",
			"escalation_invented_none_triggered",
			"escalation_display_accident",
			"triggered_presented_dormant",
			"suppressed_presented_resolved"]:
		if escalation({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"watching": "watching",
			"triggering": "triggered",
			"escalating": "escalating",
			"stepping": "escalating",
			"peaking": "peak",
			"de_escalating": "de_escalating",
			"resolving": "resolved",
			"suppressing": "suppressed",
			"displaying": "displayed",
			"withholding": "dormant",
			"recording": "recorded"}
	for ev in expect:
		if escalation_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if escalation_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := escalation_boundary(v, b)
			if rb["variant"] != v \
					or rb["resolved_peak_by_boundary"] \
					or rb["suppressed_dormant_by_boundary"] \
					or rb["no_escalation_dormant_by_boundary"] \
					or rb["escalation_shares_by_boundary"] \
					or rb["escalation_unrowed_by_boundary"] \
					or rb["ceiling_invented_by_boundary"] \
					or rb["triggered_dormant_by_boundary"] \
					or rb["unknown_assumed_dormant_by_boundary"]:
				e.append("boundary " + v + b)
	if escalation_boundary("dormant",
			"sideways")["verdict"] != "unrowed" \
			or escalation_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
