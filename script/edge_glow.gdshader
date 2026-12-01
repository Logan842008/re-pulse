shader_type canvas_item;

uniform vec4 tint : source_color = vec4(1.0);
uniform float amount = 0.0;

void fragment() {
	vec2 res = 1.0 / fwidth(UV);
	vec2 p = UV * res;
	// how far from the closest edge, in screen heights
	float d = min(min(p.x, res.x - p.x), min(p.y, res.y - p.y)) / res.y;
	float g = 1.0 - smoothstep(0.0, 0.15, d);
	COLOR = vec4(tint.rgb, g * g * amount * 0.8);
}
