class_name JobsScreenGeometry
extends RefCounted
## Prompt 18.2 sole owner: [j] jobs screen columns, markers,
## footer, empty state. Exact evidence ref 26-job-list (genuine
## 0.47.05, native 640x300 census + decent-sized view): NO header
## or column headings (spec "Jobs" header struck), entries row2,
## job x2 cyan, worker x30 ("Inactive" DGRAY unworked, olive
## Name, Profession worked/No Job), target x60 white, No Job
## DGRAY, selected black on LGRAY bar cols1-78, footer rows21/22
## keys x2,15,32,47,62 / 2,32,47,62 green keys, labels
## v View Unit (olive when live) z Go to Unit b Go to Bld
## m Manager x Remove Worker / r Set Job Repeat j View Job
## s Suspend Job c Cancel Job. Spec interim S/R/I marker cells,
## blank worker and one-row footer struck by ref; suspended/
## repeat display form uncaptured, interim light-red job name
## (18.1 cited). Empty string uncaptured: interim "No jobs."
const CONTENT_X := 2
const LIST_TOP := 2
const WORKER_X_80 := 30
const TARGET_X_80 := 60
const EMPTY_TEXT := "No jobs."
const FOOTER_X := [[2, 15, 32, 47, 62], [2, 32, 47, 62]]
const FOOTER := [["v", "View Unit"], ["z", "Go to Unit"],
	["b", "Go to Bld"], ["m", "Manager"], ["x", "Remove Worker"],
	["r", "Set Job Repeat"], ["j", "View Job"],
	["s", "Suspend Job"], ["c", "Cancel Job"]]
const VRF_HEADER := "VRF-18.2-header-form"
const VRF_COLUMN := "VRF-18.2-column-map"
const VRF_MARKERS := "VRF-18.2-state-markers"
const VRF_EMPTY := "VRF-18.2-empty-string"
const VRF_FOOTER := "VRF-18.2-footer-keys"

static func worker_x(pw: int) -> int:
	# Measured real DF: 80->30, 200->90 (200x75 capture) = pw/2-10.
	return maxi(24, pw / 2 - 10)

static func target_x(pw: int) -> int:
	# Measured real DF: 80->60, 200->180 = pw-20.
	return maxi(worker_x(pw) + 18, pw - 20)

static func footer_rows(ph: int) -> Array[int]:
	return [ph - 4, ph - 3]

static func marker_cells(_job: Dictionary) -> String:
	# Ref26: no S/R/I cells; state rides worker word/name colour.
	return ""

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if worker_x(80) != 30 or target_x(80) != 60 or worker_x(200) != 90 or target_x(200) != 180: errs.append("cols")
	if LIST_TOP != 2 or CONTENT_X != 2: errs.append("origin")
	if footer_rows(25) != [21, 22]: errs.append("footer rows")
	if FOOTER.size() != 9: errs.append("footer")
	if marker_cells({"suspended": true, "repeat": true}) != "":
		errs.append("markers")
	return errs
