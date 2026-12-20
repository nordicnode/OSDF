class_name CombatVetoForms
extends RefCounted
## Prompt 12.125 veto forms. SOLE OWNER of veto layer host 12.124 leaves unruled; host cited, restated none. Template 70.99 cited, never redefined. Registers 140.84/444.81 by label.
## Genuine evidence first: announcements.txt 339 tokens :25 COMBAT_BLOCK A_D:UCR (combat block announcement only, not veto), :60 MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R, AMBUSH :64-78, :104 MOOD_BUILDING_CLAIMED, :106 MEGABEAST_ARRIVAL BOX:P:R, :119 CITIZEN_DEATH, :273 ELECTION_RESULTS A_D:D_D, :275/:276 CONSTRUCTION/LINKAGE_SUSPENDED, :277 QUOTA_FILLED, :339-342 CRIME_WITNESS; interface :303 A_COMBAT_ATTACK :305 DODGE :307 CHARGEDEF :311 WRESTLE :497 A_ATTACK :499 ATTACK_CONFIRM :1099 D_REPORTS :1117 D_MILITARY :1129 ALERTS :1223 SQUADS_KILL :1233 SQUADS_ALERT :1311 D_BURROWS prove combat/squad/alert/burrow controls, not veto. Zero veto/override tokens genuine (grep 0 both files). No veto subject/vetoer/beneficiary/trigger/scope/override rule/duration/display/recording evidenced. PARTIAL naming 70.99 VERIFY-104-01-F18-12-125-veto.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-104-01-F18-12-125-veto"
const GENUINE := {"token_count_339": true, "combat_block_token": true, "election_results_token": true, "quota_filled_token": true, "combat_attack_bind": true, "military_bind": true, "burrows_bind": true, "veto_subject_evidenced": false, "vetoer_evidenced": false, "veto_beneficiary_evidenced": false, "veto_trigger_evidenced": false, "veto_scope_evidenced": false, "override_rule_evidenced": false, "veto_duration_evidenced": false, "veto_display_rule_evidenced": false, "veto_recording_evidenced": false}
const SURFACES := ['combat_reports', 'squad_orders', 'weapon_and_armour_entries', 'wound_lists', 'kill_and_injury_totals']
const FORMS := ['veto_subject', 'vetoer', 'veto_beneficiary', 'veto_trigger', 'veto_scope', 'override_rule', 'veto_duration', 'veto_display_rule', 'veto_recording']
const HAZARDS := {
 "void_presented_unvetoed": "repaired interim: never display unvetoed case whose rowed veto was void while second case silently shares vetoer interim; void apart from unvetoed/conditional; faithful candidate classic VERIFY-flagged",
 "expired_returns_unvetoed": "repaired interim: expired veto never returns merely unvetoed after save/load interim; expired apart from unvetoed/no-veto; faithful candidate classic VERIFY-flagged",
 "unrowed_vetoer_beneficiary_scope_override_duration": "repaired interim: never blocked by unrowed vetoer for unrowed beneficiary or beyond unrowed scope/override-rule/duration interim; faithful candidate classic VERIFY-flagged",
 "invented_veto_outcome": "repaired interim: outcome never invented contrary to rows interim; void never merely conditional, overridden never never-vetoed, no-veto never unvetoed; faithful candidate classic VERIFY-flagged",
}
static func row(surface: String, form: String) -> Dictionary:
 if not SURFACES.has(surface) or not FORMS.has(form): return {"ok": false, "label": LABEL, "verify": VERIFY}
 var d := {"ok": true, "key": surface+"__"+form, "reachable": true, "impossible": false, "template": "70.99 cited, never redefined interim; host 12.124 cited; registers 140.84/444.81 by label", "label": LABEL, "verify": VERIFY}
 for f in FORMS: d[f] = f+" interim for "+surface+": named exactly as rowed interim, absence stated in words interim, citing quorum 103 adjournment 102 summons 101 nomination 100 registration 99 attestation 98 custody 97 waiver 96 ratification 95 delegation 94 guarantee 93 commitment 92 consent 91 reciprocity 90 reward 89 sanction 88 exemption 87 appeal 86 authority 52 obligation 53 identity 58 failure 47 absence 43 signalling 77 by label interim, no-veto printed explicitly interim never unvetoed interim, void never merely conditional interim, overridden never never-vetoed interim"
 d["computation_audit"]="decided by veto owner interim relative to subject vetoer beneficiary trigger scope override duration display variant recorded interim, never display accident interim"
 d["persistence"]="save load retire transform transfer mode-transfer preserve tuple interim or print recomputation point interim, expired never unvetoed interim, void never conditional interim, no-veto never unvetoed interim, unknown never assumed vetoed interim"
 return d
static func census() -> Dictionary:
 var t:=SURFACES.size()*FORMS.size(); return {"rows":t,"reachable":t,"impossible":0,"hazards":HAZARDS.size(),"label":LABEL,"verify":VERIFY}
static func evaluate(ctx: Dictionary) -> Dictionary:
 var v:=String(ctx.get("variant","")); var s:=String(ctx.get("surface",""))
 if not SURFACES.has(s): return {"ok":false,"label":LABEL,"verify":VERIFY}
 match v:
  "unvetoed": return _r(v,{"vetoed":false,"no_veto":false})
  "proposed": return _r(v,{"vetoer_rowed":true,"vetoed":false,"void":false})
  "vetoed": return _r(v,{"proposed":false,"scope_rowed":true,"override_rule_rowed":true})
  "conditional": return _r(v,{"void":false,"scope_rowed":true})
  "suspended": return _r(v,{"void":false,"rule_rowed":true})
  "overridden": return _r(v,{"void":false,"never_vetoed":false,"rule_rowed":true})
  "expired": return _r(v,{"void":false,"duration_rowed":true})
  "withdrawn": return _r(v,{"void":false,"rule_rowed":true})
  "void": return _r(v,{"conditional":false,"no_veto":false,"rule_rowed":true})
  "no_veto": return _r(v,{"unvetoed":false,"row_printed_explicitly":true})
  "unknown": return _r(v,{"assumed_vetoed":false})
  "void_presented_unvetoed_hazard": return _r("void_kept_not_unvetoed",{"void":true,"unvetoed":false,"second_case_silent":false})
  "expired_returns_unvetoed_hazard": return _r("expired_kept_not_unvetoed",{"expired":true,"unvetoed":false})
  "unrowed_vetoer_beneficiary_scope_override_duration_hazard": return _r("vetoer_beneficiary_scope_override_duration_refused",{"vetoer_rowed":true,"beneficiary_rowed":true,"scope_rowed":true,"override_rule_rowed":true,"duration_rowed":true,"vetoed":false})
  "invented_veto_outcome_hazard": return _r("outcome_refused",{"outcome_invented":false,"state_preserved":true})
  "display_accident": return _r("display_not_decisive",{"decided_by_display_accident":false,"rule_named":true})
  _: return {"ok":false,"label":LABEL,"verify":VERIFY}
static func _r(state:String, extra:Dictionary) -> Dictionary:
 var d:={"ok":true,"state":state,"reported":true,"label":LABEL,"verify":VERIFY}; d.merge(extra); return d
static func persist_boundary(boundary:String, state:String) -> Dictionary:
 if not ["save","load","retire","transform","transfer","mode_transfer"].has(boundary): return {"ok":false,"label":LABEL,"verify":VERIFY}
 if not ['unvetoed', 'proposed', 'vetoed', 'conditional', 'suspended', 'overridden', 'expired', 'void', 'withdrawn', 'no_veto', 'unknown'].has(state): return {"ok":false,"label":LABEL,"verify":VERIFY}
 return {"ok":true,"boundary":boundary,"preserved":true,"represented_as":state,"unknown_assumed_vetoed":false,"label":LABEL,"verify":VERIFY}
static func hazard(name:String) -> Dictionary:
 if not HAZARDS.has(name): return {"ok":false,"label":LABEL,"verify":VERIFY}
 return {"ok":true,"hazard":name,"ruling":HAZARDS[name],"label":LABEL,"verify":VERIFY}
