class_name BlueprintSupport extends Blueprint
	
var base_healing: int = 0		# How much ability heals
var can_revive: bool = false	# If true, can revive downed party members
var self_only: bool = false	# If true, can only target self

var regen: int = 0			# num Healing stacks ability gives per hit
var sharpened: int = 0			# num Sharpened stacks ability gives per hit
var hardened: int = 0			# num Hardened stacks ability gives per hit
var keen: int = 0				# num Keen stacks ability gives per hit
var energized: int = 0			# num Energized stacks ability gives per hit
var focused: int = 0			# num Focused stacks ability gives per hit

# For support blueprints that can heal negative status effects but not necessarily apply positive ones
var heal_burning: int = 0
var heal_tranqed: int = 0
var heal_acid: int = 0
var heal_blind: int = 0
var heal_slimed: int = 0
var heal_rage: int = 0

# For support blueprints that have adverse side effects
var burning: int = 0
var tranqed: int = 0
var acid: int = 0
var blind: int = 0
var slimed: int = 0
var rage: int = 0


func isStatusEffectBlueprint() -> bool:
	return base_healing == 0


func isSupportStatusEffectBlueprint() -> bool:
	return base_healing == 0


func getHelpText() -> String:
	var result = "TP Cost: " + str(getTechPointCost()) + ". "
	if multitarget:
		result += "Hits all allies. "
	if base_healing != 0:
		result += "Heal: " + str(base_healing)
	if can_revive:
		result += "Revives downed ally. "
	if self_only:
		result += "Targets self only. "
		
	if regen != 0:
		result += "Regen: " + str(regen) + ". "
	if sharpened != 0:
		result += "Sharpen: " + str(sharpened) + ". "
	if hardened != 0:
		result += "Harden: " + str(hardened) + ". "
	if keen != 0:
		result += "Keen: " + str(keen) + ". "
	if energized != 0:
		result += "Energize: " + str(energized) + ". "
	if focused != 0:
		result += "Focus: " + str(focused) + ". "
	
	if heal_burning != 0:
		result += "Heal Burn: " + str(heal_burning) + ". "
	if heal_tranqed != 0:
		result += "Heal Tranq: " + str(heal_tranqed) + ". "
	if heal_acid != 0:
		result += "Heal Acid: " + str(heal_acid) + ". "
	if heal_blind != 0:
		result += "Heal Blind: " + str(heal_blind) + ". "
	if heal_slimed != 0:
		result += "Heal Slime: " + str(heal_slimed) + ". "
	if heal_rage != 0:
		result += "Heal Rage: " + str(heal_rage) + ". "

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
