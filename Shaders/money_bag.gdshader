shader_type canvas_item;

/* -------- Controls -------- */
uniform bool enabled = true;

/* Jump */
uniform float jump_height = 20.0;   // pixels
uniform float jump_speed  = 5.0;

/* Wiggle */
uniform float wiggle_x = 3.0;      // horizontal pixels
uniform float wiggle_speed = 5.0;

/* Rotation */
uniform float rotate_amount = 0.05; // radians (~3°)
uniform float rotate_speed  = 2.0;

/* Random offset per sprite */
uniform float seed = 0.0;

void vertex() {
    if (enabled){
		float t = TIME + seed;

    /* Jump */
    float jump = sin(t * jump_speed) * jump_height;

    /* Wiggle */
    float wiggle = sin(t * wiggle_speed) * wiggle_x;

    /* Apply translation */
    VERTEX.y += jump;
    VERTEX.x += wiggle;

    /* Rotate around center */
    float rot = sin(t * rotate_speed) * rotate_amount;
    mat2 r = mat2(
        vec2(cos(rot), sin(rot)),
        vec2(-sin(rot), cos(rot))
    );

    VERTEX = r * VERTEX;
	}
}
