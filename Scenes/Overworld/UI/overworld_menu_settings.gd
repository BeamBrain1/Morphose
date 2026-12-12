extends DialogBox

signal close
signal open_resolution_submenu
signal close_resolution_submenu


func _ready() -> void:
	applyActiveConfigToSelectors()


func _on_button_save_pressed() -> void:
	UserSettings.saveSettings()
	emit_signal("close")


func _on_button_cancel_pressed() -> void:
	UserSettings.restoreFromBackup()
	applyActiveConfigToSelectors()
	emit_signal("close")


func _on_button_default_pressed() -> void:
	UserSettings.resetToDefault()
	applyActiveConfigToSelectors()


func applyActiveConfigToSelectors() -> void:
	$Elements/VolumeSliderMusic.value = UserSettings.user_settings_active.bus_volume_music
	$Elements/VolumeSliderSFX.value = UserSettings.user_settings_active.bus_volume_sfx
	$Elements/VolumeSliderUI.value = UserSettings.user_settings_active.bus_volume_ui
	setResolutionButtonText()


func _on_volume_slider_music_drag_ended(value_changed: bool) -> void:
	if value_changed:
		UserSettings.setBusVolumeMusic(int($Elements/VolumeSliderMusic.value))


func _on_volume_slider_sfx_drag_ended(value_changed: bool) -> void:
	if value_changed:
		UserSettings.setBusVolumeSFX(int($Elements/VolumeSliderSFX.value))


func _on_volume_slider_ui_drag_ended(value_changed: bool) -> void:
	if value_changed:
		UserSettings.setBusVolumeUI(int($Elements/VolumeSliderUI.value))


func setResolutionButtonText() -> void:
	$Elements/ButtonSetResolution.text = " " + str(UserSettings.user_settings_active.screen_resolution_multiplier * GlobalProgramData.NATIVE_RESOLUTION.x) + "x" + str(UserSettings.user_settings_active.screen_resolution_multiplier * GlobalProgramData.NATIVE_RESOLUTION.y)


func openScreenResolutionSelector() -> void:
	$Elements.hide()
	$ScreenResolutionSelector.open()
	emit_signal("open_resolution_submenu")


func _on_screen_resolution_selector_select_resolution(multiplier: int) -> void:
	$Elements.show()
	$ScreenResolutionSelector.close()
	UserSettings.setScreenResolution(multiplier)
	setResolutionButtonText()
	emit_signal("close_resolution_submenu")
