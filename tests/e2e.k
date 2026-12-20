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
    print("E2E OK");
}
