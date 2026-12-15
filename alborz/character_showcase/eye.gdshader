shader_type canvas_item;

uniform vec2 eye_center = vec2(0.82, 0.47);
uniform vec2 eye_radius = vec2(0.085, 0.036);
uniform vec4 lid_color : source_color = vec4(0.77, 0.62, 0.46, 1.0);
uniform float blink : hint_range(0.0, 1.0) = 0.0;
uniform float gaze : hint_range(-1.0, 1.0) = 0.0;
varying vec4 sprite_tint;

void vertex() {
	sprite_tint = COLOR;
}

void fragment() {
	vec2 delta = (UV - eye_center) / eye_radius;
	float eye_mask = 1.0 - smoothstep(0.45, 1.0, length(delta));
	vec2 displaced = UV - vec2(gaze * eye_radius.x * 0.14 * eye_mask, 0.0);
	vec4 original = texture(TEXTURE, displaced);
	float lid = blink * (1.0 - smoothstep(0.64, 1.0, length(delta)));
	float crease = 1.0 - smoothstep(0.04, 0.19, abs(delta.y + 0.15 * delta.x));
	vec3 closed_eye = mix(lid_color.rgb, lid_color.rgb * 0.46, crease * 0.8);
	COLOR = vec4(mix(original.rgb, closed_eye, lid), original.a) * sprite_tint;
}
