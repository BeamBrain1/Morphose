extends Button

signal set_multiplier

var multiplier: int = 1

@export var ActiveMultiplierStylebox: StyleBoxFlat

func setMultiplier(mult_in: int) -> void:
	multiplier = mult_in
	text = " " + str(multiplier * GlobalProgramData.NATIVE_RESOLUTION.x) + "x" + str(multiplier * GlobalProgramData.NATIVE_RESOLUTION.y)
	highlightIfCurrentScreenMultiplier()


func highlightIfCurrentScreenMultiplier() -> void:
	if multiplier == UserSettings.getCurrentScreenResolutionMultiplier():
		add_theme_stylebox_override("normal", ActiveMultiplierStylebox)


func _on_pressed() -> void:
	emit_signal("set_multiplier", multiplier)
