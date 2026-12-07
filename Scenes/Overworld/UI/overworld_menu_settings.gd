extends DialogBox

signal close

func _on_button_save_pressed() -> void:
	UserSettings.save()
	emit_signal("close")


func _on_button_cancel_pressed() -> void:
	UserSettings.restoreFromBackup()
	emit_signal("close")


func _on_button_default_pressed() -> void:
	UserSettings.resetToDefault()
