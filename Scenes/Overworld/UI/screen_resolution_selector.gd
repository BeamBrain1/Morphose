extends DialogBox

@export var ResolutionMultiplierButton: PackedScene

var first_button_offset: Vector2i = Vector2i(8, 8)
var next_button_offset: Vector2i = Vector2i(0, 8)

signal select_resolution


func selectResolution(multiplier: int) -> void:
	emit_signal("select_resolution", multiplier)


func open() -> void:
	setSizeAndPosition(UserSettings.getMaxScreenResolutionMultiplier() + 1)
	buildButtonList()
	show()


func buildButtonList() -> void:
	for i in range(1, UserSettings.getMaxScreenResolutionMultiplier() + 1):
		var resolution_button = ResolutionMultiplierButton.instantiate()
		resolution_button.setMultiplier(i)
		add_child(resolution_button)
		resolution_button.position = first_button_offset + (next_button_offset * (i - 1))
		resolution_button.connect("set_multiplier", selectResolution)


func close() -> void:
	hide()
	destroyButtonList()


func destroyButtonList() -> void:
	for node in get_children():
		node.call_deferred("queue_free")
