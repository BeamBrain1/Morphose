extends DialogBox

signal request_open_morph_screen
signal request_exit_menu
signal request_blueprints
signal load_slot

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


func closeAllSubmenus() -> void:
	$OverworldMenuSave.hide()
	$OverworldMenuLoad.hide()
	$OverworldMenuSettings.hide()
	$OverworldMenuQuit.hide()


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


func _on_overworld_menu_save_start_save() -> void:
	disable()


func _on_overworld_menu_save_end_save() -> void:
	enable()


func _on_button_resume_tab_selected(tab) -> void:
	emit_signal("request_exit_menu")


func _on_button_morph_tab_selected(tab) -> void:
	emit_signal("request_open_morph_screen")


func _on_button_blueprints_tab_selected(tab) -> void:
	emit_signal("request_blueprints")


func _on_button_save_tab_selected(tab) -> void:
	closeAllSubmenus()
	$OverworldMenuSave.open()


func _on_button_load_tab_selected(tab) -> void:
	closeAllSubmenus()
	$OverworldMenuLoad.open()
	
	


func _on_button_settings_tab_selected(tab) -> void:
	closeAllSubmenus()
	$OverworldMenuSettings.applyActiveConfigToSelectors()
	$OverworldMenuSettings.show()


func _on_button_quit_tab_selected(tab) -> void:
	closeAllSubmenus()
	$OverworldMenuQuit.show()


func _on_overworld_menu_load_start_load(slot: int) -> void:
	emit_signal("load_slot", slot)
