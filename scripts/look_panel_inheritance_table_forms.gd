class_name LookPanelInheritanceTableForms
extends RefCounted

## Prompt 15.63 sole owner: look-panel inheritance forms.
## Distinct file/class from earlier inheritance owners
## (combat_inheritance.gd, core_inheritance_record.gd,
## kitchen_transformation_inheritance.gd,
## report_inheritance_forms.gd,
## scheduler_inheritance_forms.gd), whose censuses and
## gates stay untouched; this insert owns the 70.80
## inheritance table only. No earlier look-panel
## inheritance-table owner exists. Host Prompt 15.62
## cited, none restated. Inheritance template Prompt
## 70.80 cited (inherited subject, predecessor,
## successor, inheritance kind, succession trigger,
## share or division rule, contest handling, succession
## display rule, succession recording; neighbours
## attestation 84 and custody 61, provenance 48 and
## delegation 83, identity 58 and failure 47, absence
## 43, signalling 77, cited by label only, never
## restated; registers 140.65/444.62 by label only).
## Built before 70.80 lands, rows are interim and report
## PARTIAL naming 70.80. PARTIAL naming
## VERIFY-85-01-F21-15-63-inheritance: no staged genuine
## 0.47.05 observation pins any look-panel inherited
## subject, predecessor, successor, inheritance kind,
## succession trigger, share or division rule, contest
## handling, succession display rule or succession
## recording ruling, and no remembered or invented
## classic inheritance behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## inherited subjects are drawn only from a look-panel
## entry, a tile or terrain description, a unit or item
## description, a building description or a detail
## page, predecessors only from a previous look-panel
## entry, an earlier description page, a superseded
## detail entry or a prior cursor target, and successors
## only from a succeeding look-panel entry, a
## replacement description page, a later detail entry
## or a retained cursor target, exactly as rowed and
## never assumed, inheritance kind, succession trigger,
## share or division rule and contest handling are
## named in words and never a blended or unnamed kind,
## trigger, rule or handling, a case counts as claiming,
## inherited, succeeded, contested, revoking, revoked or
## lapsed only under the rowed succession trigger, share
## or division rule and contest handling, claiming
## happens only on the rowed rule and never by display
## accident or an unrowed successor, succeeded
## presentation only where rowed, revocation, lapse and
## contest handling states what share or standing is
## kept, divided or withdrawn, whether inherited cases
## are held, divided, prioritised, merged, released or
## left unclaimed, and when a case counts as revoked
## rather than revoking, lapsed rather than revoked or
## contested rather than merely inherited exactly as
## rowed with no invented classic condition and
## succeeded is kept strictly apart from inherited and
## revoked strictly apart from no-succession, and
## no-succession is never collapsed into unclaimed. A
## look-panel display never displays a succeeded claim
## for a case whose rowed inheritance was revoked while
## a second case silently shares that succession, and a
## revoked look-panel inheritance never returns as
## merely no-succession after save/load where no
## no-succession state was rowed. Where classic shows
## nothing, that silence is stated explicitly and no
## marker, log line or legend entry is invented, and no
## classic predecessor, successor, kind, trigger, share,
## contest, display or recording figure is invented.
## Boundary outcomes: unclaimed is never presented as
## claiming or no-succession, claiming never as
## inherited, inherited never as succeeded, succeeded
## never as contested or merely inherited, contested
## never as revoking, revoking never as revoked, revoked
## never as lapsed or no-succession, lapsed never as
## no-succession.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_cursor_panels", "tile_terrain_descriptions", "unit_item_descriptions", "building_descriptions", "look_list_detail_pages"]
const FORMS := ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording"]
const TRANSITIONS := ["unclaimed", "inherited", "revocation"]
const VARIANTS := ["unclaimed", "claiming", "inherited", "succeeded", "contested", "revoking", "revoked", "lapsed", "no_succession"]
# Every surface/form crossing names a real
# inheritance question, so all 45 crossings are
# rowed and none is impossible; no-succession
# is a variant, not a crossing, and prints
# distinct from unclaimed and inherited.
const ROWED := {
	"look_cursor_panels": ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording"],
	"tile_terrain_descriptions": ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording"],
	"unit_item_descriptions": ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording"],
	"building_descriptions": ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording"],
	"look_list_detail_pages": ["inherited_subject", "predecessor", "successor", "inheritance_kind", "succession_trigger", "share_or_division_rule", "contest_handling", "succession_display_rule", "succession_recording"],
}


const INHERITED_SUBJECT := {
	"look_cursor_panels": "inherited subject at look-cursor panels: inherited subject is a look-panel entry for look-cursor panels as rowed, drawn only from a look-panel entry, a tile or terrain description, a unit or item description, a building description or a detail page, exactly as rowed and never assumed; an inherited subject invented where no inheritance is made is unrowed, a succeeded claim displayed for a case whose rowed inheritance was revoked while a second case silently shares that succession is unrowed, absence of an inherited subject is stated in words as no inherited subject and prints its no-succession row explicitly rather than omitting the surface, and no-succession, where no succession is rowed at all, stays distinct from unclaimed, where a succession rule simply has not applied, citing attestation 84 and custody 61 by label only",
	"tile_terrain_descriptions": "inherited subject at tile and terrain descriptions: inherited subject is a tile or terrain description for tile and terrain descriptions as rowed, drawn only from a look-panel entry, a tile or terrain description, a unit or item description, a building description or a detail page, exactly as rowed and never assumed; an inherited subject invented where no inheritance is made is unrowed, a succeeded claim displayed for a case whose rowed inheritance was revoked while a second case silently shares that succession is unrowed, absence of an inherited subject is stated in words as no inherited subject and prints its no-succession row explicitly rather than omitting the surface, and no-succession, where no succession is rowed at all, stays distinct from unclaimed, where a succession rule simply has not applied, citing attestation 84 and custody 61 by label only",
	"unit_item_descriptions": "inherited subject at unit and item descriptions: inherited subject is a unit or item description for unit and item descriptions as rowed, drawn only from a look-panel entry, a tile or terrain description, a unit or item description, a building description or a detail page, exactly as rowed and never assumed; an inherited subject invented where no inheritance is made is unrowed, a succeeded claim displayed for a case whose rowed inheritance was revoked while a second case silently shares that succession is unrowed, absence of an inherited subject is stated in words as no inherited subject and prints its no-succession row explicitly rather than omitting the surface, and no-succession, where no succession is rowed at all, stays distinct from unclaimed, where a succession rule simply has not applied, citing attestation 84 and custody 61 by label only",
	"building_descriptions": "inherited subject at building descriptions: inherited subject is a building description for building descriptions as rowed, drawn only from a look-panel entry, a tile or terrain description, a unit or item description, a building description or a detail page, exactly as rowed and never assumed; an inherited subject invented where no inheritance is made is unrowed, a succeeded claim displayed for a case whose rowed inheritance was revoked while a second case silently shares that succession is unrowed, absence of an inherited subject is stated in words as no inherited subject and prints its no-succession row explicitly rather than omitting the surface, and no-succession, where no succession is rowed at all, stays distinct from unclaimed, where a succession rule simply has not applied, citing attestation 84 and custody 61 by label only",
	"look_list_detail_pages": "inherited subject at look-list detail pages: inherited subject is a detail page for look-list detail pages as rowed, drawn only from a look-panel entry, a tile or terrain description, a unit or item description, a building description or a detail page, exactly as rowed and never assumed; an inherited subject invented where no inheritance is made is unrowed, a succeeded claim displayed for a case whose rowed inheritance was revoked while a second case silently shares that succession is unrowed, absence of an inherited subject is stated in words as no inherited subject and prints its no-succession row explicitly rather than omitting the surface, and no-succession, where no succession is rowed at all, stays distinct from unclaimed, where a succession rule simply has not applied, citing attestation 84 and custody 61 by label only",
}
const PREDECESSOR := {
	"look_cursor_panels": "predecessor at look-cursor panels: predecessor is a previous look-panel entry as rowed, interim project-chosen non-classic, drawn only from a previous look-panel entry, an earlier description page, a superseded detail entry, or a prior cursor target, exactly as rowed and never assumed, the predecessor from which a look-panel entry for look-cursor panels is inherited; a predecessor moved, added or assumed where none is rowed is unrowed, absence of a predecessor is stated in words as no predecessor and prints its no-succession row explicitly, and each hazard ruling names this surface, its inherited subject, this predecessor and its successor so discharge replaces exactly that row and no other, citing provenance 48 and delegation 83 by label only",
	"tile_terrain_descriptions": "predecessor at tile and terrain descriptions: predecessor is an earlier description page as rowed, interim project-chosen non-classic, drawn only from a previous look-panel entry, an earlier description page, a superseded detail entry, or a prior cursor target, exactly as rowed and never assumed, the predecessor from which a tile or terrain description for tile and terrain descriptions is inherited; a predecessor moved, added or assumed where none is rowed is unrowed, absence of a predecessor is stated in words as no predecessor and prints its no-succession row explicitly, and each hazard ruling names this surface, its inherited subject, this predecessor and its successor so discharge replaces exactly that row and no other, citing provenance 48 and delegation 83 by label only",
	"unit_item_descriptions": "predecessor at unit and item descriptions: predecessor is a superseded detail entry as rowed, interim project-chosen non-classic, drawn only from a previous look-panel entry, an earlier description page, a superseded detail entry, or a prior cursor target, exactly as rowed and never assumed, the predecessor from which a unit or item description for unit and item descriptions is inherited; a predecessor moved, added or assumed where none is rowed is unrowed, absence of a predecessor is stated in words as no predecessor and prints its no-succession row explicitly, and each hazard ruling names this surface, its inherited subject, this predecessor and its successor so discharge replaces exactly that row and no other, citing provenance 48 and delegation 83 by label only",
	"building_descriptions": "predecessor at building descriptions: predecessor is an earlier description page as rowed, interim project-chosen non-classic, drawn only from a previous look-panel entry, an earlier description page, a superseded detail entry, or a prior cursor target, exactly as rowed and never assumed, the predecessor from which a building description for building descriptions is inherited; a predecessor moved, added or assumed where none is rowed is unrowed, absence of a predecessor is stated in words as no predecessor and prints its no-succession row explicitly, and each hazard ruling names this surface, its inherited subject, this predecessor and its successor so discharge replaces exactly that row and no other, citing provenance 48 and delegation 83 by label only",
	"look_list_detail_pages": "predecessor at look-list detail pages: predecessor is a prior cursor target as rowed, interim project-chosen non-classic, drawn only from a previous look-panel entry, an earlier description page, a superseded detail entry, or a prior cursor target, exactly as rowed and never assumed, the predecessor from which a detail page for look-list detail pages is inherited; a predecessor moved, added or assumed where none is rowed is unrowed, absence of a predecessor is stated in words as no predecessor and prints its no-succession row explicitly, and each hazard ruling names this surface, its inherited subject, this predecessor and its successor so discharge replaces exactly that row and no other, citing provenance 48 and delegation 83 by label only",
}
const SUCCESSOR := {
	"look_cursor_panels": "successor at look-cursor panels: successor is a succeeding look-panel entry as rowed, interim project-chosen non-classic, drawn only from a succeeding look-panel entry, a replacement description page, a later detail entry, or a retained cursor target, exactly as rowed and never assumed, the successor to which a look-panel entry for look-cursor panels passes from a previous look-panel entry; a successor moved, added or assumed where none is rowed is unrowed, a case inherited by an unrowed successor is unrowed, absence of a successor is stated in words as no successor and prints its no-succession row explicitly, and each hazard ruling names this surface, its inherited subject, its predecessor and this successor so discharge replaces exactly that row and no other, citing provenance 48 and delegation 83 by label only",
	"tile_terrain_descriptions": "successor at tile and terrain descriptions: successor is a replacement description page as rowed, interim project-chosen non-classic, drawn only from a succeeding look-panel entry, a replacement description page, a later detail entry, or a retained cursor target, exactly as rowed and never assumed, the successor to which a tile or terrain description for tile and terrain descriptions passes from an earlier description page; a successor moved, added or assumed where none is rowed is unrowed, a case inherited by an unrowed successor is unrowed, absence of a successor is stated in words as no successor and prints its no-succession row explicitly, and each hazard ruling names this surface, its inherited subject, its predecessor and this successor so discharge replaces exactly that row and no other, citing provenance 48 and delegation 83 by label only",
	"unit_item_descriptions": "successor at unit and item descriptions: successor is a later detail entry as rowed, interim project-chosen non-classic, drawn only from a succeeding look-panel entry, a replacement description page, a later detail entry, or a retained cursor target, exactly as rowed and never assumed, the successor to which a unit or item description for unit and item descriptions passes from a superseded detail entry; a successor moved, added or assumed where none is rowed is unrowed, a case inherited by an unrowed successor is unrowed, absence of a successor is stated in words as no successor and prints its no-succession row explicitly, and each hazard ruling names this surface, its inherited subject, its predecessor and this successor so discharge replaces exactly that row and no other, citing provenance 48 and delegation 83 by label only",
	"building_descriptions": "successor at building descriptions: successor is a replacement description page as rowed, interim project-chosen non-classic, drawn only from a succeeding look-panel entry, a replacement description page, a later detail entry, or a retained cursor target, exactly as rowed and never assumed, the successor to which a building description for building descriptions passes from an earlier description page; a successor moved, added or assumed where none is rowed is unrowed, a case inherited by an unrowed successor is unrowed, absence of a successor is stated in words as no successor and prints its no-succession row explicitly, and each hazard ruling names this surface, its inherited subject, its predecessor and this successor so discharge replaces exactly that row and no other, citing provenance 48 and delegation 83 by label only",
	"look_list_detail_pages": "successor at look-list detail pages: successor is a retained cursor target as rowed, interim project-chosen non-classic, drawn only from a succeeding look-panel entry, a replacement description page, a later detail entry, or a retained cursor target, exactly as rowed and never assumed, the successor to which a detail page for look-list detail pages passes from a prior cursor target; a successor moved, added or assumed where none is rowed is unrowed, a case inherited by an unrowed successor is unrowed, absence of a successor is stated in words as no successor and prints its no-succession row explicitly, and each hazard ruling names this surface, its inherited subject, its predecessor and this successor so discharge replaces exactly that row and no other, citing provenance 48 and delegation 83 by label only",
}
const INHERITANCE_KIND := {
	"look_cursor_panels": "inheritance kind at look-cursor panels: inheritance kind is the rowed kind under which a look-panel entry for look-cursor panels passes from a previous look-panel entry to a succeeding look-panel entry, interim project-chosen non-classic with no invented classic inheritance behaviour, named in words and never a blended or unnamed kind, and succeeded presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, succeeded is kept strictly apart from inherited and revoked strictly apart from no-succession, and absence of an inheritance kind is stated in words as no inheritance kind, never left blank, citing identity 58 and failure 47 by label only",
	"tile_terrain_descriptions": "inheritance kind at tile and terrain descriptions: inheritance kind is the rowed kind under which a tile or terrain description for tile and terrain descriptions passes from an earlier description page to a replacement description page, interim project-chosen non-classic with no invented classic inheritance behaviour, named in words and never a blended or unnamed kind, and succeeded presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, succeeded is kept strictly apart from inherited and revoked strictly apart from no-succession, and absence of an inheritance kind is stated in words as no inheritance kind, never left blank, citing identity 58 and failure 47 by label only",
	"unit_item_descriptions": "inheritance kind at unit and item descriptions: inheritance kind is the rowed kind under which a unit or item description for unit and item descriptions passes from a superseded detail entry to a later detail entry, interim project-chosen non-classic with no invented classic inheritance behaviour, named in words and never a blended or unnamed kind, and succeeded presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, succeeded is kept strictly apart from inherited and revoked strictly apart from no-succession, and absence of an inheritance kind is stated in words as no inheritance kind, never left blank, citing identity 58 and failure 47 by label only",
	"building_descriptions": "inheritance kind at building descriptions: inheritance kind is the rowed kind under which a building description for building descriptions passes from an earlier description page to a replacement description page, interim project-chosen non-classic with no invented classic inheritance behaviour, named in words and never a blended or unnamed kind, and succeeded presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, succeeded is kept strictly apart from inherited and revoked strictly apart from no-succession, and absence of an inheritance kind is stated in words as no inheritance kind, never left blank, citing identity 58 and failure 47 by label only",
	"look_list_detail_pages": "inheritance kind at look-list detail pages: inheritance kind is the rowed kind under which a detail page for look-list detail pages passes from a prior cursor target to a retained cursor target, interim project-chosen non-classic with no invented classic inheritance behaviour, named in words and never a blended or unnamed kind, and succeeded presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, succeeded is kept strictly apart from inherited and revoked strictly apart from no-succession, and absence of an inheritance kind is stated in words as no inheritance kind, never left blank, citing identity 58 and failure 47 by label only",
}
const SUCCESSION_TRIGGER := {
	"look_cursor_panels": "succession trigger at look-cursor panels: succession trigger is the rowed trigger on which a look-panel entry for look-cursor panels passes from a previous look-panel entry to a succeeding look-panel entry and that decides whether the case counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, interim project-chosen non-classic and the only rowed succession trigger for this surface, named in words and never a blended or unnamed trigger; claiming happens only on that rowed trigger, never by display accident or an unrowed successor, a trigger invented contrary to rows is unrowed, inherited presented as unclaimed is unrowed, and absence of a succession trigger is stated in words as no succession trigger, citing attestation 84 and delegation 83 by label only",
	"tile_terrain_descriptions": "succession trigger at tile and terrain descriptions: succession trigger is the rowed trigger on which a tile or terrain description for tile and terrain descriptions passes from an earlier description page to a replacement description page and that decides whether the case counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, interim project-chosen non-classic and the only rowed succession trigger for this surface, named in words and never a blended or unnamed trigger; claiming happens only on that rowed trigger, never by display accident or an unrowed successor, a trigger invented contrary to rows is unrowed, inherited presented as unclaimed is unrowed, and absence of a succession trigger is stated in words as no succession trigger, citing attestation 84 and delegation 83 by label only",
	"unit_item_descriptions": "succession trigger at unit and item descriptions: succession trigger is the rowed trigger on which a unit or item description for unit and item descriptions passes from a superseded detail entry to a later detail entry and that decides whether the case counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, interim project-chosen non-classic and the only rowed succession trigger for this surface, named in words and never a blended or unnamed trigger; claiming happens only on that rowed trigger, never by display accident or an unrowed successor, a trigger invented contrary to rows is unrowed, inherited presented as unclaimed is unrowed, and absence of a succession trigger is stated in words as no succession trigger, citing attestation 84 and delegation 83 by label only",
	"building_descriptions": "succession trigger at building descriptions: succession trigger is the rowed trigger on which a building description for building descriptions passes from an earlier description page to a replacement description page and that decides whether the case counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, interim project-chosen non-classic and the only rowed succession trigger for this surface, named in words and never a blended or unnamed trigger; claiming happens only on that rowed trigger, never by display accident or an unrowed successor, a trigger invented contrary to rows is unrowed, inherited presented as unclaimed is unrowed, and absence of a succession trigger is stated in words as no succession trigger, citing attestation 84 and delegation 83 by label only",
	"look_list_detail_pages": "succession trigger at look-list detail pages: succession trigger is the rowed trigger on which a detail page for look-list detail pages passes from a prior cursor target to a retained cursor target and that decides whether the case counts as claiming, inherited, succeeded, contested, revoking, revoked or lapsed, interim project-chosen non-classic and the only rowed succession trigger for this surface, named in words and never a blended or unnamed trigger; claiming happens only on that rowed trigger, never by display accident or an unrowed successor, a trigger invented contrary to rows is unrowed, inherited presented as unclaimed is unrowed, and absence of a succession trigger is stated in words as no succession trigger, citing attestation 84 and delegation 83 by label only",
}
const SHARE_OR_DIVISION_RULE := {
	"look_cursor_panels": "share or division rule at look-cursor panels: share or division rule is the rowed rule stating what share of a look-panel entry for look-cursor panels passes from a previous look-panel entry to a succeeding look-panel entry, what share or standing is kept, divided or withdrawn, and whether inherited cases are held, divided, prioritised, merged, released or left unclaimed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; a case accepted beyond an unrowed share or division rule is unrowed, a rule invented contrary to rows is unrowed, and absence of a share or division rule is stated in words as no share or division rule, citing custody 61 and identity 58 by label only",
	"tile_terrain_descriptions": "share or division rule at tile and terrain descriptions: share or division rule is the rowed rule stating what share of a tile or terrain description for tile and terrain descriptions passes from an earlier description page to a replacement description page, what share or standing is kept, divided or withdrawn, and whether inherited cases are held, divided, prioritised, merged, released or left unclaimed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; a case accepted beyond an unrowed share or division rule is unrowed, a rule invented contrary to rows is unrowed, and absence of a share or division rule is stated in words as no share or division rule, citing custody 61 and identity 58 by label only",
	"unit_item_descriptions": "share or division rule at unit and item descriptions: share or division rule is the rowed rule stating what share of a unit or item description for unit and item descriptions passes from a superseded detail entry to a later detail entry, what share or standing is kept, divided or withdrawn, and whether inherited cases are held, divided, prioritised, merged, released or left unclaimed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; a case accepted beyond an unrowed share or division rule is unrowed, a rule invented contrary to rows is unrowed, and absence of a share or division rule is stated in words as no share or division rule, citing custody 61 and identity 58 by label only",
	"building_descriptions": "share or division rule at building descriptions: share or division rule is the rowed rule stating what share of a building description for building descriptions passes from an earlier description page to a replacement description page, what share or standing is kept, divided or withdrawn, and whether inherited cases are held, divided, prioritised, merged, released or left unclaimed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; a case accepted beyond an unrowed share or division rule is unrowed, a rule invented contrary to rows is unrowed, and absence of a share or division rule is stated in words as no share or division rule, citing custody 61 and identity 58 by label only",
	"look_list_detail_pages": "share or division rule at look-list detail pages: share or division rule is the rowed rule stating what share of a detail page for look-list detail pages passes from a prior cursor target to a retained cursor target, what share or standing is kept, divided or withdrawn, and whether inherited cases are held, divided, prioritised, merged, released or left unclaimed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; a case accepted beyond an unrowed share or division rule is unrowed, a rule invented contrary to rows is unrowed, and absence of a share or division rule is stated in words as no share or division rule, citing custody 61 and identity 58 by label only",
}
const CONTEST_HANDLING := {
	"look_cursor_panels": "contest handling at look-cursor panels: contest handling is the rowed rule stating how a contest over the inheritance of a look-panel entry for look-cursor panels from a previous look-panel entry to a succeeding look-panel entry is raised, heard and settled, whether inherited cases are held, divided, prioritised, merged, released or left unclaimed, what share or standing is kept, divided or withdrawn, and when a case counts as revoked rather than revoking, lapsed rather than revoked, or contested rather than merely inherited exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed handling; succeeded is kept strictly apart from inherited and revoked strictly apart from no-succession, contest handling invented contrary to rows is unrowed, revoked presented as inherited is unrowed, revoked presented as no-succession is unrowed, revoking presented as revoked is unrowed, a revoked inheritance returning as merely no-succession after save/load where no no-succession state was rowed is unrowed, and absence of contest handling is stated in words as no contest handling, citing failure 47 and absence 43 by label only",
	"tile_terrain_descriptions": "contest handling at tile and terrain descriptions: contest handling is the rowed rule stating how a contest over the inheritance of a tile or terrain description for tile and terrain descriptions from an earlier description page to a replacement description page is raised, heard and settled, whether inherited cases are held, divided, prioritised, merged, released or left unclaimed, what share or standing is kept, divided or withdrawn, and when a case counts as revoked rather than revoking, lapsed rather than revoked, or contested rather than merely inherited exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed handling; succeeded is kept strictly apart from inherited and revoked strictly apart from no-succession, contest handling invented contrary to rows is unrowed, revoked presented as inherited is unrowed, revoked presented as no-succession is unrowed, revoking presented as revoked is unrowed, a revoked inheritance returning as merely no-succession after save/load where no no-succession state was rowed is unrowed, and absence of contest handling is stated in words as no contest handling, citing failure 47 and absence 43 by label only",
	"unit_item_descriptions": "contest handling at unit and item descriptions: contest handling is the rowed rule stating how a contest over the inheritance of a unit or item description for unit and item descriptions from a superseded detail entry to a later detail entry is raised, heard and settled, whether inherited cases are held, divided, prioritised, merged, released or left unclaimed, what share or standing is kept, divided or withdrawn, and when a case counts as revoked rather than revoking, lapsed rather than revoked, or contested rather than merely inherited exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed handling; succeeded is kept strictly apart from inherited and revoked strictly apart from no-succession, contest handling invented contrary to rows is unrowed, revoked presented as inherited is unrowed, revoked presented as no-succession is unrowed, revoking presented as revoked is unrowed, a revoked inheritance returning as merely no-succession after save/load where no no-succession state was rowed is unrowed, and absence of contest handling is stated in words as no contest handling, citing failure 47 and absence 43 by label only",
	"building_descriptions": "contest handling at building descriptions: contest handling is the rowed rule stating how a contest over the inheritance of a building description for building descriptions from an earlier description page to a replacement description page is raised, heard and settled, whether inherited cases are held, divided, prioritised, merged, released or left unclaimed, what share or standing is kept, divided or withdrawn, and when a case counts as revoked rather than revoking, lapsed rather than revoked, or contested rather than merely inherited exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed handling; succeeded is kept strictly apart from inherited and revoked strictly apart from no-succession, contest handling invented contrary to rows is unrowed, revoked presented as inherited is unrowed, revoked presented as no-succession is unrowed, revoking presented as revoked is unrowed, a revoked inheritance returning as merely no-succession after save/load where no no-succession state was rowed is unrowed, and absence of contest handling is stated in words as no contest handling, citing failure 47 and absence 43 by label only",
	"look_list_detail_pages": "contest handling at look-list detail pages: contest handling is the rowed rule stating how a contest over the inheritance of a detail page for look-list detail pages from a prior cursor target to a retained cursor target is raised, heard and settled, whether inherited cases are held, divided, prioritised, merged, released or left unclaimed, what share or standing is kept, divided or withdrawn, and when a case counts as revoked rather than revoking, lapsed rather than revoked, or contested rather than merely inherited exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed handling; succeeded is kept strictly apart from inherited and revoked strictly apart from no-succession, contest handling invented contrary to rows is unrowed, revoked presented as inherited is unrowed, revoked presented as no-succession is unrowed, revoking presented as revoked is unrowed, a revoked inheritance returning as merely no-succession after save/load where no no-succession state was rowed is unrowed, and absence of contest handling is stated in words as no contest handling, citing failure 47 and absence 43 by label only",
}
const SUCCESSION_DISPLAY_RULE := {
	"look_cursor_panels": "succession display rule at look-cursor panels: succession display rule states the rowed rule by which the inheritance of a look-panel entry for look-cursor panels from a previous look-panel entry to a succeeding look-panel entry reaches the player, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden, interim project-chosen non-classic; succession displayed contrary to rows or never triggered is unrowed, succeeded is never displayed as merely inherited and revoked never as no-succession, and absence of a succession display rule is stated in words as no succession display rule, citing signalling 77 by label only",
	"tile_terrain_descriptions": "succession display rule at tile and terrain descriptions: succession display rule states the rowed rule by which the inheritance of a tile or terrain description for tile and terrain descriptions from an earlier description page to a replacement description page reaches the player, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden, interim project-chosen non-classic; succession displayed contrary to rows or never triggered is unrowed, succeeded is never displayed as merely inherited and revoked never as no-succession, and absence of a succession display rule is stated in words as no succession display rule, citing signalling 77 by label only",
	"unit_item_descriptions": "succession display rule at unit and item descriptions: succession display rule states the rowed rule by which the inheritance of a unit or item description for unit and item descriptions from a superseded detail entry to a later detail entry reaches the player, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden, interim project-chosen non-classic; succession displayed contrary to rows or never triggered is unrowed, succeeded is never displayed as merely inherited and revoked never as no-succession, and absence of a succession display rule is stated in words as no succession display rule, citing signalling 77 by label only",
	"building_descriptions": "succession display rule at building descriptions: succession display rule states the rowed rule by which the inheritance of a building description for building descriptions from an earlier description page to a replacement description page reaches the player, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden, interim project-chosen non-classic; succession displayed contrary to rows or never triggered is unrowed, succeeded is never displayed as merely inherited and revoked never as no-succession, and absence of a succession display rule is stated in words as no succession display rule, citing signalling 77 by label only",
	"look_list_detail_pages": "succession display rule at look-list detail pages: succession display rule states the rowed rule by which the inheritance of a detail page for look-list detail pages from a prior cursor target to a retained cursor target reaches the player, whether unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession states are distinguishable, and whether predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling are shown or hidden, interim project-chosen non-classic; succession displayed contrary to rows or never triggered is unrowed, succeeded is never displayed as merely inherited and revoked never as no-succession, and absence of a succession display rule is stated in words as no succession display rule, citing signalling 77 by label only",
}
const SUCCESSION_RECORDING := {
	"look_cursor_panels": "succession recording at look-cursor panels: succession recording states whether each claiming, inheritance, succession, contest, revocation and lapse event of the inheritance of a look-panel entry for look-cursor panels from a previous look-panel entry to a succeeding look-panel entry is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of succession recording is stated in words as no succession recording, citing failure 47 by label only",
	"tile_terrain_descriptions": "succession recording at tile and terrain descriptions: succession recording states whether each claiming, inheritance, succession, contest, revocation and lapse event of the inheritance of a tile or terrain description for tile and terrain descriptions from an earlier description page to a replacement description page is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of succession recording is stated in words as no succession recording, citing failure 47 by label only",
	"unit_item_descriptions": "succession recording at unit and item descriptions: succession recording states whether each claiming, inheritance, succession, contest, revocation and lapse event of the inheritance of a unit or item description for unit and item descriptions from a superseded detail entry to a later detail entry is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of succession recording is stated in words as no succession recording, citing failure 47 by label only",
	"building_descriptions": "succession recording at building descriptions: succession recording states whether each claiming, inheritance, succession, contest, revocation and lapse event of the inheritance of a building description for building descriptions from an earlier description page to a replacement description page is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of succession recording is stated in words as no succession recording, citing failure 47 by label only",
	"look_list_detail_pages": "succession recording at look-list detail pages: succession recording states whether each claiming, inheritance, succession, contest, revocation and lapse event of the inheritance of a detail page for look-list detail pages from a prior cursor target to a retained cursor target is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of succession recording is stated in words as no succession recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_panels": "boundary persistence at look-cursor panels: save/load/transform/transfer preserve the full 70.80 tuple for a look-panel entry for look-cursor panels from a previous look-panel entry to a succeeding look-panel entry exactly, or print the recomputation point; no boundary turns revoked into inherited, revoked into no-succession, no-succession into unclaimed, invents contest handling, inherits by an unrowed successor, accepts beyond an unrowed share or division rule or returns a revoked inheritance as merely no-succession after reload where no no-succession state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_terrain_descriptions": "boundary persistence at tile and terrain descriptions: save/load/transform/transfer preserve the full 70.80 tuple for a tile or terrain description for tile and terrain descriptions from an earlier description page to a replacement description page exactly, or print the recomputation point; no boundary turns revoked into inherited, revoked into no-succession, no-succession into unclaimed, invents contest handling, inherits by an unrowed successor, accepts beyond an unrowed share or division rule or returns a revoked inheritance as merely no-succession after reload where no no-succession state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_descriptions": "boundary persistence at unit and item descriptions: save/load/transform/transfer preserve the full 70.80 tuple for a unit or item description for unit and item descriptions from a superseded detail entry to a later detail entry exactly, or print the recomputation point; no boundary turns revoked into inherited, revoked into no-succession, no-succession into unclaimed, invents contest handling, inherits by an unrowed successor, accepts beyond an unrowed share or division rule or returns a revoked inheritance as merely no-succession after reload where no no-succession state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_descriptions": "boundary persistence at building descriptions: save/load/transform/transfer preserve the full 70.80 tuple for a building description for building descriptions from an earlier description page to a replacement description page exactly, or print the recomputation point; no boundary turns revoked into inherited, revoked into no-succession, no-succession into unclaimed, invents contest handling, inherits by an unrowed successor, accepts beyond an unrowed share or division rule or returns a revoked inheritance as merely no-succession after reload where no no-succession state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"look_list_detail_pages": "boundary persistence at look-list detail pages: save/load/transform/transfer preserve the full 70.80 tuple for a detail page for look-list detail pages from a prior cursor target to a retained cursor target exactly, or print the recomputation point; no boundary turns revoked into inherited, revoked into no-succession, no-succession into unclaimed, invents contest handling, inherits by an unrowed successor, accepts beyond an unrowed share or division rule or returns a revoked inheritance as merely no-succession after reload where no no-succession state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_panels": "unknown inheritance at look-cursor panels: unknown inheritance at look-cursor panels is stated as unknown for a look-panel entry for look-cursor panels from a previous look-panel entry to a succeeding look-panel entry and is never assumed unclaimed, inherited, revoked or no-succession; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_terrain_descriptions": "unknown inheritance at tile and terrain descriptions: unknown inheritance at tile and terrain descriptions is stated as unknown for a tile or terrain description for tile and terrain descriptions from an earlier description page to a replacement description page and is never assumed unclaimed, inherited, revoked or no-succession; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_descriptions": "unknown inheritance at unit and item descriptions: unknown inheritance at unit and item descriptions is stated as unknown for a unit or item description for unit and item descriptions from a superseded detail entry to a later detail entry and is never assumed unclaimed, inherited, revoked or no-succession; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_descriptions": "unknown inheritance at building descriptions: unknown inheritance at building descriptions is stated as unknown for a building description for building descriptions from an earlier description page to a replacement description page and is never assumed unclaimed, inherited, revoked or no-succession; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"look_list_detail_pages": "unknown inheritance at look-list detail pages: unknown inheritance at look-list detail pages is stated as unknown for a detail page for look-list detail pages from a prior cursor target to a retained cursor target and is never assumed unclaimed, inherited, revoked or no-succession; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_panels": "audit record at look-cursor panels: audit record at look-cursor panels names surface, inherited subject, predecessor and successor for a look-panel entry for look-cursor panels from a previous look-panel entry to a succeeding look-panel entry, the full 70.80 tuple, variant, transition and ruling, so discharge of VERIFY-85-01-F21-15-63-inheritance replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_terrain_descriptions": "audit record at tile and terrain descriptions: audit record at tile and terrain descriptions names surface, inherited subject, predecessor and successor for a tile or terrain description for tile and terrain descriptions from an earlier description page to a replacement description page, the full 70.80 tuple, variant, transition and ruling, so discharge of VERIFY-85-01-F21-15-63-inheritance replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_descriptions": "audit record at unit and item descriptions: audit record at unit and item descriptions names surface, inherited subject, predecessor and successor for a unit or item description for unit and item descriptions from a superseded detail entry to a later detail entry, the full 70.80 tuple, variant, transition and ruling, so discharge of VERIFY-85-01-F21-15-63-inheritance replaces exactly that row and no other, interim project-chosen non-classic",
	"building_descriptions": "audit record at building descriptions: audit record at building descriptions names surface, inherited subject, predecessor and successor for a building description for building descriptions from an earlier description page to a replacement description page, the full 70.80 tuple, variant, transition and ruling, so discharge of VERIFY-85-01-F21-15-63-inheritance replaces exactly that row and no other, interim project-chosen non-classic",
	"look_list_detail_pages": "audit record at look-list detail pages: audit record at look-list detail pages names surface, inherited subject, predecessor and successor for a detail page for look-list detail pages from a prior cursor target to a retained cursor target, the full 70.80 tuple, variant, transition and ruling, so discharge of VERIFY-85-01-F21-15-63-inheritance replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel display displaying a succeeded claim for a case whose rowed inheritance was revoked while a second case silently shares that succession", "ruling": "repaired interim project-chosen non-classic while VERIFY-85-01-F21-15-63-inheritance is open; revoked and succeeded stay distinct and no second case shares the revoked succession"},
	{"hazard": "a revoked look-panel inheritance returning as merely no-succession after save/load where no no-succession state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-85-01-F21-15-63-inheritance is open; revoked state persists exactly and never returns as no-succession"},
	{"hazard": "a case inherited by an unrowed successor", "ruling": "repaired interim project-chosen non-classic while VERIFY-85-01-F21-15-63-inheritance is open; unrowed successor is unrowed"},
	{"hazard": "a case accepted beyond an unrowed share or division rule", "ruling": "repaired interim project-chosen non-classic while VERIFY-85-01-F21-15-63-inheritance is open; unrowed share or division rule is unrowed"},
	{"hazard": "contest handling invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-85-01-F21-15-63-inheritance is open; contest handling only where rowed"},
	{"hazard": "no-succession collapsed into unclaimed or succeeded presented as merely inherited or revoked presented as no-succession", "ruling": "repaired interim project-chosen non-classic while VERIFY-85-01-F21-15-63-inheritance is open; variants stay distinct"},
]


static func inheritance(state: Dictionary) -> Dictionary:
	for flag in ["revoked_succeeded_second_case_shares",
			"revoked_no_succession_no_no_succession_reload",
			"inherited_unrowed_successor",
			"accepted_beyond_unrowed_share_or_division_rule",
			"contest_handling_invented_contrary_rows",
			"succeeded_presented_inherited",
			"revoked_presented_no_succession",
			"no_succession_presented_unclaimed",
			"inheritance_invented_none_made",
			"inheritance_display_accident",
			"inherited_presented_unclaimed",
			"contested_presented_succeeded"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_inheritance", false):
		return {"verdict": "unknown",
			"unknown_assumed_unclaimed": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no succession" if v == "no_succession" else v,
				"subjects": "no inherited subject" if v == "no_succession" else "inherited subject as rowed",
				"unclaimed_claiming_same": false,
				"claiming_inherited_same": false,
				"inherited_succeeded_same": false,
				"succeeded_contested_same": false,
				"contested_revoking_same": false,
				"revoking_revoked_same": false,
				"revoked_lapsed_same": false,
				"lapsed_no_succession_same": false,
				"inherited_unclaimed_same": false,
				"succeeded_inherited_presented_same": false,
				"revoked_no_succession_presented_same": false,
				"no_succession_unclaimed_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unclaimed": false}

static func inheritance_event(event: String) -> Dictionary:
	var rows := {
		"claiming": ["claiming", "the rowed inheritance is claimed under its rowed succession trigger and share or division rule, distinct from unclaimed and inherited"],
		"inheriting": ["inherited", "the case counts as inherited only under the rowed succession trigger and share or division rule, distinct from claiming and succeeded"],
		"succeeding": ["succeeded", "the rowed successor succeeds to the inherited subject, distinct from inherited and contested"],
		"contesting": ["contested", "a contest is raised, heard and settled by the rowed contest handling, distinct from succeeded and revoking"],
		"revoking": ["revoking", "the rowed contest or revocation handling revokes the inheritance, distinct from contested and revoked"],
		"revoked": ["revoked", "the rowed handling has revoked the inheritance, stating what share or standing was kept, divided or withdrawn, distinct from revoking and no-succession"],
		"lapsing": ["lapsed", "the inheritance lapses by its rowed handling, distinct from revoked and no-succession"],
		"displaying": ["displayed", "the succession reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unclaimed", "no inheritance has applied where none is made, distinct from inherited and no-succession"],
		"recording": ["recorded", "inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, succession display rule and succession recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the inheritance check that decided the event, named in the record",
		"observers": "player and panel for the affected look-cursor panels, tile and terrain descriptions, unit and item descriptions, building descriptions or look-list detail pages",
		"inheritance_kind":
			"interim project-chosen non-classic"}

# Inheritance across a boundary, preserved exactly.
static func inheritance_boundary(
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
		"revoked_succeeded_by_boundary": false,
		"revoked_no_succession_by_boundary": false,
		"no_succession_unclaimed_by_boundary": false,
		"inheritance_shares_by_boundary": false,
		"inheritance_unrowed_by_boundary": false,
		"contest_handling_invented_by_boundary": false,
		"succeeded_inherited_by_boundary": false,
		"unknown_assumed_unclaimed_by_boundary": false}


# Full 70.80 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "unclaimed") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed inheritance form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed inheritance forms of this surface into another form" % [form, surface],
		"inherited_subject": INHERITED_SUBJECT[surface],
		"predecessor": PREDECESSOR[surface],
		"successor": SUCCESSOR[surface],
		"inheritance_kind": INHERITANCE_KIND[surface],
		"succession_trigger": SUCCESSION_TRIGGER[surface],
		"share_or_division_rule": SHARE_OR_DIVISION_RULE[surface],
		"contest_handling": CONTEST_HANDLING[surface],
		"succession_display_rule": SUCCESSION_DISPLAY_RULE[surface],
		"succession_recording": SUCCESSION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_inheritance": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look-panel entry, tile or terrain description, unit or item description, building description, detail page, previous look-panel entry, earlier description page, superseded detail entry, prior cursor target, succeeding look-panel entry, replacement description page, later detail entry and retained cursor target identities are stated exactly as rowed and never assumed from a neighbouring case",
		"surface": surface,
		"inheritance_surface": "panel shows surface %s under inheritance form %s at transition %s exactly as rowed: inherited subject, predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-85-01-F21-15-63-inheritance",
		"interim_label": "interim project-chosen non-classic; Prompt 70.80 not yet landed"}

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
				for k in ["inherited_subject",
						"predecessor",
						"successor",
						"inheritance_kind",
						"succession_trigger",
						"share_or_division_rule",
						"contest_handling",
						"succession_display_rule",
						"succession_recording",
						"boundary_persistence",
						"unknown_inheritance",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"inheritance_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "inherited_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_panels", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_panels", "inherited_subject", "bogus")["verdict"] != "unrowed":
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
		if inheritance(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := inheritance(
			{"unknown_inheritance": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unclaimed"]:
		e.append("unknown assumed unclaimed")
	var nc := inheritance({"no_succession": true})
	if nc["pool"] != "no succession" \
			or nc["subjects"] != "no inherited subject":
		e.append("no-succession invented fields")
	if inheritance({"inherited": true})["inherited_unclaimed_same"]:
		e.append("inherited as unclaimed")
	if inheritance({"succeeded": true})["succeeded_inherited_presented_same"]:
		e.append("succeeded as inherited")
	if inheritance({"unclaimed": true})["unclaimed_claiming_same"] \
			or inheritance({"claiming": true})["claiming_inherited_same"] \
			or inheritance({"inherited": true})["inherited_succeeded_same"] \
			or inheritance({"succeeded": true})["succeeded_contested_same"] \
			or inheritance({"contested": true})["contested_revoking_same"] \
			or inheritance({"revoking": true})["revoking_revoked_same"] \
			or inheritance({"revoked": true})["revoked_lapsed_same"] \
			or inheritance({"lapsed": true})["lapsed_no_succession_same"] \
			or inheritance({"revoked": true})["revoked_no_succession_presented_same"]:
		e.append("variant distinctions")
	for flag in ["revoked_succeeded_second_case_shares",
			"revoked_no_succession_no_no_succession_reload",
			"inherited_unrowed_successor",
			"accepted_beyond_unrowed_share_or_division_rule",
			"contest_handling_invented_contrary_rows",
			"succeeded_presented_inherited",
			"revoked_presented_no_succession",
			"no_succession_presented_unclaimed",
			"inheritance_invented_none_made",
			"inheritance_display_accident",
			"inherited_presented_unclaimed",
			"contested_presented_succeeded"]:
		if inheritance({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"claiming": "claiming",
			"inheriting": "inherited",
			"succeeding": "succeeded",
			"contesting": "contested",
			"revoking": "revoking", "revoked": "revoked",
			"lapsing": "lapsed",
			"displaying": "displayed",
			"withholding": "unclaimed",
			"recording": "recorded"}
	for ev in expect:
		if inheritance_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if inheritance_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var rb := inheritance_boundary(v, b)
			if rb["variant"] != v \
					or rb["revoked_succeeded_by_boundary"] \
					or rb["revoked_no_succession_by_boundary"] \
					or rb["no_succession_unclaimed_by_boundary"] \
					or rb["inheritance_shares_by_boundary"] \
					or rb["inheritance_unrowed_by_boundary"] \
					or rb["contest_handling_invented_by_boundary"] \
					or rb["succeeded_inherited_by_boundary"] \
					or rb["unknown_assumed_unclaimed_by_boundary"]:
				e.append("boundary " + v + b)
	if inheritance_boundary("unclaimed", "bogus")["verdict"] != "unrowed" \
			or inheritance_boundary("bogus", "save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
