namespace text_wrap;
import std;
import .internal.text_width;
fn wrap_diagnostic(rc: i64) -> const u8[:] { if rc == -1 { return "ok"; } if rc == -2 { return "invalid width"; } return "invalid UTF-8 or unsupported control"; }
fn emit(src: const u8[:], start: i64, end: i64, out: u8[>..]&, map: i64[>..]&) {
    out.append(src[start..end]); for j in end - start { map.push(start + j); }
}
// Hard breaks preserve CR, LF and CRLF. A scalar wider than the limit occupies its own line.
fn wrap_lines(src: const u8[:], limit: i64, words: bool, out: u8[>..]&, origins: i64[>..]&) -> i64 {
    if limit < 1 { return -2; }
    var bad = text_width::invalid_offset(src); let stop = if bad < 0 { src.len } else { bad };
    var bytes = str(""); var map: i64[>..] = []; var start = 0; var pos = 0; var col = 0; var space = 0; var prior = 0;
    each_utf8(src[0..stop]) { cp =>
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
