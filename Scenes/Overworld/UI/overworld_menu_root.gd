extends DialogBox

signal request_open_morph_screen
signal request_exit_menu
signal request_blueprints

@export var menu_item_selected_stylebox: Resource
@export var menu_item_other_than_selected_stylebox: Resource
@export var menu_item_disabled_stylebox: StyleBoxFlat


const COLOR_TEXT_DEFAULT: Color = Color(1, 1, 1, 1)
const COLOR_TEXT_SELECTED: Color = Color(1, 1, 1, 1)
const COLOR_TEXT_OTHER_THAN_SELECTED: Color = Color(0.666, 0.666, 0.666, 1)

func open() -> void:
	UserSettings.saveToBackup()
	show()


func close() -> void:
	UserSettings.restoreFromBackup()	# If user saved new settings save, backup will contain the new settings
										# Otherwise, restore the old settings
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


func openLoadMenu() -> void:
	pass


func openSettingsMenu() -> void:
	closeAllSubmenus()
	$OverworldMenuSettings.applyActiveConfigToSelectors()
	$OverworldMenuSettings.show()


func disable() -> void:
	for button in $Buttons.get_children():
		button.disabled = true
		if not button.selected:
			button.add_theme_stylebox_override("disabled", menu_item_disabled_stylebox)


func enable() -> void:
	for button in $Buttons.get_children():
		if not button.selected:
			button.disabled = false
			button.add_theme_stylebox_override("disabled", menu_item_other_than_selected_stylebox)


func openQuitConfirmation() -> void:
	closeAllSubmenus()
	$OverworldMenuQuit.show()


func closeActiveSubmenu() -> void:
	closeAllSubmenus()
	$Buttons.clearAllSelections()
