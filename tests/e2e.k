import std;
import fs_temp from "..";
import os;

fn main() {
    let path = str("fixture-", random_seed());

    assert(make_dir(path)); var a: u8[>..] = []; var b: u8[>..] = [];
    assert(!fs_temp::create_temp(path, "../x", a) && a.len == 0);
    assert(fs_temp::create_temp(path, "tmp", a) && fs_temp::create_temp(path, "tmp", b) && a[..] != b[..]);
    assert(fs_temp::cleanup(a) && !fs_temp::cleanup(a) && fs_temp::cleanup(b) && delete_dir(path));
    print("E2E OK");
}
