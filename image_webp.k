namespace image_webp;

import std;
import .internal.image_webp_core;

struct WebpInfo {
    ok:        bool = false,
    rc:        i64  = 0,
    width:     i64  = 0,
    height:    i64  = 0,
    has_alpha: bool = false,
    animated:  bool = false,
    channels:  i64  = 0,
}

inline fn webp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_riff_webp_header"; }
    if rc == 2 { return "riff_size_exceeds_input"; }
    if rc == 3 { return "unsupported_chunk_fourcc"; }
    if rc == 4 { return "invalid_canvas_dimensions"; }
    return "unknown_error";
}

inline fn make_vp8x_fixture(width: i64, height: i64, alpha: bool, anim: bool, inflate_riff: bool) -> u8[>..] {
    return image_webp_core::make_vp8x(width, height, alpha, anim, inflate_riff);
}

inline fn decode_webp(data: const u8[:]) -> WebpInfo {
    if data.len < 20 || !image_webp_core::eq4(data, 0, 82, 73, 70, 70) || !image_webp_core::eq4(data, 8, 87, 69, 66, 80) {
        return WebpInfo { ok: false, rc: 1, .. };
    }
    let riff_size = image_webp_core::u32_le(data, 4);
    if riff_size + 8 > data.len {
        return WebpInfo { ok: false, rc: 2, .. };
    }
    if image_webp_core::eq4(data, 12, 86, 80, 56, 88) {
        let chunk_sz = image_webp_core::u32_le(data, 16);
        if chunk_sz < 10 || data.len < 30 {
            return WebpInfo { ok: false, rc: 2, .. };
        }
        let flags = data[20] as i64;
        let w = image_webp_core::u24_le(data, 24) + 1;
        let h = image_webp_core::u24_le(data, 27) + 1;
        if w <= 0 || h <= 0 || w > 16383 || h > 16383 {
            return WebpInfo { ok: false, rc: 4, .. };
        }
        let alpha = ((flags >> 4) & 1) == 1;
        let anim = ((flags >> 1) & 1) == 1;
        return WebpInfo {
            ok:        true,
            rc:        0,
            width:     w,
            height:    h,
            has_alpha: alpha,
            animated:  anim,
            channels:  if alpha { 4 } else { 3 },
        };
    }
    return WebpInfo { ok: false, rc: 3, .. };
}
