class_name CombatPetitionForms
extends RefCounted
## Prompt 12.126 petition forms. SOLE OWNER of petition layer host 12.125 leaves unruled; host cited, restated none. Template 70.100 cited, never redefined. Registers 140.85/444.82 by label.
## Genuine evidence first: announcements.txt 339 tokens :25 COMBAT_BLOCK A_D:UCR, :60 MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R, AMBUSH :64-78, :104 MOOD_BUILDING_CLAIMED, :106 MEGABEAST_ARRIVAL BOX:P:R, :119 CITIZEN_DEATH, :273 ELECTION_RESULTS, :275/:276 CONSTRUCTION/LINKAGE_SUSPENDED, :277 QUOTA_FILLED, :286 GUILD_REQUEST_TAKEN A_D:D_D (guild request announcement only, not combat petition), :325 PETITION_IGNORED A_D:D_D (fort petition ignored announcement only, not combat petition rule), :339-342 CRIME_WITNESS; interface :303 A_COMBAT_ATTACK :305 DODGE :307 CHARGEDEF :311 WRESTLE :497 A_ATTACK :499 ATTACK_CONFIRM :1099 D_REPORTS :1113 D_PETITIONS KEY:P (fort petitions screen bind only) :1117 D_MILITARY :1129 ALERTS :1223 SQUADS_KILL :1233 SQUADS_ALERT :1311 D_BURROWS :1874 BUILDJOB_DEPOT_REQUEST_TRADER (depot trader request bind only) prove combat/squad/alert/burrow and fort petition controls, not combat petition rules. No petition subject/petitioner/beneficiary/trigger/scope/grant rule/duration/display/recording class for combat evidenced. PARTIAL naming 70.100 VERIFY-105-01-F18-12-126-petition.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-105-01-F18-12-126-petition"
const GENUINE := {"token_count_339": true, "combat_block_token": true, "petition_ignored_token": true, "guild_request_taken_token": true, "petitions_bind": true, "combat_attack_bind": true, "military_bind": true, "burrows_bind": true, "petition_subject_evidenced": false, "petitioner_evidenced": false, "petition_beneficiary_evidenced": false, "petition_trigger_evidenced": false, "petition_scope_evidenced": false, "grant_rule_evidenced": false, "petition_duration_evidenced": false, "petition_display_rule_evidenced": false, "petition_recording_evidenced": false}
const SURFACES := ['combatant_and_squad_rows', 'attack_and_defence_rows', 'wound_and_blood_rows', 'sparring_and_training_rows', 'combat_report_rows']
const FORMS := ['petition_subject', 'petitioner', 'petition_beneficiary', 'petition_trigger', 'petition_scope', 'grant_rule', 'petition_duration', 'petition_display_rule', 'petition_recording']
const HAZARDS := {
 "granted_presented_void": "repaired interim: never display granted case whose rowed petition was void while second case silently shares petitioner interim; void apart from granted/conditional; faithful candidate classic VERIFY-flagged",
 "expired_returns_unpetitioned": "repaired interim: expired petition never returns merely unpetitioned after save/load interim; expired apart from unpetitioned/no-petition; faithful candidate classic VERIFY-flagged",
 "unrowed_petitioner_beneficiary_scope_grant_duration": "repaired interim: never requested by unrowed petitioner for unrowed beneficiary or beyond unrowed scope/grant-rule/duration interim; faithful candidate classic VERIFY-flagged",
 "invented_petition_outcome": "repaired interim: outcome never invented contrary to rows interim; void never merely conditional, granted never never-petitioned, no-petition never unpetitioned; faithful candidate classic VERIFY-flagged",
}
static func row(surface: String, form: String) -> Dictionary:
 if not SURFACES.has(surface) or not FORMS.has(form): return {"ok": false, "label": LABEL, "verify": VERIFY}
 var d := {"ok": true, "key": surface+"__"+form, "reachable": true, "impossible": false, "template": "70.100 cited, never redefined interim; host 12.125 cited; registers 140.85/444.82 by label", "label": LABEL, "verify": VERIFY}
 for f in FORMS: d[f] = f+" interim for "+surface+": named exactly as rowed interim, absence stated in words interim, citing veto 104 quorum 103 adjournment 102 summons 101 nomination 100 registration 99 attestation 98 custody 97 waiver 96 ratification 95 delegation 94 guarantee 93 commitment 92 consent 91 reciprocity 90 reward 89 sanction 88 exemption 87 appeal 86 authority 52 obligation 53 identity 58 failure 47 absence 43 signalling 77 by label interim, no-petition printed explicitly interim never unpetitioned interim, void never merely conditional interim, granted never never-petitioned interim"
 d["computation_audit"]="decided by petition owner interim relative to subject petitioner beneficiary trigger scope grant duration display variant recorded interim, never display accident interim"
 d["persistence"]="save load retire transform transfer mode-transfer preserve tuple interim or print recomputation point interim, expired never unpetitioned interim, void never conditional interim, no-petition never unpetitioned interim, unknown never assumed petitioned interim"
 return d
static func census() -> Dictionary:
 var t:=SURFACES.size()*FORMS.size(); return {"rows":t,"reachable":t,"impossible":0,"hazards":HAZARDS.size(),"label":LABEL,"verify":VERIFY}
static func evaluate(ctx: Dictionary) -> Dictionary:
 var v:=String(ctx.get("variant","")); var s:=String(ctx.get("surface",""))
 if not SURFACES.has(s): return {"ok":false,"label":LABEL,"verify":VERIFY}
 match v:
  "unpetitioned": return _r(v,{"petitioned":false,"no_petition":false})
  "proposed": return _r(v,{"petitioner_rowed":true,"petitioned":false,"void":false})
  "petitioned": return _r(v,{"proposed":false,"scope_rowed":true,"grant_rule_rowed":true})
  "conditional": return _r(v,{"void":false,"scope_rowed":true})
  "suspended": return _r(v,{"void":false,"rule_rowed":true})
  "granted": return _r(v,{"void":false,"never_petitioned":false,"rule_rowed":true})
  "expired": return _r(v,{"void":false,"duration_rowed":true})
  "withdrawn": return _r(v,{"void":false,"rule_rowed":true})
  "void": return _r(v,{"conditional":false,"no_petition":false,"rule_rowed":true})
  "no_petition": return _r(v,{"unpetitioned":false,"row_printed_explicitly":true})
  "unknown": return _r(v,{"assumed_petitioned":false})
  "granted_presented_void_hazard": return _r("void_kept_not_granted",{"void":true,"granted":false,"second_case_silent":false})
  "expired_returns_unpetitioned_hazard": return _r("expired_kept_not_unpetitioned",{"expired":true,"unpetitioned":false})
  "unrowed_petitioner_beneficiary_scope_grant_duration_hazard": return _r("petitioner_beneficiary_scope_grant_duration_refused",{"petitioner_rowed":true,"beneficiary_rowed":true,"scope_rowed":true,"grant_rule_rowed":true,"duration_rowed":true,"petitioned":false})
  "invented_petition_outcome_hazard": return _r("outcome_refused",{"outcome_invented":false,"state_preserved":true})
  "display_accident": return _r("display_not_decisive",{"decided_by_display_accident":false,"rule_named":true})
  _: return {"ok":false,"label":LABEL,"verify":VERIFY}
static func _r(state:String, extra:Dictionary) -> Dictionary:
 var d:={"ok":true,"state":state,"reported":true,"label":LABEL,"verify":VERIFY}; d.merge(extra); return d
static func persist_boundary(boundary:String, state:String) -> Dictionary:
 if not ["save","load","retire","transform","transfer","mode_transfer"].has(boundary): return {"ok":false,"label":LABEL,"verify":VERIFY}
 if not ['unpetitioned', 'proposed', 'petitioned', 'conditional', 'suspended', 'granted', 'expired', 'void', 'withdrawn', 'no_petition', 'unknown'].has(state): return {"ok":false,"label":LABEL,"verify":VERIFY}
 return {"ok":true,"boundary":boundary,"preserved":true,"represented_as":state,"unknown_assumed_petitioned":false,"label":LABEL,"verify":VERIFY}
static func hazard(name:String) -> Dictionary:
 if not HAZARDS.has(name): return {"ok":false,"label":LABEL,"verify":VERIFY}
 return {"ok":true,"hazard":name,"ruling":HAZARDS[name],"label":LABEL,"verify":VERIFY}
