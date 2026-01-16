shader_type canvas_item;

uniform bool enabled = true;

uniform float jump_height = 20.0;
uniform float jump_speed  = 5.0;

uniform float wiggle_x = 3.0;
uniform float wiggle_speed = 5.0;

uniform float rotate_amount = 0.05;
uniform float rotate_speed  = 2.0;

uniform float seed = 0.0;

void vertex() {
    if (enabled){
		float t = TIME + seed;
    float jump = sin(t * jump_speed) * jump_height;
    float wiggle = sin(t * wiggle_speed) * wiggle_x;
    VERTEX.y += jump;
    VERTEX.x += wiggle;
    float rot = sin(t * rotate_speed) * rotate_amount;
    mat2 r = mat2(
        vec2(cos(rot), sin(rot)),
        vec2(-sin(rot), cos(rot))
    );
    VERTEX = r * VERTEX;
	}
}
