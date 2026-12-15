class_name LoadFileButton
extends Button

signal select_slot
signal start_load

@export var slot: int = SaveDataIOHandler.AUTOSAVE_SLOT


func _ready() -> void:
	initialize()


func initialize() -> void:
	$ConfirmLoad.hide()
	if slot == SaveDataIOHandler.AUTOSAVE_SLOT:
		$SlotLabel.text = "AUTO"
	else:
		$SlotLabel.text = "SLOT " + str(slot)
	if SaveDataIOHandler.saveFileExists(slot):
		text = " DATA "
		disabled = false
	else:
		text = " NO DATA"
		disabled = true


func _on_pressed() -> void:
	$ConfirmLoad.show()
	$SlotLabel.text = "CONFIRM?"
	emit_signal("select_slot", self)


func confirmLoad() -> void:
	emit_signal("start_load", slot)


func deselect() -> void:
	initialize()
