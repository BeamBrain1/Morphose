class_name OverworldMap
extends Node2D

const TILE_SIZE: int = 16
const ACTIVE_OBJECT_DIRECTORY = "res://Scenes/Overworld/ActiveObjects/"

const ENCOUNTER_FLASH_TIME: float = 0.125
const NUM_ENCOUNTER_FLASHES: int = 2

var map_name: String

signal party_stepped
signal request_script_execution
signal on_map_load

# Script called immediately upon the map being loaded into memory.
# It should be used to write modifications (terrain changes, NPC placement) that should be immediately visible.
const ON_LOAD_SCRIPT_NODE_NAME = "OnLoadScript"

# The start-of-action script is used after fully transitioning to the map, at point where player would normally gain control.
# Used for cutscenes that occur on map load
const START_OF_ACTION_SCRIPT_NODE_NAME = "StartOfActionScript"

func _ready() -> void:
	getPartyToken().map = self


func _process(delta) -> void:
	updateCamera()


func initialize(name_in: String, party_grid_position: Vector2):
	map_name = name_in
	getPartyToken().setGridPosition(party_grid_position)
	getPartyToken().connect("stepped", partyStepped)
	assignSelfToNPCs()
	connectActiveObjectScripts()


func connectActiveObjectScripts() -> void:
	for obj in getActiveMapObjects():
		obj.request_script_execution.connect(requestScriptExecution)


func getOnLoadScript() -> MapScript:
	if hasOnLoadScript():
		return get_node(ON_LOAD_SCRIPT_NODE_NAME)
	return null


func hasOnLoadScript() -> bool:
	return has_node(ON_LOAD_SCRIPT_NODE_NAME)


func getStartOfActionScript() -> MapScript:
	if hasStartOfActionScript():
		return get_node(START_OF_ACTION_SCRIPT_NODE_NAME)
	return null


func hasStartOfActionScript() -> bool:
	return has_node(START_OF_ACTION_SCRIPT_NODE_NAME)


func updateCamera() -> void:
	position = centerTileOnScreenLocation() - $PartyToken.position


func partyStepped(encounter_triggering: bool) -> void:
	emit_signal("party_stepped", encounter_triggering)


func assignSelfToNPCs() -> void:
	for npc in getNPCs():
		npc.assignMap(self)


func tileIsTraversable(tile_loc: Vector2i) -> bool:
	for tile_map in getTileMaps():
		if tile_map.isSolidTile(tile_loc):
			return false
	for object in getActiveMapObjects():
		if object.is_solid and tile_loc in object.occupiedTiles(gridPosition(object)):
			return false
	if gridCoordMatch($PartyToken, tile_loc):
		return false
	return true


func getPartyToken() -> PartyToken:
	return $PartyToken


func getTileMaps() -> Array:
	var result = []
	for tile_map in get_node("TileMapLayersLower").get_children():
		result.append(tile_map)
	for tile_map in get_node("TileMapLayersUpper").get_children():
		result.append(tile_map)
	return result


func getActiveMapObjects() -> Array:
	var result = get_node("ActiveObjects").get_children()
	result.append($PartyToken)
	return result


func getScriptTriggers() -> Array:
	var results = []
	for node in getActiveMapObjects():
		if node is ScriptTrigger:
			results.append(node)
	return results


func getNPCs() -> Array:
	var results = []
	for node in getActiveMapObjects():
		if node is NPC:
			results.append(node)
	return results


static func gridPosition(object) -> Vector2i:
	var result = object.position / TILE_SIZE
	return Vector2i(floori(result.x), floori(result.y))


static func vectorGridPosition(vector: Vector2i) -> Vector2i:
	var result = vector / TILE_SIZE
	return Vector2i(floori(result.x), floori(result.y))


static func gridPositionToCanvasPosition(grid_position: Vector2i) -> Vector2i:
	return grid_position * TILE_SIZE


static func centerTileOnScreenLocation() -> Vector2:
	var result: Vector2 = GlobalProgramData.NATIVE_RESOLUTION / TILE_SIZE / 2
	result = Vector2(floori(result.x), floori(result.y))
	return gridPositionToCanvasPosition(result)


func activeMapObjectAt(grid_position: Vector2i) -> ActiveMapObject:
	for object in getActiveMapObjects():
		if gridCoordMatch(object, grid_position):
			return object
	return null


func nonPartyActiveMapObjectAt(grid_position: Vector2) -> ActiveMapObject:
	for object in getActiveMapObjects():
		if gridCoordMatch(object, grid_position) and object != getPartyToken():
			return object
	return null


func partyLocationHasNonPartyActiveObject() -> bool:
	return nonPartyActiveMapObjectAt(gridPosition(getPartyToken())) != null


func getActiveObjectByName(name_in: String) -> ActiveMapObject:
	for object in getActiveMapObjects():
		if name_in.matchn(object.name):
			return object
	push_error("Active object not found: " + name_in)
	return null


# Returns warp point or null if none present
func warpPointAt(grid_position: Vector2) -> WarpPoint:
	for node in get_node("ActiveObjects").get_children():
		if node is WarpPoint and gridCoordMatch(node, grid_position):
			return node
	return null


func gridCoordMatch(object, coord: Vector2) -> bool:
	return gridPosition(object).x == int(coord.x) and gridPosition(object).y == int(coord.y)


# Returns encounter zone party token occupies, or null if none
func partyEncounterZone() -> EncounterZone:
	for zone in getEncounterZones():
		if zone.tokenIsInside($PartyToken) and zone.active:
			return zone
	return null


func getEncounterZones() -> Array:
	return $EncounterZones.get_children()


func activateEncounterZone(zone_name: String) -> void:
	$EncounterZones.get_node(zone_name).active = true


func ddactivateEncounterZone(zone_name: String) -> void:
	$EncounterZones.get_node(zone_name).active = false


func spawnActiveObject(scene_name: String, node_name: String, grid_position: Vector2) -> void:
	var active_object = load(ACTIVE_OBJECT_DIRECTORY + scene_name + ".tscn").instantiate()
	$ActiveObjects.add_child(active_object)
	active_object.name = node_name
	active_object.setGridPosition(grid_position)
	if active_object is NPC:
		active_object.assignMap(self)
	active_object.request_script_execution.connect(requestScriptExecution)


func destroyActiveObject(node_name: String) -> void:
	var obj = getActiveObjectByName(node_name)
	if obj == null:
		push_error("Active Object not found: " + node_name)
		await get_tree().process_frame		# Wait 1 frame for object to be destroyed before returning
	else:
		obj.call_deferred("queue_free")


func getMapLayer(layer: String) -> TileMapLayerMorphose:
	if $TileMapLayersLower.has_node(layer):
		return $TileMapLayersLower.get_node(layer)
	if $TileMapLayersUpper.has_node(layer):
		return $TileMapLayersUpper.get_node(layer)
	push_error("Map layer not found: " + layer)
	return null


# Changes map tile in specified layer and position to specified cell in tile atlas
func setMapTile(layer: String, grid_position: Vector2, atlas_offset: Vector2) -> void:
	var map_layer: TileMapLayerMorphose = getMapLayer(layer)
	map_layer.set_cell(grid_position, 0, atlas_offset)


func getNPC(npc_name: String) -> NPC:
	var active_object = getActiveObjectByName(npc_name)
	if active_object != null and active_object.name == npc_name:
		return active_object
	push_error("NPC not found: " + npc_name)
	return null


func requestScriptExecution(map_script: MapScript) -> void:
	emit_signal("request_script_execution", map_script)


func stopAllAnimations() -> void:
	getPartyToken().stopAnimation()
	for obj in $ActiveObjects.get_children():
		if obj is AnimatedSprite2D:
			obj.stop()


func encounterFlash() -> void:
	stopAllAnimations()
	
	for i in range(NUM_ENCOUNTER_FLASHES):
		material.set_shader_parameter("encounter_flash", true)
		await get_tree().create_timer(ENCOUNTER_FLASH_TIME).timeout
		material.set_shader_parameter("encounter_flash", false)
		await get_tree().create_timer(ENCOUNTER_FLASH_TIME).timeout
