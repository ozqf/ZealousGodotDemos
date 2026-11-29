shader_type spatial;

render_mode cull_disabled;

uniform float explode_progress : hint_range(0.0, 1.0);

void vertex() {
	float t = sin(TIME * 2.0);
	// Called for every vertex the material is visible on.
	//VERTEX += NORMAL * explode_progress * 2.0;
	vec3 v = NORMAL * explode_progress;
	v += BINORMAL * sin(t);
	//vec3 v = NORMAL + ((BINORMAL * sin(t)) + (TANGENT * sin(t)));
	VERTEX += v;
}

void fragment() {
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
