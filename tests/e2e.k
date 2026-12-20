import std;
import math;
import science_mesh from "..";

fn main() {
    let m = science_mesh::make_mesh(3, 2, 6.0, 4.0);
    assert(m.ok && m.vertices == 12 && m.triangles == 12 && m.euler_chi == 1 && abs(m.total_area - 24.0) < 1.0e-12);

    let bad = science_mesh::make_mesh(0, 2, 6.0, 4.0);
    assert(!bad.ok && bad.rc == 1);
    assert(science_mesh::mesh_diagnostic(bad.rc) == "invalid mesh subdivisions or domain size");

    let m2 = science_mesh::make_mesh(64, 1, 2.0, 3.0);
    assert(m2.ok && m2.euler_chi == 1 && abs(m2.total_area - 6.0) < 1.0e-11);
    print("E2E OK");
}
