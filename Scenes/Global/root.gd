class_name Root
extends Node2D

var active_controller

const CONTROLLER_DIRECTORY_AND_PREFIX = "res://Scenes/Controllers/Controller"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ScriptHandler.assignRoot(self)
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	randomize()
	loadStartingPartyMembers()
	if GlobalProgramData.DEBUG_MODE:
		ActiveSaveData.party.setLocationAndDirection(OverworldPosition.new("Factory/FactoryWorkerQuarters", Vector2(15, 7)))
	else:
		ActiveSaveData.party.setLocationAndDirection(OverworldPosition.new("Factory/FactoryPens", Vector2(0, 0)))
	toOverworld()


func setActiveController(controller: String) -> void:
	if active_controller != null:
		active_controller.call_deferred("queue_free")
	active_controller = load(CONTROLLER_DIRECTORY_AND_PREFIX + controller + ".tscn").instantiate()
	active_controller.root = self
	add_child(active_controller)
	active_controller.switch_to_battle_controller.connect(toBattleController)
	active_controller.switch_to_char_build_controller.connect(toCharacterBuildScreen)
	active_controller.switch_to_overworld_controller.connect(toOverworld)
	if $ScriptHandler.hasCurrentScript():	# If actively running a script, save it between scenes
		$ScriptHandler.storeCurrentScriptAsPersistent()
	move_child(active_controller, 0)	# Move active controller behind cursor


# won_previous: Did we win a previous battle? Used to determine whether to add a new party member
#	(a party member only gets added the first time we prep for a specific battle number
func toCharacterBuildScreen(at_modification_station: bool = true) -> void:
	setActiveController("BuildCharacter")
	active_controller.configureAtModificationStation(at_modification_station)
	$Cursor.show()


func toBattleController(enemy_list: Array) -> void:
	setActiveController("Battle")
	if $ScriptHandler.hasPersistentScript():
		active_controller.battle_result.connect($ScriptHandler.setBattleResult)
	active_controller.initializeBattle(enemy_list)
	$Cursor.show()


func toOverworld() -> void:
	setActiveController("Overworld")
	active_controller.execute_script.connect($ScriptHandler.assignAndExecuteScript)
	active_controller.resume_persistent_script.connect($ScriptHandler.resumePersistentScript)
	active_controller.load_slot.connect(loadSaveSlot)
	active_controller.show_cursor.connect($Cursor.show)
	active_controller.hide_cursor.connect($Cursor.hide)
	active_controller.assignScriptHandler($ScriptHandler)
	active_controller.loadSavedPartyLocation()
	$Cursor.hide()		# Overworld hides cursor by default


func loadStartingPartyMembers() -> void:
	ActiveSaveData.party.buildStartingParty()


func giveAllBlueprints() -> void:
	for blueprint in GlobalProgramData.all_blueprints:
		if blueprint is BlueprintAttack:
			ActiveSaveData.party.collectBlueprint(blueprint)
		elif blueprint is BlueprintSupport:
			ActiveSaveData.party.collectBlueprint(blueprint)
		elif blueprint is BlueprintPassive:
			ActiveSaveData.party.collectBlueprint(blueprint)


# Returns the current active controller if it is a ControllerOverworld
# Returns null otherwise
func getControllerOverworldOrNull() -> ControllerOverworld:
	if active_controller is ControllerOverworld:
		return active_controller
	return null


func loadSaveSlot(slot: int) -> void:
	SaveDataIOHandler.loadFile(slot)
	toOverworld()
