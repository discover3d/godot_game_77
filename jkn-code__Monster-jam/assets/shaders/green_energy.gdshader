shader_type spatial;

// rgba for some reason(?)
// TODO ask single channel
uniform sampler2D tex0;
uniform sampler2D tex1;
uniform sampler2D tex2;

// TODO performance bench packing into vec3
uniform float s0 = 1.0;
uniform float s1 = .6;
uniform float s2 = .3;

void vertex() {} // pass
void light() {} // pass too

void fragment() {
	vec2 uv0 = vec2(UV.x, UV.y + (TIME * s0));
	vec2 uv1 = vec2(UV.x, UV.y + (TIME * s1));
	vec2 uv2 = vec2(UV.x, UV.y + (TIME * s2));

	float c0 = texture(tex0, uv0).r;
	float c1 = texture(tex1, uv1).r;
	float c2 = texture(tex2, uv2).r;

	float cout = c0 + c1 + c2;

	float grady = smoothstep(0.0, 0.2, UV.y) * (1.0 - smoothstep(0.95, 1.0, UV.y));
	float gradx = smoothstep(0.0, 0.4, UV.x) * (1.0 - smoothstep(0.6, 1.0, UV.x));
	float grad = grady * gradx;

	EMISSION = vec3(0.0, cout, 0.4);
	ALPHA = cout * grad;
}