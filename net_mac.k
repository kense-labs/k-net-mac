namespace net_mac;
import std;
import .internal.net_mac_core;

struct MacResult {
    ok:          bool = false,
    rc:          i64  = 0,
    multicast:   bool = false,
    local_admin: bool = false,
    broadcast:   bool = false,
    oui:         i64  = 0,
}

inline fn mac_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_mac_format"; }
    return "unknown_mac_error";
}

inline fn parse_mac(text: const u8[:], canonical: u8[>..]&) -> MacResult {
    var oct: i64[6] = [0; 6];
    if !net_mac_core::parse_octets(text, oct) {
        return MacResult { ok: false, rc: 1, .. };
    }
    let is_mcast = (oct[0] & 1) == 1;
    let is_local = (oct[0] & 2) == 2;
    var is_bcast = true;
    for i in 6 {
        if oct[i] != 255 { is_bcast = false; }
    }
    let oui = (oct[0] << 16) | (oct[1] << 8) | oct[2];
    net_mac_core::format_canonical(oct, canonical);
    return MacResult {
        ok:          true,
        rc:          0,
        multicast:   is_mcast,
        local_admin: is_local,
        broadcast:   is_bcast,
        oui:         oui,
    };
}
