extends Node

const DESTINATION = "settings.cfg"
const OPTION_VOLUME_MUSIC = "Music_Volume"
const OPTION_VOLUME_SFX = "SFX_Volume"
const OPTION_VOLUME_UI = "UI_Volume"
const OPTION_RESOLUTION = "Screen_Resolution_Multiplier"
const DELIM = ":"

func saveConfig() -> void:
	var config_file = FileAccess.open(DESTINATION, FileAccess.WRITE)
	config_file.store_line(nameValueString(OPTION_VOLUME_MUSIC, UserSettings.user_settings_active.bus_volume_music))
	config_file.store_line(nameValueString(OPTION_VOLUME_SFX, UserSettings.user_settings_active.bus_volume_sfx))
	config_file.store_line(nameValueString(OPTION_VOLUME_UI, UserSettings.user_settings_active.bus_volume_ui))
	config_file.store_line(nameValueString(OPTION_RESOLUTION, UserSettings.user_settings_active.screen_resolution_multiplier))
	config_file.close()


func loadConfig() -> void:
	# Any unassigned config option goes to default
	UserSettings.resetToDefault()
	# If there is no configuration file, set default config and save
	if not FileAccess.file_exists(DESTINATION):
		saveConfig()
	else:
		var config_file = FileAccess.open(DESTINATION, FileAccess.READ)
		while not config_file.eof_reached():
			var line = config_file.get_line()
			if line.split(DELIM).size() == 2:
				var key = line.split(DELIM)[0].strip_edges()
				var value = int(line.split(DELIM)[1].strip_edges())
				if key == OPTION_VOLUME_MUSIC:
					UserSettings.setBusVolume("Music", value)
				elif key == OPTION_VOLUME_SFX:
					UserSettings.setBusVolume("SFX", value)
				elif key == OPTION_VOLUME_UI:
					UserSettings.setBusVolume("UI", value)
				elif key == OPTION_RESOLUTION:
					UserSettings.setScreenResolution(value)


func nameValueString(item_name: String, value: int) -> String:
	return item_name + ": " + str(value)
