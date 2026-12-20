namespace net_mac_core;
import std;

fn hex_val(b: u8) -> i64 {
    if b >= 48 && b <= 57 { return (b - 48) as i64; }
    if b >= 65 && b <= 70 { return (b - 55) as i64; }
    if b >= 97 && b <= 102 { return (b - 87) as i64; }
    return -1;
}

fn hex_lower(v: i64) -> u8 {
    if v < 10 { return (48 + v) as u8; }
    return (87 + v) as u8;
}

fn parse_octets(text: const u8[:], oct: i64[6]&) -> bool {
    if text.len == 17 {
        let sep = text[2];
        if sep != 58 && sep != 45 { return false; } // ':' or '-'
        for i in 6 {
            let p = i * 3;
            let hi = hex_val(text[p]);
            let lo = hex_val(text[p + 1]);
            if hi < 0 || lo < 0 { return false; }
            if i < 5 && text[p + 2] != sep { return false; }
            oct[i] = hi * 16 + lo;
        }
        return true;
    }
    if text.len == 14 {
        if text[4] != 46 || text[9] != 46 { return false; } // Cisco aabb.ccdd.eeff
        let pos = [0, 2, 5, 7, 10, 12];
        for i in 6 {
            let hi = hex_val(text[pos[i]]);
            let lo = hex_val(text[pos[i] + 1]);
            if hi < 0 || lo < 0 { return false; }
            oct[i] = hi * 16 + lo;
        }
        return true;
    }
    return false;
}

fn format_canonical(oct: i64[6], out: u8[>..]&) {
    out.clear();
    for i in 6 {
        if i > 0 { out.push(58); }
        out.push(hex_lower(oct[i] / 16));
        out.push(hex_lower(oct[i] % 16));
    }
}
