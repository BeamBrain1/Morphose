class_name OverworldUI
extends Node2D

signal closed_dialog

signal request_open_morph_screen
signal request_exit_menu
signal request_blueprints
signal load_slot

func _ready() -> void:
	closeDialog()


func inDialog() -> bool:
	return $SpokenDialogBox.isOpen()


func displayBlueprintCollectedDialog(blueprint) -> void:
	$SpokenDialogBox.displayBlueprintCollectedDialog(blueprint)


func displayDialog(speaker: String, dialog: String) -> void:
	$SpokenDialogBox.displayDialog(speaker, dialog)


# Advance dialog in dialog box. If this function is called when dialog fully displayed, close dialog box
func advanceDialog() -> void:
	if inDialog():		# Only advance the dialog if we're in a dialog
		if $SpokenDialogBox.advanceDialog():
			closeDialog()


func closeDialog() -> void:
	$SpokenDialogBox.close()
	emit_signal("closed_dialog")


func openMenu() -> void:
	$OverworldMenu.open()


func closeMenu() -> void:
	$OverworldMenu.close()


func menuIsOpen() -> bool:
	return $OverworldMenu.isOpen()


func _on_overworld_menu_request_exit_menu() -> void:
	emit_signal("request_exit_menu")


func _on_overworld_menu_request_open_morph_screen() -> void:
	emit_signal("request_open_morph_screen")


func _on_overworld_menu_request_blueprints() -> void:
	emit_signal("request_blueprints")


func _on_overworld_menu_load_slot(slot: int) -> void:
	emit_signal("load_slot", slot)
