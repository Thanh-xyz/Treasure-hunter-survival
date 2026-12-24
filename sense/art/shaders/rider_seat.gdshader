shader_type canvas_item;
// Hides the rider's legs while mounted so the character sits in the saddle instead of standing
// on the mount's back. cut_y is in the sprite's local pixels (frame space, offset included);
// pixels below it are discarded. A large value (default) shows the whole sprite.

uniform float cut_y = 1000.0;
varying float local_y;

void vertex() {
	local_y = VERTEX.y;
}

void fragment() {
	if (local_y > cut_y) {
		discard;
	}
}
