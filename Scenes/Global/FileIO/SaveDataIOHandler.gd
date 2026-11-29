extends Node

const BASE_SAVE_NAME = "Morph_Sav"
const AUTOSAVE_SUFFIX = "_auto"
const AUTOSAVE_SLOT: int = -1
const FILE_EXT = ".dat"


func saveFile(slot: int) -> void:
	pass


func loadFile() -> void:
	pass


func getDestinationFileLocation(slot: int) -> String:
	var destination: String = BASE_SAVE_NAME
	if slot == AUTOSAVE_SLOT:
		destination += AUTOSAVE_SUFFIX
	else:
		destination += "_" + str(slot)
	destination += FILE_EXT
	return destination
