shader_type canvas_item;

uniform vec4 target_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform vec4 replacement_color : source_color = vec4(1.0, 0.0, 0.0, 1.0);
uniform float tolerance : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	vec4 pixel = texture(TEXTURE, UV);

	float difference = distance(pixel.rgb, target_color.rgb);

	if (difference <= tolerance) {
		pixel.rgb = replacement_color.rgb;
	}

	COLOR = pixel;
}