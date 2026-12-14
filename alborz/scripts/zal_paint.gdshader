shader_type canvas_item;
render_mode unshaded;

// The original puppet cut-outs are much larger than the player. Filter
// before adding fine highlights so the painted threads don't shimmer.
uniform int part = 0;
uniform float wind = 0.0;
uniform float clock = 0.0;
uniform float aura = 0.0;
varying vec4 tint;

void vertex() {
	tint = COLOR;
	if (part == 1 || part == 2) {
		float tip = 1.0 - UV.x;
		float wave = sin(6.6 * clock - 5.0 * tip) + 0.43 * sin(13.4 * clock - 9.0 * tip);
		VERTEX.y += wave * tip * tip * (5.0 + wind * 7.0) * (part == 2 ? 1.65 : 1.0);
		VERTEX.x -= wind * tip * 9.0;
	}
}

void fragment() {
	vec4 paint = texture(TEXTURE, UV);
	// Exclude unrelated islands of paint from the atlas cuts.
	if ((part==1 && UV.x>0.63 && UV.y>1.43-UV.x*0.79) ||
		(part==2 && (UV.x<0.30 && UV.y<0.49 || UV.y>0.85 && UV.x<0.097)) ||
		(part==3 && UV.x>0.74 && UV.y<0.134)) {
		paint.a = 0.0;
	}
	vec2 step_x = dFdx(UV);
	vec2 step_y = dFdy(UV);
	float back = texture(TEXTURE,UV-0.8*step_y-0.42*step_x).a;
	float front = texture(TEXTURE,UV+0.9*step_y+0.5*step_x).a;
	float shade = 0.17*(1.0-front);
	vec3 rgb = paint.rgb;
	if (part==1 || part==4) {
		rgb = mix(rgb, vec3(0.82,0.96,1.0),0.32);
	} else if (part==2) {
		rgb = rgb * vec3(1.14,0.52,0.79);
	} else if (part==3) {
		rgb *= vec3(0.98, 1.06, 1.14);
	}
	rgb = mix(rgb,vec3(0.08,0.07,0.21),shade);
	rgb += vec3(1.0,0.88,0.59)*(1.0-back)*0.23;
	rgb += aura*vec3(0.2,0.46,0.32)*(1.0-min(back,front));
	paint.a = smoothstep(0.08,0.90,paint.a);
	COLOR = vec4(rgb,paint.a) * tint;
}

