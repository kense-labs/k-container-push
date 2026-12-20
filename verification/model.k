import std;
import container_push from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sz: i64[3] = [10, 20, 40];
    for ri in 0..2 {
        for lc in 0..4 {
            for mask in 0..4 {
                let rref = if ri == 0 { "badref" } else { "repo:v1" };
                let exp = ri == 1 && lc > 0;
                var want_up: i64 = 0;
                var want_b:  i64 = 0;
                if exp {
                    for i in 0..lc {
                        if ((mask >> i) & 1) == 0 {
                            want_up += 1;
                            want_b += sz[i];
                        }
                    }
                }
                let r = container_push::plan_push(rref, lc, sz[..], mask);
                let post = if exp {
                    r.rc == 0 && r.layers_to_upload == want_up && r.layers_skipped == lc - want_up && r.upload_bytes == want_b && r.manifest_last
                } else {
                    r.rc > 0 && !r.manifest_last
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
