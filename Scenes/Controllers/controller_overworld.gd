class_name ControllerOverworld
extends Controller

const MAP_DIRECTORY = "res://Scenes/Overworld/Maps/"

var current_map: OverworldMap

@export var ScreenTransitioner: PackedScene
var current_transitioner = null
var prepping_encounter: bool = false

const START_ENCOUNTER_DELAY: float = 0.25

# Called to let a script paused (for warp or combat encounter) know that it can now resume execution
signal execute_script
signal resume_persistent_script
signal load_slot


func _ready() -> void:
	inputHandler().controller = self
	inputHandler().UI = $OverworldUI


func getCurrentMap() -> OverworldMap:
	return current_map


func openCharBuilderOutsideModStation() -> void:
	switchToCharBuildController(false)


func assignOverworldMapAndPartyLocation(map_name: String, party_grid_position: Vector2, party_direction: GlobalProgramData.DIRECTION = GlobalProgramData.DIRECTION.DOWN):
	if transitioningFromAnotherMap():		# If we're transitioning from another map, free its memory
		current_map.call_deferred("queue_free")
	current_map = load(MAP_DIRECTORY + map_name + ".tscn").instantiate()
	initializeCurrentMap(map_name, party_grid_position)
	$OverworldUI.move_to_front()
	inputHandler().party_token = current_map.getPartyToken()


func initializeCurrentMap(map_name: String, party_grid_position: Vector2) -> void:
	add_child(current_map)
	$EncounterHandler.assignMap(current_map)
	current_map.request_script_execution.connect(executeMapScript)
	current_map.initialize(map_name, party_grid_position)
	runMapOnLoadScriptIfPresent()


func loadSavedPartyLocation() -> void:
	loadInitialMap(ActiveSaveData.party.getCurrentMap(), ActiveSaveData.party.getCurrentGridPosition(), GlobalProgramData.DIRECTION.DOWN)


# Load a map when first switching to this controller
func loadInitialMap(map_name: String, party_grid_position: Vector2, party_direction: GlobalProgramData.DIRECTION) -> void:
	await assignOverworldMapAndPartyLocation(map_name, party_grid_position, party_direction)
	emit_signal("resume_persistent_script")
	runMapStartOfActionScriptIfPresent()


# Transition the party to a different map from the one they're currently on
func transitionToMap(destination: OverworldPosition) -> void:
	await startMapTransition()
	await assignOverworldMapAndPartyLocation(destination.map_name, destination.grid_position)
	await endMapTransition()
	emit_signal("resume_persistent_script")
	runMapStartOfActionScriptIfPresent()


func startMapTransition() -> void:
	current_transitioner = ScreenTransitioner.instantiate()
	add_child(current_transitioner)
	await current_transitioner.transitionClose()


func endMapTransition() -> void:
	move_child(current_transitioner, -1)	# Draw transitioner last so it covers screen
	await current_transitioner.transitionOpen()
	current_transitioner = null


func blueprintCollected(blueprint) -> void:
	$OverworldUI.displayBlueprintCollectedDialog(blueprint)


func inputHandler() -> OverworldInputHandler:
	return $OverworldInputHandler


func overworldUI() -> OverworldUI:
	return $OverworldUI


func executeMapScript(script: MapScript) -> void:
	emit_signal("execute_script", script)


func runMapOnLoadScriptIfPresent() -> void:
	if current_map.hasOnLoadScript():
		call_deferred("emit_signal", "execute_script", current_map.getOnLoadScript())


func runMapStartOfActionScriptIfPresent() -> void:
	if current_map.hasStartOfActionScript():
		call_deferred("emit_signal", "execute_script", current_map.getStartOfActionScript())


func transitioningFromAnotherMap() -> bool:
	return current_transitioner != null


func openOverworldMenu() -> void:
	$OverworldUI.openMenu()
	emit_signal("show_cursor")


func closeOverworldMenu() -> void:
	$OverworldUI.closeMenu()
	emit_signal("hide_cursor")


func assignScriptHandler(handler: ScriptHandler) -> void:
	$OverworldInputHandler.script_handler = handler


func _on_overworld_ui_request_exit_menu() -> void:
	closeOverworldMenu()


func _on_overworld_ui_request_open_morph_screen() -> void:
	switchToCharBuildController(false)


func _on_overworld_ui_request_blueprints() -> void:
	pass # Replace with function body.


func _on_overworld_ui_load_slot(slot: int) -> void:
	emit_signal("load_slot", slot)


func doEncounter(encounter) -> void:
	prepping_encounter = true
	current_map.encounterFlash()
	$AudioEncounter.play()
	await $AudioEncounter.finished
	await get_tree().create_timer(START_ENCOUNTER_DELAY).timeout
	switchToBattleController(encounter)
