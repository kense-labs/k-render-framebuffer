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
    print("E2E OK");
}
