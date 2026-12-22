extends RefCounted
## Conversation / social type surfaces owner (dwarf-life census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario conversation-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 14/0, tick delta 620):
## df.talk_choice_type has exactly 196 keys, Greet=0 through
## ProvideDirectionsBuilding=200, sparse with genuine gaps at
## 28, 31, 44, 112 and 183 (SummarizeConflict=118,
## OrderDrink=176, RentRoom=177). Of 13 candidate type names,
## 7 exist (talk_choice, conversation, histfig_hf_link_type,
## histfig_entity_link_type, histfig_hf_link,
## histfig_entity_link, unit_relationship_type) and 6 are
## absent (conversation_type, conversationst,
## unit_conversation, interaction_type, relationship_type,
## social_skill_type). df.histfig_hf_link_type has 16 keys
## MOTHER=0..DECEASED_SPOUSE=15; df.histfig_entity_link_type
## has 17 MEMBER=0..FORMER_OCCUPATION=16;
## df.unit_relationship_type has 49, None=-1, Pet=0..
## ProtectorOfTheWeak=47. The live ui_advmode.conversation
## record carries 12 fields and 0 choices in fortress mode.
## Each of the 7 citizens held 1 histfig link (all DEITY,
## total 7) and 3 entity links (MEMBER=20, POSITION=1,
## total 21; distinct link types 3, total 28), all stable
## across the advance; no citizen had a current job. Unit
## social-named fields were conversations, relationship_ids
## and social_activities; the histfig surface carried
## vague_relationships. Granite boulder and steel bars
## controls staged at the first citizen survived.
##
## PARTIAL, named: no conversation is performed in the genuine
## scene or here -- adventure talk choices are enum/record
## evidence only, fortress socializing is not forced, and
## OSDF has no dialogue generation, talk-choice offering,
## conversation state machine, relationship formation or
## histfig/entity provenance generation yet. OSDF citizens
## carry the social record fields empty from spawn, the
## fortress conversation state holds 0 choices in the genuine
## 12-field shape, and histfig/entity links can be staged and
## censused in the genuine shapes; link_strength, unk field
## values and conversation-state defaults were not measured
## by the genuine scene and carry neutral values here. The
## type and record surfaces below are exact; the behaviour
## behind them is not simulated yet.

# Genuine df.talk_choice_type, 196 keys, sparse 0..200.
const TALK_CHOICE_TYPES := {
	"Greet": 0, "Nevermind": 1, "Trade": 2, "AskJoin": 3, "AskSurroundings": 4,
	"SayGoodbye": 5, "AskStructure": 6, "AskFamily": 7, "AskProfession": 8, "AskPermissionSleep": 9,
	"AccuseNightCreature": 10, "AskTroubles": 11, "BringUpEvent": 12, "SpreadRumor": 13,
	"ReplyGreeting": 14, "RefuseConversation": 15, "ReplyImpersonate": 16, "BringUpIncident": 17,
	"TellNothingChanged": 18, "Goodbye2": 19, "ReturnTopic": 20, "ChangeSubject": 21,
	"AskTargetAction": 22, "RequestSuggestAction": 23, "AskJoinInsurrection": 24,
	"AskJoinRescue": 25, "StateOpinion": 26, "RespondJoinInsurrection": 27, "AllowPermissionSleep": 29,
	"DenyPermissionSleep": 30, "AskJoinAdventure": 32, "AskGuideLocation": 33,
	"RespondJoin": 34, "RespondJoin2": 35, "OfferCondolences": 36, "StateNotAcquainted": 37,
	"SuggestTravel": 38, "SuggestTalk": 39, "RequestSelfRescue": 40, "AskWhatHappened": 41,
	"AskBeRescued": 42, "SayNotRemember": 43, "SayNoFamily": 45, "StateUnitLocation": 46,
	"ReferToElder": 47, "AskComeCloser": 48, "DoBusiness": 49, "AskComeStoreLater": 50,
	"AskComeMarketLater": 51, "TellTryShopkeeper": 52, "DescribeSurroundings": 53,
	"AskWaitUntilHome": 54, "DescribeFamily": 55, "StateAge": 56, "DescribeProfession": 57,
	"AnnounceNightCreature": 58, "StateIncredulity": 59, "BypassGreeting": 60,
	"AskCeaseHostilities": 61, "DemandYield": 62, "HawkWares": 63, "YieldTerror": 64,
	"Yield": 65, "ExpressOverwhelmingEmotion": 66, "ExpressGreatEmotion": 67,
	"ExpressEmotion": 68, "ExpressMinorEmotion": 69, "ExpressLackEmotion": 70,
	"OutburstFleeConflict": 71, "StateFleeConflict": 72, "MentionJourney": 73,
	"SummarizeTroubles": 74, "AskAboutIncident": 75, "AskDirectionsPerson": 76,
	"AskDirectionsPlace": 77, "AskWhereabouts": 78, "RequestGuide": 79, "RequestGuide2": 80,
	"ProvideDirections": 81, "ProvideWhereabouts": 82, "TellTargetSelf": 83, "TellTargetDead": 84,
	"RecommendGuide": 85, "ProfessIgnorance": 86, "TellAboutPlace": 87, "AskFavorMenu": 88,
	"AskWait": 89, "AskFollow": 90, "ApologizeBusy": 91, "ComplyOrder": 92, "AgreeFollow": 93,
	"ExchangeItems": 94, "AskComeCloser2": 95, "InitiateBarter": 96, "AgreeCeaseHostile": 97,
	"RefuseCeaseHostile": 98, "RefuseCeaseHostile2": 99, "RefuseYield": 100, "RefuseYield2": 101,
	"Brag": 102, "DescribeRelation": 103, "ClaimSite": 104, "AnnounceLairHunt": 105,
	"RequestDuty": 106, "AskJoinService": 107, "AcceptService": 108, "TellRemainVigilant": 109,
	"GiveServiceOrder": 110, "WelcomeSelfHome": 111, "AskTravelReason": 113, "TellTravelReason": 114,
	"AskLocalRuler": 115, "ComplainAgreement": 116, "CancelAgreement": 117, "SummarizeConflict": 118,
	"SummarizeViews": 119, "AskClaimStrength": 120, "AskArmyPosition": 121, "AskOtherClaims": 122,
	"AskDeserters": 123, "AskSiteNeighbors": 124, "DescribeSiteNeighbors": 125,
	"RaiseAlarm": 126, "DemandDropWeapon": 127, "AgreeComplyDemand": 128, "RefuseComplyDemand": 129,
	"AskLocationObject": 130, "DemandTribute": 131, "AgreeGiveTribute": 132, "RefuseGiveTribute": 133,
	"OfferGiveTribute": 134, "AgreeAcceptTribute": 135, "RefuseAcceptTribute": 136,
	"CancelTribute": 137, "OfferPeace": 138, "AgreePeace": 139, "RefusePeace": 140,
	"AskTradeDepotLater": 141, "ExpressAstonishment": 142, "CommentWeather": 143,
	"CommentNature": 144, "SummarizeTerritory": 145, "SummarizePatrols": 146,
	"SummarizeOpposition": 147, "DescribeRefugees": 148, "AccuseTroublemaker": 149,
	"AskAdopt": 150, "AgreeAdopt": 151, "RefuseAdopt": 152, "RevokeService": 153,
	"InviteService": 154, "AcceptInviteService": 155, "RefuseShareInformation": 156,
	"RefuseInviteService": 157, "RefuseRequestService": 158, "OfferService": 159,
	"AcceptPositionService": 160, "RefusePositionService": 161, "InvokeNameBanish": 162,
	"InvokeNameService": 163, "GrovelMaster": 164, "DemandItem": 165, "GiveServiceReport": 166,
	"OfferEncouragement": 167, "PraiseTaskCompleter": 168, "AskAboutPersonMenu": 169,
	"AskAboutPerson": 170, "TellAboutPerson": 171, "AskFeelings": 172, "TellThoughts": 173,
	"AskServices": 174, "TellServices": 175, "OrderDrink": 176, "RentRoom": 177,
	"ExtendRoomRental": 178, "ConfirmServiceOrder": 179, "AskJoinEntertain": 180,
	"RespondJoinEntertain": 181, "AskJoinTroupe": 182, "RefuseTroupeApplication": 184,
	"InviteJoinTroupe": 185, "AcceptTroupeInvitation": 186, "RefuseTroupeInvitation": 187,
	"KickOutOfTroupe": 188, "CreateTroupe": 189, "LeaveTroupe": 190, "YellServiceOrder": 191,
	"TellBePatientForService": 192, "TellNoServices": 193, "AskWaitUntilThere": 194,
	"DenyWorkingHere": 195, "ExpressEmotionMenu": 196, "StateValueMenu": 197,
	"StateValue": 198, "SayNoOrderYet": 199, "ProvideDirectionsBuilding": 200,
}
# Genuine df.histfig_hf_link_type, 16 keys, dense 0..15.
const HF_LINK_TYPES := {
	"MOTHER": 0, "FATHER": 1, "SPOUSE": 2, "CHILD": 3, "DEITY": 4, "LOVER": 5,
	"PRISONER": 6, "IMPRISONER": 7, "MASTER": 8, "APPRENTICE": 9, "COMPANION": 10,
	"FORMER_MASTER": 11, "FORMER_APPRENTICE": 12, "PET_OWNER": 13, "FORMER_SPOUSE": 14,
	"DECEASED_SPOUSE": 15,
}
# Genuine df.histfig_entity_link_type, 17 keys, dense 0..16.
const ENTITY_LINK_TYPES := {
	"MEMBER": 0, "FORMER_MEMBER": 1, "MERCENARY": 2, "FORMER_MERCENARY": 3, "SLAVE": 4,
	"FORMER_SLAVE": 5, "PRISONER": 6, "FORMER_PRISONER": 7, "ENEMY": 8, "CRIMINAL": 9,
	"POSITION": 10, "FORMER_POSITION": 11, "POSITION_CLAIM": 12, "SQUAD": 13,
	"FORMER_SQUAD": 14, "OCCUPATION": 15, "FORMER_OCCUPATION": 16,
}
# Genuine df.unit_relationship_type, 49 keys, None=-1..47.
const RELATIONSHIP_TYPES := {
	"None": -1, "Pet": 0, "Spouse": 1, "Mother": 2, "Father": 3, "LastAttacker": 4,
	"GroupLeader": 5, "Draggee": 6, "Dragger": 7, "RiderMount": 8, "Lover": 9,
	"unk10": 10, "Sibling": 11, "Child": 12, "Friend": 13, "Grudge": 14, "Worship": 15,
	"AcquaintanceLong": 16, "AcquaintancePassing": 17, "Bonded": 18, "Hero": 19,
	"ConsidersViolent": 20, "ConsidersPsychotic": 21, "GoodForBusiness": 22, "FriendlyTerms": 23,
	"ConsidersKiller": 24, "ConsidersMurderer": 25, "Comrade": 26, "MemberOfRespectedGroup": 27,
	"MemberOfHatedGroup": 28, "EnemyFighter": 29, "FriendlyFighter": 30, "ConsidersBully": 31,
	"ConsidersBrigand": 32, "LoyalSoldier": 33, "ConsidersMonster": 34, "ConsidersStoryteller": 35,
	"ConsidersPoet": 36, "ConsidersBard": 37, "ConsidersDancer": 38, "Master": 39,
	"Apprentice": 40, "Companion": 41, "FormerMaster": 42, "FormerApprentice": 43,
	"ConsidersQuarreler": 44, "ConsidersFlatterer": 45, "Hunter": 46, "ProtectorOfTheWeak": 47,
}

# Genuine candidate census: 7 present, 6 absent of 13 probed.
const CANDIDATE_PRESENT: Array[String] = [
	"talk_choice", "conversation", "histfig_hf_link_type",
	"histfig_entity_link_type", "histfig_hf_link",
	"histfig_entity_link", "unit_relationship_type",
]
const CANDIDATE_ABSENT: Array[String] = [
	"conversation_type", "conversationst", "unit_conversation",
	"interaction_type", "relationship_type", "social_skill_type",
]

# Genuine record fields, exact and sorted as read back.
const TALK_CHOICE_FIELDS: Array[String] = [
	"type", "unk", "unk_1", "unk_2", "unk_3", "unk_4",
]
const CONVERSATION_FIELDS: Array[String] = [
	"conv_title", "location", "speech", "state", "talk_choices",
	"unk_30", "unk_34", "unk_38", "unk_3c", "unk_40", "unk_44",
	"unk_48", "unk_4c", "unk_50", "unk_54", "unk_64", "unk_74",
	"unk_78", "unk_7c", "unk_80", "unk_84", "unk_94", "unk_a4",
	"unk_b8", "unk_bc",
]
const HF_LINK_FIELDS: Array[String] = ["link_strength", "target_hf"]
const ENTITY_LINK_FIELDS: Array[String] = [
	"entity_id", "link_strength",
]
# Genuine POSITION entity-link sample carried 2 extra fields.
const POSITION_LINK_FIELDS: Array[String] = [
	"assignment_id", "entity_id", "link_strength", "start_year",
]
const UI_CONVERSATION_FIELDS: Array[String] = [
	"activity", "activity_event", "choices", "current_page",
	"cursor_activity", "cursor_choice", "cursor_target", "filter",
	"page_bottom_choices", "page_top_choices", "targets", "unk_1",
]
const UNIT_SOCIAL_FIELDS: Array[String] = [
	"conversations", "relationship_ids", "social_activities",
]
const HISTFIG_SOCIAL_FIELDS: Array[String] = ["vague_relationships"]


static func talk_choice_count() -> int:
	return TALK_CHOICE_TYPES.size()


static func talk_choice_value(type_name: String) -> int:
	return int(TALK_CHOICE_TYPES.get(type_name, -999))


static func talk_choice_name(value: int) -> String:
	for n in TALK_CHOICE_TYPES:
		if int(TALK_CHOICE_TYPES[n]) == value:
			return str(n)
	return ""


static func hf_link_type_value(type_name: String) -> int:
	return int(HF_LINK_TYPES.get(type_name, -999))


static func hf_link_type_name(value: int) -> String:
	for n in HF_LINK_TYPES:
		if int(HF_LINK_TYPES[n]) == value:
			return str(n)
	return ""


static func entity_link_type_value(type_name: String) -> int:
	return int(ENTITY_LINK_TYPES.get(type_name, -999))


static func entity_link_type_name(value: int) -> String:
	for n in ENTITY_LINK_TYPES:
		if int(ENTITY_LINK_TYPES[n]) == value:
			return str(n)
	return ""


static func relationship_type_value(type_name: String) -> int:
	return int(RELATIONSHIP_TYPES.get(type_name, -999))


## One talk_choice record in the genuine 6-field shape.
## Returns {} for a value in a genuine gap or past the table,
## so a bad staging stages nothing. unk values unmeasured.
static func make_talk_choice(value: int) -> Dictionary:
	if talk_choice_name(value) == "":
		return {}
	return {"type": value, "unk": 0, "unk_1": 0, "unk_2": 0,
		"unk_3": 0, "unk_4": 0}


## The live fortress conversation state: genuine 12 fields,
## 0 choices as measured in fortress mode. Defaults for the
## other fields were not measured and stay neutral.
static func make_conversation_state() -> Dictionary:
	return {
		"activity": -1, "activity_event": -1, "choices": [],
		"current_page": 0, "cursor_activity": 0,
		"cursor_choice": 0, "cursor_target": 0, "filter": "",
		"page_bottom_choices": [], "page_top_choices": [],
		"targets": [], "unk_1": 0,
	}


static func is_valid_conversation_state(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var fields: Array = (record as Dictionary).keys()
	fields.sort()
	var want: Array = UI_CONVERSATION_FIELDS.duplicate()
	want.sort()
	return fields == want \
		and (record as Dictionary).get("choices") is Array


## One histfig link in the genuine shape plus the OSDF type
## discriminator. Returns {} for an unknown type name.
static func make_hf_link(type_name: String, target_hf: int,
		link_strength: int = 0) -> Dictionary:
	if hf_link_type_value(type_name) == -999:
		return {}
	return {"type": type_name, "target_hf": target_hf,
		"link_strength": link_strength}


## One entity link in the genuine shape plus the OSDF type
## discriminator; POSITION links carry assignment_id and
## start_year as in the genuine sample. {} if unknown.
static func make_entity_link(type_name: String, entity_id: int,
		link_strength: int = 0, assignment_id: int = -1,
		start_year: int = -1) -> Dictionary:
	if entity_link_type_value(type_name) == -999:
		return {}
	var out := {"type": type_name, "entity_id": entity_id,
		"link_strength": link_strength}
	if type_name == "POSITION":
		out["assignment_id"] = assignment_id
		out["start_year"] = start_year
	return out


## Social record fields a citizen carries empty from spawn,
## in the genuine unit surface names.
static func empty_social_fields() -> Dictionary:
	return {"conversations": [], "relationship_ids": [],
		"social_activities": [], "histfig_links": [],
		"entity_links": [], "vague_relationships": []}


## Link census over citizen records in the genuine readback
## shape: hf/entity totals, by-type cross-tabs, distinct
## link types, combined total, per-citizen counts.
static func census(citizens: Array) -> Dictionary:
	var hf_by := {}
	var ent_by := {}
	var hf_total := 0
	var ent_total := 0
	var per_citizen: Array = []
	for c in citizens:
		var hf: Array = c.get("histfig_links", [])
		var ent: Array = c.get("entity_links", [])
		per_citizen.append([hf.size(), ent.size()])
		for l in hf:
			hf_total += 1
			var tn := str((l as Dictionary).get("type", ""))
			hf_by[tn] = int(hf_by.get(tn, 0)) + 1
		for l in ent:
			ent_total += 1
			var tn2 := str((l as Dictionary).get("type", ""))
			ent_by[tn2] = int(ent_by.get(tn2, 0)) + 1
	return {
		"citizens": citizens.size(),
		"hf_total": hf_total, "hf_by_type": hf_by,
		"entity_total": ent_total, "entity_by_type": ent_by,
		"distinct_types": hf_by.size() + ent_by.size(),
		"total": hf_total + ent_total,
		"per_citizen": per_citizen,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if TALK_CHOICE_TYPES.size() != 196:
		errors.append("talk choices %d want 196"
			% TALK_CHOICE_TYPES.size())
	for gap in [28, 31, 44, 112, 183]:
		if talk_choice_name(gap) != "":
			errors.append("talk choice gap %d filled" % gap)
	var seen := {}
	for n in TALK_CHOICE_TYPES:
		var v := int(TALK_CHOICE_TYPES[n])
		if seen.has(v):
			errors.append("duplicate talk choice %d" % v)
		seen[v] = true
	if HF_LINK_TYPES.size() != 16:
		errors.append("hf link types %d want 16"
			% HF_LINK_TYPES.size())
	if ENTITY_LINK_TYPES.size() != 17:
		errors.append("entity link types %d want 17"
			% ENTITY_LINK_TYPES.size())
	if RELATIONSHIP_TYPES.size() != 49:
		errors.append("relationship types %d want 49"
			% RELATIONSHIP_TYPES.size())
	if CANDIDATE_PRESENT.size() != 7 \
			or CANDIDATE_ABSENT.size() != 6:
		errors.append("candidate census want 7 present 6 absent")
	if UI_CONVERSATION_FIELDS.size() != 12:
		errors.append("ui conversation fields want 12")
	if not is_valid_conversation_state(make_conversation_state()):
		errors.append("conversation state shape invalid")
	return errors
