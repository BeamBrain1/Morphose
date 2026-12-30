class_name SelectBlueprintButton
extends ButtonHelpText

var blueprint

signal choose_blueprint


func assignBlueprintBattle(blueprint_in, actor_tp: int = 0, check_predecessors: bool = false) -> void:
	blueprint = blueprint_in
	text = blueprint.getMenuDisplayName() + "  " + str(blueprint.getTechPointCost()).lpad(3) + " TP "
	disabled = blueprint.getTechPointCost() > actor_tp
	setHelpText(blueprint.getHelpText())


func assignBlueprintBuilder(blueprint_in, disabled_in: bool) -> void:
	blueprint = blueprint_in
	text = blueprint.getMenuDisplayName() + "  " + str(blueprint.getBioEnergyCost()).lpad(4) + "M "
	setHelpText(blueprint.getHelpText())
	disabled = disabled_in


func _on_pressed() -> void:
	emit_signal("choose_blueprint", blueprint)
