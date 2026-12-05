shader_type canvas_item;
instance uniform float phase : hint_range(0.0, 1.0);
instance uniform vec2 grow_viewport_position;
uniform sampler2D noise_texture : repeat_enable;

void fragment() {
	float initial_alpha = COLOR.a;
	//COLOR.a = phase - (distance(SCREEN_UV/SCREEN_PIXEL_SIZE, grow_viewport_position)/64.0);
	//COLOR.a -= 0.3*texture(noise_texture, UV).r;
	//COLOR.a = pow(COLOR.a, 1.0 - phase);
	//COLOR.a *= initial_alpha;
	//COLOR.a *= 10.0;
	//COLOR.a *= phase;
}