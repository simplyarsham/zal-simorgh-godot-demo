shader_type canvas_item;
// Two cutout atlases have a neutral paper matte. Key before tinting the sprite.
varying vec4 tint;
void vertex() {
	tint = COLOR;
}
void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float paper = min(tex.r,min(tex.g,tex.b));
	float chroma = max(tex.r,max(tex.g,tex.b)) - paper;
	float mask = smoothstep(0.82,0.96,paper)*(1.0-smoothstep(0.015,0.065,chroma));
	if (TEXTURE_PIXEL_SIZE.x < 0.01) {
		float rim = smoothstep(0.69,0.89,paper)*(1.0-smoothstep(0.04,0.17,chroma));
		COLOR = vec4(tex.rgb*(1.0-0.32*rim),tex.a*(1.0-mask))*tint;
	} else {
		COLOR = tex*tint;
	}
}
