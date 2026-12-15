shader_type canvas_item;

uniform float spread : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	// Keep the rounded shoulder feathers opaque while the long flight feathers
	// emerge behind them. The painted rows slope toward the wingtip.
	float feather_row = UV.x + (UV.y - 0.45) * 0.21;
	float edge = mix(1.20, 0.39, smoothstep(0.10, 0.92, spread));
	COLOR.a *= 1.0 - smoothstep(edge - 0.065, edge + 0.065, feather_row);
}
