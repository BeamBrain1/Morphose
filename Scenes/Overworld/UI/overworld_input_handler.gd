class_name OverworldInputHandler
extends Node

var controller: ControllerOverworld
var script_handler: ScriptHandler
var UI: OverworldUI
var party_token: PartyToken

enum CONTROL_MODE {NAVIGATE, CUTSCENE, MENU}

signal request_open_char_builder
signal request_open_overworld_menu
signal request_close_overworld_menu


func _process(delta):
	processInput()


func processInput() -> void:
	if UI.inDialog():
		if Input.is_action_just_pressed("overworld_interact"):
			UI.advanceDialog()
	else:
		if getControlMode() == CONTROL_MODE.NAVIGATE:
			if Input.is_action_just_pressed("pause"):
				emit_signal("request_open_char_builder")
				#emit_signal("request_open_overworld_menu")
			elif Input.is_action_pressed("up"):
				party_token.attemptMoveTo(GlobalProgramData.DIRECTION.UP)
			elif Input.is_action_pressed("down"):
				party_token.attemptMoveTo(GlobalProgramData.DIRECTION.DOWN)
			elif Input.is_action_pressed("left"):
				party_token.attemptMoveTo(GlobalProgramData.DIRECTION.LEFT)
			elif Input.is_action_pressed("right"):
				party_token.attemptMoveTo(GlobalProgramData.DIRECTION.RIGHT)
			elif Input.is_action_just_pressed("overworld_interact"):
				party_token.attemptInteract()
		elif getControlMode() == CONTROL_MODE.MENU:
			if Input.is_action_just_pressed("pause"):
				emit_signal("request_close_overworld_menu")
		elif getControlMode() == CONTROL_MODE.CUTSCENE:
			UI.advanceDialog()		# This is the only form of player input used by cutscenes


func getControlMode() -> CONTROL_MODE:
	if script_handler.isRunningScript() or controller.transitioningFromAnotherMap():
		return CONTROL_MODE.CUTSCENE
	elif UI.menuIsOpen():
		return CONTROL_MODE.MENU
	else:
		return CONTROL_MODE.NAVIGATE
