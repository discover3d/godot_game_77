shader_type spatial;
uniform sampler2D t0;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec3 col = texture(t0, UV).rgb;
	float emit = sin(TIME);

	ALBEDO = vec3(col);
	EMISSION = vec3(emit * col * 2.0);
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
