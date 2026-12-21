namespace language_ner;

import std;
import .internal.language_ner_core;

struct NerSpans {
    ok:     bool    = false,
    rc:     i64     = 0,
    count:  i64     = 0,
    starts: i64[16] = [0; 16],
    ends:   i64[16] = [0; 16],
    kinds:  i64[16] = [0; 16],
}

inline fn ner_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "max_entities must be in 1..16";
}

inline fn detect_entities(text: const u8[:], max_entities: i64) -> NerSpans {
    if max_entities < 1 || max_entities > 16 {
        return NerSpans { ok: false, rc: 1, .. };
    }
    var out = NerSpans { ok: true, rc: 0, .. };
    var i: i64 = 0;
    while i < text.len && out.count < max_entities {
        while i < text.len && text[i] == 32 { i += 1; }
        let s = i;
        while i < text.len && text[i] != 32 { i += 1; }
        if i > s {
            let k = language_ner_core::entity_kind(text, s, i);
            if k > 0 {
                let idx = out.count & 15;
                out.starts[idx] = s;
                out.ends[idx] = i;
                out.kinds[idx] = k;
                out.count += 1;
            }
        }
    }
    return out;
}
