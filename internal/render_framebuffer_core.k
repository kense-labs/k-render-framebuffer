namespace render_framebuffer_core;

import std;

inline fn fb_pixel_bytes(w: i64, h: i64, samples: i64, bpp: i64) -> i64 {
    return w * h * samples * bpp;
}
