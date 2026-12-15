shader_type canvas_item;
render_mode unshaded;

uniform float phase;

void fragment() {
	float shallow = 1.0 - smoothstep(0.0, 0.42, UV.y);
	vec2 ripple = sin(vec2(UV.y * 78.0 - phase * 1.8, UV.x * 47.0 + phase * 1.4));
	vec2 uv = UV + ripple * vec2(0.004, 0.002) * shallow;
	COLOR = texture(TEXTURE, clamp(uv, vec2(0.0), vec2(1.0)));
}
