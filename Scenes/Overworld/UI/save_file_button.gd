extends Button

@export var slot: int = SaveDataIOHandler.AUTOSAVE_SLOT


func _ready() -> void:
	setLabel()


func _on_pressed() -> void:
	if SaveDataIOHandler.saveFileExists(slot):
		$ConfirmOverwrite.show()
	else:
		saveToSlot()


func askConfirmation() -> void:
	$SlotLabel.text = "OVERWRITE?"


func saveToSlot() -> void:
	SaveDataIOHandler.saveFile(slot)
	setLabel()
	$ConfirmOverwrite.hide()
	$SaveComplete.show()
	$SaveMessageTimer.start()


func setLabel() -> void:
	$SlotLabel.text = "SLOT " + str(slot)
	if SaveDataIOHandler.saveFileExists(slot):
		text = " NO DATA "
	else:
		text = " DATA"


func _on_save_message_timer_timeout() -> void:
	$SaveComplete.hide()


func cancelOverwrite() -> void:
	$ConfirmOverwrite.hide()
