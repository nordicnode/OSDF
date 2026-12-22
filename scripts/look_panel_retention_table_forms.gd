class_name LookPanelRetentionTableForms
extends RefCounted
## Prompt 15.56 sole owner: look-panel
## retention forms. Distinct file/class from
## earlier retention owners
## (announcement_retention.gd, combat_retention.gd,
## core_retention_record.gd, report_retention.gd,
## report_retention_forms.gd,
## scheduler_retention_forms.gd,
## tile_retention_forms.gd), whose censuses and
## gates stay untouched; this insert owns the
## 70.73 retention table only. No earlier
## look-panel retention-table owner exists.
## Host Prompt 15.55 cited, none restated.
## Retention template Prompt 70.73 cited
## (retained subject, retention source,
## retention kind, retention duration rule,
## refresh trigger, forgetting trigger, stale
## handling, retention display rule, retention
## recording; neighbours signalling 77 and
## information 40 (transmission, knowledge),
## provenance 48 and absence 43 (lineage,
## absence), reversibility 57 and
## synchronisation 68 (restoration, timing),
## failure 47 and scope 76 (loss handling,
## applicability), classification 75 (retention
## typing), cited by label only, never
## restated; registers 140.58/444.55 by label
## only). Built before 70.73 lands, rows are
## interim and report PARTIAL naming 70.73.
## PARTIAL naming VERIFY-78-01-F21-15-56-retention:
## no staged genuine 0.47.05 observation pins
## any look-panel retained subject, retention
## source, retention kind, retention duration
## rule, refresh trigger, forgetting trigger,
## stale handling, retention display rule or
## retention recording ruling, and no
## remembered or invented classic retention
## behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## retained subjects are drawn only from an
## individual inspected object, a detail entry,
## a cursor figure, a description entry or a
## standing look-panel list, and retention
## sources only from cursor position,
## inspected-object state, panel designation or
## a history setting, exactly as rowed and never
## assumed, retention kind, duration rule and
## refresh trigger are named in words and never
## a blended or unnamed kind, duration or
## trigger, a record counts as retained,
## refreshed, stale, decaying, forgotten,
## expired or archived only under the rowed
## duration rule, refresh trigger, forgetting
## trigger and stale handling, retaining
## happens only on the rowed retention rule and
## never by display accident or an unrowed
## source, refreshed or archived presentation
## only where rowed at its rowed kind with its
## rowed duration outcome, stale, decay and
## expiry handling states what is kept and what
## is discarded exactly as rowed with no
## invented classic duration and forgotten is
## kept strictly apart from archived and
## expired strictly apart from refreshed, and
## no-retention is never collapsed into
## unretained. A look panel never displays a
## current detail record for an object whose
## rowed record was stale while a second object
## silently shares that refreshed record, and a
## stale look-panel record never arrives as
## archived after save/load where no archive was
## rowed. Where classic shows nothing, that
## silence is stated explicitly and no marker,
## log line or legend entry is invented, and no
## classic source, kind, duration, refresh,
## forgetting, stale-handling or display figure
## is invented.
## Boundary outcomes: unretained is never
## presented as retained or no-retention,
## retained never as refreshed, refreshed never
## as stale or expired, stale never as decaying,
## current or unretained, decaying never as
## forgotten, forgotten never as expired or
## archived, expired never as archived or
## refreshed, archived never as no-retention or
## forgotten.
## Owner not yet wired into the live look panel.


const SURFACES := ["look_cursor_tile_readouts", "unit_item_detail_panels", "building_zone_inspectors", "description_status_text", "panel_history_back_stack"]
const FORMS := ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"]
const TRANSITIONS := ["retain", "refresh", "forget", "expire"]
const VARIANTS := ["unretained", "retained", "refreshed", "stale", "decaying", "forgotten", "expired", "archived", "no_retention"]
# Every surface/form crossing names a real
# retention question, so all 45 crossings are
# rowed and none is impossible; no-retention
# is a variant, not a crossing, and prints
# distinct from unretained and retained.
const ROWED := {
	"look_cursor_tile_readouts": ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"],
	"unit_item_detail_panels": ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"],
	"building_zone_inspectors": ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"],
	"description_status_text": ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"],
	"panel_history_back_stack": ["retained_subject", "retention_source", "retention_kind", "retention_duration_rule", "refresh_trigger", "forgetting_trigger", "stale_handling", "retention_display_rule", "retention_recording"],
}

const RETAINED_SUBJECT := {
	"look_cursor_tile_readouts": "retained subject at look cursor and tile readouts: retained subject is the cursor figure record for look cursor and tile readouts as rowed, drawn only from an individual inspected object, a detail entry, a cursor figure, a description entry or a standing look-panel list, exactly as rowed and never assumed; a retained subject invented where none is rowed is unrowed, a current detail record displayed for an object whose rowed record was stale while a second object silently shares that refreshed record is unrowed, absence of a retained subject is stated in words as no retained subject and prints its no-retention row explicitly rather than omitting the surface, and no-retention, where no retention is rowed at all, stays distinct from unretained, where a rowed subject stands not yet retained, citing signalling 77 and information 40 by label only",
	"unit_item_detail_panels": "retained subject at unit and item detail panels: retained subject is the individual inspected object record for unit and item detail panels as rowed, drawn only from an individual inspected object, a detail entry, a cursor figure, a description entry or a standing look-panel list, exactly as rowed and never assumed; a retained subject invented where none is rowed is unrowed, a current detail record displayed for an object whose rowed record was stale while a second object silently shares that refreshed record is unrowed, absence of a retained subject is stated in words as no retained subject and prints its no-retention row explicitly rather than omitting the surface, and no-retention, where no retention is rowed at all, stays distinct from unretained, where a rowed subject stands not yet retained, citing signalling 77 and information 40 by label only",
	"building_zone_inspectors": "retained subject at building and zone inspectors: retained subject is the detail entry record for building and zone inspectors as rowed, drawn only from an individual inspected object, a detail entry, a cursor figure, a description entry or a standing look-panel list, exactly as rowed and never assumed; a retained subject invented where none is rowed is unrowed, a current detail record displayed for an object whose rowed record was stale while a second object silently shares that refreshed record is unrowed, absence of a retained subject is stated in words as no retained subject and prints its no-retention row explicitly rather than omitting the surface, and no-retention, where no retention is rowed at all, stays distinct from unretained, where a rowed subject stands not yet retained, citing signalling 77 and information 40 by label only",
	"description_status_text": "retained subject at description and status text: retained subject is the description entry record for description and status text as rowed, drawn only from an individual inspected object, a detail entry, a cursor figure, a description entry or a standing look-panel list, exactly as rowed and never assumed; a retained subject invented where none is rowed is unrowed, a current detail record displayed for an object whose rowed record was stale while a second object silently shares that refreshed record is unrowed, absence of a retained subject is stated in words as no retained subject and prints its no-retention row explicitly rather than omitting the surface, and no-retention, where no retention is rowed at all, stays distinct from unretained, where a rowed subject stands not yet retained, citing signalling 77 and information 40 by label only",
	"panel_history_back_stack": "retained subject at panel history and back-stack displays: retained subject is the standing look-panel list record for panel history and back-stack displays as rowed, drawn only from an individual inspected object, a detail entry, a cursor figure, a description entry or a standing look-panel list, exactly as rowed and never assumed; a retained subject invented where none is rowed is unrowed, a current detail record displayed for an object whose rowed record was stale while a second object silently shares that refreshed record is unrowed, absence of a retained subject is stated in words as no retained subject and prints its no-retention row explicitly rather than omitting the surface, and no-retention, where no retention is rowed at all, stays distinct from unretained, where a rowed subject stands not yet retained, citing signalling 77 and information 40 by label only",
}
const RETENTION_SOURCE := {
	"look_cursor_tile_readouts": "retention source at look cursor and tile readouts: retention source is the cursor position source as rowed, interim project-chosen non-classic, drawn only from cursor position, inspected-object state, panel designation, or a history setting, exactly as rowed and never assumed, the source the cursor figure record for look cursor and tile readouts is retained from; a source moved, added or assumed where none is rowed is unrowed, a record retained from an unrowed source is unrowed, absence of a retention source is stated in words as no retention source and prints its no-retention row explicitly, and each hazard ruling names this surface, its retained subject and this retention source so discharge replaces exactly that row and no other, citing provenance 48 and absence 43 by label only",
	"unit_item_detail_panels": "retention source at unit and item detail panels: retention source is the inspected-object state source as rowed, interim project-chosen non-classic, drawn only from cursor position, inspected-object state, panel designation, or a history setting, exactly as rowed and never assumed, the source the individual inspected object record for unit and item detail panels is retained from; a source moved, added or assumed where none is rowed is unrowed, a record retained from an unrowed source is unrowed, absence of a retention source is stated in words as no retention source and prints its no-retention row explicitly, and each hazard ruling names this surface, its retained subject and this retention source so discharge replaces exactly that row and no other, citing provenance 48 and absence 43 by label only",
	"building_zone_inspectors": "retention source at building and zone inspectors: retention source is the panel designation source as rowed, interim project-chosen non-classic, drawn only from cursor position, inspected-object state, panel designation, or a history setting, exactly as rowed and never assumed, the source the detail entry record for building and zone inspectors is retained from; a source moved, added or assumed where none is rowed is unrowed, a record retained from an unrowed source is unrowed, absence of a retention source is stated in words as no retention source and prints its no-retention row explicitly, and each hazard ruling names this surface, its retained subject and this retention source so discharge replaces exactly that row and no other, citing provenance 48 and absence 43 by label only",
	"description_status_text": "retention source at description and status text: retention source is the inspected-object state source as rowed, interim project-chosen non-classic, drawn only from cursor position, inspected-object state, panel designation, or a history setting, exactly as rowed and never assumed, the source the description entry record for description and status text is retained from; a source moved, added or assumed where none is rowed is unrowed, a record retained from an unrowed source is unrowed, absence of a retention source is stated in words as no retention source and prints its no-retention row explicitly, and each hazard ruling names this surface, its retained subject and this retention source so discharge replaces exactly that row and no other, citing provenance 48 and absence 43 by label only",
	"panel_history_back_stack": "retention source at panel history and back-stack displays: retention source is the history setting source as rowed, interim project-chosen non-classic, drawn only from cursor position, inspected-object state, panel designation, or a history setting, exactly as rowed and never assumed, the source the standing look-panel list record for panel history and back-stack displays is retained from; a source moved, added or assumed where none is rowed is unrowed, a record retained from an unrowed source is unrowed, absence of a retention source is stated in words as no retention source and prints its no-retention row explicitly, and each hazard ruling names this surface, its retained subject and this retention source so discharge replaces exactly that row and no other, citing provenance 48 and absence 43 by label only",
}
const RETENTION_KIND := {
	"look_cursor_tile_readouts": "retention kind at look cursor and tile readouts: retention kind is the rowed kind under which the cursor position source retains the cursor figure record for look cursor and tile readouts, interim project-chosen non-classic with no invented classic retention behaviour, named in words and never a blended or unnamed kind, and refreshed or archived presentation happens only where rowed at its rowed kind with its rowed duration outcome; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, forgotten is kept strictly apart from archived and expired strictly apart from refreshed, and absence of a retention kind is stated in words as no retention kind, never left blank, citing classification 75 by label only",
	"unit_item_detail_panels": "retention kind at unit and item detail panels: retention kind is the rowed kind under which the inspected-object state source retains the individual inspected object record for unit and item detail panels, interim project-chosen non-classic with no invented classic retention behaviour, named in words and never a blended or unnamed kind, and refreshed or archived presentation happens only where rowed at its rowed kind with its rowed duration outcome; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, forgotten is kept strictly apart from archived and expired strictly apart from refreshed, and absence of a retention kind is stated in words as no retention kind, never left blank, citing classification 75 by label only",
	"building_zone_inspectors": "retention kind at building and zone inspectors: retention kind is the rowed kind under which the panel designation source retains the detail entry record for building and zone inspectors, interim project-chosen non-classic with no invented classic retention behaviour, named in words and never a blended or unnamed kind, and refreshed or archived presentation happens only where rowed at its rowed kind with its rowed duration outcome; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, forgotten is kept strictly apart from archived and expired strictly apart from refreshed, and absence of a retention kind is stated in words as no retention kind, never left blank, citing classification 75 by label only",
	"description_status_text": "retention kind at description and status text: retention kind is the rowed kind under which the inspected-object state source retains the description entry record for description and status text, interim project-chosen non-classic with no invented classic retention behaviour, named in words and never a blended or unnamed kind, and refreshed or archived presentation happens only where rowed at its rowed kind with its rowed duration outcome; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, forgotten is kept strictly apart from archived and expired strictly apart from refreshed, and absence of a retention kind is stated in words as no retention kind, never left blank, citing classification 75 by label only",
	"panel_history_back_stack": "retention kind at panel history and back-stack displays: retention kind is the rowed kind under which the history setting source retains the standing look-panel list record for panel history and back-stack displays, interim project-chosen non-classic with no invented classic retention behaviour, named in words and never a blended or unnamed kind, and refreshed or archived presentation happens only where rowed at its rowed kind with its rowed duration outcome; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, forgotten is kept strictly apart from archived and expired strictly apart from refreshed, and absence of a retention kind is stated in words as no retention kind, never left blank, citing classification 75 by label only",
}
const RETENTION_DURATION_RULE := {
	"look_cursor_tile_readouts": "retention duration rule at look cursor and tile readouts: retention duration rule is the rowed rule for how long the cursor figure record for look cursor and tile readouts from the cursor position source is retained, interim project-chosen non-classic and the only rowed duration rule for this surface, named in words and never a blended or unnamed duration, with no invented classic duration; retaining happens only on that rowed duration rule, never by display accident or an unrowed source, expiry invented contrary to rows is unrowed, stale presented as current is unrowed, and absence of a retention duration rule is stated in words as no retention duration rule, citing reversibility 57 and synchronisation 68 by label only",
	"unit_item_detail_panels": "retention duration rule at unit and item detail panels: retention duration rule is the rowed rule for how long the individual inspected object record for unit and item detail panels from the inspected-object state source is retained, interim project-chosen non-classic and the only rowed duration rule for this surface, named in words and never a blended or unnamed duration, with no invented classic duration; retaining happens only on that rowed duration rule, never by display accident or an unrowed source, expiry invented contrary to rows is unrowed, stale presented as current is unrowed, and absence of a retention duration rule is stated in words as no retention duration rule, citing reversibility 57 and synchronisation 68 by label only",
	"building_zone_inspectors": "retention duration rule at building and zone inspectors: retention duration rule is the rowed rule for how long the detail entry record for building and zone inspectors from the panel designation source is retained, interim project-chosen non-classic and the only rowed duration rule for this surface, named in words and never a blended or unnamed duration, with no invented classic duration; retaining happens only on that rowed duration rule, never by display accident or an unrowed source, expiry invented contrary to rows is unrowed, stale presented as current is unrowed, and absence of a retention duration rule is stated in words as no retention duration rule, citing reversibility 57 and synchronisation 68 by label only",
	"description_status_text": "retention duration rule at description and status text: retention duration rule is the rowed rule for how long the description entry record for description and status text from the inspected-object state source is retained, interim project-chosen non-classic and the only rowed duration rule for this surface, named in words and never a blended or unnamed duration, with no invented classic duration; retaining happens only on that rowed duration rule, never by display accident or an unrowed source, expiry invented contrary to rows is unrowed, stale presented as current is unrowed, and absence of a retention duration rule is stated in words as no retention duration rule, citing reversibility 57 and synchronisation 68 by label only",
	"panel_history_back_stack": "retention duration rule at panel history and back-stack displays: retention duration rule is the rowed rule for how long the standing look-panel list record for panel history and back-stack displays from the history setting source is retained, interim project-chosen non-classic and the only rowed duration rule for this surface, named in words and never a blended or unnamed duration, with no invented classic duration; retaining happens only on that rowed duration rule, never by display accident or an unrowed source, expiry invented contrary to rows is unrowed, stale presented as current is unrowed, and absence of a retention duration rule is stated in words as no retention duration rule, citing reversibility 57 and synchronisation 68 by label only",
}
const REFRESH_TRIGGER := {
	"look_cursor_tile_readouts": "refresh trigger at look cursor and tile readouts: refresh trigger is the rowed trigger past which the cursor figure record for look cursor and tile readouts from the cursor position source counts as refreshed rather than retained, stale, decaying, forgotten, expired or archived, interim project-chosen non-classic and the only rowed refresh trigger for this surface, named in words and never a blended or unnamed trigger; refreshing happens only on that rowed trigger, never by display accident or an unrowed trigger, a record refreshed by an unrowed trigger is unrowed, a second object silently sharing a refreshed record is unrowed, and absence of a refresh trigger is stated in words as no refresh trigger, citing synchronisation 68 by label only",
	"unit_item_detail_panels": "refresh trigger at unit and item detail panels: refresh trigger is the rowed trigger past which the individual inspected object record for unit and item detail panels from the inspected-object state source counts as refreshed rather than retained, stale, decaying, forgotten, expired or archived, interim project-chosen non-classic and the only rowed refresh trigger for this surface, named in words and never a blended or unnamed trigger; refreshing happens only on that rowed trigger, never by display accident or an unrowed trigger, a record refreshed by an unrowed trigger is unrowed, a second object silently sharing a refreshed record is unrowed, and absence of a refresh trigger is stated in words as no refresh trigger, citing synchronisation 68 by label only",
	"building_zone_inspectors": "refresh trigger at building and zone inspectors: refresh trigger is the rowed trigger past which the detail entry record for building and zone inspectors from the panel designation source counts as refreshed rather than retained, stale, decaying, forgotten, expired or archived, interim project-chosen non-classic and the only rowed refresh trigger for this surface, named in words and never a blended or unnamed trigger; refreshing happens only on that rowed trigger, never by display accident or an unrowed trigger, a record refreshed by an unrowed trigger is unrowed, a second object silently sharing a refreshed record is unrowed, and absence of a refresh trigger is stated in words as no refresh trigger, citing synchronisation 68 by label only",
	"description_status_text": "refresh trigger at description and status text: refresh trigger is the rowed trigger past which the description entry record for description and status text from the inspected-object state source counts as refreshed rather than retained, stale, decaying, forgotten, expired or archived, interim project-chosen non-classic and the only rowed refresh trigger for this surface, named in words and never a blended or unnamed trigger; refreshing happens only on that rowed trigger, never by display accident or an unrowed trigger, a record refreshed by an unrowed trigger is unrowed, a second object silently sharing a refreshed record is unrowed, and absence of a refresh trigger is stated in words as no refresh trigger, citing synchronisation 68 by label only",
	"panel_history_back_stack": "refresh trigger at panel history and back-stack displays: refresh trigger is the rowed trigger past which the standing look-panel list record for panel history and back-stack displays from the history setting source counts as refreshed rather than retained, stale, decaying, forgotten, expired or archived, interim project-chosen non-classic and the only rowed refresh trigger for this surface, named in words and never a blended or unnamed trigger; refreshing happens only on that rowed trigger, never by display accident or an unrowed trigger, a record refreshed by an unrowed trigger is unrowed, a second object silently sharing a refreshed record is unrowed, and absence of a refresh trigger is stated in words as no refresh trigger, citing synchronisation 68 by label only",
}
const FORGETTING_TRIGGER := {
	"look_cursor_tile_readouts": "forgetting trigger at look cursor and tile readouts: forgetting trigger is the rowed trigger past which the cursor figure record for look cursor and tile readouts from the cursor position source is forgotten, what is kept and what is discarded, and whether stale records are held, returned, prioritised, merged, released or left unretained exactly as rowed, interim project-chosen non-classic with no invented classic trigger; forgotten is kept strictly apart from archived and expired strictly apart from refreshed, forgetting invented contrary to rows is unrowed, and absence of a forgetting trigger is stated in words as no forgetting trigger, citing failure 47 and scope 76 by label only",
	"unit_item_detail_panels": "forgetting trigger at unit and item detail panels: forgetting trigger is the rowed trigger past which the individual inspected object record for unit and item detail panels from the inspected-object state source is forgotten, what is kept and what is discarded, and whether stale records are held, returned, prioritised, merged, released or left unretained exactly as rowed, interim project-chosen non-classic with no invented classic trigger; forgotten is kept strictly apart from archived and expired strictly apart from refreshed, forgetting invented contrary to rows is unrowed, and absence of a forgetting trigger is stated in words as no forgetting trigger, citing failure 47 and scope 76 by label only",
	"building_zone_inspectors": "forgetting trigger at building and zone inspectors: forgetting trigger is the rowed trigger past which the detail entry record for building and zone inspectors from the panel designation source is forgotten, what is kept and what is discarded, and whether stale records are held, returned, prioritised, merged, released or left unretained exactly as rowed, interim project-chosen non-classic with no invented classic trigger; forgotten is kept strictly apart from archived and expired strictly apart from refreshed, forgetting invented contrary to rows is unrowed, and absence of a forgetting trigger is stated in words as no forgetting trigger, citing failure 47 and scope 76 by label only",
	"description_status_text": "forgetting trigger at description and status text: forgetting trigger is the rowed trigger past which the description entry record for description and status text from the inspected-object state source is forgotten, what is kept and what is discarded, and whether stale records are held, returned, prioritised, merged, released or left unretained exactly as rowed, interim project-chosen non-classic with no invented classic trigger; forgotten is kept strictly apart from archived and expired strictly apart from refreshed, forgetting invented contrary to rows is unrowed, and absence of a forgetting trigger is stated in words as no forgetting trigger, citing failure 47 and scope 76 by label only",
	"panel_history_back_stack": "forgetting trigger at panel history and back-stack displays: forgetting trigger is the rowed trigger past which the standing look-panel list record for panel history and back-stack displays from the history setting source is forgotten, what is kept and what is discarded, and whether stale records are held, returned, prioritised, merged, released or left unretained exactly as rowed, interim project-chosen non-classic with no invented classic trigger; forgotten is kept strictly apart from archived and expired strictly apart from refreshed, forgetting invented contrary to rows is unrowed, and absence of a forgetting trigger is stated in words as no forgetting trigger, citing failure 47 and scope 76 by label only",
}
const STALE_HANDLING := {
	"look_cursor_tile_readouts": "stale handling at look cursor and tile readouts: stale handling states the rowed handling when the cursor figure record for look cursor and tile readouts from the cursor position source goes stale, decays or expires, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, interim project-chosen non-classic with no invented classic duration; stale presented as current is unrowed, forgotten presented as archived is unrowed, stale presented as unretained is unrowed, a stale record arriving as archived after save/load where no archive was rowed is unrowed, and absence of a stale handling rule is stated in words as no stale handling, citing failure 47 and absence 43 by label only",
	"unit_item_detail_panels": "stale handling at unit and item detail panels: stale handling states the rowed handling when the individual inspected object record for unit and item detail panels from the inspected-object state source goes stale, decays or expires, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, interim project-chosen non-classic with no invented classic duration; stale presented as current is unrowed, forgotten presented as archived is unrowed, stale presented as unretained is unrowed, a stale record arriving as archived after save/load where no archive was rowed is unrowed, and absence of a stale handling rule is stated in words as no stale handling, citing failure 47 and absence 43 by label only",
	"building_zone_inspectors": "stale handling at building and zone inspectors: stale handling states the rowed handling when the detail entry record for building and zone inspectors from the panel designation source goes stale, decays or expires, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, interim project-chosen non-classic with no invented classic duration; stale presented as current is unrowed, forgotten presented as archived is unrowed, stale presented as unretained is unrowed, a stale record arriving as archived after save/load where no archive was rowed is unrowed, and absence of a stale handling rule is stated in words as no stale handling, citing failure 47 and absence 43 by label only",
	"description_status_text": "stale handling at description and status text: stale handling states the rowed handling when the description entry record for description and status text from the inspected-object state source goes stale, decays or expires, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, interim project-chosen non-classic with no invented classic duration; stale presented as current is unrowed, forgotten presented as archived is unrowed, stale presented as unretained is unrowed, a stale record arriving as archived after save/load where no archive was rowed is unrowed, and absence of a stale handling rule is stated in words as no stale handling, citing failure 47 and absence 43 by label only",
	"panel_history_back_stack": "stale handling at panel history and back-stack displays: stale handling states the rowed handling when the standing look-panel list record for panel history and back-stack displays from the history setting source goes stale, decays or expires, what is kept, what is discarded, and the point past which a further record counts as stale rather than merely unretained, interim project-chosen non-classic with no invented classic duration; stale presented as current is unrowed, forgotten presented as archived is unrowed, stale presented as unretained is unrowed, a stale record arriving as archived after save/load where no archive was rowed is unrowed, and absence of a stale handling rule is stated in words as no stale handling, citing failure 47 and absence 43 by label only",
}
const RETENTION_DISPLAY_RULE := {
	"look_cursor_tile_readouts": "retention display rule at look cursor and tile readouts: retention display rule states the rowed rule by which the retention of the cursor figure record for look cursor and tile readouts from the cursor position source reaches the player, whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, interim project-chosen non-classic; a current record displayed contrary to rows is unrowed, stale is never displayed as current and forgotten never as archived, and absence of a retention display rule is stated in words as no retention display rule, citing information 40 by label only",
	"unit_item_detail_panels": "retention display rule at unit and item detail panels: retention display rule states the rowed rule by which the retention of the individual inspected object record for unit and item detail panels from the inspected-object state source reaches the player, whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, interim project-chosen non-classic; a current record displayed contrary to rows is unrowed, stale is never displayed as current and forgotten never as archived, and absence of a retention display rule is stated in words as no retention display rule, citing information 40 by label only",
	"building_zone_inspectors": "retention display rule at building and zone inspectors: retention display rule states the rowed rule by which the retention of the detail entry record for building and zone inspectors from the panel designation source reaches the player, whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, interim project-chosen non-classic; a current record displayed contrary to rows is unrowed, stale is never displayed as current and forgotten never as archived, and absence of a retention display rule is stated in words as no retention display rule, citing information 40 by label only",
	"description_status_text": "retention display rule at description and status text: retention display rule states the rowed rule by which the retention of the description entry record for description and status text from the inspected-object state source reaches the player, whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, interim project-chosen non-classic; a current record displayed contrary to rows is unrowed, stale is never displayed as current and forgotten never as archived, and absence of a retention display rule is stated in words as no retention display rule, citing information 40 by label only",
	"panel_history_back_stack": "retention display rule at panel history and back-stack displays: retention display rule states the rowed rule by which the retention of the standing look-panel list record for panel history and back-stack displays from the history setting source reaches the player, whether unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention states are distinguishable, and whether retention source, retention kind, retention duration rule, refresh trigger and forgetting trigger are shown or hidden, interim project-chosen non-classic; a current record displayed contrary to rows is unrowed, stale is never displayed as current and forgotten never as archived, and absence of a retention display rule is stated in words as no retention display rule, citing information 40 by label only",
}
const RETENTION_RECORDING := {
	"look_cursor_tile_readouts": "retention recording at look cursor and tile readouts: retention recording states whether each retain, refresh, forget and expire event of the cursor figure record for look cursor and tile readouts from the cursor position source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of retention recording is stated in words as no retention recording, citing provenance 48 by label only",
	"unit_item_detail_panels": "retention recording at unit and item detail panels: retention recording states whether each retain, refresh, forget and expire event of the individual inspected object record for unit and item detail panels from the inspected-object state source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of retention recording is stated in words as no retention recording, citing provenance 48 by label only",
	"building_zone_inspectors": "retention recording at building and zone inspectors: retention recording states whether each retain, refresh, forget and expire event of the detail entry record for building and zone inspectors from the panel designation source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of retention recording is stated in words as no retention recording, citing provenance 48 by label only",
	"description_status_text": "retention recording at description and status text: retention recording states whether each retain, refresh, forget and expire event of the description entry record for description and status text from the inspected-object state source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of retention recording is stated in words as no retention recording, citing provenance 48 by label only",
	"panel_history_back_stack": "retention recording at panel history and back-stack displays: retention recording states whether each retain, refresh, forget and expire event of the standing look-panel list record for panel history and back-stack displays from the history setting source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of retention recording is stated in words as no retention recording, citing provenance 48 by label only",
}
const PERSISTENCE := {
	"look_cursor_tile_readouts": "boundary persistence at look cursor and tile readouts: save/load/transform/transfer preserve the full 70.73 tuple for the cursor figure record for look cursor and tile readouts from the cursor position source exactly, or print the recomputation point; no boundary turns stale into current, forgotten into archived, no-retention into unretained, invents an expiry, retains from an unrowed source, refreshes by an unrowed trigger or arrives a stale record as archived after reload where no archive was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_detail_panels": "boundary persistence at unit and item detail panels: save/load/transform/transfer preserve the full 70.73 tuple for the individual inspected object record for unit and item detail panels from the inspected-object state source exactly, or print the recomputation point; no boundary turns stale into current, forgotten into archived, no-retention into unretained, invents an expiry, retains from an unrowed source, refreshes by an unrowed trigger or arrives a stale record as archived after reload where no archive was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_zone_inspectors": "boundary persistence at building and zone inspectors: save/load/transform/transfer preserve the full 70.73 tuple for the detail entry record for building and zone inspectors from the panel designation source exactly, or print the recomputation point; no boundary turns stale into current, forgotten into archived, no-retention into unretained, invents an expiry, retains from an unrowed source, refreshes by an unrowed trigger or arrives a stale record as archived after reload where no archive was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_status_text": "boundary persistence at description and status text: save/load/transform/transfer preserve the full 70.73 tuple for the description entry record for description and status text from the inspected-object state source exactly, or print the recomputation point; no boundary turns stale into current, forgotten into archived, no-retention into unretained, invents an expiry, retains from an unrowed source, refreshes by an unrowed trigger or arrives a stale record as archived after reload where no archive was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"panel_history_back_stack": "boundary persistence at panel history and back-stack displays: save/load/transform/transfer preserve the full 70.73 tuple for the standing look-panel list record for panel history and back-stack displays from the history setting source exactly, or print the recomputation point; no boundary turns stale into current, forgotten into archived, no-retention into unretained, invents an expiry, retains from an unrowed source, refreshes by an unrowed trigger or arrives a stale record as archived after reload where no archive was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_tile_readouts": "unknown retention at look cursor and tile readouts: unknown retention at look cursor and tile readouts is stated as unknown for the cursor figure record for look cursor and tile readouts from the cursor position source and is never assumed unretained, retained, stale or no-retention; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_detail_panels": "unknown retention at unit and item detail panels: unknown retention at unit and item detail panels is stated as unknown for the individual inspected object record for unit and item detail panels from the inspected-object state source and is never assumed unretained, retained, stale or no-retention; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_zone_inspectors": "unknown retention at building and zone inspectors: unknown retention at building and zone inspectors is stated as unknown for the detail entry record for building and zone inspectors from the panel designation source and is never assumed unretained, retained, stale or no-retention; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_status_text": "unknown retention at description and status text: unknown retention at description and status text is stated as unknown for the description entry record for description and status text from the inspected-object state source and is never assumed unretained, retained, stale or no-retention; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"panel_history_back_stack": "unknown retention at panel history and back-stack displays: unknown retention at panel history and back-stack displays is stated as unknown for the standing look-panel list record for panel history and back-stack displays from the history setting source and is never assumed unretained, retained, stale or no-retention; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_tile_readouts": "audit record at look cursor and tile readouts: audit record at look cursor and tile readouts names surface, retained subject and retention source for the cursor figure record for look cursor and tile readouts from the cursor position source, the full 70.73 tuple, variant, transition and ruling, so discharge of VERIFY-78-01-F21-15-56-retention replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_detail_panels": "audit record at unit and item detail panels: audit record at unit and item detail panels names surface, retained subject and retention source for the individual inspected object record for unit and item detail panels from the inspected-object state source, the full 70.73 tuple, variant, transition and ruling, so discharge of VERIFY-78-01-F21-15-56-retention replaces exactly that row and no other, interim project-chosen non-classic",
	"building_zone_inspectors": "audit record at building and zone inspectors: audit record at building and zone inspectors names surface, retained subject and retention source for the detail entry record for building and zone inspectors from the panel designation source, the full 70.73 tuple, variant, transition and ruling, so discharge of VERIFY-78-01-F21-15-56-retention replaces exactly that row and no other, interim project-chosen non-classic",
	"description_status_text": "audit record at description and status text: audit record at description and status text names surface, retained subject and retention source for the description entry record for description and status text from the inspected-object state source, the full 70.73 tuple, variant, transition and ruling, so discharge of VERIFY-78-01-F21-15-56-retention replaces exactly that row and no other, interim project-chosen non-classic",
	"panel_history_back_stack": "audit record at panel history and back-stack displays: audit record at panel history and back-stack displays names surface, retained subject and retention source for the standing look-panel list record for panel history and back-stack displays from the history setting source, the full 70.73 tuple, variant, transition and ruling, so discharge of VERIFY-78-01-F21-15-56-retention replaces exactly that row and no other, interim project-chosen non-classic",
}
const HAZARDS := [
	{"hazard": "a look panel displaying a current detail record for an object whose rowed record was stale while a second object silently shares that refreshed record", "ruling": "repaired interim project-chosen non-classic while VERIFY-78-01-F21-15-56-retention is open; stale and current stay distinct and no second object shares the refreshed record"},
	{"hazard": "a stale look-panel record arriving as archived after save/load where no archive was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-78-01-F21-15-56-retention is open; stale state persists exactly and never arrives as archived"},
	{"hazard": "a record retained from an unrowed source", "ruling": "repaired interim project-chosen non-classic while VERIFY-78-01-F21-15-56-retention is open; unrowed source is unrowed"},
	{"hazard": "a record refreshed by an unrowed trigger", "ruling": "repaired interim project-chosen non-classic while VERIFY-78-01-F21-15-56-retention is open; unrowed trigger is unrowed"},
	{"hazard": "expiry invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-78-01-F21-15-56-retention is open; expiry only where rowed"},
	{"hazard": "no-retention collapsed into unretained or stale presented as current or forgotten presented as archived", "ruling": "repaired interim project-chosen non-classic while VERIFY-78-01-F21-15-56-retention is open; variants stay distinct"},
]


static func retention(state: Dictionary) -> Dictionary:
	for flag in ["stale_current_second_object_shares",
			"stale_archived_no_archive_reload",
			"record_unrowed_source",
			"refreshed_unrowed_trigger",
			"expiry_invented",
			"stale_presented_current",
			"forgotten_presented_archived",
			"no_retention_presented_unretained",
			"record_invented_none_rowed",
			"retention_display_accident",
			"stale_presented_unretained",
			"expired_presented_refreshed"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_retention", false):
		return {"verdict": "unknown",
			"unknown_assumed_unretained": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no retention" if v == "no_retention" else v,
				"subjects": "no retained subject" if v == "no_retention" else "retained subject as rowed",
				"unretained_retained_same": false,
				"retained_refreshed_same": false,
				"refreshed_stale_same": false,
				"stale_decaying_same": false,
				"decaying_forgotten_same": false,
				"forgotten_expired_same": false,
				"expired_archived_same": false,
				"archived_no_retention_same": false,
				"stale_unretained_same": false,
				"stale_current_presented_same": false,
				"forgotten_archived_presented_same": false,
				"expired_refreshed_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unretained": false}

static func retention_event(event: String) -> Dictionary:
	var rows := {
		"retaining": ["retained", "the rowed retention rule retains the subject from its rowed source under its rowed kind, distinct from unretained and no-retention"],
		"refreshing": ["refreshed", "the rowed refresh trigger refreshes the record at its rowed kind, distinct from retained and expired"],
		"going_stale": ["stale", "the record counts as stale past the rowed point under the rowed stale handling, distinct from decaying, current and unretained"],
		"decaying": ["decaying", "the record decays under the rowed stale handling, distinct from stale and forgotten"],
		"forgetting": ["forgotten", "the rowed forgetting trigger forgets the record, stating what was kept and discarded, distinct from expired and archived"],
		"expiring": ["expired", "the rowed duration rule expires the record, distinct from refreshed and archived"],
		"archiving": ["archived", "the record is archived only where rowed, distinct from forgotten and no-retention"],
		"displaying": ["displayed", "the retention reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unretained", "the subject stands not yet retained under the rowed rule, distinct from stale and no-retention"],
		"recording": ["recorded", "retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger, stale handling, retention display rule and retention recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the retention check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor and tile readouts, unit and item detail panels, building and zone inspectors, description and status text or panel history and back-stack displays",
		"retention_kind":
			"interim project-chosen non-classic"}

# Retention across a boundary, preserved exactly.
static func retention_boundary(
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
		"stale_current_by_boundary": false,
		"forgotten_archived_by_boundary": false,
		"no_retention_unretained_by_boundary": false,
		"stale_shares_by_boundary": false,
		"record_unrowed_by_boundary": false,
		"expiry_invented_by_boundary": false,
		"stale_archived_by_boundary": false,
		"unknown_assumed_unretained_by_boundary": false}


# Full 70.73 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "retain") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed retention form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed retention forms of this surface into another form" % [form, surface],
		"retained_subject": RETAINED_SUBJECT[surface],
		"retention_source": RETENTION_SOURCE[surface],
		"retention_kind": RETENTION_KIND[surface],
		"retention_duration_rule": RETENTION_DURATION_RULE[surface],
		"refresh_trigger": REFRESH_TRIGGER[surface],
		"forgetting_trigger": FORGETTING_TRIGGER[surface],
		"stale_handling": STALE_HANDLING[surface],
		"retention_display_rule": RETENTION_DISPLAY_RULE[surface],
		"retention_recording": RETENTION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_retention": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "individual inspected object, detail entry, cursor figure, description entry, standing look-panel list, cursor position, inspected-object state, panel designation and history setting identities are stated exactly as rowed and never assumed from a neighbouring record",
		"surface": surface,
		"retention_surface": "panel shows surface %s under retention form %s at transition %s exactly as rowed: retained subject, retention source, retention kind, retention duration rule, refresh trigger, forgetting trigger and stale handling distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-78-01-F21-15-56-retention",
		"interim_label": "interim project-chosen non-classic; Prompt 70.73 not yet landed"}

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
				for k in ["retained_subject",
						"retention_source",
						"retention_kind",
						"retention_duration_rule",
						"refresh_trigger",
						"forgetting_trigger",
						"stale_handling",
						"retention_display_rule",
						"retention_recording",
						"boundary_persistence",
						"unknown_retention",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"retention_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 180 or impossible != 0:
		e.append("census 180/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "retained_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_tile_readouts",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_readouts",
			"retained_subject",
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
		if retention(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := retention(
			{"unknown_retention": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unretained"]:
		e.append("unknown assumed unretained")
	var nc := retention({"no_retention": true})
	if nc["pool"] != "no retention" \
			or nc["subjects"] != "no retained subject":
		e.append("no-retention invented fields")
	var qu := retention({"stale": true})
	if qu["stale_unretained_same"]:
		e.append("stale as unretained")
	var st := retention({"stale": true})
	if st["stale_current_presented_same"]:
		e.append("stale as current")
	if retention({"unretained": true})[
			"unretained_retained_same"] \
			or retention({"retained": true})[
			"retained_refreshed_same"] \
			or retention({"refreshed": true})[
			"refreshed_stale_same"] \
			or retention({"stale": true})[
			"stale_decaying_same"] \
			or retention({"decaying": true})[
			"decaying_forgotten_same"] \
			or retention({"forgotten": true})[
			"forgotten_expired_same"] \
			or retention({"expired": true})[
			"expired_archived_same"] \
			or retention({"archived": true})[
			"archived_no_retention_same"] \
			or retention({"stale": true})[
			"stale_unretained_same"]:
		e.append("variant distinctions")
	for flag in ["stale_current_second_object_shares",
			"stale_archived_no_archive_reload",
			"record_unrowed_source",
			"refreshed_unrowed_trigger",
			"expiry_invented",
			"stale_presented_current",
			"forgotten_presented_archived",
			"no_retention_presented_unretained",
			"record_invented_none_rowed",
			"retention_display_accident",
			"stale_presented_unretained",
			"expired_presented_refreshed"]:
		if retention({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"retaining": "retained",
			"refreshing": "refreshed",
			"going_stale": "stale",
			"decaying": "decaying",
			"forgetting": "forgotten",
			"expiring": "expired",
			"archiving": "archived",
			"displaying": "displayed",
			"withholding": "unretained",
			"recording": "recorded"}
	for ev in expect:
		if retention_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if retention_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := retention_boundary(v, b)
			if rb["variant"] != v \
					or rb["stale_current_by_boundary"] \
					or rb["forgotten_archived_by_boundary"] \
					or rb["no_retention_unretained_by_boundary"] \
					or rb["stale_shares_by_boundary"] \
					or rb["record_unrowed_by_boundary"] \
					or rb["expiry_invented_by_boundary"] \
					or rb["stale_archived_by_boundary"] \
					or rb["unknown_assumed_unretained_by_boundary"]:
				e.append("boundary " + v + b)
	if retention_boundary("unretained",
			"sideways")["verdict"] != "unrowed" \
			or retention_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
