shader_type canvas_item;

uniform bool enabled = true;

uniform vec4 top_color : source_color = vec4(1.0, 0.87, 0.35, 1.0);    // yellow
uniform vec4 bottom_color : source_color = vec4(1.0, 0.57, 0.30, 1.0); // orange
uniform float gradient_height = 0.8; // fraction of sprite height for gradient


void fragment() {
	if(enabled){
		vec4 tex = texture(TEXTURE, UV);
		float g = clamp((1.0 - UV.y) / gradient_height, 0.0, 1.0);
		vec3 blended = tex.rgb * mix(bottom_color.rgb, top_color.rgb, g);
		COLOR = vec4(blended, tex.a);
	}
}
