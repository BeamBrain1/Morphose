extends DialogBox

signal request_open_morph_screen
signal request_exit_menu
signal request_blueprints

@export var menu_item_selected_stylebox: Resource
@export var menu_item_other_than_selected_stylebox: Resource

const COLOR_TEXT_DEFAULT: Color = Color(1, 1, 1, 1)
const COLOR_TEXT_SELECTED: Color = Color(1, 1, 1, 1)
const COLOR_TEXT_OTHER_THAN_SELECTED: Color = Color(0.666, 0.666, 0.666, 1)

func open() -> void:
	show()


func close() -> void:
	hide()


func isOpen() -> bool:
	return visible


func _on_button_resume_pressed() -> void:
	emit_signal("request_exit_menu")


func _on_button_morph_pressed() -> void:
	emit_signal("request_open_morph_screen")


func _on_button_blueprints_pressed() -> void:
	emit_signal("request_blueprints")


func closeAllSubmenus() -> void:
	$OverworldMenuSettings.hide()
	$OverworldMenuQuit.hide()


func openSaveMenu() -> void:
	pass


func openSettingsMenu() -> void:
	closeAllSubmenus()
	$OverworldMenuSettings.show()


func openQuitConfirmation() -> void:
	closeAllSubmenus()
	$OverworldMenuQuit.show()


func _on_overworld_menu_quit_cancel_quit() -> void:
	closeAllSubmenus()
	$Buttons.clearAllSelections()
