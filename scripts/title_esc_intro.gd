class_name TitleEscIntro
extends RefCounted
## Prompt 10.2 sole owner. Evidence: refs 02-title, 70-title-start-playing,
## 20-options-esc (siege state), 01-intro-movie; init.txt [INTRO:YES].
## Spec six-entry candidate contradicted: Continue+Start both present (7 rows).
const TITLE_WITH_BOTH: Array[String] = ["Continue Playing","Start Playing","Create New World!","Design New World with Advanced Parameters","Object Testing Arena","About DF","Quit"]
const TITLE_NO_CONTINUE: Array[String] = ["Start Playing","Create New World!","Design New World with Advanced Parameters","Object Testing Arena","About DF","Quit"]
const ESC_HEADER := "Dwarf Fortress Options"
const ESC_SIEGE: Array[String] = ["Return to Game","Save Game","Key Bindings","Export Local Image","Music and Sound","Succumb to the Invasion"] # R11: retire unavailable in siege
const ESC_PEACETIME: Array[String] = ["Return to Game","Save Game","Key Bindings","Export Local Image","Music and Sound","Retire the Fortress (for the time being)","Abandon the Fortress to Ruin"] # R11 pinned order/labels
const INTRO_TOKEN := "[INTRO:YES|NO]"
const INTRO_SKIP_KEYS_INTERIM: Array[String] = ["Escape","Space","Enter"]
static func title_rows(has_continue: bool) -> Array[String]:
	return TITLE_WITH_BOTH.duplicate() if has_continue else TITLE_NO_CONTINUE.duplicate()
static func esc_rows(siege: bool) -> Array[String]:
	return ESC_SIEGE.duplicate() if siege else ESC_PEACETIME.duplicate()
