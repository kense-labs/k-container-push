import std;
import container_push from "..";

fn main() {
    let sz: i64[3] = [100, 200, 300];
    let p = container_push::plan_push("ghcr.io/kense/app:v1", 3, sz[..], 1); // layer 0 present
    assert(p.ok && p.layers_to_upload == 2 && p.layers_skipped == 1 && p.upload_bytes == 500 && p.manifest_last);

    let bad = container_push::plan_push("notag", 3, sz[..], 0);
    assert(!bad.ok && bad.rc == 1);
    assert(container_push::push_diagnostic(bad.rc) == "invalid_image_reference");
    print("E2E OK");
}
