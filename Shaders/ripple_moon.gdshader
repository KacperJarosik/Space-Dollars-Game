shader_type canvas_item;

uniform float wave_count : hint_range(1.0, 20.0) = 12.0;
uniform float speed : hint_range(0.0, 10.0) = 4.0;
uniform float height : hint_range(0.0, 0.05) = 0.005;

uniform vec2 ripple_center = vec2(0.5, 0.5);
uniform float ripple_time = -1.0;
uniform float duration = 0.2;

void fragment() {
	vec2 uv = UV;
	if (ripple_time >= 0.0) {
		float t = TIME - ripple_time;
		if (t < duration) {
			vec2 dir = uv - ripple_center;
			float dist = length(dir);
			float wave = cos(dist * wave_count - t * speed);
			float attenuation = 1.0 - (t / duration);
			uv += normalize(dir) * wave * height * attenuation;
		}
	}
	COLOR = texture(TEXTURE, uv);
}
