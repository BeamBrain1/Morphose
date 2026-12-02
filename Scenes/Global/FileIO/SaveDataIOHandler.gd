extends Node

const BASE_SAVE_NAME = "Morph_Sav"
const AUTOSAVE_SUFFIX = "_auto"
const AUTOSAVE_SLOT: int = -1
const FILE_EXT = ".dat"


func saveFile(slot: int) -> void:
	var save_file = FileAccess.open(getDestinationFileLocation(slot), FileAccess.WRITE)
	save_file.store_pascal_string(ActiveSaveData.party.location.map_name)
	save_file.store_8(ActiveSaveData.party.location.grid_position.x)
	save_file.store_8(ActiveSaveData.party.location.grid_position.y)
	save_file.store_8(ActiveSaveData.overworld_danger_level)
	storeBlueprintList(save_file, ActiveSaveData.party.found_blueprints_attack)
	storeBlueprintList(save_file, ActiveSaveData.party.found_blueprints_support)
	storeBlueprintList(save_file, ActiveSaveData.party.found_blueprints_passive)
	storeOverworldFlags(save_file)
	storeAllPartyMembers(save_file)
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


func storeAllPartyMembers(save_file: FileAccess) -> void:
	for member in ActiveSaveData.party.getCurrentPartyMembers():
		storePartyMember(save_file, member)


func storePartyMember(save_file: FileAccess, party_member: PartyMember) -> void:
	save_file.store_pascal_string(party_member.name)
	save_file.store_16(party_member.hp)
	save_file.store_16(party_member.tech_points)
	save_file.store_8(party_member.attack)
	save_file.store_8(party_member.defense)
	save_file.store_8(party_member.senses)
	save_file.store_8(party_member.speed)
	save_file.store_32(party_member.bio_energy)
	save_file.store_8(party_member.blueprint_slots)
	storeBlueprintList(save_file, party_member.blueprints_attack)
	storeBlueprintList(save_file, party_member.blueprints_support)
	storeBlueprintList(save_file, party_member.blueprints_passive)
	

#var name: String = "[NO DATA]"
#var hp: int
#var attack: int
#var defense: int
#var senses: int
#var speed: int
#var tech_points: int

#var blueprints_attack: Array[BlueprintAttack] = []
#var blueprints_support: Array[BlueprintSupport] = []
#var blueprints_passive: Array[BlueprintPassive] = []
#var bio_energy: int = 0		# Unspent bio-energy
#var blueprint_slots: int = STARTING_BLUEPRINT_SLOTS

func storeOverworldFlags(save_file: FileAccess) -> void:
	save_file.store_16(ActiveSaveData.overworld_flags.size())
	for key in ActiveSaveData.overworld_flags.getKeys():
		save_file.store_pascal_string(key)
		save_file.store_8(ActiveSaveData.overworld_flags.getFlagIntValue(key))


func storeBlueprintList(save_file: FileAccess, list) -> void:
	save_file.store_8(list.size())
	for blueprint in list:
		save_file.store_pascal_string(blueprint.base_display_name)
		save_file.store_8(blueprint.tier)
