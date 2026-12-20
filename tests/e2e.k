import std;
import net_mac from "..";

fn main() {
    // 01: colon, hyphen, and Cisco dot formats
    var out: u8[>..] = [];
    let r1 = net_mac::parse_mac("00:1A:2B:3c:4d:5E", out);
    assert(r1.ok && !r1.multicast && !r1.local_admin && !r1.broadcast && out[..] == "00:1a:2b:3c:4d:5e");
    let r2 = net_mac::parse_mac("01-00-5E-00-00-01", out);
    assert(r2.ok && r2.multicast && !r2.local_admin && out[..] == "01:00:5e:00:00:01");
    let r3 = net_mac::parse_mac("ffff.ffff.ffff", out);
    assert(r3.ok && r3.broadcast && r3.multicast && r3.local_admin && out[..] == "ff:ff:ff:ff:ff:ff");

    // 02: diagnostics for mixed separators and invalid hex
    var keep = str("prev");
    let e1 = net_mac::parse_mac("00:11-22:33:44:55", keep);
    assert(!e1.ok && e1.rc == 1 && net_mac::mac_diagnostic(e1.rc) == "invalid_mac_format" && keep[..] == "prev");
    let e2 = net_mac::parse_mac("gg:11:22:33:44:55", keep);
    assert(!e2.ok && e2.rc == 1);

    // 03: locally administered unicast replay
    let r4 = net_mac::parse_mac("02:42:ac:11:00:02", out);
    assert(r4.ok && !r4.multicast && r4.local_admin && out[..] == "02:42:ac:11:00:02");
    // diagnostic coverage
    assert(net_mac::mac_diagnostic(0) == "ok");
    assert(net_mac::mac_diagnostic(1) == "invalid_mac_format");
    assert(net_mac::mac_diagnostic(99) == "unknown_mac_error");
    assert(net_mac::mac_diagnostic(-1) == "unknown_mac_error");
    // edge coverage
    let e3 = net_mac::parse_mac("00:11", keep);
    assert(!e3.ok && e3.rc == 1);
    print("E2E OK");
}
