import std;
import audio_tags from "..";

fn main() {
    let raw = audio_tags::build_id3_fixture(3, 16, false, false);
    let r = audio_tags::read_tags(raw[..]);
    assert(r.ok && r.major_version == 3 && r.tag_bytes == 16);

    let bad = audio_tags::build_id3_fixture(3, 16, true, false);
    let e = audio_tags::read_tags(bad[..]);
    assert(!e.ok && e.rc == 2);
    assert(audio_tags::tags_diagnostic(e.rc) == "invalid_syncsafe_integer");
    print("E2E OK");
}
