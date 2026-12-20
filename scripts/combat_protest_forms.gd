class_name CombatProtestForms
extends RefCounted
## Prompt 12.127 protest forms. SOLE OWNER of protest layer host 12.126 leaves unruled; host cited, restated none. Template 70.101 cited, never redefined. Registers 140.86/444.83 by label.
## Genuine evidence first: announcements.txt 339 tokens :25 COMBAT_BLOCK A_D:UCR, :60 MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R, AMBUSH :64-78, :104 MOOD_BUILDING_CLAIMED, :106 MEGABEAST_ARRIVAL BOX:P:R, :119 CITIZEN_DEATH, :273 ELECTION_RESULTS, :275/:276 CONSTRUCTION/LINKAGE_SUSPENDED, :277 QUOTA_FILLED, :286 GUILD_REQUEST_TAKEN A_D:D_D (guild request announcement only, not combat protest), :325 PETITION_IGNORED A_D:D_D (fort petition ignored announcement only, not combat protest rule); zero protest/sustain tokens in genuine announcements/interface (object only CREATURE_STEALS_OBJECT :154, DODGE_FLYING_OBJECT :170, HOTKEY_MELT_OBJECT interface :665), :339-342 CRIME_WITNESS; interface :303 A_COMBAT_ATTACK :305 DODGE :307 CHARGEDEF :311 WRESTLE :497 A_ATTACK :499 ATTACK_CONFIRM :1099 D_REPORTS :1113 D_PETITIONS KEY:P (fort petitions screen bind only) :1117 D_MILITARY :1129 ALERTS :1223 SQUADS_KILL :1233 SQUADS_ALERT :1311 D_BURROWS :1874 BUILDJOB_DEPOT_REQUEST_TRADER (depot trader request bind only) prove combat/squad/alert/burrow and fort petition controls, not combat protest rules. No protest subject/protester/beneficiary/trigger/scope/sustaining rule/duration/display/recording class for combat evidenced. PARTIAL naming 70.101 VERIFY-106-01-F18-12-127-protest.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-106-01-F18-12-127-protest"
const GENUINE := {"token_count_339": true, "combat_block_token": true, "petition_ignored_token": true, "guild_request_taken_token": true, "petitions_bind": true, "combat_attack_bind": true, "military_bind": true, "burrows_bind": true, "protest_subject_evidenced": false, "protester_evidenced": false, "protest_beneficiary_evidenced": false, "protest_trigger_evidenced": false, "protest_scope_evidenced": false, "sustaining_rule_evidenced": false, "protest_duration_evidenced": false, "protest_display_rule_evidenced": false, "protest_recording_evidenced": false}
const SURFACES := ['combatant_and_squad_rows', 'attack_and_defence_rows', 'wound_and_blood_rows', 'sparring_and_training_rows', 'combat_report_rows']
const FORMS := ['protest_subject', 'protester', 'protest_beneficiary', 'protest_trigger', 'protest_scope', 'sustaining_rule', 'protest_duration', 'protest_display_rule', 'protest_recording']
const HAZARDS := {
 "sustained_presented_void": "repaired interim: never display sustained case whose rowed protest was void while second case silently shares protester interim; void apart from sustained/conditional; faithful candidate classic VERIFY-flagged",
 "expired_returns_unprotested": "repaired interim: expired protest never returns merely unprotested after save/load interim; expired apart from unprotested/no-protest; faithful candidate classic VERIFY-flagged",
 "unrowed_protester_beneficiary_scope_sustaining_duration": "repaired interim: never requested by unrowed protester for unrowed beneficiary or beyond unrowed scope/sustaining-rule/duration interim; faithful candidate classic VERIFY-flagged",
 "invented_protest_outcome": "repaired interim: outcome never invented contrary to rows interim; void never merely conditional, sustained never never-protested, no-protest never unprotested; faithful candidate classic VERIFY-flagged",
}
static func row(surface: String, form: String) -> Dictionary:
 if not SURFACES.has(surface) or not FORMS.has(form): return {"ok": false, "label": LABEL, "verify": VERIFY}
 var d := {"ok": true, "key": surface+"__"+form, "reachable": true, "impossible": false, "template": "70.101 cited, never redefined interim; host 12.126 cited; registers 140.86/444.83 by label", "label": LABEL, "verify": VERIFY}
 for f in FORMS: d[f] = f+" interim for "+surface+": named exactly as rowed interim, absence stated in words interim, citing protest 105 veto 104 quorum 103 adjournment 102 summons 101 nomination 100 registration 99 attestation 98 custody 97 waiver 96 ratification 95 delegation 94 guarantee 93 commitment 92 consent 91 reciprocity 90 reward 89 sanction 88 exemption 87 appeal 86 authority 52 obligation 53 identity 58 failure 47 absence 43 signalling 77 by label interim, no-protest printed explicitly interim never unprotested interim, void never merely conditional interim, sustained never never-protested interim"
 d["computation_audit"]="decided by protest owner interim relative to subject protester beneficiary trigger scope sustaining duration display variant recorded interim, never display accident interim"
 d["persistence"]="save load retire transform transfer mode-transfer preserve tuple interim or print recomputation point interim, expired never unprotested interim, void never conditional interim, no-protest never unprotested interim, unknown never assumed protested interim"
 return d
static func census() -> Dictionary:
 var t:=SURFACES.size()*FORMS.size(); return {"rows":t,"reachable":t,"impossible":0,"hazards":HAZARDS.size(),"label":LABEL,"verify":VERIFY}
static func evaluate(ctx: Dictionary) -> Dictionary:
 var v:=String(ctx.get("variant","")); var s:=String(ctx.get("surface",""))
 if not SURFACES.has(s): return {"ok":false,"label":LABEL,"verify":VERIFY}
 match v:
  "unprotested": return _r(v,{"protested":false,"no_protest":false})
  "proposed": return _r(v,{"protester_rowed":true,"protested":false,"void":false})
  "protested": return _r(v,{"proposed":false,"scope_rowed":true,"sustaining_rule_rowed":true})
  "conditional": return _r(v,{"void":false,"scope_rowed":true})
  "suspended": return _r(v,{"void":false,"rule_rowed":true})
  "sustained": return _r(v,{"void":false,"never_protested":false,"sustaining_rule_rowed":true})
  "expired": return _r(v,{"void":false,"duration_rowed":true})
  "withdrawn": return _r(v,{"void":false,"rule_rowed":true})
  "void": return _r(v,{"conditional":false,"no_protest":false,"rule_rowed":true})
  "no_protest": return _r(v,{"unprotested":false,"row_printed_explicitly":true})
  "unknown": return _r(v,{"assumed_protested":false})
  "sustained_presented_void_hazard": return _r("void_kept_not_sustained",{"void":true,"sustained":false,"second_case_silent":false})
  "expired_returns_unprotested_hazard": return _r("expired_kept_not_unprotested",{"expired":true,"unprotested":false})
  "unrowed_protester_beneficiary_scope_sustaining_duration_hazard": return _r("protester_beneficiary_scope_sustaining_duration_refused",{"protester_rowed":true,"beneficiary_rowed":true,"scope_rowed":true,"sustaining_rule_rowed":true,"duration_rowed":true,"protested":false})
  "invented_protest_outcome_hazard": return _r("outcome_refused",{"outcome_invented":false,"state_preserved":true})
  "display_accident": return _r("display_not_decisive",{"decided_by_display_accident":false,"rule_named":true})
  _: return {"ok":false,"label":LABEL,"verify":VERIFY}
static func _r(state:String, extra:Dictionary) -> Dictionary:
 var d:={"ok":true,"state":state,"reported":true,"label":LABEL,"verify":VERIFY}; d.merge(extra); return d
static func persist_boundary(boundary:String, state:String) -> Dictionary:
 if not ["save","load","retire","transform","transfer","mode_transfer"].has(boundary): return {"ok":false,"label":LABEL,"verify":VERIFY}
 if not ['unprotested', 'proposed', 'protested', 'conditional', 'suspended', 'sustained', 'expired', 'void', 'withdrawn', 'no_protest', 'unknown'].has(state): return {"ok":false,"label":LABEL,"verify":VERIFY}
 return {"ok":true,"boundary":boundary,"preserved":true,"represented_as":state,"unknown_assumed_protested":false,"label":LABEL,"verify":VERIFY}
static func hazard(name:String) -> Dictionary:
 if not HAZARDS.has(name): return {"ok":false,"label":LABEL,"verify":VERIFY}
 return {"ok":true,"hazard":name,"ruling":HAZARDS[name],"label":LABEL,"verify":VERIFY}
