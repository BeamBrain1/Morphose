extends DialogBox

signal slots_changed

var assigned_party_member: PartyMember
var at_modification_station: bool = true

func assignPartyMember(party_member: PartyMember) -> void:
	assigned_party_member = party_member
	updateDisplay()


func updateDisplay() -> void:
	$LabelCurrentSlots.text = "CURRENT SLOTS: " + str(assigned_party_member.blueprint_slots)
	if not assigned_party_member.atMaxBlueprintSlots():
		$LabelExpansionCostHeader.text = "TO ADD: " + str(assigned_party_member.mutaCostToAddBlueprintSlot()) + "M"
	else:
		$LabelExpansionCostHeader.text = "MAXED"
	$ButtonAddSlot.disabled = not assigned_party_member.canAddBlueprintSlot()
	$ButtonRemoveSlot.disabled = not (assigned_party_member.canRemoveBlueprintSlot() and (at_modification_station or assigned_party_member.blueprint_slots > getPartyMemberSavedDataBlueprintSlots()))


func _on_button_add_slot_pressed() -> void:
	assigned_party_member.addBlueprintSlot()
	updateDisplay()
	emit_signal("slots_changed")


func _on_button_remove_slot_pressed() -> void:
	assigned_party_member.removeBlueprintSlot()
	updateDisplay()
	emit_signal("slots_changed")


func assignAtModStationValue(at_mod_station_value: bool) -> void:
	at_modification_station = at_mod_station_value


func getPartyMemberSavedDataBlueprintSlots() -> int:
	var saved_party_member: PartyMember = ActiveSaveData.getPartyMemberByName(assigned_party_member.name)
	return saved_party_member.blueprint_slots
