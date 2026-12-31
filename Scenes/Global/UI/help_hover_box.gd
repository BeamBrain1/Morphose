extends ColorRect

@export var help_text: String


func _ready() -> void:
	color.a = 0		# Make box invisible on load


func _on_mouse_entered() -> void:
	if helpTextAssigned():
		get_tree().call_group("help_boxes", "setHelpText", help_text)


func _on_mouse_exited() -> void:
	if helpTextAssigned():
		get_tree().call_group("help_boxes", "clearHelpTextIfMatching", help_text)


func helpTextAssigned() -> bool:
	return help_text != ""
