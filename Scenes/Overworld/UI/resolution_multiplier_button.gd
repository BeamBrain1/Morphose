extends Button

signal set_multiplier

var multiplier: int = 1


func setMultiplier(mult_in: int) -> void:
	multiplier = mult_in
	text = " " + str(multiplier * GlobalProgramData.NATIVE_RESOLUTION.x) + "x" + str(multiplier * GlobalProgramData.NATIVE_RESOLUTION.y)


func _on_pressed() -> void:
	emit_signal("set_multiplier", multiplier)
