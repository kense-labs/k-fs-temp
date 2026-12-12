import std;
import fs_temp from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let path = str("fixture-", random_seed());

    assert(make_dir(path));
    for i in 35 { var p: u8[>..] = [];
        let ok = fs_temp::create_temp(path, "abcdefghijklmnopqrstuvwxyzabcdefghi"[..i], p);
        let valid = if ok { stat_size(p, false) == 0 && fs_temp::cleanup(p) && !file_exists(p) } else { p.len == 0 };
        law(i, i > 0 && i <= 32, ok, valid); }
    assert(delete_dir(path));
}
