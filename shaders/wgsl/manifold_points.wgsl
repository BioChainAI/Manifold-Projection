// Prototype shader: CPU prepares 3D world coordinates, the GPU projects for display.
// Positions use normalized float units. Scientific quadrance remains in the exact CPU core.
struct VertexIn { @location(0) xyz: vec3<f32> }
struct VertexOut { @builtin(position) clip: vec4<f32>, @location(0) intensity: f32 }
struct Uniforms { view_projection: mat4x4<f32> }
@group(0) @binding(0) var<uniform> camera: Uniforms;
@vertex fn vs_main(inp: VertexIn) -> VertexOut {
  var out: VertexOut;
  out.clip = camera.view_projection * vec4<f32>(inp.xyz, 1.0);
  out.intensity = clamp(abs(inp.xyz.z) * 0.1 + 0.5, 0.0, 1.0);
  return out;
}
@fragment fn fs_main(inp: VertexOut) -> @location(0) vec4<f32> {
  return vec4<f32>(0.1, inp.intensity, 1.0, 1.0);
}
