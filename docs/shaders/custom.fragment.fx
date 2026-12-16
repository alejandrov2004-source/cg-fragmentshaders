#version 300 es

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time;
uniform float aspect;
// Output
out vec4 FragColor;

const float LifeTime = 2.0;
const int layers = 50;
float rnd(float cycle,float layer, float t){
    return fract(sin(cycle*15.3256+layer*98.253+t*40.209)*42452.7654);
}
vec4 sprites(float layer, float t, vec2 uv) {
    float stagger = layer * LifeTime / float(layers);
    float timeoffset= t+stagger;
    float cycle=floor(timeoffset/LifeTime);
    float progress=mod(timeoffset,LifeTime)/LifeTime;
   
   float kind=floor(rnd(cycle,layer,0.0)*3.0);
   float r1=rnd(cycle,layer,1.0);
   float r2=rnd(cycle,layer,2.0);
   float r3=rnd(cycle,layer,3.0);
   float r4=rnd(cycle,layer,4.0);
   float r5=rnd(cycle,layer,5.0);

   float halfwidth;
   float halfheight;
   float verticaloffset;
   if(kind<0.5){
       halfwidth=mix(0.01,0.04,r1);
       halfheight=0.5;
       verticaloffset=0.5;
    }else if(kind<1.5){
        float scale=mix(0.03,0.2,r1);
        halfwidth=scale*0.5;
        halfheight=scale/aspect;
        verticaloffset=mix(halfheight,1.0-halfheight,r3);
    }else{
        halfwidth=mix(0.05,0.5,r1);
        halfheight=mix(0.05,0.2,r2)*0.5;
        verticaloffset=mix(halfheight,1.0-halfheight,r4);
    }
   float horizontaloffset = mix(1.0 + halfwidth, -halfwidth, progress);
    vec2 local = (uv - vec2(horizontaloffset, verticaloffset)) / vec2(halfwidth, halfheight); 
    if (abs(local.x) > 1.0 || abs(local.y) > 1.0) {
        return vec4(0.0);
    }
    vec2 window= vec2(halfwidth,halfheight);
    vec2 crop= vec2(r5,r3)*(1.0-window);
    vec2 spriteUV= crop+(local*0.5+0.5)*window;
    vec3 color=texture(image,spriteUV).rgb;

    float alpha=1.0-pow(progress,2.0);
    return vec4(color,alpha);
}




void main() {
    vec4 base=texture(image, model_uv);
    vec3 color=base.rgb;
    for (int i=0;i<layers;i++){
       vec4 sprites= sprites(float(i),time,model_uv);
       color= mix(color,sprites.rgb,sprites.a);
    }
    FragColor = vec4(color, base.a);
// FragColor = vec4(time / 100.0, 0.0, 0.0, 1.0);
 }
