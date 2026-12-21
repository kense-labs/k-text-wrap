import std;
import text_wrap from "..";
fn main() {
    let s = "AB cd汉éf\r\n\n"; var out = str(""); var map: i64[>..] = [];
    assert(text_wrap::wrap_lines(s, 4, true, out, map) == -1 && out[..] == "AB \ncd汉\néf\r\n\n" && map[3] == 3 && map[4] == 3);
    let n = map.len;
    assert(text_wrap::wrap_lines("中\xe4\xb8", 2, false, out, map) == 3 && map.len == n);
    assert(text_wrap::wrap_lines("a\t\xff", 2, true, out, map) == 1 && out.len == n);
    assert(text_wrap::wrap_diagnostic(text_wrap::wrap_lines("", 0, true, out, map)) == "invalid width");
    assert(text_wrap::wrap_lines("", 1, false, out, map) == -1 && map.len == n);
    var b = str(""); var ids: i64[>..] = []; assert(text_wrap::wrap_lines(s, 4, true, b, ids) == -1 && b[..] == out[..]);
    var c = str(""); assert(text_wrap::wrap_lines("汉éa", 1, false, c, ids) == -1 && c[..] == "汉\né\na");
    var w4 = str(""); var m4: i64[>..] = []; assert(text_wrap::wrap_lines("😀a", 4, false, w4, m4) == -1 && w4[..] == "😀a");
    var wa = str(""); var ma: i64[>..] = [];
    assert(text_wrap::wrap_lines("hello world foo bar\nabcdefghij", 8, true, wa, ma) == -1 && wa[..] == "hello \nworld \nfoo bar\nabcdefgh\nij");
    assert(text_wrap::wrap_lines("0123456789abcdef\t!", 8, true, wa, ma) == 16);
    var wn = str(""); var mn: i64[>..] = []; assert(text_wrap::wrap_lines("é", 4, false, wn, mn) == -1 && wn[..] == "é");
    print("E2E OK");
}
