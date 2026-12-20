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
    assert(audio_tags::tags_diagnostic(0) == "ok");
    assert(audio_tags::tags_diagnostic(1) == "invalid_id3_header");
    assert(audio_tags::tags_diagnostic(2) == "invalid_syncsafe_integer");
    assert(audio_tags::tags_diagnostic(3) == "truncated_id3_payload");
    assert(audio_tags::tags_diagnostic(99) == "unknown_error");
    let cov_r_1 = audio_tags::read_tags("");
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_v1 = audio_tags::build_id3_fixture(1, 16, false, false);
    let cov_e1 = audio_tags::read_tags(cov_v1[..]);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    let cov_tr = audio_tags::build_id3_fixture(3, 16, false, true);
    let cov_e3 = audio_tags::read_tags(cov_tr[..]);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
