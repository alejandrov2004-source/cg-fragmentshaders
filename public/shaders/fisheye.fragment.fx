#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    vec2 uv = model_uv * 2.0 - 1.0;
    float theta=atan(uv.y, uv.x);
    float radius=pow(length(uv),1.50);
   vec2 fish_eye=vec2(cos(theta)*radius,sin(theta)*radius);
   vec2 new_uv=0.5*(fish_eye+1.0);
   FragColor=texture(image,new_uv);
}
