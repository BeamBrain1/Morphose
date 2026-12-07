extends Node


const BUS_VOLUME_MIN: int = 0
const BUS_VOLUME_MAX: int = 10
const BUS_VOLUME_DEFAULT: int = 10

class UserSettingsList:
	var bus_volume_music: int = BUS_VOLUME_DEFAULT
	var bus_volume_sfx: int = BUS_VOLUME_DEFAULT
	var bus_volume_ui: int = BUS_VOLUME_DEFAULT
	var screen_resolution_multiplier: int = 1
	
	func copyTo(other: UserSettingsList) -> void:
		other.bus_volume_music = bus_volume_music
		other.bus_volume_sfx = bus_volume_sfx
		other.bus_volume_ui = bus_volume_ui
		other.screen_resolution_multiplier = screen_resolution_multiplier

var user_settings_active = UserSettingsList.new()
var user_settings_backup = UserSettingsList.new()

const SCREEN_RESOLUTION_MULTIPLIER_MINIMUM: int = 1


func _ready() -> void:
	ConfigFileIOHandler.loadConfig()


func setBusVolume(bus: String, volume: int) -> void:
	var new_volume: int = clampi(volume, BUS_VOLUME_MIN, BUS_VOLUME_MAX)
	var bus_index: int = AudioServer.get_bus_index(bus)
	AudioServer.set_bus_volume_linear(bus_index, float(new_volume) / float(BUS_VOLUME_MAX))


func setBusVolumeMusic(volume: int) -> void:
	user_settings_active.bus_volume_music = volume
	setBusVolume("Music", volume)


func setBusVolumeSFX(volume: int) -> void:
	user_settings_active.bus_volume_sfx = volume
	setBusVolume("SFX", volume)


func setBusVolumeUI(volume: int) -> void:
	user_settings_active.bus_volume_ui = volume
	setBusVolume("UI", volume)


func setScreenResolution(multiplier: int) -> void:
	user_settings_active.screen_resolution_multiplier = multiplier
	DisplayServer.window_set_size(GlobalProgramData.NATIVE_RESOLUTION * maxi(multiplier, SCREEN_RESOLUTION_MULTIPLIER_MINIMUM))


func getCurrentScreenResolutionMultiplier() -> int:
	var window_size_x: int = DisplayServer.window_get_size().x
	var result: int = 1
	while result * GlobalProgramData.NATIVE_RESOLUTION.x < window_size_x:
		result += 1
	return result


func getMaxScreenResolutionMultiplier() -> int:
	var screen_size: Vector2i = DisplayServer.screen_get_size()
	var result = SCREEN_RESOLUTION_MULTIPLIER_MINIMUM
	while (result + 1) * GlobalProgramData.NATIVE_RESOLUTION.x < screen_size.x and (result + 1) * GlobalProgramData.NATIVE_RESOLUTION.y < screen_size.y:
		result += 1
	return 10


func defaultScreenResolutionMultiplier() -> int:
	return getMaxScreenResolutionMultiplier()


func resetToDefault() -> void:
	setBusVolume("Music", BUS_VOLUME_DEFAULT)
	setBusVolume("SFX", BUS_VOLUME_DEFAULT)
	setBusVolume("UI", BUS_VOLUME_DEFAULT)
	setScreenResolution(defaultScreenResolutionMultiplier())


func applyCurrentSettings() -> void:
	DisplayServer.window_set_size(GlobalProgramData.NATIVE_RESOLUTION * maxi(user_settings_active.screen_resolution_multiplier, SCREEN_RESOLUTION_MULTIPLIER_MINIMUM))
	setBusVolumeMusic(user_settings_active.bus_volume_music)
	setBusVolumeSFX(user_settings_active.bus_volume_sfx)
	setBusVolumeUI(user_settings_active.bus_volume_ui)


func saveToBackup() -> void:
	user_settings_active.copyTo(user_settings_backup)


func restoreFromBackup() -> void:
	user_settings_backup.copyTo(user_settings_active)
	applyCurrentSettings()


func saveSettings() -> void:
	saveToBackup()
	ConfigFileIOHandler.saveConfig()
