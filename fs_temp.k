namespace fs_temp;

import std;
import os;

fn temp_diagnostic(root: const u8[:], prefix: const u8[:]) -> const u8[:] {
    if contains(root, 0) || stat_kind(root, false) != 2 { return "invalid root"; }
    if prefix.len == 0 || prefix.len > 32 { return "invalid length"; }
    for c in prefix { if !((c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '-') { return "invalid prefix"; } }
    return "";
}
fn create_temp(root: const u8[:], prefix: const u8[:], out: u8[>..]&) -> bool {
    if temp_diagnostic(root, prefix).len != 0 || out.len != 0 { return false; }
    for i in 16 {
        let p = str(root, "/", prefix, "-", random_seed(), "-", random_seed());
        if stat_kind(p, false) == 0 && write_file_atomic(p, "") { out.append(p); return true; }
    }
    return false;
}
fn cleanup(path: const u8[:]) -> bool { return !contains(path, 0) && stat_kind(path, false) == 1 && delete_file(path); }
