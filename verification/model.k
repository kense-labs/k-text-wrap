import std;
import text_wrap from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let parts = ["a", "汉", "é", "😀"]; var k = 0;
    for i in 4 { for j in 4 { for width in 6 { for failure in 3 {
        let suffix = ["", "\xf0\x90", "\x00"]; let left = parts[i]; let right = parts[j]; let src = str(left, right, suffix[failure]);
        var out = str("!"); var ids: i64[>..] = []; let rc = text_wrap::wrap_lines(src, width, false, out, ids);
        let want = width > 0 && failure == 0; let size = left.len + right.len;
        var ok = out[..] == "!" && ids.len == 0 && rc == (if width == 0 { -2 } else { size });
        if want {
            let cut = width < 2 + i % 2 + j % 2; let expected = str("!", left, if cut { "\n" } else { "" }, right);
            ok = out[..] == expected[..] && ids.len + 1 == expected.len;
            for p in ids.len { if ids[p] != (if cut && p > left.len { p - 1 } else { p }) { ok = false; } }
        }
        law(k, want, rc == -1, ok); k += 1;
    } } } }
}
