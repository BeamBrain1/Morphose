extends DialogBox

signal cancel_quit

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_no_pressed() -> void:
	emit_signal("cancel_quit")


func _on_button_yes_pressed() -> void:
	get_tree().quit()
