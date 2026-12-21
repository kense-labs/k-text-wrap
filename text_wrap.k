namespace text_wrap;
import std;
import .internal.text_width;
inline fn wrap_diagnostic(rc: i64) -> const u8[:] { if rc == -1 { return "ok"; } if rc == -2 { return "invalid width"; } return "invalid UTF-8 or unsupported control"; }
inline fn emit(src: const u8[:], start: i64, end: i64, out: u8[>..]&, map: i64[>..]&) {
    if start >= 0 && start <= end && end <= src.len {
        let n = end - start;
        out.append(src[start..end]);
        let base = map.len;
        map.resize(base + n, 0);
        if base >= 0 && base <= map.len {
            let m = map[base..];
            for j in m.len { m[j] = start + j; }
        }
    }
}
// Hard breaks preserve CR, LF and CRLF. A scalar wider than the limit occupies its own line.
inline fn wrap_lines(src: const u8[:], limit: i64, words: bool, out: u8[>..]&, origins: i64[>..]&) -> i64 {
    if limit < 1 { return -2; }
    if src.len >= 16 && text_width::is_ascii_all(src) {
        let ob = out.len; let mb = origins.len;
        var start = 0; var col = 0; var space = 0; var prior = 0;
        for pos in src.len {
            let c = src[pos];
            if c == 10 || c == 13 {
                emit(src, start, pos + 1, out, origins); start = pos + 1; col = 0; space = start;
            } else if c < 32 || c == 127 {
                out.resize(ob, 0); origins.resize(mb, 0); return pos;
            } else {
                if col > 0 && col + 1 > limit {
                    if words && space > start && space < pos && col - prior + 1 <= limit {
                        emit(src, start, space, out, origins); start = space; col -= prior;
                    } else { emit(src, start, pos, out, origins); start = pos; col = 0; }
                    out.push(10); origins.push(start); space = start;
                }
                col += 1; if c == 32 { space = pos + 1; prior = col; }
            }
        }
        emit(src, start, src.len, out, origins); return -1;
    }
    let bad = text_width::invalid_offset(src); let stop = if bad < 0 { src.len } else { bad };
    var bytes = str(""); var map: i64[>..] = []; var start = 0; var pos = 0; var col = 0; var space = 0; var prior = 0;
    let slice = if stop >= 0 && stop <= src.len { src[0..stop] } else { src[0..0] };
    each_utf8(slice) { cp =>
        let len = if cp < 128 { 1 } else { if cp < 2048 { 2 } else { if cp < 65536 { 3 } else { 4 } } };
        if cp == 10 || cp == 13 {
            emit(src, start, pos + len, bytes, map); start = pos + len; col = 0; space = start;
        } else {
            let w = text_width::cell_width(cp); if w < 0 { return pos; }
            if w > 0 && col > 0 && col + w > limit {
                if words && space > start && space < pos && col - prior + w <= limit {
                    emit(src, start, space, bytes, map); start = space; col -= prior;
                } else { emit(src, start, pos, bytes, map); start = pos; col = 0; }
                bytes.push(10); map.push(start); space = start;
            }
            col += w; if cp == 32 || (w == 0 && space == pos && space > start) { space = pos + len; prior = col; }
        }
        pos += len;
    }
    if bad >= 0 { return bad; }
    emit(src, start, pos, bytes, map); out.append(bytes); origins.append(map); return -1;
}
