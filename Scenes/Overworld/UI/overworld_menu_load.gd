extends Panel

signal start_load


func _ready() -> void:
	for slot in $Slots.get_children():
		slot.start_load.connect(startLoad)
		slot.select_slot.connect(selectSlot)


func open() -> void:
	show()
	for slot in $Slots.get_children():
		slot.deselect()


func selectSlot(selected: LoadFileButton) -> void:
	for slot in $Slots.get_children():
		if slot != selected:
			slot.deselect()


func startLoad(slot: int) -> void:
	emit_signal("start_load", slot)
