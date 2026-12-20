import std;
import image_webp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ws: i64[2] = [64, 20000];
    for wi in 0..2 {
        for al in 0..2 {
            for an in 0..2 {
                for inf in 0..2 {
                    for bad_hdr in 0..2 {
                        let w = ws[wi];
                        let h: i64 = 32;
                        let alpha = al == 1;
                        let anim = an == 1;
                        let inflate = inf == 1;
                        var buf = image_webp::make_vp8x_fixture(w, h, alpha, anim, inflate);
                        if bad_hdr == 1 {
                            buf[0] = 88;
                        }
                        let res = image_webp::decode_webp(buf[..]);
                        let exp = (bad_hdr == 0) && !inflate && w <= 16383;
                        let exp_ch = if alpha { 4 } else { 3 };
                        let post = if exp {
                            res.rc == 0 && res.width == w && res.height == h && res.channels == exp_ch && res.animated == anim
                        } else {
                            res.rc > 0 && res.channels == 0
                        };
                        law(idx, exp, res.ok, post);
                        idx += 1;
                    }
                }
            }
        }
    }
}
