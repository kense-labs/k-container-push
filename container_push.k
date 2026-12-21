namespace container_push;

import std;
import .internal.container_push_core;

struct PushPlan {
    ok:               bool = false,
    rc:               i64  = 0,
    layers_to_upload: i64  = 0,
    layers_skipped:   i64  = 0,
    upload_bytes:     i64  = 0,
    manifest_last:    bool = false,
}

inline fn push_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_image_reference"; }
    if rc == 2 { return "invalid_layer_spec"; }
    return "unknown_error";
}

inline fn plan_push(repo_ref: const u8[:], layer_count: i64, layer_sizes: const i64[:], remote_mask: i64) -> PushPlan {
    if repo_ref.len == 0 || !container_push_core::has_colon(repo_ref) {
        return PushPlan { ok: false, rc: 1, .. };
    }
    if layer_count <= 0 || layer_count > 8 || remote_mask < 0 {
        return PushPlan { ok: false, rc: 2, .. };
    }
    var up:    i64 = 0;
    var skip:  i64 = 0;
    var bytes: i64 = 0;
    for i in 0..layer_count {
        if layer_sizes[i] <= 0 {
            return PushPlan { ok: false, rc: 2, .. };
        }
        if !container_push_core::is_present(remote_mask, i) {
            up += 1;
            bytes += layer_sizes[i];
        } else {
            skip += 1;
        }
    }
    return PushPlan { ok: true, rc: 0, layers_to_upload: up, layers_skipped: skip, upload_bytes: bytes, manifest_last: true };
}
