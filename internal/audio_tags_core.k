namespace audio_tags_core;

import std;

inline fn is_syncsafe(b: const u8[:], off: i64) -> bool {
    return b[off] < 128 && b[off + 1] < 128 && b[off + 2] < 128 && b[off + 3] < 128;
}

inline fn decode_syncsafe(b: const u8[:], off: i64) -> i64 {
    return ((b[off] as i64) << 21) + ((b[off + 1] as i64) << 14) + ((b[off + 2] as i64) << 7) + (b[off + 3] as i64);
}

inline fn build_id3(major: i64, payload_len: i64, bad_syncsafe: bool, trunc: bool) -> u8[>..] {
    var out: u8[>..] = [];
    out.append("ID3");
    out.push(major as u8);
    out.push(0);
    out.push(0);
    out.push(if bad_syncsafe { 128 } else { 0 });
    out.push(0);
    out.push(((payload_len / 128) % 128) as u8);
    out.push((payload_len % 128) as u8);
    let actual = if trunc && payload_len >= 4 { payload_len - 4 } else { payload_len };
    for _ in 0..actual { out.push(65); }
    return out;
}
