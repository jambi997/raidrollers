shader_type canvas_item;
render_mode unshaded;

uniform float outline_width : hint_range(0.0, 10.0, 0.1) = 2.0;
uniform vec4 outline_color : source_color = vec4(1.0, 0.0, 0.0, 1.0);

uniform sampler2D screen_texture : hint_screen_texture, filter_nearest, repeat_disable;

void fragment() {
	vec2 ps = SCREEN_PIXEL_SIZE * outline_width;

	vec4 col = textureLod(screen_texture, SCREEN_UV, 0.0);

	float surrounding = 0.0;

	surrounding = max(surrounding, textureLod(screen_texture, SCREEN_UV + vec2(0.0, -ps.y), 0.0).a);
	surrounding = max(surrounding, textureLod(screen_texture, SCREEN_UV + vec2(0.0, ps.y), 0.0).a);
	surrounding = max(surrounding, textureLod(screen_texture, SCREEN_UV + vec2(-ps.x, 0.0), 0.0).a);
	surrounding = max(surrounding, textureLod(screen_texture, SCREEN_UV + vec2(ps.x, 0.0), 0.0).a);

	float outline = (1.0 - step(0.001, col.a)) * step(0.001, surrounding);

	col = mix(col, outline_color, outline);

	// Restore the original CanvasGroup color handling.
	if (col.a > 0.0001) {
		col.rgb /= col.a;
	}

	COLOR *= col;
}