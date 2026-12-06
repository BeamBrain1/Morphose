extends Node


const BUS_VOLUME_MIN: int = 0
const BUS_VOLUME_MAX: int = 10
const BUS_VOLUME_DEFAULT: int = 10

class UserSettingList:
	var bus_volume_music: int = BUS_VOLUME_DEFAULT
	var bus_volume_sfx: int = BUS_VOLUME_DEFAULT
	var bus_volume_ui: int = BUS_VOLUME_DEFAULT
	var screen_resolution_multiplier: int = UserSettings.getMaxScreenResolutionMultiplier()

var user_settings_active = UserSettingList.new()

const SCREEN_RESOLUTION_MULTIPLIER_MINIMUM: int = 1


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
