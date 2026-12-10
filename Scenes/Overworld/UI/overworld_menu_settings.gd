extends DialogBox

signal close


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
	$VolumeSliderMusic.value = UserSettings.user_settings_active.bus_volume_music
	$VolumeSliderSFX.value = UserSettings.user_settings_active.bus_volume_sfx
	$VolumeSliderUI.value = UserSettings.user_settings_active.bus_volume_ui
	setResolutionButtonText()


func _on_volume_slider_music_drag_ended(value_changed: bool) -> void:
	if value_changed:
		UserSettings.setBusVolumeMusic(int($VolumeSliderMusic.value))


func _on_volume_slider_sfx_drag_ended(value_changed: bool) -> void:
	if value_changed:
		UserSettings.setBusVolumeSFX(int($VolumeSliderSFX.value))


func _on_volume_slider_ui_drag_ended(value_changed: bool) -> void:
	if value_changed:
		UserSettings.setBusVolumeUI(int($VolumeSliderUI.value))


func setResolutionButtonText() -> void:
	$ButtonSetResolution.text = " " + str(UserSettings.user_settings_active.screen_resolution_multiplier * GlobalProgramData.NATIVE_RESOLUTION.x) + "x" + str(UserSettings.user_settings_active.screen_resolution_multiplier * GlobalProgramData.NATIVE_RESOLUTION.y)
