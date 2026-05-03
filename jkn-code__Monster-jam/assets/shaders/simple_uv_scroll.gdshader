shader_type spatial;
render_mode  cull_back;
uniform sampler2D texture0;
uniform sampler2D texture1;
uniform float intensity = 1.0;
uniform float speed1 = 0.2;
uniform float speed2 = 0.13;
uniform float speed_drift1 = 0.05;

void vertex() {}
void light() {}
void fragment() {
	vec2 uv1 = vec2(UV.x + TIME * speed1, UV.y + TIME * speed_drift1);
	vec2 uv2 = vec2(UV.x + TIME * speed2, UV.y);
	vec4 a = texture(texture0, uv1);
	vec4 b = texture(texture0, uv2);
	vec3 c = a.rgb * intensity + b.rgb;
	//ALBEDO = vec3(c);
	EMISSION = vec3(c);
}