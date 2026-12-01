extends Node

const BASE_SAVE_NAME = "Morph_Sav"
const AUTOSAVE_SUFFIX = "_auto"
const AUTOSAVE_SLOT: int = -1
const FILE_EXT = ".dat"


func saveFile(slot: int) -> void:
	var save_file = FileAccess.open(getDestinationFileLocation(slot), FileAccess.WRITE)
	# TODO Data writing goes here
	save_file.close()


# Returns true on successful load, false otherwise
func loadFile(slot: int) -> bool:
	var destination = getDestinationFileLocation(slot)
	if not FileAccess.file_exists(destination):
		push_error("Save file not found: " + destination)
		return false
	# TODO Data reading goes here
	return true


func getDestinationFileLocation(slot: int) -> String:
	var destination: String = BASE_SAVE_NAME
	if slot == AUTOSAVE_SLOT:
		destination += AUTOSAVE_SUFFIX
	else:
		destination += "_" + str(slot)
	destination += FILE_EXT
	return destination
