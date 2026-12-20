import std;
import render_framebuffer from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ws: i64[2] = [64, 32];
    let ss: i64[2] = [4, 1];
    for wi in 0..2 {
        for si in 0..2 {
            for full in 0..2 {
                var fb = render_framebuffer::Framebuffer { width: 64, height: 64, samples: 4, attachments: if full == 1 { 8 } else { 1 }, total_bytes: 65536 };
                let res = render_framebuffer::attach_target(fb, ws[wi], 64, ss[si], 4);
                let exp = (full == 0) && (ws[wi] == 64) && (ss[si] == 4);
                let post = if exp {
                    res.rc == 0 && res.attachments == 2 && res.total_bytes == 131072
                } else {
                    res.rc > 0 && fb.attachments == (if full == 1 { 8 } else { 1 })
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
