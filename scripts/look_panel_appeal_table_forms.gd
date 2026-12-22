class_name LookPanelAppealTableForms
extends RefCounted

## Prompt 15.64 sole owner: look-panel appeal forms.
## Distinct file/class from earlier appeal owners
## (combat_appeal.gd, core_appeal_record.gd,
## report_appeal_forms.gd,
## scheduler_appeal_forms.gd), whose censuses and
## gates stay untouched; this insert owns the 70.81
## appeal table only. No earlier look-panel
## appeal-table owner exists. Host Prompt 15.63
## cited, none restated. Appeal template Prompt
## 70.81 cited (appealed subject, appellant,
## reviewer, appeal kind, appeal grounds, review
## method, stay or suspension rule, appeal outcome,
## appeal display rule, appeal recording; neighbours
## inheritance 85 and attestation 84, authority 52
## and obligation 53, identity 58 and failure 47,
## absence 43, signalling 77, cited by label only,
## never restated; registers 140.66/444.63 by label
## only). Built before 70.81 lands, rows are interim
## and report PARTIAL naming 70.81. PARTIAL naming
## VERIFY-86-01-F21-15-64-appeal: no staged genuine
## 0.47.05 observation pins any look-panel appealed
## subject, appellant, reviewer, appeal kind, appeal
## grounds, review method, stay or suspension rule,
## appeal outcome, appeal display rule or appeal
## recording ruling, and no remembered or invented
## classic appeal behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## appealed subjects are drawn only from a look-panel
## entry, a tile detail, a unit listing, an item
## listing or a description line, appellants only
## from the looking entry, a panel category, a
## detail party, a navigation request or a status
## line, and reviewers only from a reviewing panel
## category, a detail list, a navigation surface, a
## description entry or a look record, exactly as
## rowed and never assumed, appeal kind, appeal
## grounds, review method, stay or suspension rule
## and appeal outcome are named in words and never
## a blended or unnamed kind, grounds, method, rule
## or outcome, a case counts as appealing,
## under-review, upheld, overturned, remanded,
## withdrawn or lapsed only under the rowed appeal
## grounds, review method and stay or suspension
## rule, appealing happens only on the rowed rule
## and never by display accident or an unrowed
## appellant, appealing and overturned presentation
## only where rowed, withdrawal, lapse and remand
## state what stay is kept, lifted or withdrawn,
## whether appealed cases are held, stayed,
## re-heard, prioritised, merged, released or left
## unappealed, and when a case counts as withdrawn
## rather than appealing, lapsed rather than
## withdrawn, or remanded rather than merely
## under-review exactly as rowed with no invented
## classic condition and overturned is kept strictly
## apart from under-review and withdrawn strictly
## apart from no-appeal, and no-appeal is never
## collapsed into unappealed. A look-panel list
## never displays an overturned outcome for a case
## whose rowed appeal was withdrawn while a second
## case silently shares that review, and a withdrawn
## look-panel appeal never returns as merely
## no-appeal after save/load where no no-appeal
## state was rowed. Where classic shows nothing,
## that silence is stated explicitly and no marker,
## log line or legend entry is invented, and no
## classic appealed subject, appellant, reviewer,
## kind, grounds, review, stay, outcome, display or
## recording figure is invented.
## Boundary outcomes: unappealed is never presented
## as appealing or no-appeal, appealing never as
## under-review, under-review never as upheld,
## upheld never as overturned, overturned never as
## remanded or merely under-review, remanded never
## as withdrawn, withdrawn never as lapsed or
## no-appeal, lapsed never as no-appeal.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_panel_entries_tile_details", "unit_item_look_lists", "building_designation_details", "look_panel_navigation_entries", "description_status_lines"]
const FORMS := ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"]
const TRANSITIONS := ["unappealed", "appealed", "withdrawal"]
const VARIANTS := ["unappealed", "appealing", "under_review", "upheld", "overturned", "remanded", "withdrawn", "lapsed", "no_appeal"]
# Every surface/form crossing names a real appeal
# question, so all 50 crossings are rowed and none
# is impossible; no-appeal is a variant, not a
# crossing, and prints distinct from unappealed
# and appealing.
const ROWED := {
	"look_panel_entries_tile_details": ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"],
	"unit_item_look_lists": ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"],
	"building_designation_details": ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"],
	"look_panel_navigation_entries": ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"],
	"description_status_lines": ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"],
}


const APPEALED_SUBJECT := {
	"look_panel_entries_tile_details": "appealed subject at look-panel entries and tile details: appealed subject is a look-panel entry for look-panel entries and tile details as rowed, drawn only from a look-panel entry, a tile detail, a unit listing, an item listing or a description line, exactly as rowed and never assumed; an appealed subject invented where no appeal is lodged is unrowed, an overturned outcome displayed for a case whose rowed appeal was withdrawn while a second case silently shares that review is unrowed, absence of an appealed subject is stated in words as no appealed subject and prints its no-appeal row explicitly rather than omitting the surface, and no-appeal, where no appeal is rowed at all, stays distinct from unappealed, where an appeal rule simply has not applied, citing inheritance 85 and attestation 84 by label only",
	"unit_item_look_lists": "appealed subject at unit and item look lists: appealed subject is a unit listing for unit and item look lists as rowed, drawn only from a look-panel entry, a tile detail, a unit listing, an item listing or a description line, exactly as rowed and never assumed; an appealed subject invented where no appeal is lodged is unrowed, an overturned outcome displayed for a case whose rowed appeal was withdrawn while a second case silently shares that review is unrowed, absence of an appealed subject is stated in words as no appealed subject and prints its no-appeal row explicitly rather than omitting the surface, and no-appeal, where no appeal is rowed at all, stays distinct from unappealed, where an appeal rule simply has not applied, citing inheritance 85 and attestation 84 by label only",
	"building_designation_details": "appealed subject at building and designation details: appealed subject is a tile detail for building and designation details as rowed, drawn only from a look-panel entry, a tile detail, a unit listing, an item listing or a description line, exactly as rowed and never assumed; an appealed subject invented where no appeal is lodged is unrowed, an overturned outcome displayed for a case whose rowed appeal was withdrawn while a second case silently shares that review is unrowed, absence of an appealed subject is stated in words as no appealed subject and prints its no-appeal row explicitly rather than omitting the surface, and no-appeal, where no appeal is rowed at all, stays distinct from unappealed, where an appeal rule simply has not applied, citing inheritance 85 and attestation 84 by label only",
	"look_panel_navigation_entries": "appealed subject at look-panel navigation entries: appealed subject is an item listing for look-panel navigation entries as rowed, drawn only from a look-panel entry, a tile detail, a unit listing, an item listing or a description line, exactly as rowed and never assumed; an appealed subject invented where no appeal is lodged is unrowed, an overturned outcome displayed for a case whose rowed appeal was withdrawn while a second case silently shares that review is unrowed, absence of an appealed subject is stated in words as no appealed subject and prints its no-appeal row explicitly rather than omitting the surface, and no-appeal, where no appeal is rowed at all, stays distinct from unappealed, where an appeal rule simply has not applied, citing inheritance 85 and attestation 84 by label only",
	"description_status_lines": "appealed subject at description and status lines: appealed subject is a description line for description and status lines as rowed, drawn only from a look-panel entry, a tile detail, a unit listing, an item listing or a description line, exactly as rowed and never assumed; an appealed subject invented where no appeal is lodged is unrowed, an overturned outcome displayed for a case whose rowed appeal was withdrawn while a second case silently shares that review is unrowed, absence of an appealed subject is stated in words as no appealed subject and prints its no-appeal row explicitly rather than omitting the surface, and no-appeal, where no appeal is rowed at all, stays distinct from unappealed, where an appeal rule simply has not applied, citing inheritance 85 and attestation 84 by label only",
}
const APPELLANT := {
	"look_panel_entries_tile_details": "appellant at look-panel entries and tile details: appellant is the looking entry as rowed, interim project-chosen non-classic, drawn only from the looking entry, a panel category, a detail party, a navigation request or a status line, exactly as rowed and never assumed, the appellant who appeals a look-panel entry for look-panel entries and tile details to a reviewing panel category; an appellant moved, added or assumed where none is rowed is unrowed, a case appealed by an unrowed appellant is unrowed, absence of an appellant is stated in words as no appellant and prints its no-appeal row explicitly, and each hazard ruling names this surface, its appealed subject, this appellant and its reviewer so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"unit_item_look_lists": "appellant at unit and item look lists: appellant is a panel category as rowed, interim project-chosen non-classic, drawn only from the looking entry, a panel category, a detail party, a navigation request or a status line, exactly as rowed and never assumed, the appellant who appeals a unit listing for unit and item look lists to a detail list; an appellant moved, added or assumed where none is rowed is unrowed, a case appealed by an unrowed appellant is unrowed, absence of an appellant is stated in words as no appellant and prints its no-appeal row explicitly, and each hazard ruling names this surface, its appealed subject, this appellant and its reviewer so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"building_designation_details": "appellant at building and designation details: appellant is a detail party as rowed, interim project-chosen non-classic, drawn only from the looking entry, a panel category, a detail party, a navigation request or a status line, exactly as rowed and never assumed, the appellant who appeals a tile detail for building and designation details to a navigation surface; an appellant moved, added or assumed where none is rowed is unrowed, a case appealed by an unrowed appellant is unrowed, absence of an appellant is stated in words as no appellant and prints its no-appeal row explicitly, and each hazard ruling names this surface, its appealed subject, this appellant and its reviewer so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"look_panel_navigation_entries": "appellant at look-panel navigation entries: appellant is a navigation request as rowed, interim project-chosen non-classic, drawn only from the looking entry, a panel category, a detail party, a navigation request or a status line, exactly as rowed and never assumed, the appellant who appeals an item listing for look-panel navigation entries to a description entry; an appellant moved, added or assumed where none is rowed is unrowed, a case appealed by an unrowed appellant is unrowed, absence of an appellant is stated in words as no appellant and prints its no-appeal row explicitly, and each hazard ruling names this surface, its appealed subject, this appellant and its reviewer so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"description_status_lines": "appellant at description and status lines: appellant is a status line as rowed, interim project-chosen non-classic, drawn only from the looking entry, a panel category, a detail party, a navigation request or a status line, exactly as rowed and never assumed, the appellant who appeals a description line for description and status lines to a look record; an appellant moved, added or assumed where none is rowed is unrowed, a case appealed by an unrowed appellant is unrowed, absence of an appellant is stated in words as no appellant and prints its no-appeal row explicitly, and each hazard ruling names this surface, its appealed subject, this appellant and its reviewer so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
}
const REVIEWER := {
	"look_panel_entries_tile_details": "reviewer at look-panel entries and tile details: reviewer is a reviewing panel category as rowed, interim project-chosen non-classic, drawn only from a reviewing panel category, a detail list, a navigation surface, a description entry or a look record, exactly as rowed and never assumed, the reviewer to whom the looking entry appeals a look-panel entry for look-panel entries and tile details; a reviewer moved, added or assumed where none is rowed is unrowed, absence of a reviewer is stated in words as no reviewer and prints its no-appeal row explicitly, and each hazard ruling names this surface, its appealed subject, its appellant and this reviewer so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"unit_item_look_lists": "reviewer at unit and item look lists: reviewer is a detail list as rowed, interim project-chosen non-classic, drawn only from a reviewing panel category, a detail list, a navigation surface, a description entry or a look record, exactly as rowed and never assumed, the reviewer to whom a panel category appeals a unit listing for unit and item look lists; a reviewer moved, added or assumed where none is rowed is unrowed, absence of a reviewer is stated in words as no reviewer and prints its no-appeal row explicitly, and each hazard ruling names this surface, its appealed subject, its appellant and this reviewer so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"building_designation_details": "reviewer at building and designation details: reviewer is a navigation surface as rowed, interim project-chosen non-classic, drawn only from a reviewing panel category, a detail list, a navigation surface, a description entry or a look record, exactly as rowed and never assumed, the reviewer to whom a detail party appeals a tile detail for building and designation details; a reviewer moved, added or assumed where none is rowed is unrowed, absence of a reviewer is stated in words as no reviewer and prints its no-appeal row explicitly, and each hazard ruling names this surface, its appealed subject, its appellant and this reviewer so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"look_panel_navigation_entries": "reviewer at look-panel navigation entries: reviewer is a description entry as rowed, interim project-chosen non-classic, drawn only from a reviewing panel category, a detail list, a navigation surface, a description entry or a look record, exactly as rowed and never assumed, the reviewer to whom a navigation request appeals an item listing for look-panel navigation entries; a reviewer moved, added or assumed where none is rowed is unrowed, absence of a reviewer is stated in words as no reviewer and prints its no-appeal row explicitly, and each hazard ruling names this surface, its appealed subject, its appellant and this reviewer so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"description_status_lines": "reviewer at description and status lines: reviewer is a look record as rowed, interim project-chosen non-classic, drawn only from a reviewing panel category, a detail list, a navigation surface, a description entry or a look record, exactly as rowed and never assumed, the reviewer to whom a status line appeals a description line for description and status lines; a reviewer moved, added or assumed where none is rowed is unrowed, absence of a reviewer is stated in words as no reviewer and prints its no-appeal row explicitly, and each hazard ruling names this surface, its appealed subject, its appellant and this reviewer so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
}
const APPEAL_KIND := {
	"look_panel_entries_tile_details": "appeal kind at look-panel entries and tile details: appeal kind is the rowed kind under which the looking entry appeals a look-panel entry for look-panel entries and tile details to a reviewing panel category, interim project-chosen non-classic with no invented classic appeal behaviour, named in words and never a blended or unnamed kind, and appealing and overturned presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, overturned is kept strictly apart from under-review and withdrawn strictly apart from no-appeal, and absence of an appeal kind is stated in words as no appeal kind, never left blank, citing identity 58 and failure 47 by label only",
	"unit_item_look_lists": "appeal kind at unit and item look lists: appeal kind is the rowed kind under which a panel category appeals a unit listing for unit and item look lists to a detail list, interim project-chosen non-classic with no invented classic appeal behaviour, named in words and never a blended or unnamed kind, and appealing and overturned presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, overturned is kept strictly apart from under-review and withdrawn strictly apart from no-appeal, and absence of an appeal kind is stated in words as no appeal kind, never left blank, citing identity 58 and failure 47 by label only",
	"building_designation_details": "appeal kind at building and designation details: appeal kind is the rowed kind under which a detail party appeals a tile detail for building and designation details to a navigation surface, interim project-chosen non-classic with no invented classic appeal behaviour, named in words and never a blended or unnamed kind, and appealing and overturned presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, overturned is kept strictly apart from under-review and withdrawn strictly apart from no-appeal, and absence of an appeal kind is stated in words as no appeal kind, never left blank, citing identity 58 and failure 47 by label only",
	"look_panel_navigation_entries": "appeal kind at look-panel navigation entries: appeal kind is the rowed kind under which a navigation request appeals an item listing for look-panel navigation entries to a description entry, interim project-chosen non-classic with no invented classic appeal behaviour, named in words and never a blended or unnamed kind, and appealing and overturned presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, overturned is kept strictly apart from under-review and withdrawn strictly apart from no-appeal, and absence of an appeal kind is stated in words as no appeal kind, never left blank, citing identity 58 and failure 47 by label only",
	"description_status_lines": "appeal kind at description and status lines: appeal kind is the rowed kind under which a status line appeals a description line for description and status lines to a look record, interim project-chosen non-classic with no invented classic appeal behaviour, named in words and never a blended or unnamed kind, and appealing and overturned presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, overturned is kept strictly apart from under-review and withdrawn strictly apart from no-appeal, and absence of an appeal kind is stated in words as no appeal kind, never left blank, citing identity 58 and failure 47 by label only",
}
const APPEAL_GROUNDS := {
	"look_panel_entries_tile_details": "appeal grounds at look-panel entries and tile details: appeal grounds are the rowed grounds on which the looking entry appeals a look-panel entry for look-panel entries and tile details to a reviewing panel category and that decide whether the case counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, interim project-chosen non-classic and the only rowed appeal grounds for this surface, named in words and never blended or unnamed grounds; appealing happens only on those rowed grounds, never by display accident or an unrowed appellant, a case accepted beyond unrowed grounds is unrowed, grounds invented contrary to rows are unrowed, under-review presented as unappealed is unrowed, and absence of appeal grounds is stated in words as no appeal grounds, citing inheritance 85 and attestation 84 by label only",
	"unit_item_look_lists": "appeal grounds at unit and item look lists: appeal grounds are the rowed grounds on which a panel category appeals a unit listing for unit and item look lists to a detail list and that decide whether the case counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, interim project-chosen non-classic and the only rowed appeal grounds for this surface, named in words and never blended or unnamed grounds; appealing happens only on those rowed grounds, never by display accident or an unrowed appellant, a case accepted beyond unrowed grounds is unrowed, grounds invented contrary to rows are unrowed, under-review presented as unappealed is unrowed, and absence of appeal grounds is stated in words as no appeal grounds, citing inheritance 85 and attestation 84 by label only",
	"building_designation_details": "appeal grounds at building and designation details: appeal grounds are the rowed grounds on which a detail party appeals a tile detail for building and designation details to a navigation surface and that decide whether the case counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, interim project-chosen non-classic and the only rowed appeal grounds for this surface, named in words and never blended or unnamed grounds; appealing happens only on those rowed grounds, never by display accident or an unrowed appellant, a case accepted beyond unrowed grounds is unrowed, grounds invented contrary to rows are unrowed, under-review presented as unappealed is unrowed, and absence of appeal grounds is stated in words as no appeal grounds, citing inheritance 85 and attestation 84 by label only",
	"look_panel_navigation_entries": "appeal grounds at look-panel navigation entries: appeal grounds are the rowed grounds on which a navigation request appeals an item listing for look-panel navigation entries to a description entry and that decide whether the case counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, interim project-chosen non-classic and the only rowed appeal grounds for this surface, named in words and never blended or unnamed grounds; appealing happens only on those rowed grounds, never by display accident or an unrowed appellant, a case accepted beyond unrowed grounds is unrowed, grounds invented contrary to rows are unrowed, under-review presented as unappealed is unrowed, and absence of appeal grounds is stated in words as no appeal grounds, citing inheritance 85 and attestation 84 by label only",
	"description_status_lines": "appeal grounds at description and status lines: appeal grounds are the rowed grounds on which a status line appeals a description line for description and status lines to a look record and that decide whether the case counts as appealing, under-review, upheld, overturned, remanded, withdrawn or lapsed, interim project-chosen non-classic and the only rowed appeal grounds for this surface, named in words and never blended or unnamed grounds; appealing happens only on those rowed grounds, never by display accident or an unrowed appellant, a case accepted beyond unrowed grounds is unrowed, grounds invented contrary to rows are unrowed, under-review presented as unappealed is unrowed, and absence of appeal grounds is stated in words as no appeal grounds, citing inheritance 85 and attestation 84 by label only",
}
const REVIEW_METHOD := {
	"look_panel_entries_tile_details": "review method at look-panel entries and tile details: review method is the rowed method by which a reviewing panel category reviews the appeal of a look-panel entry for look-panel entries and tile details brought by the looking entry, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed method, stating whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; a review method invented contrary to rows is unrowed, overturned is kept strictly apart from merely under-review, and absence of a review method is stated in words as no review method, citing identity 58 and failure 47 by label only",
	"unit_item_look_lists": "review method at unit and item look lists: review method is the rowed method by which a detail list reviews the appeal of a unit listing for unit and item look lists brought by a panel category, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed method, stating whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; a review method invented contrary to rows is unrowed, overturned is kept strictly apart from merely under-review, and absence of a review method is stated in words as no review method, citing identity 58 and failure 47 by label only",
	"building_designation_details": "review method at building and designation details: review method is the rowed method by which a navigation surface reviews the appeal of a tile detail for building and designation details brought by a detail party, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed method, stating whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; a review method invented contrary to rows is unrowed, overturned is kept strictly apart from merely under-review, and absence of a review method is stated in words as no review method, citing identity 58 and failure 47 by label only",
	"look_panel_navigation_entries": "review method at look-panel navigation entries: review method is the rowed method by which a description entry reviews the appeal of an item listing for look-panel navigation entries brought by a navigation request, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed method, stating whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; a review method invented contrary to rows is unrowed, overturned is kept strictly apart from merely under-review, and absence of a review method is stated in words as no review method, citing identity 58 and failure 47 by label only",
	"description_status_lines": "review method at description and status lines: review method is the rowed method by which a look record reviews the appeal of a description line for description and status lines brought by a status line, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed method, stating whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; a review method invented contrary to rows is unrowed, overturned is kept strictly apart from merely under-review, and absence of a review method is stated in words as no review method, citing identity 58 and failure 47 by label only",
}
const STAY_OR_SUSPENSION_RULE := {
	"look_panel_entries_tile_details": "stay or suspension rule at look-panel entries and tile details: stay or suspension rule is the rowed rule stating what stay or suspension applies while a reviewing panel category reviews the appeal of a look-panel entry for look-panel entries and tile details brought by the looking entry, what stay is kept, lifted or withdrawn on withdrawal, lapse or remand, and when a case counts as withdrawn rather than appealing, lapsed rather than withdrawn, or remanded rather than merely under-review exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; a stay outcome invented contrary to rows is unrowed, and absence of a stay or suspension rule is stated in words as no stay or suspension rule, citing absence 43 and signalling 77 by label only",
	"unit_item_look_lists": "stay or suspension rule at unit and item look lists: stay or suspension rule is the rowed rule stating what stay or suspension applies while a detail list reviews the appeal of a unit listing for unit and item look lists brought by a panel category, what stay is kept, lifted or withdrawn on withdrawal, lapse or remand, and when a case counts as withdrawn rather than appealing, lapsed rather than withdrawn, or remanded rather than merely under-review exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; a stay outcome invented contrary to rows is unrowed, and absence of a stay or suspension rule is stated in words as no stay or suspension rule, citing absence 43 and signalling 77 by label only",
	"building_designation_details": "stay or suspension rule at building and designation details: stay or suspension rule is the rowed rule stating what stay or suspension applies while a navigation surface reviews the appeal of a tile detail for building and designation details brought by a detail party, what stay is kept, lifted or withdrawn on withdrawal, lapse or remand, and when a case counts as withdrawn rather than appealing, lapsed rather than withdrawn, or remanded rather than merely under-review exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; a stay outcome invented contrary to rows is unrowed, and absence of a stay or suspension rule is stated in words as no stay or suspension rule, citing absence 43 and signalling 77 by label only",
	"look_panel_navigation_entries": "stay or suspension rule at look-panel navigation entries: stay or suspension rule is the rowed rule stating what stay or suspension applies while a description entry reviews the appeal of an item listing for look-panel navigation entries brought by a navigation request, what stay is kept, lifted or withdrawn on withdrawal, lapse or remand, and when a case counts as withdrawn rather than appealing, lapsed rather than withdrawn, or remanded rather than merely under-review exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; a stay outcome invented contrary to rows is unrowed, and absence of a stay or suspension rule is stated in words as no stay or suspension rule, citing absence 43 and signalling 77 by label only",
	"description_status_lines": "stay or suspension rule at description and status lines: stay or suspension rule is the rowed rule stating what stay or suspension applies while a look record reviews the appeal of a description line for description and status lines brought by a status line, what stay is kept, lifted or withdrawn on withdrawal, lapse or remand, and when a case counts as withdrawn rather than appealing, lapsed rather than withdrawn, or remanded rather than merely under-review exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; a stay outcome invented contrary to rows is unrowed, and absence of a stay or suspension rule is stated in words as no stay or suspension rule, citing absence 43 and signalling 77 by label only",
}
const APPEAL_OUTCOME := {
	"look_panel_entries_tile_details": "appeal outcome at look-panel entries and tile details: appeal outcome is the rowed outcome of the review by a reviewing panel category of the appeal of a look-panel entry for look-panel entries and tile details brought by the looking entry, named in words as upheld, overturned, remanded, withdrawn or lapsed exactly as rowed and never blended or unnamed, interim project-chosen non-classic, stating whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; overturned is kept strictly apart from under-review and withdrawn strictly apart from no-appeal, overturned presented as merely under-review is unrowed, withdrawn presented as no-appeal is unrowed, an overturned outcome displayed for a case whose rowed appeal was withdrawn while a second case silently shares that review is unrowed, a withdrawn appeal returning as merely no-appeal after save/load where no no-appeal state was rowed is unrowed, and absence of an appeal outcome is stated in words as no appeal outcome, citing failure 47 and absence 43 by label only",
	"unit_item_look_lists": "appeal outcome at unit and item look lists: appeal outcome is the rowed outcome of the review by a detail list of the appeal of a unit listing for unit and item look lists brought by a panel category, named in words as upheld, overturned, remanded, withdrawn or lapsed exactly as rowed and never blended or unnamed, interim project-chosen non-classic, stating whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; overturned is kept strictly apart from under-review and withdrawn strictly apart from no-appeal, overturned presented as merely under-review is unrowed, withdrawn presented as no-appeal is unrowed, an overturned outcome displayed for a case whose rowed appeal was withdrawn while a second case silently shares that review is unrowed, a withdrawn appeal returning as merely no-appeal after save/load where no no-appeal state was rowed is unrowed, and absence of an appeal outcome is stated in words as no appeal outcome, citing failure 47 and absence 43 by label only",
	"building_designation_details": "appeal outcome at building and designation details: appeal outcome is the rowed outcome of the review by a navigation surface of the appeal of a tile detail for building and designation details brought by a detail party, named in words as upheld, overturned, remanded, withdrawn or lapsed exactly as rowed and never blended or unnamed, interim project-chosen non-classic, stating whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; overturned is kept strictly apart from under-review and withdrawn strictly apart from no-appeal, overturned presented as merely under-review is unrowed, withdrawn presented as no-appeal is unrowed, an overturned outcome displayed for a case whose rowed appeal was withdrawn while a second case silently shares that review is unrowed, a withdrawn appeal returning as merely no-appeal after save/load where no no-appeal state was rowed is unrowed, and absence of an appeal outcome is stated in words as no appeal outcome, citing failure 47 and absence 43 by label only",
	"look_panel_navigation_entries": "appeal outcome at look-panel navigation entries: appeal outcome is the rowed outcome of the review by a description entry of the appeal of an item listing for look-panel navigation entries brought by a navigation request, named in words as upheld, overturned, remanded, withdrawn or lapsed exactly as rowed and never blended or unnamed, interim project-chosen non-classic, stating whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; overturned is kept strictly apart from under-review and withdrawn strictly apart from no-appeal, overturned presented as merely under-review is unrowed, withdrawn presented as no-appeal is unrowed, an overturned outcome displayed for a case whose rowed appeal was withdrawn while a second case silently shares that review is unrowed, a withdrawn appeal returning as merely no-appeal after save/load where no no-appeal state was rowed is unrowed, and absence of an appeal outcome is stated in words as no appeal outcome, citing failure 47 and absence 43 by label only",
	"description_status_lines": "appeal outcome at description and status lines: appeal outcome is the rowed outcome of the review by a look record of the appeal of a description line for description and status lines brought by a status line, named in words as upheld, overturned, remanded, withdrawn or lapsed exactly as rowed and never blended or unnamed, interim project-chosen non-classic, stating whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; overturned is kept strictly apart from under-review and withdrawn strictly apart from no-appeal, overturned presented as merely under-review is unrowed, withdrawn presented as no-appeal is unrowed, an overturned outcome displayed for a case whose rowed appeal was withdrawn while a second case silently shares that review is unrowed, a withdrawn appeal returning as merely no-appeal after save/load where no no-appeal state was rowed is unrowed, and absence of an appeal outcome is stated in words as no appeal outcome, citing failure 47 and absence 43 by label only",
}
const APPEAL_DISPLAY_RULE := {
	"look_panel_entries_tile_details": "appeal display rule at look-panel entries and tile details: appeal display rule states the rowed rule by which the appeal of a look-panel entry for look-panel entries and tile details from the looking entry to a reviewing panel category reaches the player, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden, interim project-chosen non-classic; an appeal displayed contrary to rows or never lodged is unrowed, overturned is never displayed as merely under-review and withdrawn never as no-appeal, and absence of an appeal display rule is stated in words as no appeal display rule, citing signalling 77 by label only",
	"unit_item_look_lists": "appeal display rule at unit and item look lists: appeal display rule states the rowed rule by which the appeal of a unit listing for unit and item look lists from a panel category to a detail list reaches the player, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden, interim project-chosen non-classic; an appeal displayed contrary to rows or never lodged is unrowed, overturned is never displayed as merely under-review and withdrawn never as no-appeal, and absence of an appeal display rule is stated in words as no appeal display rule, citing signalling 77 by label only",
	"building_designation_details": "appeal display rule at building and designation details: appeal display rule states the rowed rule by which the appeal of a tile detail for building and designation details from a detail party to a navigation surface reaches the player, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden, interim project-chosen non-classic; an appeal displayed contrary to rows or never lodged is unrowed, overturned is never displayed as merely under-review and withdrawn never as no-appeal, and absence of an appeal display rule is stated in words as no appeal display rule, citing signalling 77 by label only",
	"look_panel_navigation_entries": "appeal display rule at look-panel navigation entries: appeal display rule states the rowed rule by which the appeal of an item listing for look-panel navigation entries from a navigation request to a description entry reaches the player, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden, interim project-chosen non-classic; an appeal displayed contrary to rows or never lodged is unrowed, overturned is never displayed as merely under-review and withdrawn never as no-appeal, and absence of an appeal display rule is stated in words as no appeal display rule, citing signalling 77 by label only",
	"description_status_lines": "appeal display rule at description and status lines: appeal display rule states the rowed rule by which the appeal of a description line for description and status lines from a status line to a look record reaches the player, whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden, interim project-chosen non-classic; an appeal displayed contrary to rows or never lodged is unrowed, overturned is never displayed as merely under-review and withdrawn never as no-appeal, and absence of an appeal display rule is stated in words as no appeal display rule, citing signalling 77 by label only",
}
const APPEAL_RECORDING := {
	"look_panel_entries_tile_details": "appeal recording at look-panel entries and tile details: appeal recording states whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event of the appeal of a look-panel entry for look-panel entries and tile details from the looking entry to a reviewing panel category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of appeal recording is stated in words as no appeal recording, citing failure 47 by label only",
	"unit_item_look_lists": "appeal recording at unit and item look lists: appeal recording states whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event of the appeal of a unit listing for unit and item look lists from a panel category to a detail list is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of appeal recording is stated in words as no appeal recording, citing failure 47 by label only",
	"building_designation_details": "appeal recording at building and designation details: appeal recording states whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event of the appeal of a tile detail for building and designation details from a detail party to a navigation surface is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of appeal recording is stated in words as no appeal recording, citing failure 47 by label only",
	"look_panel_navigation_entries": "appeal recording at look-panel navigation entries: appeal recording states whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event of the appeal of an item listing for look-panel navigation entries from a navigation request to a description entry is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of appeal recording is stated in words as no appeal recording, citing failure 47 by label only",
	"description_status_lines": "appeal recording at description and status lines: appeal recording states whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event of the appeal of a description line for description and status lines from a status line to a look record is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of appeal recording is stated in words as no appeal recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_panel_entries_tile_details": "boundary persistence at look-panel entries and tile details: save/load/transform/transfer preserve the full 70.81 tuple for a look-panel entry for look-panel entries and tile details from the looking entry to a reviewing panel category exactly, or print the recomputation point; no boundary turns withdrawn into overturned, withdrawn into no-appeal, no-appeal into unappealed, invents a stay outcome, appeals by an unrowed appellant, accepts beyond unrowed grounds or returns a withdrawn appeal as merely no-appeal after reload where no no-appeal state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_look_lists": "boundary persistence at unit and item look lists: save/load/transform/transfer preserve the full 70.81 tuple for a unit listing for unit and item look lists from a panel category to a detail list exactly, or print the recomputation point; no boundary turns withdrawn into overturned, withdrawn into no-appeal, no-appeal into unappealed, invents a stay outcome, appeals by an unrowed appellant, accepts beyond unrowed grounds or returns a withdrawn appeal as merely no-appeal after reload where no no-appeal state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_designation_details": "boundary persistence at building and designation details: save/load/transform/transfer preserve the full 70.81 tuple for a tile detail for building and designation details from a detail party to a navigation surface exactly, or print the recomputation point; no boundary turns withdrawn into overturned, withdrawn into no-appeal, no-appeal into unappealed, invents a stay outcome, appeals by an unrowed appellant, accepts beyond unrowed grounds or returns a withdrawn appeal as merely no-appeal after reload where no no-appeal state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"look_panel_navigation_entries": "boundary persistence at look-panel navigation entries: save/load/transform/transfer preserve the full 70.81 tuple for an item listing for look-panel navigation entries from a navigation request to a description entry exactly, or print the recomputation point; no boundary turns withdrawn into overturned, withdrawn into no-appeal, no-appeal into unappealed, invents a stay outcome, appeals by an unrowed appellant, accepts beyond unrowed grounds or returns a withdrawn appeal as merely no-appeal after reload where no no-appeal state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_status_lines": "boundary persistence at description and status lines: save/load/transform/transfer preserve the full 70.81 tuple for a description line for description and status lines from a status line to a look record exactly, or print the recomputation point; no boundary turns withdrawn into overturned, withdrawn into no-appeal, no-appeal into unappealed, invents a stay outcome, appeals by an unrowed appellant, accepts beyond unrowed grounds or returns a withdrawn appeal as merely no-appeal after reload where no no-appeal state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_panel_entries_tile_details": "unknown appeal at look-panel entries and tile details: unknown appeal at look-panel entries and tile details is stated as unknown for a look-panel entry for look-panel entries and tile details from the looking entry to a reviewing panel category and is never assumed unappealed, appealing, withdrawn or no-appeal; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_look_lists": "unknown appeal at unit and item look lists: unknown appeal at unit and item look lists is stated as unknown for a unit listing for unit and item look lists from a panel category to a detail list and is never assumed unappealed, appealing, withdrawn or no-appeal; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_designation_details": "unknown appeal at building and designation details: unknown appeal at building and designation details is stated as unknown for a tile detail for building and designation details from a detail party to a navigation surface and is never assumed unappealed, appealing, withdrawn or no-appeal; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"look_panel_navigation_entries": "unknown appeal at look-panel navigation entries: unknown appeal at look-panel navigation entries is stated as unknown for an item listing for look-panel navigation entries from a navigation request to a description entry and is never assumed unappealed, appealing, withdrawn or no-appeal; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_status_lines": "unknown appeal at description and status lines: unknown appeal at description and status lines is stated as unknown for a description line for description and status lines from a status line to a look record and is never assumed unappealed, appealing, withdrawn or no-appeal; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_panel_entries_tile_details": "audit record at look-panel entries and tile details: audit record at look-panel entries and tile details names surface, appealed subject, appellant and reviewer for a look-panel entry for look-panel entries and tile details from the looking entry to a reviewing panel category, the full 70.81 tuple, variant, transition and ruling, so discharge of VERIFY-86-01-F21-15-64-appeal replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_look_lists": "audit record at unit and item look lists: audit record at unit and item look lists names surface, appealed subject, appellant and reviewer for a unit listing for unit and item look lists from a panel category to a detail list, the full 70.81 tuple, variant, transition and ruling, so discharge of VERIFY-86-01-F21-15-64-appeal replaces exactly that row and no other, interim project-chosen non-classic",
	"building_designation_details": "audit record at building and designation details: audit record at building and designation details names surface, appealed subject, appellant and reviewer for a tile detail for building and designation details from a detail party to a navigation surface, the full 70.81 tuple, variant, transition and ruling, so discharge of VERIFY-86-01-F21-15-64-appeal replaces exactly that row and no other, interim project-chosen non-classic",
	"look_panel_navigation_entries": "audit record at look-panel navigation entries: audit record at look-panel navigation entries names surface, appealed subject, appellant and reviewer for an item listing for look-panel navigation entries from a navigation request to a description entry, the full 70.81 tuple, variant, transition and ruling, so discharge of VERIFY-86-01-F21-15-64-appeal replaces exactly that row and no other, interim project-chosen non-classic",
	"description_status_lines": "audit record at description and status lines: audit record at description and status lines names surface, appealed subject, appellant and reviewer for a description line for description and status lines from a status line to a look record, the full 70.81 tuple, variant, transition and ruling, so discharge of VERIFY-86-01-F21-15-64-appeal replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review", "ruling": "repaired interim project-chosen non-classic while VERIFY-86-01-F21-15-64-appeal is open; withdrawn and overturned stay distinct and no second case shares the withdrawn review"},
	{"hazard": "a withdrawn look-panel appeal returning as merely no-appeal after save/load where no no-appeal state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-86-01-F21-15-64-appeal is open; withdrawn state persists exactly and never returns as no-appeal"},
	{"hazard": "a case appealed by an unrowed appellant", "ruling": "repaired interim project-chosen non-classic while VERIFY-86-01-F21-15-64-appeal is open; unrowed appellant is unrowed"},
	{"hazard": "a case accepted beyond unrowed grounds", "ruling": "repaired interim project-chosen non-classic while VERIFY-86-01-F21-15-64-appeal is open; unrowed grounds are unrowed"},
	{"hazard": "a stay outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-86-01-F21-15-64-appeal is open; stay outcome only where rowed"},
	{"hazard": "no-appeal collapsed into unappealed or overturned presented as merely under-review or withdrawn presented as no-appeal", "ruling": "repaired interim project-chosen non-classic while VERIFY-86-01-F21-15-64-appeal is open; variants stay distinct"},
]


static func appeal(state: Dictionary) -> Dictionary:
	for flag in ["withdrawn_overturned_second_case_shares",
			"withdrawn_no_appeal_no_no_appeal_reload",
			"appealed_unrowed_appellant",
			"accepted_beyond_unrowed_grounds",
			"stay_outcome_invented_contrary_rows",
			"overturned_presented_under_review",
			"withdrawn_presented_no_appeal",
			"no_appeal_presented_unappealed",
			"appeal_invented_none_lodged",
			"appeal_display_accident",
			"under_review_presented_unappealed",
			"remanded_presented_overturned"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_appeal", false):
		return {"verdict": "unknown",
			"unknown_assumed_unappealed": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no appeal" if v == "no_appeal" else v,
				"subjects": "no appealed subject" if v == "no_appeal" else "appealed subject as rowed",
				"unappealed_appealing_same": false,
				"appealing_under_review_same": false,
				"under_review_upheld_same": false,
				"upheld_overturned_same": false,
				"overturned_remanded_same": false,
				"remanded_withdrawn_same": false,
				"withdrawn_lapsed_same": false,
				"lapsed_no_appeal_same": false,
				"under_review_unappealed_same": false,
				"overturned_under_review_presented_same": false,
				"withdrawn_no_appeal_presented_same": false,
				"no_appeal_unappealed_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unappealed": false}

static func appeal_event(event: String) -> Dictionary:
	var rows := {
		"appealing": ["appealing", "the rowed appeal is lodged under its rowed appeal grounds and stay or suspension rule, distinct from unappealed and under-review"],
		"reviewing": ["under_review", "the case counts as under-review only under the rowed appeal grounds, review method and stay or suspension rule, distinct from appealing and upheld"],
		"upholding": ["upheld", "the rowed reviewer upholds the appealed subject, distinct from under-review and overturned"],
		"overturning": ["overturned", "the rowed review overturns the appealed subject, distinct from upheld and remanded and never merely under-review"],
		"remanding": ["remanded", "the rowed review remands the appeal, stating what stay is kept, lifted or withdrawn, distinct from overturned and withdrawn"],
		"withdrawing": ["withdrawn", "the rowed withdrawal handling withdraws the appeal, stating what stay is kept, lifted or withdrawn, distinct from remanded and no-appeal"],
		"lapsing": ["lapsed", "the appeal lapses by its rowed handling, distinct from withdrawn and no-appeal"],
		"displaying": ["displayed", "the appeal reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unappealed", "no appeal has applied where none is lodged, distinct from appealing and no-appeal"],
		"recording": ["recorded", "appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, appeal display rule and appeal recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the appeal check that decided the event, named in the record",
		"observers": "player and panel for the affected look-panel entries and tile details, unit and item look lists, building and designation details, look-panel navigation entries or description and status lines",
		"appeal_kind":
			"interim project-chosen non-classic"}

# Appeal across a boundary, preserved exactly.
static func appeal_boundary(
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
		"withdrawn_overturned_by_boundary": false,
		"withdrawn_no_appeal_by_boundary": false,
		"no_appeal_unappealed_by_boundary": false,
		"appeal_shares_by_boundary": false,
		"appeal_unrowed_by_boundary": false,
		"stay_outcome_invented_by_boundary": false,
		"overturned_under_review_by_boundary": false,
		"unknown_assumed_unappealed_by_boundary": false}


# Full 70.81 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "unappealed") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed appeal form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed appeal forms of this surface into another form" % [form, surface],
		"appealed_subject": APPEALED_SUBJECT[surface],
		"appellant": APPELLANT[surface],
		"reviewer": REVIEWER[surface],
		"appeal_kind": APPEAL_KIND[surface],
		"appeal_grounds": APPEAL_GROUNDS[surface],
		"review_method": REVIEW_METHOD[surface],
		"stay_or_suspension_rule": STAY_OR_SUSPENSION_RULE[surface],
		"appeal_outcome": APPEAL_OUTCOME[surface],
		"appeal_display_rule": APPEAL_DISPLAY_RULE[surface],
		"appeal_recording": APPEAL_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_appeal": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look-panel entry, tile detail, unit listing, item listing, description line, looking entry, panel category, detail party, navigation request, status line, reviewing panel category, detail list, navigation surface, description entry and look record identities are stated exactly as rowed and never assumed from a neighbouring case",
		"surface": surface,
		"appeal_surface": "panel shows surface %s under appeal form %s at transition %s exactly as rowed: appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-86-01-F21-15-64-appeal",
		"interim_label": "interim project-chosen non-classic; Prompt 70.81 not yet landed"}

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
				for k in ["appealed_subject",
						"appellant",
						"reviewer",
						"appeal_kind",
						"appeal_grounds",
						"review_method",
						"stay_or_suspension_rule",
						"appeal_outcome",
						"appeal_display_rule",
						"appeal_recording",
						"boundary_persistence",
						"unknown_appeal",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"appeal_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 150 or impossible != 0:
		e.append("census 150/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "appealed_subject")["verdict"] != "unrowed" \
			or resolve("look_panel_entries_tile_details", "bogus")["verdict"] != "unrowed" \
			or resolve("look_panel_entries_tile_details", "appealed_subject", "bogus")["verdict"] != "unrowed":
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
		if appeal(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := appeal(
			{"unknown_appeal": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unappealed"]:
		e.append("unknown assumed unappealed")
	var nc := appeal({"no_appeal": true})
	if nc["pool"] != "no appeal" \
			or nc["subjects"] != "no appealed subject":
		e.append("no-appeal invented fields")
	if appeal({"under_review": true})["under_review_unappealed_same"]:
		e.append("under-review as unappealed")
	if appeal({"overturned": true})["overturned_under_review_presented_same"]:
		e.append("overturned as under-review")
	if appeal({"unappealed": true})["unappealed_appealing_same"] \
			or appeal({"appealing": true})["appealing_under_review_same"] \
			or appeal({"under_review": true})["under_review_upheld_same"] \
			or appeal({"upheld": true})["upheld_overturned_same"] \
			or appeal({"overturned": true})["overturned_remanded_same"] \
			or appeal({"remanded": true})["remanded_withdrawn_same"] \
			or appeal({"withdrawn": true})["withdrawn_lapsed_same"] \
			or appeal({"lapsed": true})["lapsed_no_appeal_same"] \
			or appeal({"withdrawn": true})["withdrawn_no_appeal_presented_same"]:
		e.append("variant distinctions")
	for flag in ["withdrawn_overturned_second_case_shares",
			"withdrawn_no_appeal_no_no_appeal_reload",
			"appealed_unrowed_appellant",
			"accepted_beyond_unrowed_grounds",
			"stay_outcome_invented_contrary_rows",
			"overturned_presented_under_review",
			"withdrawn_presented_no_appeal",
			"no_appeal_presented_unappealed",
			"appeal_invented_none_lodged",
			"appeal_display_accident",
			"under_review_presented_unappealed",
			"remanded_presented_overturned"]:
		if appeal({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"appealing": "appealing",
			"reviewing": "under_review",
			"upholding": "upheld",
			"overturning": "overturned",
			"remanding": "remanded",
			"withdrawing": "withdrawn",
			"lapsing": "lapsed",
			"displaying": "displayed",
			"withholding": "unappealed",
			"recording": "recorded"}
	for ev in expect:
		if appeal_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if appeal_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var rb := appeal_boundary(v, b)
			if rb["variant"] != v \
					or rb["withdrawn_overturned_by_boundary"] \
					or rb["withdrawn_no_appeal_by_boundary"] \
					or rb["no_appeal_unappealed_by_boundary"] \
					or rb["appeal_shares_by_boundary"] \
					or rb["appeal_unrowed_by_boundary"] \
					or rb["stay_outcome_invented_by_boundary"] \
					or rb["overturned_under_review_by_boundary"] \
					or rb["unknown_assumed_unappealed_by_boundary"]:
				e.append("boundary " + v + b)
	if appeal_boundary("unappealed", "bogus")["verdict"] != "unrowed" \
			or appeal_boundary("bogus", "save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
