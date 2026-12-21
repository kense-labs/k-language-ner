namespace language_ner_core;

import std;

inline fn entity_kind(s: const u8[:], start: i64, end: i64) -> i64 {
    if s[start] == 64 && end - start >= 2 { return 1; } // @HANDLE
    if s[start] >= 65 && s[start] <= 90 && end - start >= 2 { return 2; } // PROPER
    var all_dig = true;
    for i in start..end {
        if s[i] < 48 || s[i] > 57 { all_dig = false; break; }
    }
    if all_dig { return 3; } // NUM
    return 0;
}
