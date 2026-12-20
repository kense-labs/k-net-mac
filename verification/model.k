import std;
import net_mac from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let inputs = [
        "00:1a:2b:3c:4d:5e",
        "01:00:5e:00:00:fb",
        "02-42-ac-11-00-02",
        "03-42-ac-11-00-02",
        "ffff.ffff.ffff",
        "aabb.ccdd.eeff",
        "00:11-22:33:44:55",
        "00:11:22:33:44",
        "zz:11:22:33:44:55",
        "aabb.ccdd.eefg",
        "",
        "00:11:22:33:44:55:66",
    ];
    let exp_ok = [true, true, true, true, true, true, false, false, false, false, false, false];
    let exp_mc = [false, true, false, true, true, false, false, false, false, false, false, false];
    let exp_la = [false, false, true, true, true, true, false, false, false, false, false, false];
    for i in 12 {
        var out = str("x");
        let r = net_mac::parse_mac(inputs[i], out);
        let exp = exp_ok[i];
        let post = if exp {
            r.rc == 0 && out.len == 17 && r.multicast == exp_mc[i] && r.local_admin == exp_la[i]
        } else {
            r.rc == 1 && out[..] == "x"
        };
        law(i, exp, r.ok, post);
    }
}
