"""CPU reference renderer: 3D -> 2D. Coordinates are engineering units, not pixels."""
from shdccp_core.geometry import cubic_address

def project_orthographic(point, axis='z', scale=1.0):
    x,y,z=point
    pairs={'x':(y,z),'y':(x,z),'z':(x,y)}
    if axis not in pairs: raise ValueError('axis x/y/z required')
    return tuple(float(t)*scale for t in pairs[axis])

def lod_group(points, cube_edge=4):
    groups={}
    for p in points:
        key=cubic_address(p,cube_edge)
        groups.setdefault(key, []).append(tuple(p))
    return [{'voxel':list(key),'count':len(value),'centroid':[sum(p[i] for p in value)/len(value) for i in range(3)]}
            for key,value in sorted(groups.items())]

def scene_points(positions):
    return [{'agent_id':agent, 'spatial':list(p), 'screen_xy':list(project_orthographic(p)), 'voxel':list(cubic_address(p))}
            for agent,p in sorted(positions.items())]
