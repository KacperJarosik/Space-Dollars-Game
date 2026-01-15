shader_type canvas_item;

uniform bool enabled = true;
uniform float jump_height = 10.0;
uniform float jump_speed = 3.0;

uniform float gradient_speed = 0.2;

uniform vec4 yellow : source_color = vec4(1.0, 0.87, 0.35, 1.0); // #FFDE59
uniform vec4 orange : source_color = vec4(1.0, 0.57, 0.30, 1.0); // #FF914D

void vertex() {
	if (enabled){
		VERTEX.y += sin(TIME * jump_speed) * jump_height;
	}
}

void fragment() {
	if (enabled){
		vec4 tex = texture(TEXTURE, UV);
		float t = fract(UV.x + TIME * gradient_speed);
		float segment = t * 2.0;
		vec4 gradient_color;
		if (segment < 1.0) {
			gradient_color = mix(yellow, orange, segment);
		} else {
			gradient_color = mix(orange, yellow, segment - 1.0);
		}
		COLOR = vec4(gradient_color.rgb, tex.a * COLOR.a);
	}
}
