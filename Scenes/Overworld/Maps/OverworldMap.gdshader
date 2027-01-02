shader_type canvas_item;

uniform bool flash;

const vec4 flash_shade = vec4(0.3333, 0, 0, 1.0);

void fragment() {
	COLOR = flash_shade;
//	if (flash)
//		COLOR -= defeated_subtractor;
}
