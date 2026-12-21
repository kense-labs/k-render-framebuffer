namespace render_framebuffer;

import std;
import .internal.render_framebuffer_core;

struct Framebuffer {
    width:       i64 = 0,
    height:      i64 = 0,
    samples:     i64 = 0,
    attachments: i64 = 0,
    total_bytes: i64 = 0,
}

struct AttachResult {
    ok:          bool = false,
    rc:          i64  = 0,
    attachments: i64  = 0,
    total_bytes: i64  = 0,
}

inline fn framebuffer_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_attachment_spec"; }
    if rc == 2 { return "max_attachments_exceeded"; }
    if rc == 3 { return "attachment_geometry_or_sample_mismatch"; }
    return "unknown_error";
}

inline fn attach_target(fb: Framebuffer&, w: i64, h: i64, samples: i64, bpp: i64) -> AttachResult {
    if w <= 0 || h <= 0 || samples <= 0 || bpp <= 0 {
        return AttachResult { ok: false, rc: 1, .. };
    }
    if fb.attachments >= 8 {
        return AttachResult { ok: false, rc: 2, .. };
    }
    if fb.attachments == 0 {
        fb.width = w;
        fb.height = h;
        fb.samples = samples;
    } else {
        if w != fb.width || h != fb.height || samples != fb.samples {
            return AttachResult { ok: false, rc: 3, .. };
        }
    }
    fb.attachments += 1;
    fb.total_bytes += render_framebuffer_core::fb_pixel_bytes(w, h, samples, bpp);
    return AttachResult { ok: true, rc: 0, attachments: fb.attachments, total_bytes: fb.total_bytes };
}
