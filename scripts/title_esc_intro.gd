class_name TitleEscIntro
extends RefCounted
## Prompt 10.2 sole owner. Evidence: refs 02-title, 70-title-start-playing,
## 20-options-esc (siege state), 01-intro-movie; init.txt [INTRO:YES].
## Claim404 genuine: Continue xor Start xor neither (6/6/5 rows).
const TITLE_CONTINUE: Array[String] = ["Continue Playing","Create New World!","Design New World with Advanced Parameters","Object Testing Arena","About DF","Quit"]
const TITLE_START: Array[String] = ["Start Playing","Create New World!","Design New World with Advanced Parameters","Object Testing Arena","About DF","Quit"]
const TITLE_NEITHER: Array[String] = ["Create New World!","Design New World with Advanced Parameters","Object Testing Arena","About DF","Quit"]
const ESC_HEADER := "Dwarf Fortress Options"
const ESC_SIEGE: Array[String] = ["Return to Game","Save Game","Key Bindings","Export Local Image","Music and Sound","Succumb to the Invasion"] # R11: retire unavailable in siege
const ESC_PEACETIME: Array[String] = ["Return to Game","Save Game","Key Bindings","Export Local Image","Music and Sound","Retire the Fortress (for the time being)","Abandon the Fortress to Ruin"] # R11 pinned order/labels
const INTRO_TOKEN := "[INTRO:YES|NO]"
const INTRO_SKIP_KEYS_INTERIM: Array[String] = ["Escape","Space","Enter"]
static func title_rows(has_continue: bool, has_world: bool = true) -> Array[String]:
	if has_continue: return TITLE_CONTINUE.duplicate()
	return TITLE_START.duplicate() if has_world else TITLE_NEITHER.duplicate()
static func esc_rows(siege: bool) -> Array[String]:
	return ESC_SIEGE.duplicate() if siege else ESC_PEACETIME.duplicate()
