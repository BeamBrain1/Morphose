class_name BlueprintPassive extends Blueprint

var value: int = 0		# Used to for situational augmentations by the blueprint.
						#	e.g. in Alert, value determines first-turn initiative bonus


func getHelpText() -> String:
	if special.to_upper() == "ALERT":
		return plusMinusNumber(value) + " Turn 1 Initiative."
	elif special.to_upper() == "BOOST-AT":
		return plusMinusNumber(value) + " Attack."
	elif special.to_upper() == "BOOST-DF":
		return plusMinusNumber(value) + " Defense."
	elif special.to_upper() == "BOOST-SP":
		return plusMinusNumber(value) + " Speed."
	elif special.to_upper() == "BOOST-SE":
		return plusMinusNumber(value) + " Senses."
	elif special.to_upper() == "BOOST-HP":
		return plusMinusNumber(value) + " Hit Points."
	elif special.to_upper() == "BOOST-TP":
		return plusMinusNumber(value) + " Tech Points."
	elif special.to_upper() == "HYDROCOAT":
		return "-" + str(tier * 25) + "% Burn Damage."
	elif special.to_upper() == "IMMUNITY":
		return "-" + str(tier) + " stack when taking debuffs."
	elif special.to_upper() == "MOLT":
		if tier == 1:
			return str(tier) + " extra chance to shed debuffs per turn."
		else:
			return str(tier) + " extra chances to shed debuffs per turn."
	return ""
