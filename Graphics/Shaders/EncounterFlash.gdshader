shader_type canvas_item;

uniform bool encounter_flash;

const vec4 FLASH_SHADE = vec4(0.3333, 0, 0, 1.0);
const float EPSILON = 0.0001;

void fragment() {
	if (encounter_flash && COLOR.r < EPSILON && COLOR.g < EPSILON && COLOR.b < EPSILON && COLOR.a > EPSILON)
		COLOR = FLASH_SHADE;
}
