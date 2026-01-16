shader_type canvas_item;

uniform float speed = 0.1;       
uniform vec2 screen_size = vec2(10.0, 10.0);

uniform float seed = 0.0;
uniform float alpha_factor = 0.15;   // 0 = fully transparent, 1 = fully opaque

void fragment() {
	vec2 uv = UV;

	float offset = (TIME * speed + seed * screen_size.y);
	uv.y = mod(uv.y * screen_size.y + offset, screen_size.y) / screen_size.y;

	vec4 tex = texture(TEXTURE, uv);
	tex.a *= alpha_factor;
	COLOR = tex;
}
