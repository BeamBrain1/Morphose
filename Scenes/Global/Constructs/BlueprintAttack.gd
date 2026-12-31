class_name BlueprintAttack extends Blueprint

var base_damage: int = 0
var damageless: bool = false	# If true, attack does not inflict direct damage
var num_hits: int = 1			# How many times attack hits individual target

var accuracy: int = 0			# % Modifier to accuracy calculations
var crit_rate: int = 0			# % Modifier to crit chance calculations
var fixed_damage: bool = false	# Ignores all user/target stats for damage and hit/crit chance
var always_hit: bool = false	# If true, attack always hits but can never crit

var burning: int = 0			# num Burning stacks attack inflicts per hit
var tranqed: int = 0			# num Tranqed stacks attack inflicts per hit
var acid: int = 0				# num Acid stacks attack inflicts per hit
var blind: int = 0				# num Blind stacks attack inflicts per hit
var slimed: int = 0				# num Slimed stacks attack inflicts per hit
var rage: int = 0				# num Rage stacks attack inflicts per hit


func isStatusEffectBlueprint() -> bool:
	return damageless


func getHelpText() -> String:
	var result = "TP Cost: " + str(getTechPointCost()) + ". "
	if multitarget:
		result += "Hits all enemies. "
	if damageless:
		result += "No damage. "
	else:
		if base_damage != 0:
			result += "Power: " + str(base_damage) + ". "
		if fixed_damage:
			result += "Fixed damage. "
	if num_hits != 1:
		result += "Hits: " + str(num_hits) + "x. "
	if always_hit:
		result += "Auto-hit, no crit. "
	else:
		if accuracy != 0:
			result += "Acc: " + plusMinusNumber(accuracy) + ". "
		if crit_rate != 0:
			result += "Crit: " + plusMinusNumber(crit_rate) + ". "
	if burning != 0:
		result += "Burn: " + str(burning) + ". "
	if tranqed != 0:
		result += "Tranq: " + str(tranqed) + ". "
	if acid != 0:
		result += "Acid: " + str(acid) + ". "
	if blind != 0:
		result += "Blind: " + str(blind) + ". "
	if slimed != 0:
		result += "Slime: " + str(slimed) + ". "
	if rage != 0:
		result += "Rage: " + str(rage) + ". "
	return result.to_upper()
