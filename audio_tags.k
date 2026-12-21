namespace audio_tags;

import std;
import .internal.audio_tags_core;

struct Id3Summary {
    ok:            bool = false,
    rc:            i64  = 0,
    major_version: i64  = 0,
    tag_bytes:     i64  = 0,
}

inline fn tags_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_id3_header"; }
    if rc == 2 { return "invalid_syncsafe_integer"; }
    if rc == 3 { return "truncated_id3_payload"; }
    return "unknown_error";
}

inline fn build_id3_fixture(major: i64, payload_len: i64, bad_syncsafe: bool, trunc: bool) -> u8[>..] {
    return audio_tags_core::build_id3(major, payload_len, bad_syncsafe, trunc);
}

inline fn read_tags(data: const u8[:]) -> Id3Summary {
    if data.len < 10 || data[0] != 73 || data[1] != 68 || data[2] != 51 {
        return Id3Summary { ok: false, rc: 1, .. };
    }
    let maj = data[3] as i64;
    if maj < 2 || maj > 4 {
        return Id3Summary { ok: false, rc: 1, .. };
    }
    if !audio_tags_core::is_syncsafe(data, 6) {
        return Id3Summary { ok: false, rc: 2, .. };
    }
    let sz = audio_tags_core::decode_syncsafe(data, 6);
    if 10 + sz > data.len {
        return Id3Summary { ok: false, rc: 3, .. };
    }
    return Id3Summary { ok: true, rc: 0, major_version: maj, tag_bytes: sz };
}
