const SCORE: i32 = 6 * 7;

struct ChallengeBuf {
    data: array<i32, 8>,
}

@group(0) @binding(0) var<storage, read_write> buf: ChallengeBuf;

fn fib(n: u32) -> i32 {
    var a: i32 = 0;
    var b: i32 = 1;
    if (n == 0u) { return 0; }
    for (var i: u32 = 2u; i <= n; i++) {
        let next = a + b; a = b; b = next;
    }
    return b;
}

fn is_prime(n: i32) -> bool {
    if (n < 2) { return false; }
    for (var d: i32 = 2; d * d <= n; d++) {
        if (n % d == 0) { return false; }
    }
    return true;
}

fn factorial(n: i32) -> i32 {
    var acc: i32 = 1;
    for (var i: i32 = 2; i <= n; i++) { acc *= i; }
    return acc;
}

fn gcd(x_in: i32, y_in: i32) -> i32 {
    var x = abs(x_in); var y = abs(y_in);
    while (y != 0) { let t = x % y; x = y; y = t; }
    return x;
}

fn bin_to_dec(bits: u32, len: u32) -> i32 {
    var val: i32 = 0;
    for (var i: u32 = 0u; i < len; i++) {
        let bit = (bits >> (len - 1u - i)) & 1u;
        val = val * 2 + i32(bit);
    }
    return val;
}

fn sort_buf(len: u32) {
    for (var i: u32 = 0u; i < len; i++) {
        for (var j: u32 = i + 1u; j < len; j++) {
            if (buf.data[j] < buf.data[i]) {
                let tmp = buf.data[i];
                buf.data[i] = buf.data[j];
                buf.data[j] = tmp;
            }
        }
    }
}

fn c_to_f(c: f32) -> f32 { return fma(c, 1.8, 32.0); }
fn is_even(n: i32) -> bool { return (n & 1) == 0; }

@compute @workgroup_size(1)
fn main() {
    buf.data[0] = SCORE;
    buf.data[1] = fib(7u);
    buf.data[2] = i32(is_prime(29));
    buf.data[3] = factorial(5);
    buf.data[4] = gcd(42, 30);
    buf.data[5] = bin_to_dec(0b101010u, 6u);
    buf.data[6] = i32(c_to_f(100.0));
    buf.data[7] = i32(is_even(42));
    sort_buf(8u);
}
