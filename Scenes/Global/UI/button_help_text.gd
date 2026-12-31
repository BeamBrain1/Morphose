class_name ButtonHelpText
extends Button

@export var help_text: String = ""


func setHelpText(text: String):
	help_text = text


func helpTextAssigned() -> bool:
	return help_text != ""


func _on_mouse_entered() -> void:
	if helpTextAssigned():
		get_tree().call_group("help_boxes", "setHelpText", help_text)


func _on_mouse_exited() -> void:
	if helpTextAssigned():
		get_tree().call_group("help_boxes", "clearHelpTextIfMatching", help_text)
