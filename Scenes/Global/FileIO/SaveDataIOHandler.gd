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
	storeBlueprintList(save_file, ActiveSaveData.allCollectedBlueprints())
	storeOverworldFlags(save_file)
	storeAllPartyMembers(save_file)
	save_file.close()


# Returns true on successful load, false otherwise
func loadFile(slot: int) -> bool:
	var destination = getDestinationFileLocation(slot)
	if not saveFileExists(slot):
		push_error("Save file not found: " + destination)
		return false
	
	ActiveSaveData.reset()
	
	var save_file = FileAccess.open(getDestinationFileLocation(slot), FileAccess.READ)
	
	ActiveSaveData.party.location = OverworldPosition.new(save_file.get_pascal_string(), Vector2i(save_file.get_8(), save_file.get_8()))
	ActiveSaveData.overworld_danger_level = save_file.get_8()
	
	# Found blueprints
	for blueprint in getBlueprintList(save_file):
		ActiveSaveData.collectBlueprint(blueprint)
	
	loadOverworldFlags(save_file)
	loadAllPartyMembers(save_file)
	
	return true


func saveFileExists(slot: int) -> bool:
	return FileAccess.file_exists(getDestinationFileLocation(slot))


func getDestinationFileLocation(slot: int) -> String:
	var destination: String = BASE_SAVE_NAME
	if slot == AUTOSAVE_SLOT:
		destination += AUTOSAVE_SUFFIX
	else:
		destination += "_" + str(slot)
	destination += FILE_EXT
	return destination


func storeAllPartyMembers(save_file: FileAccess) -> void:
	save_file.store_8(ActiveSaveData.party.getCurrentPartyMembers().size())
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


func getBlueprintList(save_file: FileAccess):
	var result = []
	for i in range(save_file.get_8()):
		var blueprint = Blueprint.getBlueprintFromGlobalList(save_file.get_pascal_string(), save_file.get_8())
		result.append(blueprint)
	return result


func loadOverworldFlags(save_file: FileAccess) -> void:
	for i in range(save_file.get_16()):
		ActiveSaveData.overworld_flags.setFlagIntValue(save_file.get_pascal_string(), save_file.get_8())


func loadAllPartyMembers(save_file: FileAccess) -> void:
	for i in range(save_file.get_8()):
		loadPartyMember(save_file)


func loadPartyMember(save_file: FileAccess) -> void:
	var party_member: PartyMember = PartyMemberTable.getPartyMember(save_file.get_pascal_string())
	party_member.hp = save_file.get_16()
	party_member.tech_points = save_file.get_16()
	party_member.attack = save_file.get_8()
	party_member.defense = save_file.get_8()
	party_member.senses = save_file.get_8()
	party_member.speed = save_file.get_8()
	party_member.bio_energy = save_file.get_32()
	party_member.blueprint_slots = save_file.get_8()
	
	party_member.blueprints_attack = []
	for bp in getBlueprintList(save_file):
		party_member.blueprints_attack.append(bp)
		
	party_member.blueprints_support = []
	for bp in getBlueprintList(save_file):
		party_member.blueprints_support.append(bp)
		
	party_member.blueprints_passive = []
	for bp in getBlueprintList(save_file):
		party_member.blueprints_passive.append(bp)
		
	ActiveSaveData.party.addPartyMemberFromSaveData(party_member)
