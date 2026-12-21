namespace source_sourcemap_core;

import std;

inline fn is_sorted(arr: const i64[:]) -> bool {
    for i in 1..arr.len {
        if arr[i] < arr[i - 1] { return false; }
    }
    return true;
}
