import std;
import audio_tags from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let majs: i64[2] = [1, 3];
    for mi in 0..2 {
        for bs in 0..2 {
            for tr in 0..2 {
                let maj = majs[mi];
                let buf = audio_tags::build_id3_fixture(maj, 16, bs == 1, tr == 1);
                let res = audio_tags::read_tags(buf[..]);
                let exp = (maj == 3) && (bs == 0) && (tr == 0);
                let post = if exp {
                    res.rc == 0 && res.tag_bytes == 16 && res.major_version == 3
                } else {
                    res.rc > 0 && res.tag_bytes == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
