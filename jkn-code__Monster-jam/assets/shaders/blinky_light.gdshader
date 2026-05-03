shader_type spatial;

void vertex() {}
void light() {}
void fragment() {
    float blink = mod(TIME, 2.0);
	if (blink < 1.0) {
		ALBEDO = vec3(1.0, 0., 0.);
		EMISSION = vec3(3.0, 0., 0.);
	} else {
		ALBEDO = vec3(0.0, 0., 0.);
		EMISSION = vec3(0.0, 0., 0.);
	}
}