#version 450
layout(location=0) in vec3 in_xyz;
layout(set=0,binding=0) uniform Camera { mat4 vp; } camera;
void main() { gl_Position = camera.vp * vec4(in_xyz,1.0); gl_PointSize=3.0; }
