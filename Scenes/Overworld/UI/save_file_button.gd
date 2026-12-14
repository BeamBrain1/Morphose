class_name SaveFileButton
extends Button

@export var slot: int = SaveDataIOHandler.AUTOSAVE_SLOT

signal select_slot
signal start_save
signal end_save


func _ready() -> void:
	setLabel()


func _on_pressed() -> void:	
	if SaveDataIOHandler.saveFileExists(slot):
		emit_signal("select_slot", self)
		askConfirmation()
	else:
		saveToSlot()


func askConfirmation() -> void:
	$ConfirmOverwrite.show()
	$SlotLabel.text = "OVERWRITE?"


func saveToSlot() -> void:
	emit_signal("start_save", self)
	SaveDataIOHandler.saveFile(slot)
	setLabel()
	$ConfirmOverwrite.hide()
	$SaveComplete.show()
	$SaveMessageTimer.start()


func setLabel() -> void:
	$SlotLabel.text = "SLOT " + str(slot)
	if SaveDataIOHandler.saveFileExists(slot):
		text = " DATA "
	else:
		text = " NO DATA"


func _on_save_message_timer_timeout() -> void:
	$SaveComplete.hide()
	emit_signal("end_save", self)


func cancelOverwrite() -> void:
	$ConfirmOverwrite.hide()


func deselect() -> void:
	$ConfirmOverwrite.hide()
	setLabel()
