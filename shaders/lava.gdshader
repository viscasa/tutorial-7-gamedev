shader_type spatial;
uniform vec2 speed = vec2(0.3, 0.2);
void fragment() {
	vec2 uv = UV * 10.0 + TIME * speed;
	float n = sin(uv.x * 2.0 + TIME) * cos(uv.y * 2.0 - TIME * 0.8) * 0.5 + 0.5;
	vec3 color = mix(vec3(0.5, 0.0, 0.0), vec3(1.0, 0.5, 0.0), n);
	ALBEDO = color;
	EMISSION = color * 3.0;
}
