namespace image_webp_core;

import std;

inline fn u32_le(b: const u8[:], off: i64) -> i64 {
    let i0 = off; let i1 = off + 1; let i2 = off + 2; let i3 = off + 3; let b0: i64 = if i0 >= 0 && i0 < b.len { b[i0] } else { 0 }; let b1: i64 = if i1 >= 0 && i1 < b.len { b[i1] } else { 0 }; let b2: i64 = if i2 >= 0 && i2 < b.len { b[i2] } else { 0 }; let b3: i64 = if i3 >= 0 && i3 < b.len { b[i3] } else { 0 }; return b0 | (b1 << 8) | (b2 << 16) | (b3 << 24);
}

inline fn u24_le(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) | ((b[off + 1] as i64) << 8) | ((b[off + 2] as i64) << 16);
}

inline fn push_u32_le(out: u8[>..]&, v: i64) {
    out.push((v & 255) as u8);
    out.push(((v >> 8) & 255) as u8);
    out.push(((v >> 16) & 255) as u8);
    out.push(((v >> 24) & 255) as u8);
}

inline fn push_u24_le(out: u8[>..]&, v: i64) {
    out.push((v & 255) as u8);
    out.push(((v >> 8) & 255) as u8);
    out.push(((v >> 16) & 255) as u8);
}

inline fn eq4(b: const u8[:], off: i64, c0: u8, c1: u8, c2: u8, c3: u8) -> bool {
    return b[off] == c0 && b[off + 1] == c1 && b[off + 2] == c2 && b[off + 3] == c3;
}

inline fn make_vp8x(width: i64, height: i64, alpha: bool, anim: bool, inflate_riff: bool) -> u8[>..] {
    var out: u8[>..] = [];
    out.append("RIFF");
    let riff_sz: i64 = if inflate_riff { 40 } else { 22 };
    push_u32_le(out, riff_sz);
    out.append("WEBP");
    out.append("VP8X");
    push_u32_le(out, 10);
    let flags: i64 = (if alpha { 16 } else { 0 }) + (if anim { 2 } else { 0 });
    out.push(flags as u8);
    out.push(0);
    out.push(0);
    out.push(0);
    push_u24_le(out, if width > 0 { width - 1 } else { 0 });
    push_u24_le(out, if height > 0 { height - 1 } else { 0 });
    return out;
}
