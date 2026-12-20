import std;
import render_framebuffer from "..";

fn main() {
    var fb = render_framebuffer::Framebuffer { .. };
    let r1 = render_framebuffer::attach_target(fb, 64, 64, 4, 4);
    let r2 = render_framebuffer::attach_target(fb, 64, 64, 4, 4);
    assert(r1.ok && r2.ok && r2.attachments == 2);

    let e = render_framebuffer::attach_target(fb, 64, 64, 1, 4);
    assert(!e.ok && e.rc == 3);
    assert(render_framebuffer::framebuffer_diagnostic(e.rc) == "attachment_geometry_or_sample_mismatch");
    assert(render_framebuffer::framebuffer_diagnostic(0) == "ok");
    assert(render_framebuffer::framebuffer_diagnostic(1) == "invalid_attachment_spec");
    assert(render_framebuffer::framebuffer_diagnostic(2) == "max_attachments_exceeded");
    assert(render_framebuffer::framebuffer_diagnostic(3) == "attachment_geometry_or_sample_mismatch");
    assert(render_framebuffer::framebuffer_diagnostic(99) == "unknown_error");
    var cov_sp_1 = render_framebuffer::Framebuffer { .. };
    let cov_r_1 = render_framebuffer::attach_target(cov_sp_1, 0, 64, 4, 4);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = render_framebuffer::Framebuffer { attachments: 8, .. };
    let cov_r_2 = render_framebuffer::attach_target(cov_s_2, 64, 64, 4, 4);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
