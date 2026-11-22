class_name OverworldInputHandler
extends Node

var UI: OverworldUI
var party_token: PartyToken

enum CONTROL_MODE {NAVIGATE, CUTSCENE, MENU}
var input_control_mode: CONTROL_MODE = CONTROL_MODE.NAVIGATE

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
		if input_control_mode == CONTROL_MODE.NAVIGATE:
			if Input.is_action_just_pressed("pause"):
				emit_signal("request_open_overworld_menu")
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
		elif input_control_mode == CONTROL_MODE.MENU:
			if Input.is_action_just_pressed("pause"):
				emit_signal("request_close_overworld_menu")


func setControlMode(mode: CONTROL_MODE) -> void:
	input_control_mode = mode
