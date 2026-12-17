extends Node

static var party: Party = Party.new()
static var overworld_flags: OverworldFlags = OverworldFlags.new()
static var overworld_danger_level: int = 0


static func collectBlueprint(blueprint) -> void:
	party.collectBlueprint(blueprint)


static func allCollectedBlueprints() -> Array:
	return party.allCollectedBlueprints()


static func clearCollectedBlueprints() -> void:
	party.clearCollectedBlueprints()


static func getPartyMemberByName(name_in: String) -> PartyMember:
	return party.getPartyMemberByName(name_in)


static func reset() -> void:
	party = Party.new()
	overworld_flags = OverworldFlags.new()
	clearCollectedBlueprints()
