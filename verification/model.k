import std;
import math;
import science_mesh from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let nxs = [0, 1, 4, 64];
    let nys = [0, 1, 3];
    for xi in 0..4 {
        let nx = nxs[xi];
        for yi in 0..3 {
            let ny = nys[yi];
            let res = science_mesh::make_mesh(nx, ny, 3.0, 4.0);
            let exp = nx >= 1 && nx <= 64 && ny >= 1 && ny <= 64;
            let post = if exp {
                res.rc == 0 && res.euler_chi == 1 && res.triangles == 2 * nx * ny && abs(res.total_area - 12.0) < 1.0e-10
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
