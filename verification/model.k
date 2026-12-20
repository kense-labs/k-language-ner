import std;
import language_ner from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mes = [0, 1, 4, 16, 17];
    for mi in 0..5 {
        let me = mes[mi];
        for ti in 0..2 {
            let txt = if ti == 0 { "plain words" } else { "Alice @bob 99" };
            let res = language_ner::detect_entities(txt, me);
            let expected = me >= 1 && me <= 16;
            let exp_c: i64 = if ti == 0 { 0 } else if me == 1 { 1 } else { 3 };
            let post = if expected {
                res.rc == 0 && res.count == exp_c && (res.count == 0 || (res.starts[0] >= 0 && res.ends[0] <= txt.len))
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
