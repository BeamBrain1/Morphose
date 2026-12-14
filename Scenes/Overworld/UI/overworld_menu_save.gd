extends Panel


signal start_save
signal end_save


func _ready() -> void:
	for slot in $Slots.get_children():
		slot.start_save.connect(startSave)
		slot.end_save.connect(endSave)
		slot.select_slot.connect(selectSlot)


func open() -> void:
	show()
	for slot in $Slots.get_children():
		slot.deselect()


func startSave(selected: SaveFileButton) -> void:
	for slot in $Slots.get_children():
		if slot != selected:
			slot.disabled = true
			slot.deselect()
	emit_signal("start_save")


func endSave(selected: SaveFileButton) -> void:
	for slot in $Slots.get_children():
		slot.disabled = false
	emit_signal("end_save")


func selectSlot(selected: SaveFileButton) -> void:
	for slot in $Slots.get_children():
		if slot != selected:
			slot.deselect()
