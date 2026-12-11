extends DialogBox

@export var ResolutionMultiplierButton: PackedScene

var first_button_offset: Vector2i = Vector2i(8, 8)
var next_button_offset: Vector2i = Vector2i(0, 8)

signal select_resolution
