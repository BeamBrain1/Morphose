extends DialogBox


func setHelpText(text: String) -> void:
	$LabelHelpText.text = text


func clearHelpTextIfMatching(text: String) -> void:
	if $LabelHelpText.text == text:
		$LabelHelpText.text = ""
