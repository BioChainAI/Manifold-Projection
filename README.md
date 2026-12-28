# biochain-manifold-projection

Shader and projection kernels: CPU oracle 3D->2D and cubic voxel LOD, WGSL point shader and GLSL point shader. Backend integration and production viewer not yet implemented.

Integration: contracts are defined by the shared `biochain-shdccp-core` releases. This repository is designed to be split and versioned independently; currently all six roots share a developer umbrella workspace.

This package takes decoded coordinates, not tiles, so it holds no bit positions of its own. Where its input comes from a tile, the layout is `SHDCCP-EINSTEIN-2`, layout 1 of the [twelve default kernel layouts](https://github.com/BioChainAI/SHD-CCP/blob/main/SHD-CCP_Kernel_Ontology/00_Ontology_Core/default_layouts.md) (Form ID at bits 60–63, [SHD-CCP decision D1](https://github.com/BioChainAI/SHD-CCP/tree/main/decisions/D1-form-id-position)); decode it with `biochain-shdccp-core`.

Reference command from workspace root: `python ../../run_demo.py`
