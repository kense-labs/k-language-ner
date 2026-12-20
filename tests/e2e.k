import std;
import language_ner from "..";

fn main() {
    let r = language_ner::detect_entities("ping @alice from Beijing 2026", 8);
    assert(r.ok && r.count == 3 && r.kinds[0] == 1 && r.kinds[1] == 2 && r.kinds[2] == 3 && r.starts[0] == 5 && r.ends[0] == 11);

    let bad = language_ner::detect_entities("Beijing", 0);
    assert(!bad.ok && bad.rc == 1);
    assert(language_ner::ner_diagnostic(bad.rc) == "max_entities must be in 1..16");
    print("E2E OK");
}
