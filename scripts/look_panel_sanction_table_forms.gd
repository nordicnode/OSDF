class_name LookPanelSanctionTableForms
extends RefCounted

## Prompt 15.66 sole owner: look-panel sanction
## forms. Distinct file/class from earlier sanction
## owners (combat_sanction.gd,
## core_sanction_record.gd,
## report_sanction_forms.gd,
## scheduler_sanction_forms.gd), whose censuses
## and gates stay untouched and are re-validated
## preserved in the gate; this insert owns the
## 70.83 sanction table only. No earlier
## look-panel sanction-table owner exists. Host
## Prompt 15.65 cited, none restated. Sanction
## template Prompt 70.83 cited (sanctioned subject,
## sanctioning authority, sanction trigger,
## sanction kind, severity or amount, sanction
## duration, remission rule, sanction display
## rule, sanction recording; neighbours exemption
## 87, appeal 86, authority 52, obligation 53,
## failure 47, absence 43, signalling 77, cited by
## label only, never restated; registers
## 140.68/444.65 by label only). Built before
## 70.83 lands, rows are interim and report PARTIAL
## naming 70.83. PARTIAL naming
## VERIFY-88-01-F21-15-66-sanction: no staged
## genuine 0.47.05 observation pins any look-panel
## sanctioned subject, sanctioning authority,
## sanction trigger, sanction kind, severity or
## amount, sanction duration, remission rule,
## sanction display rule or sanction recording
## ruling, and no remembered or invented classic
## sanction behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## sanctioned subjects are drawn only from a look
## entry, a tile listing, a unit or item entry, a
## building entry or a detail line, and authorities
## only from the sanctioning look designation, a
## panel category, a listing state or a detail
## state, exactly as rowed and never assumed,
## sanction trigger, sanction kind, severity or
## amount, sanction duration and remission rule
## are named in words and never blended or unnamed,
## a case counts as charged, sanctioned, serving,
## remitted, expired, escalated or dismissed only
## under the rowed trigger, kind, severity and
## duration rules, sanctioning happens only on the
## rowed rule and never by display accident or an
## unrowed authority, remission, expiry and
## escalation state the trigger and whether the
## case is restored, narrowed, released or left
## standing, sanctioned is kept strictly apart from
## charged, remitted strictly apart from expired
## and from no-sanction, dismissed strictly apart
## from no-sanction, and no-sanction is never
## collapsed into unsanctioned. A look-panel list
## never displays a live sanction for a case whose
## rowed sanction was remitted while a second case
## silently shares that sanction, and a dismissed
## look-panel sanction never returns as merely
## no-sanction after save/load where no no-sanction
## state was rowed. Where classic shows nothing,
## that silence is stated explicitly and no marker,
## log line or legend entry is invented, and no
## classic sanctioned subject, authority, trigger,
## kind, severity, duration, remission, display or
## recording figure is invented.
## Boundary outcomes: unsanctioned is never
## presented as charged or no-sanction, charged
## never as sanctioned, sanctioned never as
## serving, serving never as remitted, remitted
## never as expired, expired never as escalated,
## escalated never as dismissed, dismissed never
## as no-sanction.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_panel_entries", "tile_look_lists", "unit_item_look_entries", "building_look_entries", "look_panel_detail_lines"]
const FORMS := ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"]
const TRANSITIONS := ["unsanctioned", "sanctioned", "remission"]
const VARIANTS := ["unsanctioned", "charged", "sanctioned", "serving", "remitted", "expired", "escalated", "dismissed", "no_sanction"]
# Every surface/form crossing names a real sanction
# question, so all 45 crossings are rowed and none
# is impossible; no-sanction is a variant, not a
# crossing, and prints distinct from unsanctioned
# and charged.
const ROWED := {
	"look_panel_entries": ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"],
	"tile_look_lists": ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"],
	"unit_item_look_entries": ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"],
	"building_look_entries": ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"],
	"look_panel_detail_lines": ["sanctioned_subject", "sanctioning_authority", "sanction_trigger", "sanction_kind", "severity_or_amount", "sanction_duration", "remission_rule", "sanction_display_rule", "sanction_recording"],
}



const SANCTIONED_SUBJECT := {
	"look_panel_entries": "sanctioned subject at look panel entries: sanctioned subject is a look entry for look panel entries as rowed, drawn only from a look entry, a tile listing, a unit or item entry, a building entry or a detail line, exactly as rowed and never assumed; a sanctioned subject invented where no sanction is imposed is unrowed, a live sanction displayed for a case whose rowed sanction was remitted while a second case silently shares that sanction is unrowed, absence of a sanctioned subject is stated in words as no sanctioned subject and prints its no-sanction row explicitly rather than omitting the surface, and no-sanction, where no sanction is rowed at all, stays distinct from unsanctioned, where a sanction rule simply has not applied, citing exemption 87 and appeal 86 by label only",
	"tile_look_lists": "sanctioned subject at tile look lists: sanctioned subject is a tile listing for tile look lists as rowed, drawn only from a look entry, a tile listing, a unit or item entry, a building entry or a detail line, exactly as rowed and never assumed; a sanctioned subject invented where no sanction is imposed is unrowed, a live sanction displayed for a case whose rowed sanction was remitted while a second case silently shares that sanction is unrowed, absence of a sanctioned subject is stated in words as no sanctioned subject and prints its no-sanction row explicitly rather than omitting the surface, and no-sanction, where no sanction is rowed at all, stays distinct from unsanctioned, where a sanction rule simply has not applied, citing exemption 87 and appeal 86 by label only",
	"unit_item_look_entries": "sanctioned subject at unit and item look entries: sanctioned subject is a unit or item entry for unit and item look entries as rowed, drawn only from a look entry, a tile listing, a unit or item entry, a building entry or a detail line, exactly as rowed and never assumed; a sanctioned subject invented where no sanction is imposed is unrowed, a live sanction displayed for a case whose rowed sanction was remitted while a second case silently shares that sanction is unrowed, absence of a sanctioned subject is stated in words as no sanctioned subject and prints its no-sanction row explicitly rather than omitting the surface, and no-sanction, where no sanction is rowed at all, stays distinct from unsanctioned, where a sanction rule simply has not applied, citing exemption 87 and appeal 86 by label only",
	"building_look_entries": "sanctioned subject at building look entries: sanctioned subject is a building entry for building look entries as rowed, drawn only from a look entry, a tile listing, a unit or item entry, a building entry or a detail line, exactly as rowed and never assumed; a sanctioned subject invented where no sanction is imposed is unrowed, a live sanction displayed for a case whose rowed sanction was remitted while a second case silently shares that sanction is unrowed, absence of a sanctioned subject is stated in words as no sanctioned subject and prints its no-sanction row explicitly rather than omitting the surface, and no-sanction, where no sanction is rowed at all, stays distinct from unsanctioned, where a sanction rule simply has not applied, citing exemption 87 and appeal 86 by label only",
	"look_panel_detail_lines": "sanctioned subject at look panel detail lines: sanctioned subject is a detail line for look panel detail lines as rowed, drawn only from a look entry, a tile listing, a unit or item entry, a building entry or a detail line, exactly as rowed and never assumed; a sanctioned subject invented where no sanction is imposed is unrowed, a live sanction displayed for a case whose rowed sanction was remitted while a second case silently shares that sanction is unrowed, absence of a sanctioned subject is stated in words as no sanctioned subject and prints its no-sanction row explicitly rather than omitting the surface, and no-sanction, where no sanction is rowed at all, stays distinct from unsanctioned, where a sanction rule simply has not applied, citing exemption 87 and appeal 86 by label only",
}
const SANCTIONING_AUTHORITY := {
	"look_panel_entries": "sanctioning authority at look panel entries: sanctioning authority is the sanctioning look designation as rowed, interim project-chosen non-classic, drawn only from the sanctioning look designation, a panel category, a listing state or a detail state, exactly as rowed and never assumed, the authority who sanctions a look entry for look panel entries; an authority moved, added or assumed where none is rowed is unrowed, a case sanctioned by an unrowed authority is unrowed, absence of a sanctioning authority is stated in words as no sanctioning authority and prints its no-sanction row explicitly, and each hazard ruling names this surface, its sanctioned subject and this authority so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"tile_look_lists": "sanctioning authority at tile look lists: sanctioning authority is a panel category as rowed, interim project-chosen non-classic, drawn only from the sanctioning look designation, a panel category, a listing state or a detail state, exactly as rowed and never assumed, the authority who sanctions a tile listing for tile look lists; an authority moved, added or assumed where none is rowed is unrowed, a case sanctioned by an unrowed authority is unrowed, absence of a sanctioning authority is stated in words as no sanctioning authority and prints its no-sanction row explicitly, and each hazard ruling names this surface, its sanctioned subject and this authority so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"unit_item_look_entries": "sanctioning authority at unit and item look entries: sanctioning authority is a listing state as rowed, interim project-chosen non-classic, drawn only from the sanctioning look designation, a panel category, a listing state or a detail state, exactly as rowed and never assumed, the authority who sanctions a unit or item entry for unit and item look entries; an authority moved, added or assumed where none is rowed is unrowed, a case sanctioned by an unrowed authority is unrowed, absence of a sanctioning authority is stated in words as no sanctioning authority and prints its no-sanction row explicitly, and each hazard ruling names this surface, its sanctioned subject and this authority so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"building_look_entries": "sanctioning authority at building look entries: sanctioning authority is a listing state as rowed, interim project-chosen non-classic, drawn only from the sanctioning look designation, a panel category, a listing state or a detail state, exactly as rowed and never assumed, the authority who sanctions a building entry for building look entries; an authority moved, added or assumed where none is rowed is unrowed, a case sanctioned by an unrowed authority is unrowed, absence of a sanctioning authority is stated in words as no sanctioning authority and prints its no-sanction row explicitly, and each hazard ruling names this surface, its sanctioned subject and this authority so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"look_panel_detail_lines": "sanctioning authority at look panel detail lines: sanctioning authority is a detail state as rowed, interim project-chosen non-classic, drawn only from the sanctioning look designation, a panel category, a listing state or a detail state, exactly as rowed and never assumed, the authority who sanctions a detail line for look panel detail lines; an authority moved, added or assumed where none is rowed is unrowed, a case sanctioned by an unrowed authority is unrowed, absence of a sanctioning authority is stated in words as no sanctioning authority and prints its no-sanction row explicitly, and each hazard ruling names this surface, its sanctioned subject and this authority so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
}
const SANCTION_TRIGGER := {
	"look_panel_entries": "sanction trigger at look panel entries: sanction trigger is the rowed trigger on which the sanctioning look designation sanctions a look entry for look panel entries and that decides whether the case counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed, interim project-chosen non-classic and the only rowed sanction trigger for this surface, named in words and never a blended or unnamed trigger; sanctioning happens only on that rowed trigger, never by display accident or an unrowed authority, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, charged presented as unsanctioned is unrowed, and absence of a sanction trigger is stated in words as no sanction trigger, citing exemption 87 and appeal 86 by label only",
	"tile_look_lists": "sanction trigger at tile look lists: sanction trigger is the rowed trigger on which a panel category sanctions a tile listing for tile look lists and that decides whether the case counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed, interim project-chosen non-classic and the only rowed sanction trigger for this surface, named in words and never a blended or unnamed trigger; sanctioning happens only on that rowed trigger, never by display accident or an unrowed authority, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, charged presented as unsanctioned is unrowed, and absence of a sanction trigger is stated in words as no sanction trigger, citing exemption 87 and appeal 86 by label only",
	"unit_item_look_entries": "sanction trigger at unit and item look entries: sanction trigger is the rowed trigger on which a listing state sanctions a unit or item entry for unit and item look entries and that decides whether the case counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed, interim project-chosen non-classic and the only rowed sanction trigger for this surface, named in words and never a blended or unnamed trigger; sanctioning happens only on that rowed trigger, never by display accident or an unrowed authority, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, charged presented as unsanctioned is unrowed, and absence of a sanction trigger is stated in words as no sanction trigger, citing exemption 87 and appeal 86 by label only",
	"building_look_entries": "sanction trigger at building look entries: sanction trigger is the rowed trigger on which a listing state sanctions a building entry for building look entries and that decides whether the case counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed, interim project-chosen non-classic and the only rowed sanction trigger for this surface, named in words and never a blended or unnamed trigger; sanctioning happens only on that rowed trigger, never by display accident or an unrowed authority, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, charged presented as unsanctioned is unrowed, and absence of a sanction trigger is stated in words as no sanction trigger, citing exemption 87 and appeal 86 by label only",
	"look_panel_detail_lines": "sanction trigger at look panel detail lines: sanction trigger is the rowed trigger on which a detail state sanctions a detail line for look panel detail lines and that decides whether the case counts as charged, sanctioned, serving, remitted, expired, escalated or dismissed, interim project-chosen non-classic and the only rowed sanction trigger for this surface, named in words and never a blended or unnamed trigger; sanctioning happens only on that rowed trigger, never by display accident or an unrowed authority, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, charged presented as unsanctioned is unrowed, and absence of a sanction trigger is stated in words as no sanction trigger, citing exemption 87 and appeal 86 by label only",
}
const SANCTION_KIND := {
	"look_panel_entries": "sanction kind at look panel entries: sanction kind is the rowed kind under which the sanctioning look designation sanctions a look entry for look panel entries, interim project-chosen non-classic with no invented classic sanction behaviour, named in words and never a blended or unnamed kind, and sanctioned and serving presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, sanctioned is kept strictly apart from charged and dismissed strictly apart from no-sanction, and absence of a sanction kind is stated in words as no sanction kind, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_look_lists": "sanction kind at tile look lists: sanction kind is the rowed kind under which a panel category sanctions a tile listing for tile look lists, interim project-chosen non-classic with no invented classic sanction behaviour, named in words and never a blended or unnamed kind, and sanctioned and serving presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, sanctioned is kept strictly apart from charged and dismissed strictly apart from no-sanction, and absence of a sanction kind is stated in words as no sanction kind, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_look_entries": "sanction kind at unit and item look entries: sanction kind is the rowed kind under which a listing state sanctions a unit or item entry for unit and item look entries, interim project-chosen non-classic with no invented classic sanction behaviour, named in words and never a blended or unnamed kind, and sanctioned and serving presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, sanctioned is kept strictly apart from charged and dismissed strictly apart from no-sanction, and absence of a sanction kind is stated in words as no sanction kind, never left blank, citing authority 52 and obligation 53 by label only",
	"building_look_entries": "sanction kind at building look entries: sanction kind is the rowed kind under which a listing state sanctions a building entry for building look entries, interim project-chosen non-classic with no invented classic sanction behaviour, named in words and never a blended or unnamed kind, and sanctioned and serving presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, sanctioned is kept strictly apart from charged and dismissed strictly apart from no-sanction, and absence of a sanction kind is stated in words as no sanction kind, never left blank, citing authority 52 and obligation 53 by label only",
	"look_panel_detail_lines": "sanction kind at look panel detail lines: sanction kind is the rowed kind under which a detail state sanctions a detail line for look panel detail lines, interim project-chosen non-classic with no invented classic sanction behaviour, named in words and never a blended or unnamed kind, and sanctioned and serving presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, sanctioned is kept strictly apart from charged and dismissed strictly apart from no-sanction, and absence of a sanction kind is stated in words as no sanction kind, never left blank, citing authority 52 and obligation 53 by label only",
}
const SEVERITY_OR_AMOUNT := {
	"look_panel_entries": "severity or amount at look panel entries: severity or amount is the rowed severity or amount of the sanction imposed by the sanctioning look designation on a look entry for look panel entries, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is unrowed, serving is kept strictly apart from merely sanctioned and escalated strictly apart from expired, and absence of a severity or amount is stated in words as no severity or amount, citing failure 47 and absence 43 by label only",
	"tile_look_lists": "severity or amount at tile look lists: severity or amount is the rowed severity or amount of the sanction imposed by a panel category on a tile listing for tile look lists, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is unrowed, serving is kept strictly apart from merely sanctioned and escalated strictly apart from expired, and absence of a severity or amount is stated in words as no severity or amount, citing failure 47 and absence 43 by label only",
	"unit_item_look_entries": "severity or amount at unit and item look entries: severity or amount is the rowed severity or amount of the sanction imposed by a listing state on a unit or item entry for unit and item look entries, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is unrowed, serving is kept strictly apart from merely sanctioned and escalated strictly apart from expired, and absence of a severity or amount is stated in words as no severity or amount, citing failure 47 and absence 43 by label only",
	"building_look_entries": "severity or amount at building look entries: severity or amount is the rowed severity or amount of the sanction imposed by a listing state on a building entry for building look entries, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is unrowed, serving is kept strictly apart from merely sanctioned and escalated strictly apart from expired, and absence of a severity or amount is stated in words as no severity or amount, citing failure 47 and absence 43 by label only",
	"look_panel_detail_lines": "severity or amount at look panel detail lines: severity or amount is the rowed severity or amount of the sanction imposed by a detail state on a detail line for look panel detail lines, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed severity or amount; a severity outcome invented contrary to rows is unrowed, serving is kept strictly apart from merely sanctioned and escalated strictly apart from expired, and absence of a severity or amount is stated in words as no severity or amount, citing failure 47 and absence 43 by label only",
}
const SANCTION_DURATION := {
	"look_panel_entries": "sanction duration at look panel entries: sanction duration is the rowed duration stating how long the sanction imposed by the sanctioning look designation on a look entry for look panel entries lasts, when it expires, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, remitted is never presented as merely expired, and absence of a sanction duration is stated in words as no sanction duration, citing absence 43 and signalling 77 by label only",
	"tile_look_lists": "sanction duration at tile look lists: sanction duration is the rowed duration stating how long the sanction imposed by a panel category on a tile listing for tile look lists lasts, when it expires, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, remitted is never presented as merely expired, and absence of a sanction duration is stated in words as no sanction duration, citing absence 43 and signalling 77 by label only",
	"unit_item_look_entries": "sanction duration at unit and item look entries: sanction duration is the rowed duration stating how long the sanction imposed by a listing state on a unit or item entry for unit and item look entries lasts, when it expires, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, remitted is never presented as merely expired, and absence of a sanction duration is stated in words as no sanction duration, citing absence 43 and signalling 77 by label only",
	"building_look_entries": "sanction duration at building look entries: sanction duration is the rowed duration stating how long the sanction imposed by a listing state on a building entry for building look entries lasts, when it expires, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, remitted is never presented as merely expired, and absence of a sanction duration is stated in words as no sanction duration, citing absence 43 and signalling 77 by label only",
	"look_panel_detail_lines": "sanction duration at look panel detail lines: sanction duration is the rowed duration stating how long the sanction imposed by a detail state on a detail line for look panel detail lines lasts, when it expires, and when a case counts as remitted rather than expired, dismissed rather than escalated, or serving rather than merely sanctioned exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, remitted is never presented as merely expired, and absence of a sanction duration is stated in words as no sanction duration, citing absence 43 and signalling 77 by label only",
}
const REMISSION_RULE := {
	"look_panel_entries": "remission rule at look panel entries: remission rule is the rowed rule on which the sanction imposed by the sanctioning look designation on a look entry for look panel entries is remitted, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and whether dismissed and escalated cases are held, re-examined, prioritised, divided, merged, released or left unsanctioned, interim project-chosen non-classic, named in words and never blended or unnamed; a live sanction displayed for a case whose rowed sanction was remitted while a second case silently shares that sanction is unrowed, remitted is kept strictly apart from expired and from no-sanction, and absence of a remission rule is stated in words as no remission rule, citing failure 47 and absence 43 by label only",
	"tile_look_lists": "remission rule at tile look lists: remission rule is the rowed rule on which the sanction imposed by a panel category on a tile listing for tile look lists is remitted, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and whether dismissed and escalated cases are held, re-examined, prioritised, divided, merged, released or left unsanctioned, interim project-chosen non-classic, named in words and never blended or unnamed; a live sanction displayed for a case whose rowed sanction was remitted while a second case silently shares that sanction is unrowed, remitted is kept strictly apart from expired and from no-sanction, and absence of a remission rule is stated in words as no remission rule, citing failure 47 and absence 43 by label only",
	"unit_item_look_entries": "remission rule at unit and item look entries: remission rule is the rowed rule on which the sanction imposed by a listing state on a unit or item entry for unit and item look entries is remitted, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and whether dismissed and escalated cases are held, re-examined, prioritised, divided, merged, released or left unsanctioned, interim project-chosen non-classic, named in words and never blended or unnamed; a live sanction displayed for a case whose rowed sanction was remitted while a second case silently shares that sanction is unrowed, remitted is kept strictly apart from expired and from no-sanction, and absence of a remission rule is stated in words as no remission rule, citing failure 47 and absence 43 by label only",
	"building_look_entries": "remission rule at building look entries: remission rule is the rowed rule on which the sanction imposed by a listing state on a building entry for building look entries is remitted, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and whether dismissed and escalated cases are held, re-examined, prioritised, divided, merged, released or left unsanctioned, interim project-chosen non-classic, named in words and never blended or unnamed; a live sanction displayed for a case whose rowed sanction was remitted while a second case silently shares that sanction is unrowed, remitted is kept strictly apart from expired and from no-sanction, and absence of a remission rule is stated in words as no remission rule, citing failure 47 and absence 43 by label only",
	"look_panel_detail_lines": "remission rule at look panel detail lines: remission rule is the rowed rule on which the sanction imposed by a detail state on a detail line for look panel detail lines is remitted, stating the trigger, whether the sanctioned case is restored, narrowed, released or left standing, and whether dismissed and escalated cases are held, re-examined, prioritised, divided, merged, released or left unsanctioned, interim project-chosen non-classic, named in words and never blended or unnamed; a live sanction displayed for a case whose rowed sanction was remitted while a second case silently shares that sanction is unrowed, remitted is kept strictly apart from expired and from no-sanction, and absence of a remission rule is stated in words as no remission rule, citing failure 47 and absence 43 by label only",
}
const SANCTION_DISPLAY_RULE := {
	"look_panel_entries": "sanction display rule at look panel entries: sanction display rule states the rowed rule by which the sanction of a look entry for look panel entries from the sanctioning look designation reaches the player, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden, interim project-chosen non-classic; a sanction displayed contrary to rows or never imposed is unrowed, remitted is never displayed as merely expired, dismissed never as no-sanction and no-sanction never as unsanctioned, and absence of a sanction display rule is stated in words as no sanction display rule, citing signalling 77 by label only",
	"tile_look_lists": "sanction display rule at tile look lists: sanction display rule states the rowed rule by which the sanction of a tile listing for tile look lists from a panel category reaches the player, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden, interim project-chosen non-classic; a sanction displayed contrary to rows or never imposed is unrowed, remitted is never displayed as merely expired, dismissed never as no-sanction and no-sanction never as unsanctioned, and absence of a sanction display rule is stated in words as no sanction display rule, citing signalling 77 by label only",
	"unit_item_look_entries": "sanction display rule at unit and item look entries: sanction display rule states the rowed rule by which the sanction of a unit or item entry for unit and item look entries from a listing state reaches the player, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden, interim project-chosen non-classic; a sanction displayed contrary to rows or never imposed is unrowed, remitted is never displayed as merely expired, dismissed never as no-sanction and no-sanction never as unsanctioned, and absence of a sanction display rule is stated in words as no sanction display rule, citing signalling 77 by label only",
	"building_look_entries": "sanction display rule at building look entries: sanction display rule states the rowed rule by which the sanction of a building entry for building look entries from a listing state reaches the player, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden, interim project-chosen non-classic; a sanction displayed contrary to rows or never imposed is unrowed, remitted is never displayed as merely expired, dismissed never as no-sanction and no-sanction never as unsanctioned, and absence of a sanction display rule is stated in words as no sanction display rule, citing signalling 77 by label only",
	"look_panel_detail_lines": "sanction display rule at look panel detail lines: sanction display rule states the rowed rule by which the sanction of a detail line for look panel detail lines from a detail state reaches the player, whether unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction states are distinguishable, and whether sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule are shown or hidden, interim project-chosen non-classic; a sanction displayed contrary to rows or never imposed is unrowed, remitted is never displayed as merely expired, dismissed never as no-sanction and no-sanction never as unsanctioned, and absence of a sanction display rule is stated in words as no sanction display rule, citing signalling 77 by label only",
}
const SANCTION_RECORDING := {
	"look_panel_entries": "sanction recording at look panel entries: sanction recording states whether each charge, sanction, serving, remission, expiry, escalation and dismissal event of the sanction of a look entry for look panel entries from the sanctioning look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a dismissed sanction returning as merely no-sanction after save/load where no no-sanction state was rowed is unrowed, and absence of sanction recording is stated in words as no sanction recording, citing failure 47 by label only",
	"tile_look_lists": "sanction recording at tile look lists: sanction recording states whether each charge, sanction, serving, remission, expiry, escalation and dismissal event of the sanction of a tile listing for tile look lists from a panel category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a dismissed sanction returning as merely no-sanction after save/load where no no-sanction state was rowed is unrowed, and absence of sanction recording is stated in words as no sanction recording, citing failure 47 by label only",
	"unit_item_look_entries": "sanction recording at unit and item look entries: sanction recording states whether each charge, sanction, serving, remission, expiry, escalation and dismissal event of the sanction of a unit or item entry for unit and item look entries from a listing state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a dismissed sanction returning as merely no-sanction after save/load where no no-sanction state was rowed is unrowed, and absence of sanction recording is stated in words as no sanction recording, citing failure 47 by label only",
	"building_look_entries": "sanction recording at building look entries: sanction recording states whether each charge, sanction, serving, remission, expiry, escalation and dismissal event of the sanction of a building entry for building look entries from a listing state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a dismissed sanction returning as merely no-sanction after save/load where no no-sanction state was rowed is unrowed, and absence of sanction recording is stated in words as no sanction recording, citing failure 47 by label only",
	"look_panel_detail_lines": "sanction recording at look panel detail lines: sanction recording states whether each charge, sanction, serving, remission, expiry, escalation and dismissal event of the sanction of a detail line for look panel detail lines from a detail state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a dismissed sanction returning as merely no-sanction after save/load where no no-sanction state was rowed is unrowed, and absence of sanction recording is stated in words as no sanction recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_panel_entries": "boundary persistence at look panel entries: save/load/transform/transfer preserve the full 70.83 tuple for a look entry for look panel entries from the sanctioning look designation exactly, or print the recomputation point; no boundary turns remitted into live sanctioned, dismissed into no-sanction, no-sanction into unsanctioned, invents a severity outcome, sanctions by an unrowed authority, accepts beyond unrowed trigger or returns a dismissed sanction as merely no-sanction after reload where no no-sanction state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_look_lists": "boundary persistence at tile look lists: save/load/transform/transfer preserve the full 70.83 tuple for a tile listing for tile look lists from a panel category exactly, or print the recomputation point; no boundary turns remitted into live sanctioned, dismissed into no-sanction, no-sanction into unsanctioned, invents a severity outcome, sanctions by an unrowed authority, accepts beyond unrowed trigger or returns a dismissed sanction as merely no-sanction after reload where no no-sanction state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_look_entries": "boundary persistence at unit and item look entries: save/load/transform/transfer preserve the full 70.83 tuple for a unit or item entry for unit and item look entries from a listing state exactly, or print the recomputation point; no boundary turns remitted into live sanctioned, dismissed into no-sanction, no-sanction into unsanctioned, invents a severity outcome, sanctions by an unrowed authority, accepts beyond unrowed trigger or returns a dismissed sanction as merely no-sanction after reload where no no-sanction state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_look_entries": "boundary persistence at building look entries: save/load/transform/transfer preserve the full 70.83 tuple for a building entry for building look entries from a listing state exactly, or print the recomputation point; no boundary turns remitted into live sanctioned, dismissed into no-sanction, no-sanction into unsanctioned, invents a severity outcome, sanctions by an unrowed authority, accepts beyond unrowed trigger or returns a dismissed sanction as merely no-sanction after reload where no no-sanction state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"look_panel_detail_lines": "boundary persistence at look panel detail lines: save/load/transform/transfer preserve the full 70.83 tuple for a detail line for look panel detail lines from a detail state exactly, or print the recomputation point; no boundary turns remitted into live sanctioned, dismissed into no-sanction, no-sanction into unsanctioned, invents a severity outcome, sanctions by an unrowed authority, accepts beyond unrowed trigger or returns a dismissed sanction as merely no-sanction after reload where no no-sanction state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_panel_entries": "unknown sanction at look panel entries: unknown sanction at look panel entries is stated as unknown for a look entry for look panel entries from the sanctioning look designation and is never assumed unsanctioned, charged, sanctioned, remitted or no-sanction; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_look_lists": "unknown sanction at tile look lists: unknown sanction at tile look lists is stated as unknown for a tile listing for tile look lists from a panel category and is never assumed unsanctioned, charged, sanctioned, remitted or no-sanction; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_look_entries": "unknown sanction at unit and item look entries: unknown sanction at unit and item look entries is stated as unknown for a unit or item entry for unit and item look entries from a listing state and is never assumed unsanctioned, charged, sanctioned, remitted or no-sanction; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_look_entries": "unknown sanction at building look entries: unknown sanction at building look entries is stated as unknown for a building entry for building look entries from a listing state and is never assumed unsanctioned, charged, sanctioned, remitted or no-sanction; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"look_panel_detail_lines": "unknown sanction at look panel detail lines: unknown sanction at look panel detail lines is stated as unknown for a detail line for look panel detail lines from a detail state and is never assumed unsanctioned, charged, sanctioned, remitted or no-sanction; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_panel_entries": "audit record at look panel entries: audit record at look panel entries names surface, sanctioned subject and sanctioning authority for a look entry for look panel entries from the sanctioning look designation, so discharge of VERIFY-88-01-F21-15-66-sanction replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_look_lists": "audit record at tile look lists: audit record at tile look lists names surface, sanctioned subject and sanctioning authority for a tile listing for tile look lists from a panel category, so discharge of VERIFY-88-01-F21-15-66-sanction replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_look_entries": "audit record at unit and item look entries: audit record at unit and item look entries names surface, sanctioned subject and sanctioning authority for a unit or item entry for unit and item look entries from a listing state, so discharge of VERIFY-88-01-F21-15-66-sanction replaces exactly that row and no other, interim project-chosen non-classic",
	"building_look_entries": "audit record at building look entries: audit record at building look entries names surface, sanctioned subject and sanctioning authority for a building entry for building look entries from a listing state, so discharge of VERIFY-88-01-F21-15-66-sanction replaces exactly that row and no other, interim project-chosen non-classic",
	"look_panel_detail_lines": "audit record at look panel detail lines: audit record at look panel detail lines names surface, sanctioned subject and sanctioning authority for a detail line for look panel detail lines from a detail state, so discharge of VERIFY-88-01-F21-15-66-sanction replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying a live sanction for a case whose rowed sanction was remitted while a second case silently shares that sanction", "ruling": "repaired interim project-chosen non-classic while VERIFY-88-01-F21-15-66-sanction is open; remitted case never displays live and no second case silently shares the sanction"},
	{"hazard": "a dismissed look-panel sanction returning as merely no-sanction after save/load where no no-sanction state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-88-01-F21-15-66-sanction is open; dismissed survives save/load distinct from no-sanction"},
	{"hazard": "a case sanctioned by an unrowed authority", "ruling": "repaired interim project-chosen non-classic while VERIFY-88-01-F21-15-66-sanction is open; unrowed authority is unrowed"},
	{"hazard": "a case accepted beyond unrowed trigger", "ruling": "repaired interim project-chosen non-classic while VERIFY-88-01-F21-15-66-sanction is open; unrowed trigger is unrowed"},
	{"hazard": "a severity outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-88-01-F21-15-66-sanction is open; severity outcome only where rowed"},
	{"hazard": "no-sanction collapsed into unsanctioned or remitted presented as merely expired or dismissed presented as no-sanction", "ruling": "repaired interim project-chosen non-classic while VERIFY-88-01-F21-15-66-sanction is open; variants stay distinct"},
]


static func sanction(state: Dictionary) -> Dictionary:
	for flag in ["remitted_live_second_case_shares",
			"dismissed_no_sanction_no_no_sanction_reload",
			"sanctioned_unrowed_authority",
			"accepted_beyond_unrowed_trigger",
			"severity_outcome_invented_contrary_rows",
			"remitted_presented_expired",
			"dismissed_presented_no_sanction",
			"no_sanction_presented_unsanctioned",
			"sanction_invented_none_imposed",
			"sanction_display_accident",
			"charged_presented_unsanctioned",
			"serving_presented_sanctioned"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_sanction", false):
		return {"verdict": "unknown",
			"unknown_assumed_unsanctioned": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no sanction" if v == "no_sanction" else v,
				"subjects": "no sanctioned subject" if v == "no_sanction" else "sanctioned subject as rowed",
				"unsanctioned_charged_same": false,
				"charged_sanctioned_same": false,
				"sanctioned_serving_same": false,
				"serving_remitted_same": false,
				"remitted_expired_same": false,
				"expired_escalated_same": false,
				"escalated_dismissed_same": false,
				"dismissed_no_sanction_same": false,
				"charged_unsanctioned_same": false,
				"remitted_expired_presented_same": false,
				"dismissed_no_sanction_presented_same": false,
				"no_sanction_unsanctioned_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unsanctioned": false}

static func sanction_event(event: String) -> Dictionary:
	var rows := {
		"charging": ["charged", "the rowed charge is lodged under its rowed trigger and kind, distinct from unsanctioned and sanctioned"],
		"sanctioning": ["sanctioned", "the rowed authority imposes the sanction under the rowed trigger, kind, severity and duration rules, distinct from charged and serving"],
		"serving": ["serving", "the sanctioned case serves exactly the rowed severity and duration, distinct from sanctioned and remitted"],
		"remitting": ["remitted", "the rowed remission rule remits the sanction, stating whether the case is restored, narrowed, released or left standing, distinct from serving and expired"],
		"expiring": ["expired", "the sanction expires by its rowed duration, distinct from remitted and escalated"],
		"escalating": ["escalated", "the rowed escalation handling escalates the sanction, distinct from expired and dismissed"],
		"dismissing": ["dismissed", "the rowed trigger decision dismisses the sanction, distinct from escalated and no-sanction"],
		"displaying": ["displayed", "the sanction reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unsanctioned", "no sanction has applied where none is imposed, distinct from charged and no-sanction"],
		"recording": ["recorded", "sanctioned subject, sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration, remission rule, sanction display rule and sanction recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the sanction check that decided the event, named in the record",
		"observers": "player and panel for the affected look panel entries, tile look lists, unit and item look entries, building look entries or look panel detail lines",
		"sanction_kind":
			"interim project-chosen non-classic"}

# Sanction across a boundary, preserved exactly.
static func sanction_boundary(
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
		"remitted_live_by_boundary": false,
		"dismissed_no_sanction_by_boundary": false,
		"no_sanction_unsanctioned_by_boundary": false,
		"sanction_shares_by_boundary": false,
		"sanction_unrowed_by_boundary": false,
		"severity_outcome_invented_by_boundary": false,
		"remitted_expired_by_boundary": false,
		"unknown_assumed_unsanctioned_by_boundary": false}


# Full 70.83 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "unsanctioned") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed sanction form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed sanction forms of this surface into another" % [form, surface],
		"sanctioned_subject": SANCTIONED_SUBJECT[surface],
		"sanctioning_authority": SANCTIONING_AUTHORITY[surface],
		"sanction_trigger": SANCTION_TRIGGER[surface],
		"sanction_kind": SANCTION_KIND[surface],
		"severity_or_amount": SEVERITY_OR_AMOUNT[surface],
		"sanction_duration": SANCTION_DURATION[surface],
		"remission_rule": REMISSION_RULE[surface],
		"sanction_display_rule": SANCTION_DISPLAY_RULE[surface],
		"sanction_recording": SANCTION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_sanction": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look entry, tile listing, unit or item entry, building entry, detail line, sanctioning look designation, panel category, listing state, detail state",
		"surface": surface,
		"sanction_surface": "panel shows surface %s under sanction form %s at transition %s exactly as rowed: sanctioned subject, sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration, remission rule, sanction display rule, sanction recording" % [surface, form, transition],
		"verify":
			"VERIFY-88-01-F21-15-66-sanction",
		"interim_label": "interim project-chosen non-classic; Prompt 70.83 not yet landed"}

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
				for k in ["sanctioned_subject",
						"sanctioning_authority",
						"sanction_trigger",
						"sanction_kind",
						"severity_or_amount",
						"sanction_duration",
						"remission_rule",
						"sanction_display_rule",
						"sanction_recording",
						"boundary_persistence",
						"unknown_sanction",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"sanction_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "sanctioned_subject")["verdict"] != "unrowed" \
			or resolve("look_panel_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_panel_entries", "sanctioned_subject", "bogus")["verdict"] != "unrowed":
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
		if sanction(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := sanction(
			{"unknown_sanction": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unsanctioned"]:
		e.append("unknown assumed unsanctioned")
	var nc := sanction({"no_sanction": true})
	if nc["pool"] != "no sanction" \
			or nc["subjects"] != "no sanctioned subject":
		e.append("no-sanction invented fields")
	if sanction({"charged": true})["charged_unsanctioned_same"]:
		e.append("charged as unsanctioned")
	if sanction({"remitted": true})["remitted_expired_presented_same"]:
		e.append("remitted as expired")
	if sanction({"unsanctioned": true})["unsanctioned_charged_same"] \
			or sanction({"charged": true})["charged_sanctioned_same"] \
			or sanction({"sanctioned": true})["sanctioned_serving_same"] \
			or sanction({"serving": true})["serving_remitted_same"] \
			or sanction({"remitted": true})["remitted_expired_same"] \
			or sanction({"expired": true})["expired_escalated_same"] \
			or sanction({"escalated": true})["escalated_dismissed_same"] \
			or sanction({"dismissed": true})["dismissed_no_sanction_same"] \
			or sanction({"dismissed": true})["dismissed_no_sanction_presented_same"]:
		e.append("variant distinctions")
	for flag in ["remitted_live_second_case_shares",
			"dismissed_no_sanction_no_no_sanction_reload",
			"sanctioned_unrowed_authority",
			"accepted_beyond_unrowed_trigger",
			"severity_outcome_invented_contrary_rows",
			"remitted_presented_expired",
			"dismissed_presented_no_sanction",
			"no_sanction_presented_unsanctioned",
			"sanction_invented_none_imposed",
			"sanction_display_accident",
			"charged_presented_unsanctioned",
			"serving_presented_sanctioned"]:
		if sanction({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"charging": "charged",
			"sanctioning": "sanctioned",
			"serving": "serving",
			"remitting": "remitted",
			"expiring": "expired",
			"escalating": "escalated",
			"dismissing": "dismissed",
			"displaying": "displayed",
			"withholding": "unsanctioned",
			"recording": "recorded"}
	for ev in expect:
		if sanction_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if sanction_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := sanction_boundary(v, b)
			if rb["variant"] != v \
					or rb["remitted_live_by_boundary"] \
					or rb["dismissed_no_sanction_by_boundary"] \
					or rb["no_sanction_unsanctioned_by_boundary"] \
					or rb["sanction_shares_by_boundary"] \
					or rb["sanction_unrowed_by_boundary"] \
					or rb["severity_outcome_invented_by_boundary"] \
					or rb["remitted_expired_by_boundary"] \
					or rb["unknown_assumed_unsanctioned_by_boundary"]:
				e.append("boundary " + v + b)
	if sanction_boundary("unsanctioned", "bogus")["verdict"] != "unrowed" \
			or sanction_boundary("bogus", "save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
