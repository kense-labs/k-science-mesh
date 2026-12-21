namespace science_mesh;

import std;
import .internal.science_mesh_core;

struct MeshSummary {
    ok:         bool = false,
    rc:         i64  = 0,
    vertices:   i64  = 0,
    edges:      i64  = 0,
    triangles:  i64  = 0,
    euler_chi:  i64  = 0,
    total_area: f64  = 0.0,
}

inline fn mesh_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid mesh subdivisions or domain size";
}

inline fn make_mesh(nx: i64, ny: i64, lx: f64, ly: f64) -> MeshSummary {
    if nx < 1 || ny < 1 || nx > 64 || ny > 64 || lx <= 0.0 || ly <= 0.0 {
        return MeshSummary { ok: false, rc: 1, .. };
    }
    let v = (nx + 1) * (ny + 1);
    let f = 2 * nx * ny;
    let e = nx * (ny + 1) + ny * (nx + 1) + nx * ny;
    let dx = lx / (nx * 1.0);
    let dy = ly / (ny * 1.0);
    let area = (f * 1.0) * science_mesh_core::triangle_area(dx, dy);
    return MeshSummary {
        ok:         true,
        rc:         0,
        vertices:   v,
        edges:      e,
        triangles:  f,
        euler_chi:  v - e + f,
        total_area: area,
    };
}
