class_name BlueprintPassive extends Blueprint

var value: int = 0		# Used to for situational augmentations by the blueprint.
						#	e.g. in Alert, value determines first-turn initiative bonus


func getHelpText() -> String:
	var result = ""
	if special.to_upper() == "ALERT":
		result = plusMinusNumber(value) + " Turn 1 Initiative."
	elif special.to_upper() == "BOOST-AT":
		result = plusMinusNumber(value) + " Attack."
	elif special.to_upper() == "BOOST-DF":
		result = plusMinusNumber(value) + " Defense."
	elif special.to_upper() == "BOOST-SP":
		result = plusMinusNumber(value) + " Speed."
	elif special.to_upper() == "BOOST-SE":
		result = plusMinusNumber(value) + " Senses."
	elif special.to_upper() == "BOOST-HP":
		result = plusMinusNumber(value) + " Hit Points."
	elif special.to_upper() == "BOOST-TP":
		result = plusMinusNumber(value) + " Tech Points."
	elif special.to_upper() == "HYDROCOAT":
		result = "-" + str(tier * 25) + "% Burn Damage."
	elif special.to_upper() == "IMMUNITY":
		result = "-" + str(tier) + " stack when taking debuffs."
	elif special.to_upper() == "MOLT":
		if tier == 1:
			result = str(tier) + " extra chance to shed debuffs per turn."
		else:
			result = str(tier) + " extra chances to shed debuffs per turn."
	return result.to_upper()
