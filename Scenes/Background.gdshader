shader_type canvas_item;
uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, repeat_enable, filter_nearest;
group_uniforms water;
uniform sampler2D waterNoise: repeat_enable , filter_nearest;
uniform sampler2D waterDistortionNoise: repeat_enable, filter_nearest;

uniform float aspect_ratio = .5;
void vertex() {
	VERTEX += vec2(cos(TIME)*100.0, sin(TIME)*100.0);
	
}

void fragment() {
	vec2 uv= vec2(UV.x + TIME, UV.y );
	COLOR = vec4(UV, 0.9,1.0);
	
	COLOR.b = 1.0;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
