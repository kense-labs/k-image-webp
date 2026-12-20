import std;
import image_webp from "..";

fn main() {
    let raw = image_webp::make_vp8x_fixture(320, 240, true, false, false);
    let r = image_webp::decode_webp(raw[..]);
    assert(r.ok && r.rc == 0 && r.width == 320 && r.height == 240 && r.has_alpha && r.channels == 4);

    let trunc = image_webp::make_vp8x_fixture(320, 240, false, false, true);
    let e = image_webp::decode_webp(trunc[..]);
    assert(!e.ok && e.rc == 2);
    assert(image_webp::webp_diagnostic(e.rc) == "riff_size_exceeds_input");

    let anim = image_webp::make_vp8x_fixture(16, 16, false, true, false);
    let r2 = image_webp::decode_webp(anim[..]);
    assert(r2.ok && r2.animated && r2.channels == 3);
    assert(image_webp::webp_diagnostic(0) == "ok");
    assert(image_webp::webp_diagnostic(1) == "invalid_riff_webp_header");
    assert(image_webp::webp_diagnostic(2) == "riff_size_exceeds_input");
    assert(image_webp::webp_diagnostic(3) == "unsupported_chunk_fourcc");
    assert(image_webp::webp_diagnostic(4) == "invalid_canvas_dimensions");
    assert(image_webp::webp_diagnostic(99) == "unknown_error");
    let cov_e1 = image_webp::decode_webp("");
    assert(!cov_e1.ok && cov_e1.rc == 1);
    var cov_cs = image_webp::make_vp8x_fixture(16, 16, false, false, false);
    cov_cs[16] = 4;
    let cov_e2 = image_webp::decode_webp(cov_cs[..]);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    let cov_big = image_webp::make_vp8x_fixture(20000, 16, false, false, false);
    let cov_e4 = image_webp::decode_webp(cov_big[..]);
    assert(!cov_e4.ok && cov_e4.rc == 4);
    var cov_cc = image_webp::make_vp8x_fixture(16, 16, false, false, false);
    cov_cc[15] = 76;
    let cov_e3 = image_webp::decode_webp(cov_cc[..]);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
